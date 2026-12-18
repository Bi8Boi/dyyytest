// ============================================================================
//  DY778LAPKPage.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAPKPage : DY778LAPage
//  Layout    : Binary Class @ 0x884fd0 | Instance Size: 304 bytes
//  Members   : 44 ivars, 44 properties, 124 methods, 42 helper/hook funcs
//  Pref Keys : DY778.LiveAnalysis, DYInsDanmakuFixedColor, DYInsDanmakuGradientColors, DYInsEnableDanmakuColor, DYInsSparkPreferencesChangedNotification
//  Class Refs: AWEDanmakuConfigSettingManager, DKDanmakuIdentity, DY778LAClient, DY778LAContributorCell, DY778LAGiftDetailView, DY778LAPKContributions, DY778LAPKDisclosure, DY778LAPKScoreView (+25 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2ab624..0x2ab680] // Keys: DYInsDanmakuFixedColor
DYVal hook_or_fn_0x2ab624(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x02aa58(@"DYInsDanmakuFixedColor", 0, arg2, arg3);
    r2 = hook_or_fn_0x02a614(r1, 0, arg2, arg3);
    return ((r2 == 0) ? @"#FFFFFF" : r2);
}

// [0x2ab680..0x2ab6e4] // Keys: DYInsDanmakuGradientColors
DYVal hook_or_fn_0x2ab680(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x02aa58(@"DYInsDanmakuGradientColors", 1, arg2, arg3);
    r2 = hook_or_fn_0x02a828(r1, 1, 0, 0);
    return ((r2 == 0) ? @"#FF2C55,#25F4EE,#FE2C55" : r2);
}

// [0x2ab6e4..0x2aba78] // Refs: NSAttributedString, NSDictionary, NSString, UIColor
DYVal hook_or_fn_0x2ab6e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x48, local_0x90;
    DYVal stack_chk_guard, v0, v2, v29, v3, v30, w1;
    r1 = [NSString stringWithFormat:@"%@/%.4f/%.4f/%.4f/%.2f"];
    r2 = [(id)arg1 applied];
    if (!r2) goto label_0x2ab77c;
    r3 = [(id)arg1 renderKey];
    r4 = [(id)r3 isEqual:r1];
    if ((r4 & 1)) goto label_0x2ab9fc;

label_0x2ab77c: ;
    r5 = [(id)arg1 nativeAttributed];
    if (!r5) goto label_0x2ab7a0;
    goto label_0x2ab850;
    r6 = [(id)arg1 nativeText];
    r7 = [(id)arg0 font];
    if (r7) goto label_0x2ab800;
    r8 = [UIFont systemFontOfSize:14];

label_0x2ab800: ;
    r9 = [NSDictionary dictionaryWithObjects:(v29 - 0x88) forKeys:&local_0x90 count:1];
    r10 = [[NSAttributedString alloc] initWithString:((r6 == 0) ? @"" : r6) attributes:r9];
    if (!(r7 == 0)) goto label_0x2ab848;
    r11 = [(id)r10 length];
    if (!r11) goto label_0x2ab9f8;
    r12 = [(id)arg2 count];
    if (r12 != 1) goto label_0x2ab884;
    r13 = [(id)arg2 firstObject];
    goto label_0x2ab94c;

label_0x2ab884: ;
    r14 = [UIGraphicsImageRendererFormat defaultFormat];
    r15 = [(id)r14 setScale:v2];
    r16 = [(id)r14 setOpaque:1];
    r17 = [[UIGraphicsImageRenderer alloc] initWithSize:r14 format:v3];
    r18 = [(id)r17 imageWithActions:&local_0x48];
    r19 = [UIColor colorWithPatternImage:r18];
    r20 = [(id)r10 mutableCopy];
    r21 = [(id)r20 length];
    r22 = [(id)r20 addAttribute:(*NSForegroundColorAttributeName) value:r19 range:0];
    r23 = [(id)r20 removeAttribute:(*NSStrokeWidthAttributeName) range:0];
    r24 = [(id)r20 removeAttribute:(*NSStrokeColorAttributeName) range:0];
    r25 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be6a, kCFBooleanTrue, 1);
    r26 = [(id)arg0 setTextColor:r19];
    r27 = [(id)arg0 setAttributedText:r20];
    r28 = [(id)arg0 setStrokeWidth:r20];
    r29 = [(id)arg0 setStrokeColor:0];
    r30 = [(id)arg1 setApplied:1];
    r31 = [(id)arg1 setRenderKey:r1];
    r32 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be6a, 0, 1);
    if (0) goto label_0x2aba34;
    r33 = [(id)arg0 setNeedsDisplay];
    if ((*stack_chk_guard) != NSStrokeColorAttributeName) goto label_0x2aba30;
    return v30;

label_0x2aba30: ;

label_0x2aba34: ;
    r34 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x2aba4c;
    if (!0) goto label_0x2aba74;

label_0x2aba4c: ;
    r35 = DY_SDK_CALL(objc_end_catch);
    goto label_0x2aba74;
    if (!w1) goto label_0x2aba70;
    r36 = DY_SDK_CALL(objc_terminate, r35);
    if (!w1) goto label_0x2aba74;
    r37 = DY_SDK_CALL(objc_begin_catch, r36);
    goto label_0x2ab9e0;

label_0x2aba70: ;
    r38 = __Unwind_Resume(v0);

label_0x2ab7a0: ;
label_0x2ab848: ;
label_0x2ab850: ;
label_0x2ab94c: ;
label_0x2ab9e0: ;
label_0x2ab9f8: ;
label_0x2ab9fc: ;
label_0x2aba74: ;
    return (DYVal)DYVal();
}

// [0x2aba78..0x2abb0c]
DYVal hook_or_fn_0x2aba78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    r1 = [arg0[0x20] size];
    r2 = [arg0[0x20] imageWithRenderingMode:1];
    r3 = [(id)r2 drawInRect:1];
    r4 = [(id)arg1 CGContext];
    r5 = DY_SDK_CALL(CGContextSetBlendMode, r4, 18, 1, arg3);
    r6 = [arg0[0x20] size];
    return hook_or_fn_0x2abb0c(arg0[0x28], v30, 1, arg3);
}

// [0x2abb0c..0x2abc38] // Refs: NSMutableArray
DYVal hook_or_fn_0x2abb0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 count];
    if (r1 != 1) goto label_0x2abb6c;
    r2 = [(id)arg0 firstObject];
    r3 = [(id)r2 setFill];
    r4 = DY_SDK_CALL(UIGraphicsGetCurrentContext, r2, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextFillRect, r4, arg1, arg2, arg3);
    goto label_0x2abc08;

label_0x2abb6c: ;
    r6 = [NSMutableArray array];
    r7 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r7) goto label_0x2abbcc;

label_0x2abb94: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2abba4;
    r8 = DY_SDK_CALL(objc_enumerationMutation, arg0);
    r9 = [(*v8)[0] CGColor];
    r10 = [(id)r6 addObject:r9];
    if ((0 + 1) < r7) goto label_0x2abb98;
    r11 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x2abb94;
    r12 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, arg0, &local_0x0, &local_0x48);
    r13 = DY_SDK_CALL(CGGradientCreateWithColors, r12, r6, 0, &local_0x48);
    r14 = DY_SDK_CALL(UIGraphicsGetCurrentContext, r13, r6, 0, &local_0x48);
    r15 = DY_SDK_CALL(CGContextDrawLinearGradient, r14, r13, 3, &local_0x48);
    r16 = DY_SDK_CALL(CGGradientRelease, r13, r13, 3, &local_0x48);
    r17 = DY_SDK_CALL(CGColorSpaceRelease, r12, r13, 3, &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x2abc34;
    return arg0;

label_0x2abc34: ;

label_0x2abb98: ;
label_0x2abba4: ;
label_0x2abbcc: ;
label_0x2abc08: ;
    return (DYVal)DYVal();
}

// [0x2abc38..0x2abc64]
DYVal hook_or_fn_0x2abc38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x2abb0c(arg0[0x20], arg1, arg2, arg3);
}

// [0x2abc64..0x2abd80]
DYVal hook_or_fn_0x2abc64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = [(id)arg1 applied];
    if (!r1) goto label_0x2abd40;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be6a, kCFBooleanTrue, 1);
    r3 = [(id)arg1 nativeColor];
    r4 = [(id)arg0 setTextColor:r3];
    r5 = [(id)arg1 nativeAttributed];
    if (!r5) goto label_0x2abcdc;
    r6 = [(id)arg1 nativeAttributed];
    r7 = [(id)arg0 setAttributedText:r6];
    goto label_0x2abcf4;

label_0x2abcdc: ;
    r8 = [(id)arg1 nativeText];
    r9 = [(id)arg0 setText:r8];
    r10 = [(id)arg1 nativeStrokeColor];
    r11 = [(id)arg0 setStrokeColor:r10];
    r12 = [(id)arg1 nativeStrokeWidth];
    r13 = [(id)arg0 setStrokeWidth:r10];
    r14 = [(id)arg1 setApplied:0];
    r15 = [(id)arg0 setNeedsDisplay];
    r16 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be6a, 0, 1);
    if (0) goto label_0x2abd50;
    return arg0;

label_0x2abd50: ;
    r17 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x2abd68;
    if (!0) goto label_0x2abd6c;

label_0x2abd68: ;
    r18 = DY_SDK_CALL(objc_end_catch);
    r19 = __Unwind_Resume(r17);
    r20 = DY_SDK_CALL(objc_terminate, r19);
    r21 = DY_SDK_CALL(objc_begin_catch, r20);
    goto label_0x2abd34;

label_0x2abcf4: ;
label_0x2abd34: ;
label_0x2abd40: ;
label_0x2abd6c: ;
    return (DYVal)DYVal();
}

// [0x2abd80..0x2abe58] // Refs: DKDanmakuIdentity, NSThread
DYVal hook_or_fn_0x2abd80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x2abe48;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg1, @selector(danmakuModel), arg2, arg3);
    if (!(r2 & 1)) goto label_0x2abdcc;
    r3 = [(id)arg1 danmakuModel];
    goto label_0x2abdd4;

label_0x2abdd4: ;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be66);
    if (!r4) goto label_0x2abe10;
    r5 = [(id)r4 model];
    goto label_0x2abe20;

label_0x2abe10: ;
    r6 = [DKDanmakuIdentity new];
    r7 = [(id)r6 setModel:arg1];
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be66, r6, 1);
    r9 = hook_or_fn_0x2abe58(arg0, 1, r6, 1);
    return arg0;

label_0x2abdcc: ;
label_0x2abe20: ;
label_0x2abe48: ;
    return (DYVal)DYVal();
}

// [0x2abe58..0x2abf74] // Refs: NSNumber, NSThread
DYVal hook_or_fn_0x2abe58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x2abf68;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be67, arg2, arg3);
    r3 = [(id)r2 unsignedIntegerValue];
    r4 = [NSNumber numberWithUnsignedInteger:(r3 + 1)];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be67, r4, 1);
    if (r3) goto label_0x2abf68;
    r6 = hook_or_fn_0x2abf74(r4, 0x88be67, r4, 1);
    r7 = [(id)r6 addObject:arg0];
    r8 = [(id)arg0 contentLabel];
    r9 = hook_or_fn_0x2ab380(arg0, 0x88be67, arg0, 1);
    if (!arg1) goto label_0x2abf64;
    r10 = DY_SDK_CALL(objc_setAssociatedObject, r8, 0x88be68, 0, 1);
    r11 = hook_or_fn_0x2ab30c(arg0, 0x88be68, 0, 1);
    r12 = [(id)r11 diggNumLabel];
    r13 = DY_SDK_CALL(objc_setAssociatedObject, r12, 0x88be68, 0, 1);
    r14 = hook_or_fn_0x2ab30c(arg0, 0x88be68, 0, 1);
    r15 = [(id)r14 diggImageView];
    r16 = DY_SDK_CALL(objc_setAssociatedObject, r15, 0x88be69, 0, 1);

label_0x2abf68: ;
    return arg0;

label_0x2abf64: ;
    return (DYVal)DYVal();
}

// [0x2abf74..0x2abfc0]
DYVal hook_or_fn_0x2abf74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88e658 != -1) goto label_0x2abfa8;

label_0x2abf90: ;
    return g_data_0x88e650;

label_0x2abfa8: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88e658, __global_block_0x2abfc0);
    goto label_0x2abf90;
    return (DYVal)DYVal();
}

// [0x2abfc0..0x2abff4] // GlobalBlock struct @ 0x7457c0 | Refs: NSHashTable
DYVal __global_block_invoke_0x2abfc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x88e650 = r1;
    return g_data_0x88e650;
}

// [0x2abff4..0x2ac118] // Refs: NSNumber, NSThread
DYVal hook_or_fn_0x2abff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal cond;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x2ac10c;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be67, arg2, arg3);
    r3 = [(id)r2 unsignedIntegerValue];
    r4 = [NSNumber numberWithUnsignedInteger:((cond < 0) ? 0 : (r3 - 1))];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be67, r4, 1);
    if (r3 != 1) goto label_0x2ac10c;
    r6 = [(id)arg0 contentLabel];
    r7 = hook_or_fn_0x2ab300(r6, 0x88be67, r4, 1);
    if (!r7) goto label_0x2ac0a4;
    r8 = hook_or_fn_0x2ab300(r6, 0x88be67, r4, 1);
    r9 = hook_or_fn_0x2ab4e0(r6, r8, r4, 1);

label_0x2ac0a4: ;
    r10 = hook_or_fn_0x2ab30c(arg0);
    r11 = [(id)r10 diggNumLabel];
    r12 = hook_or_fn_0x2ab300(r11);
    if (!r12) goto label_0x2ac0fc;
    r13 = hook_or_fn_0x2ab300(r11);
    r14 = hook_or_fn_0x2ab4e0(r11, r13);
    r15 = hook_or_fn_0x2aa710(arg0, 1);

label_0x2ac10c: ;
    return arg0;

label_0x2ac0fc: ;
    return (DYVal)DYVal();
}

// [0x2ac118..0x2ac168] // Keys: DYInsEnableDanmakuColor
DYVal hook_or_fn_0x2ac118(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKPrefBool(@"DYInsEnableDanmakuColor", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2ac138;
    goto label_0x2ac158;

label_0x2ac138: ;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be66);
    return (r2 != 0);

label_0x2ac158: ;
    return (DYVal)DYVal();
}

// [0x2ac168..0x2ac1b0] // Keys: DYInsEnableDanmakuColor
DYVal hook_or_fn_0x2ac168(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKPrefBool(@"DYInsEnableDanmakuColor", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2ac188;
    goto label_0x2ac1a0;

label_0x2ac188: ;
    r2 = hook_or_fn_0x2ab300(arg0);
    return (r2 != 0);

label_0x2ac1a0: ;
    return (DYVal)DYVal();
}

// [0x2ac1b0..0x2ac274] // Refs: NSThread
DYVal hook_or_fn_0x2ac1b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x2ac1f4;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be6a, arg2, arg3);
    r3 = [(id)r2 boolValue];
    if (!(r3 & 1)) goto label_0x2ac1fc;
    goto label_0x2ac260;

label_0x2ac1f4: ;
    goto label_0x2ac264;

label_0x2ac1fc: ;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be6b);
    r5 = [(id)r4 unsignedIntegerValue];
    if (!r5) goto label_0x2ac224;
    goto label_0x2ac25c;

label_0x2ac224: ;
    r6 = hook_or_fn_0x2ab244(arg0);
    r7 = DY_SDK_CALL(objc_getAssociatedObject, r6, 0x88be67);
    r8 = [(id)r7 unsignedIntegerValue];
    return (r8 != 0);

label_0x2ac25c: ;
label_0x2ac260: ;
label_0x2ac264: ;
    return (DYVal)DYVal();
}

// [0x2ac274..0x2ac2c0]
DYVal hook_or_fn_0x2ac274(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x2ac1b0(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x2ac2b4;
    r2 = hook_or_fn_0x2ab300(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x2abc64(arg0, r2, arg2, arg3);
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be6a, kCFBooleanTrue, 1);

label_0x2ac2b4: ;
    return arg0;
}

// [0x2ac2c0..0x2ac330]
DYVal hook_or_fn_0x2ac2c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be6a, 0, 1);
    r2 = hook_or_fn_0x2ab244(arg0, 0x88be6a, 0, 1);
    if (!r2) goto label_0x2ac320;
    r3 = hook_or_fn_0x2ab300(arg0, 0x88be6a, 0, 1);
    if (!r3) goto label_0x2ac314;
    r4 = hook_or_fn_0x2ab4e0(arg0, r3, 0, 1);
    r5 = hook_or_fn_0x2aa710(r2, 0, 0, 1);
    return arg0;

label_0x2ac314: ;
label_0x2ac320: ;
    return (DYVal)DYVal();
}

// [0x2ac330..0x2ac45c] // Refs: NSThread
DYVal hook_or_fn_0x2ac330(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x2ac430;
    r2 = hook_or_fn_0x02a9ec(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x2ab58c(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x2abf74(r3, arg1, arg2, arg3);
    r5 = [(id)r4 allObjects];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x2ac418;

label_0x2ac394: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2ac3a4;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x2ac3a4: ;
    r8 = [v8[0] contentLabel];
    r9 = hook_or_fn_0x2ab300(r8);
    if (!r9) goto label_0x2ac3f8;
    r10 = [(id)r9 configuration];
    r11 = [(id)r10 isEqual:r3];
    if ((r11 & 1)) goto label_0x2ac3f8;
    r12 = hook_or_fn_0x2ab380(v8[0], r3);
    r13 = hook_or_fn_0x2aa710(v8[0], 1, r3);
    if ((0 + 1) < r6) goto label_0x2ac398;
    r14 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r14) goto label_0x2ac394;
    if ((*stack_chk_guard) != v8) goto label_0x2ac458;
    return r3;
    if ((*stack_chk_guard) != v8) goto label_0x2ac458;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x2ac45c, v30, &local_0x48);

label_0x2ac458: ;

label_0x2ac398: ;
label_0x2ac3f8: ;
label_0x2ac418: ;
label_0x2ac430: ;
    return (DYVal)DYVal();
}

// [0x2ac45c..0x2ac460] // GlobalBlock struct @ 0x745770
DYVal __global_block_invoke_0x2ac45c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x2ac330(arg0, arg1, arg2, arg3);
}

// [0x2ac460..0x2ac528] // Refs: AWEDanmakuConfigSettingManager
DYVal hook_or_fn_0x2ac460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEDanmakuConfigSettingManager"), @selector(sharedInstance), arg2, arg3);
    if (!(r1 & 1)) goto label_0x2ac51c;
    r2 = [DY_SDK_CALL(NSClassFromString, @"AWEDanmakuConfigSettingManager") sharedInstance];
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, @selector(verticalStylesInfo), arg2, arg3);
    if (!(r3 & 1)) goto label_0x2ac518;
    r4 = [(id)r2 verticalStylesInfo];
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, @selector(danmakuAlpha), arg2, arg3);
    if (!(r5 & 1)) goto label_0x2ac514;
    r6 = [(id)r4 danmakuAlpha];

label_0x2ac51c: ;
    return v0;

label_0x2ac514: ;
label_0x2ac518: ;
    return (DYVal)DYVal();
}

// [0x2b24e8..0x2b250c]
DYVal hook_or_fn_0x2b24e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) closeGiftDetails];
    return *(arg0 + 0x20);
}

// [0x2b250c..0x2b2540]
DYVal hook_or_fn_0x2b250c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) giftDetail];
    r2 = [(id)r1 setAlpha:1];
    return *(arg0 + 0x20);
}

// [0x2b2540..0x2b2564]
DYVal hook_or_fn_0x2b2540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) toggleTeam:arg0[0x20]];
    return *(arg0 + 0x28);
}

// [0x2b2564..0x2b26dc]
DYVal hook_or_fn_0x2b2564(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v0, v3;
    r1 = [arg0[0x20] table];
    r2 = [(id)r1 beginUpdates];
    r3 = [arg0[0x20] table];
    r4 = [(id)r3 endUpdates];
    r5 = [arg0[0x20] table];
    r6 = [(id)r5 layoutIfNeeded];
    r7 = [arg0[0x20] table];
    r8 = [(id)r7 isDragging];
    if (!(r8 & 1)) goto label_0x2b25f0;

label_0x2b25e4: ;
    return r7;

label_0x2b25f0: ;
    r9 = [arg0[0x20] table];
    r10 = [(id)r9 isDecelerating];
    if ((r10 & 1)) goto label_0x2b26d4;
    if (!arg0[0x28]) goto label_0x2b2648;
    r11 = [arg0[0x20] table];
    r12 = [(id)r11 rectForRowAtIndexPath:arg0[0x28]];
    r13 = DY_SDK_CALL(CGRectGetMinY, r12, arg0[0x28]);
    goto label_0x2b264c;

label_0x2b2648: ;

label_0x2b264c: ;
    r14 = [arg0[0x20] table];
    r15 = [(id)r14 contentSize];
    r16 = [arg0[0x20] table];
    r17 = [(id)r16 bounds];
    r18 = [arg0[0x20] table];
    r19 = [(id)r18 contentOffset];
    if (0.0 <= 0.5) goto label_0x2b26d4;
    r20 = [arg0[0x20] table];
    r21 = [(id)r20 setContentOffset:0 animated:v3];
    goto label_0x2b25e4;

label_0x2b26d4: ;
    return v0;
}

// [0x2b26dc..0x2b2798]
DYVal hook_or_fn_0x2b26dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [arg0[0x20] table];
    r2 = [(id)r1 reloadData];
    r3 = [arg0[0x20] table];
    r4 = [(id)r3 layoutIfNeeded];
    r5 = [arg0[0x20] table];
    r6 = [arg0[0x20] table];
    r7 = [(id)r6 contentSize];
    r8 = [arg0[0x20] table];
    r9 = [(id)r8 bounds];
    r10 = [(id)r5 setContentOffset:0 animated:arg3];
    return r5;
}

// [0x2b2798..0x2b27d4]
DYVal hook_or_fn_0x2b2798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) valid];
    if (!r1) goto label_0x2b27cc;
    r2 = [(id)*(arg0 + 0x20) scheduleRender];
    return *(arg0 + 0x20);

label_0x2b27cc: ;
    return v0;
}

// [0x2b27d4..0x2b2bf8] // Refs: DY778LAClient, NSArray, NSDictionary
DYVal hook_or_fn_0x2b27d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x150, local_0x40, local_0x8, local_0x80, local_0xc0, local_0xc8, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [(id)*(arg0 + 0x28) valid];
    if (!(r1 & 1)) goto label_0x2b28d8;
    r2 = [(id)*(arg0 + 0x28) generation];
    if (r2 != arg0[0x30]) goto label_0x2b2bc8;
    r3 = [(id)arg1 objectForKeyedSubscript:@"uid"];
    r4 = [(id)r3 isEqual:arg0[0x20]];
    if (!r4) goto label_0x2b2998;
    r5 = [(id)arg1 objectForKeyedSubscript:@"avatar"];
    r6 = hook_or_fn_0x2a18cc(r5, arg1, @"avatar", arg3);
    r7 = [(id)arg1 objectForKeyedSubscript:@"name"];
    r8 = hook_or_fn_0x2a18cc(r7, arg1, @"name", arg3);
    r9 = [(id)r6 length];
    if (!r9) goto label_0x2b28e0;
    r10 = [NSArray arrayWithObjects:(v29 - 0x90) count:1];
    goto label_0x2b28e4;
    goto label_0x2b2bc8;

label_0x2b28e4: ;
    r11 = [NSDictionary dictionaryWithObjects:(v29 - 0x78) forKeys:(v29 - 0x88) count:2];
    r12 = [(id)*(arg0 + 0x28) localProfiles];
    r13 = [(id)r12 setObject:r11 forKeyedSubscript:arg0[0x20]];
    if (((r9 == 0) & 1)) goto label_0x2b2944;
    r14 = [(id)r6 length];
    if (!r14) goto label_0x2b2994;
    r15 = [(id)arg1 objectForKeyedSubscript:@"name"];
    r16 = [(id)r15 length];
    if (((r16 == 0) & 1)) goto label_0x2b2994;
    r17 = [(id)*(arg0 + 0x28) scheduleRender];
    goto label_0x2b2bc8;

label_0x2b2998: ;
    r18 = [(id)*(*(arg0 + 0x28) + 0x28) push];
    r19 = [(id)r18 teams];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0x80 objects:&local_0x150 count:16];
    if (!r20) goto label_0x2b2a4c;

label_0x2b29f4: ;
    if ((*v8) == (*&local_0x80)) goto label_0x2b2a04;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);

label_0x2b2a04: ;
    r22 = [v8[0] objectForKeyedSubscript:@"id"];
    r23 = [(id)r22 isEqual:*(arg0 + 0x28)[0x20]];
    if ((r23 & 1)) goto label_0x2b2b00;
    if ((0 + 1) < r20) goto label_0x2b29f8;
    r24 = [(id)r19 countByEnumeratingWithState:&local_0x80 objects:&local_0x150 count:16];
    if (r24) goto label_0x2b29f4;
    r25 = [(id)*(*(arg0 + 0x28) + 0x28) push];
    r26 = [(id)r25 seats];
    r27 = [(id)r26 countByEnumeratingWithState:&local_0x40 objects:&local_0xd0 count:16];
    if (!r27) goto label_0x2b2af8;

label_0x2b2aa0: ;
    if ((*v8) == (*v8)) goto label_0x2b2ab0;
    r28 = DY_SDK_CALL(objc_enumerationMutation, r26);

label_0x2b2ab0: ;
    r29 = [v8[0] objectForKeyedSubscript:@"uid"];
    r30 = [(id)r29 isEqual:*(arg0 + 0x28)[0x20]];
    if ((r30 & 1)) goto label_0x2b2b00;
    if ((0 + 1) < r27) goto label_0x2b2aa4;
    r31 = [(id)r26 countByEnumeratingWithState:&local_0x40 objects:&local_0xd0 count:16];
    if (r31) goto label_0x2b2aa0;
    goto label_0x2b2bc8;
    r32 = [DY778LAClient new];
    r33 = [(id)*(*(arg0 + 0x28) + 0x28) profileRequests];
    r34 = [(id)r33 setObject:r32 forKeyedSubscript:&local_0xd0];
    r35 = [NSDictionary dictionaryWithObjects:&local_0xc8 forKeys:&local_0xc0 count:1];
    r36 = [(id)r32 get:@"room" params:r35 completion:&local_0x8];
    if ((*stack_chk_guard) != *(arg0 + 0x28)[0x30]) goto label_0x2b2be0;
    return arg1;

label_0x2b2be0: ;
    goto label_0x2b2bf4;
    r37 = __Unwind_Resume((&local_0x8 + 0x28));

label_0x2b28d8: ;
label_0x2b28e0: ;
label_0x2b2944: ;
label_0x2b2994: ;
label_0x2b29f8: ;
label_0x2b2a4c: ;
label_0x2b2aa4: ;
label_0x2b2af8: ;
label_0x2b2b00: ;
label_0x2b2bc8: ;
label_0x2b2bf4: ;
    return (DYVal)DYVal();
}

// [0x2b2bf8..0x2b2e80] // Refs: NSDictionary
DYVal hook_or_fn_0x2b2bf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x28, local_0x38;
    DYVal stack_chk_guard, v2;
    r1 = [(id)*(arg0 + 0x28) generation];
    if (r1 != arg0[0x30]) goto label_0x2b2c74;
    r2 = [(id)*(arg0 + 0x28) valid];
    if (!r2) goto label_0x2b2e68;
    r3 = [(id)*(arg0 + 0x28) profileRequests];
    r4 = [(id)r3 removeObjectForKey:arg0[0x20]];
    if (!arg2) goto label_0x2b2c7c;
    goto label_0x2b2c90;

label_0x2b2c74: ;
    goto label_0x2b2e64;

label_0x2b2c7c: ;
    r5 = hook_or_fn_0x2a388c(arg1);
    r6 = [(id)r5 objectForKeyedSubscript:@"uid"];
    r7 = [(id)r6 isEqual:arg0[0x20]];
    if (!(r7 & 1)) goto label_0x2b2e5c;
    r8 = [(id)r5 objectForKeyedSubscript:@"live"];
    r9 = [(id)r8 boolValue];
    if (!r9) goto label_0x2b2e60;
    r10 = [(id)*(arg0 + 0x28) localProfiles];
    r11 = [(id)r10 objectForKeyedSubscript:arg0[0x20]];
    r12 = [(id)r5 objectForKeyedSubscript:@"name"];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x2b2d4c;
    r14 = [(id)r5 objectForKeyedSubscript:@"name"];
    goto label_0x2b2d70;

label_0x2b2d4c: ;
    r15 = [(id)r11 objectForKeyedSubscript:v2];
    r16 = hook_or_fn_0x2a18cc(r15);
    r17 = [(id)r5 objectForKeyedSubscript:@"avatarURLs"];
    r18 = [(id)r17 count];
    if (!r18) goto label_0x2b2db4;
    r19 = [(id)r5 objectForKeyedSubscript:@"avatarURLs"];
    goto label_0x2b2dd8;

label_0x2b2db4: ;
    r20 = [(id)r11 objectForKeyedSubscript:v2];
    r21 = hook_or_fn_0x2a1970(r20);

label_0x2b2dd8: ;
    r22 = [NSDictionary dictionaryWithObjects:&local_0x38 forKeys:&local_0x28 count:2];
    r23 = [(id)*(arg0 + 0x28) localProfiles];
    r24 = [(id)r23 setObject:r22 forKeyedSubscript:arg0[0x20]];
    if (r18) goto label_0x2b2e2c;
    if (r13) goto label_0x2b2e44;
    r25 = [(id)*(arg0 + 0x28) scheduleRender];

label_0x2b2e60: ;

label_0x2b2e64: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2b2e7c;
    return arg1;

label_0x2b2e7c: ;

label_0x2b2c90: ;
label_0x2b2d70: ;
label_0x2b2e2c: ;
label_0x2b2e44: ;
label_0x2b2e5c: ;
label_0x2b2e68: ;
    return (DYVal)DYVal();
}

// [0x2b2e80..0x2b33c8] // Keys: DY778.LiveAnalysis | Refs: NSDate, NSMutableArray, NSNumber
DYVal hook_or_fn_0x2b2e80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66;
    DYVal local_0x50, local_0x90;
    DYVal stack_chk_guard, v8;
    r1 = [(id)*(arg0 + 0x20) valid];
    if (!r1) goto label_0x2b33a8;
    r2 = [(id)*(arg0 + 0x20) audienceGeneration];
    if (r2 != arg0[0x28]) goto label_0x2b33a8;
    r3 = [(id)*(arg0 + 0x20) setAudienceLoading:0];
    r4 = [NSDate date];
    r5 = [(id)*(arg0 + 0x20) setAudienceUpdated:r4];
    if (!arg2) goto label_0x2b2f78;
    r6 = [(id)arg2 code];
    if (r6 != 0x191) goto label_0x2b2f38;
    r7 = [(id)arg2 domain];
    r8 = [(id)r7 isEqual:@"DY778.LiveAnalysis"];
    if (!(r8 & 1)) goto label_0x2b2f38;
    goto label_0x2b2f5c;

label_0x2b2f38: ;
    r9 = [(id)arg2 localizedDescription];
    r10 = [(id)*(arg0 + 0x20) setAudienceStatus:((r9 == 0) ? @"在线观众贡献榜暂不可用" : r9)];
    if (!1) goto label_0x2b2f68;

label_0x2b2f68: ;
    if (r6 != 0x191) goto label_0x2b33a0;
    goto label_0x2b33a0;

label_0x2b2f78: ;
    r11 = [(id)*(arg0 + 0x20) anchor];
    r12 = [(id)r11 objectForKeyedSubscript:@"room"];
    r13 = hook_or_fn_0x2a4b8c(arg1, r12, @"room");
    if (!(r13 & 1)) goto label_0x2b3394;
    r14 = [NSMutableArray new];
    r15 = hook_or_fn_0x2a3e50(arg1, r12, @"room");
    r16 = hook_or_fn_0x2a1934(arg1, r12, @"room");
    r17 = [(id)r16 objectForKeyedSubscript:@"data"];
    r18 = hook_or_fn_0x2a1934(r17, r12, @"data");
    r19 = [(id)r18 objectForKeyedSubscript:@"ranks"];
    r20 = hook_or_fn_0x2a1970(r19, r12, @"ranks");
    r21 = [(id)r20 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (!r21) goto label_0x2b3334;

label_0x2b305c: ;

label_0x2b3060: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2b3070;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r20);

label_0x2b3070: ;
    r23 = hook_or_fn_0x2a1934(v8[0]);
    r24 = [(id)r23 objectForKeyedSubscript:@"user"];
    if (r24) goto label_0x2b30b4;
    r25 = [(id)r23 objectForKeyedSubscript:@"simple_user"];

label_0x2b30b4: ;
    r26 = hook_or_fn_0x2a1c74();
    r27 = [(id)r26 mutableCopy];
    if (r24) goto label_0x2b30d0;
    r28 = [(id)r27 objectForKeyedSubscript:@"uid"];
    r29 = [(id)r15 objectForKeyedSubscript:r28];
    r30 = [(id)r29 objectForKeyedSubscript:@"score"];
    r31 = hook_or_fn_0x2a19ac(r30, @"score");
    r32 = [(id)r23 objectForKeyedSubscript:@"user"];
    if (r32) goto label_0x2b3158;
    r33 = [(id)r23 objectForKeyedSubscript:@"simple_user"];

label_0x2b3158: ;
    r34 = hook_or_fn_0x2a1934();
    if (r32) goto label_0x2b3170;
    r35 = hook_or_fn_0x2a42bc(r23);
    if ((r35 & 1)) goto label_0x2b318c;
    r36 = hook_or_fn_0x2a42bc(r34);
    if (!(r36 & 1)) goto label_0x2b3194;

label_0x2b318c: ;
    goto label_0x2b31b4;

label_0x2b3194: ;
    r37 = [(id)r29 objectForKeyedSubscript:@"hidden"];
    r38 = [(id)r37 boolValue];
    r39 = [NSNumber numberWithBool:r38];
    r40 = [(id)r27 setObject:r39 forKeyedSubscript:@"hidden"];
    r41 = [(id)r23 objectForKeyedSubscript:@"rank"];
    r42 = hook_or_fn_0x2a19ac(r41, @"rank", @"hidden");
    r43 = [(id)r27 setObject:r42 forKeyedSubscript:@"rank"];
    if (!(r38 & 1)) goto label_0x2b3280;
    r44 = [(id)r27 setObject:@"未公开" forKeyedSubscript:@"contribution"];
    r45 = [(id)r27 setObject:@"room_contribution" forKeyedSubscript:@"source"];
    r46 = [(id)r27 setObject:@"房间贡献" forKeyedSubscript:@"sourceLabel"];
    r47 = [(id)r23 objectForKeyedSubscript:@"score_description"];
    r48 = hook_or_fn_0x2a18cc(r47, @"score_description", @"sourceLabel");
    r49 = [(id)r27 setObject:r48 forKeyedSubscript:@"description"];
    r50 = hook_or_fn_0x2a4374(r27, r48, @"description");
    goto label_0x2b32e4;
    r51 = [(id)r31 length];
    r52 = [(id)r27 setObject:((r51 == 0) ? @"未公开" : r31) forKeyedSubscript:@"contribution"];
    r53 = [(id)r27 setObject:@"room_contribution" forKeyedSubscript:@"source"];
    r54 = [(id)r27 setObject:@"房间贡献" forKeyedSubscript:@"sourceLabel"];
    r55 = [(id)r23 objectForKeyedSubscript:@"score_description"];
    r56 = hook_or_fn_0x2a18cc(r55, @"score_description", @"sourceLabel");
    r57 = [(id)r27 setObject:r56 forKeyedSubscript:@"description"];
    r58 = [(id)r14 addObject:r27];
    r59 = [(id)r14 count];
    if (r59 == 0x64) goto label_0x2b3334;
    if ((0 + 1) < r21) goto label_0x2b3060;
    r60 = [(id)r20 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (r60) goto label_0x2b305c;
    r61 = [@"rank" setAudienceRows:r14];
    r62 = [@"rank" audienceRows];
    r63 = [(id)r62 count];
    r64 = [@"rank" setAudienceStatus:((r63 == 0) ? @"暂未返回在线观众" : @"在线观众已更新，精确贡献随推送补全")];
    goto label_0x2b33a0;

label_0x2b3394: ;
    r65 = [@"rank" setAudienceStatus:@"房间数据已变化，请重新进入榜单"];

label_0x2b33a0: ;
    r66 = [@"rank" scheduleRender];
    if ((*stack_chk_guard) != v8) goto label_0x2b33c4;
    return arg1;

label_0x2b33c4: ;

label_0x2b2f5c: ;
label_0x2b30d0: ;
label_0x2b3170: ;
label_0x2b31b4: ;
label_0x2b3280: ;
label_0x2b32e4: ;
label_0x2b3334: ;
label_0x2b33a8: ;
    return (DYVal)DYVal();
}

// [0x2b33c8..0x2b3404]
DYVal hook_or_fn_0x2b33c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) valid];
    if (!r1) goto label_0x2b33fc;
    r2 = [(id)*(arg0 + 0x20) scheduleRender];
    return *(arg0 + 0x20);

label_0x2b33fc: ;
    return v0;
}

// [0x2b3404..0x2b349c]
DYVal hook_or_fn_0x2b3404(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)*(arg0 + 0x20) generation];
    if (r1 != arg0[0x28]) goto label_0x2b348c;
    r2 = [(id)*(arg0 + 0x20) resolveTicket];
    if (r2 != arg0[0x30]) goto label_0x2b3488;
    r3 = [(id)*(arg0 + 0x20) valid];
    if (!r3) goto label_0x2b3490;
    r4 = [(id)arg1 objectForKeyedSubscript:@"error"];
    r5 = [(id)*(arg0 + 0x20) acceptRoom:arg1 error:r4];

label_0x2b3490: ;
    return arg1;

label_0x2b3488: ;
label_0x2b348c: ;
    return (DYVal)DYVal();
}

// [0x2b349c..0x2b3560]
DYVal hook_or_fn_0x2b349c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) generation];
    if (r1 != arg0[0x28]) goto label_0x2b354c;
    r2 = [(id)*(arg0 + 0x20) resolveTicket];
    if (r2 != arg0[0x30]) goto label_0x2b3548;
    r3 = [(id)*(arg0 + 0x20) valid];
    if (!r3) goto label_0x2b3544;
    r4 = [(id)*(arg0 + 0x20) resolving];
    if (!r4) goto label_0x2b3558;
    r5 = [(id)*(arg0 + 0x20) client];
    r6 = [(id)r5 cancel];
    r7 = [(id)*(arg0 + 0x20) acceptRoom:0 error:@"确认房间超时，请点击重连再试"];
    goto label_0x2b354c;

label_0x2b354c: ;
    return *(arg0 + 0x20);

label_0x2b3558: ;
    return v0;

label_0x2b3544: ;
label_0x2b3548: ;
    return (DYVal)DYVal();
}

// [0x2b3560..0x2b361c] // Refs: NSDictionary
DYVal hook_or_fn_0x2b3560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    if (!arg2) goto label_0x2b35d4;
    r1 = [(id)arg2 localizedDescription];
    r2 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    goto label_0x2b35e8;

label_0x2b35d4: ;
    r3 = hook_or_fn_0x2a388c(arg1);
    r4 = (arg0[0x20][0x10])(arg0[0x20], r3);
    if (!arg2) goto label_0x2b35fc;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2b3618;
    return arg1;

label_0x2b3618: ;

label_0x2b35e8: ;
label_0x2b35fc: ;
    return (DYVal)DYVal();
}

// [0x2b361c..0x2b3684]
DYVal hook_or_fn_0x2b361c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) generation];
    if (r1 != arg0[0x28]) goto label_0x2b367c;
    r2 = [(id)*(arg0 + 0x20) setRenderQueued:0];
    r3 = [(id)*(arg0 + 0x20) valid];
    if (!r3) goto label_0x2b367c;
    r4 = [(id)*(arg0 + 0x20) render];
    return *(arg0 + 0x20);

label_0x2b367c: ;
    return v0;
}

// [0x2b3684..0x2b36c0]
DYVal hook_or_fn_0x2b3684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 objectForKeyedSubscript:@"id"];
    r2 = [(id)r1 isEqual:arg0[0x20]];
    return r2;
}

// [0x2b36c0..0x2b37cc]
DYVal hook_or_fn_0x2b36c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    r1 = [arg0[0x20] render];
    r2 = [arg0[0x20] table];
    r3 = [(id)r2 layoutIfNeeded];
    r4 = [arg0[0x20] table];
    r5 = [(id)r4 rectForHeaderInSection:arg0[0x28]];
    r6 = DY_SDK_CALL(CGRectGetMinY, r5, v30, arg0[0x28], arg3);
    r7 = [arg0[0x20] table];
    r8 = [(id)r7 adjustedContentInset];
    r9 = [arg0[0x20] table];
    r10 = [(id)r9 contentSize];
    r11 = [arg0[0x20] table];
    r12 = [(id)r11 bounds];
    r13 = [arg0[0x20] table];
    r14 = [(id)r13 adjustedContentInset];
    r15 = [arg0[0x20] table];
    r16 = [(id)r15 setContentOffset:0 animated:arg3];
    return r15;
}

// [0x2b37cc..0x2b37d0]
DYVal hook_or_fn_0x2b37cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return [(id)v8 displayChanged:arg2];
}

// [0x2b37d0..0x2b37d8]
DYVal hook_or_fn_0x2b37d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] render];
}

// [0x2b37d8..0x2b37f8]
DYVal hook_or_fn_0x2b37d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) scheduleRender];
    return *(arg0 + 0x20);
}

// [0x2b37f8..0x2b3818]
DYVal hook_or_fn_0x2b37f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) scheduleRender];
    return *(arg0 + 0x20);
}

// [0x2b3818..0x2b38d4] // Refs: NSString
DYVal hook_or_fn_0x2b3818(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal cond;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2b3890;
    r3 = [(id)arg0 hasPrefix:@"-"];
    r4 = [(id)arg0 length];
    if (cond ls 0) goto label_0x2b3890;
    r5 = [(id)arg0 length];
    if (r3 >= r5) goto label_0x2b38a8;
    r6 = [(id)arg0 characterAtIndex:r3];
    if (r6 < 48) goto label_0x2b3890;
    r7 = [(id)arg0 characterAtIndex:r3];
    if (r7 ls 57) goto label_0x2b3868;
    return arg0;
    r8 = [(id)arg0 mutableCopy];
    r9 = [(id)r8 length];

label_0x2b38bc: ;
    if ((r9 - 3) <= r3) goto label_0x2b3898;
    r10 = [(id)r8 insertString:@"," atIndex:(r9 - 3)];
    goto label_0x2b38bc;

label_0x2b3868: ;
label_0x2b3890: ;
label_0x2b3898: ;
label_0x2b38a8: ;
    return (DYVal)DYVal();
}

// [0x2b38d4..0x2b3c84] // Refs: NSCharacterSet, NSNumber, NSString
DYVal hook_or_fn_0x2b38d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x30;
    r1 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r2 = [(id)arg0 stringByTrimmingCharactersInSet:r1];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x2b3934;
    r4 = [(id)r2 length];
    if (r4 ls 48) goto label_0x2b393c;

label_0x2b3934: ;
    goto label_0x2b3bd4;

label_0x2b393c: ;
    r5 = DY_SDK_CALL(pthread_once, 0x88a818, &hook_or_fn_0x2b3d7c);
    r6 = [(id)r2 length];
    r7 = [(id)g_data_0x88bb88 firstMatchInString:r2 options:0 range:0];
    if (!r7) goto label_0x2b3a38;
    r8 = (&local_0x30[0x10])(&local_0x30, 4, r2, 0);
    r9 = [(id)r8 isEqual:@"万"];
    if ((r9 & 1)) goto label_0x2b3a0c;
    r10 = (&local_0x30[0x10])(&local_0x30, 4, @"万", 0);
    r11 = [(id)r10 isEqual:@"亿"];
    r12 = (&local_0x30[0x10])(&local_0x30, 3, @"亿", 0);
    r13 = [(id)r12 length];
    if (r13 ls ((r11 != 0) ? 8 : 0)) goto label_0x2b3a40;
    goto label_0x2b3bc0;

label_0x2b3a38: ;
    goto label_0x2b3bd0;
    r14 = [(id)r12 length];
    r15 = [@"00000000" substringToIndex:(0 - r14)];
    r16 = (&local_0x30[0x10])(&local_0x30, 2, (0 - r14));
    r17 = [(id)r16 stringByReplacingOccurrencesOfString:@"," withString:@""];
    r18 = [NSString stringWithFormat:@"%@%@%@"];
    r19 = hook_or_fn_0x2a19ac(r18, 2, @"%@%@%@", @"");
    r20 = [(id)r19 length];
    if (!r20) goto label_0x2b3b44;
    r21 = hook_or_fn_0x2b3c84(r18, 2, @"%@%@%@", @"");
    r22 = [NSNumber numberWithUnsignedLongLong:r21];
    r23 = [(id)r22 stringValue];
    r24 = (&local_0x30[0x10])(&local_0x30, 1, r21, @"");
    r25 = [(id)r24 length];
    if (!r25) goto label_0x2b3b4c;
    goto label_0x2b3b88;

label_0x2b3b44: ;
    goto label_0x2b3bb8;
    r26 = (&local_0x30[0x10])(&local_0x30, 5);
    r27 = [(id)r26 length];
    if (!r27) goto label_0x2b3be4;

label_0x2b3b88: ;

label_0x2b3ba0: ;
    r28 = hook_or_fn_0x2b3ca4(r23);
    return r28;

label_0x2b3be4: ;
    if (r28 != r14) goto label_0x2b3c00;
    goto label_0x2b3ba0;

label_0x2b3c00: ;
    r29 = hook_or_fn_0x2b3ca4(@"rounded", r23, @"人气 · 约数", @"≈");
    r30 = [(id)r29 mutableCopy];
    r31 = [@"1" stringByAppendingString:r15];
    r32 = [(id)r31 integerValue];
    r33 = [NSNumber numberWithInteger:r32];
    r34 = [(id)r30 setObject:r33 forKeyedSubscript:@"step"];
    goto label_0x2b3bb4;

label_0x2b3a0c: ;
label_0x2b3a40: ;
label_0x2b3b4c: ;
label_0x2b3bb4: ;
label_0x2b3bb8: ;
label_0x2b3bc0: ;
label_0x2b3bd0: ;
label_0x2b3bd4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAPKPage

@implementation DY778LAPKPage

// [0x2ac528..0x2ac52c]
- (NSInteger)analysisTableStyle {
    return 0;
}

// [0x2ac52c..0x2ac928] // Keys: DYInsSparkPreferencesChangedNotification
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x30, local_0x58, local_0x8;
    r1 = [super viewDidLoad];
    r2 = [DY778LAPush new];
    r3 = [self setPush:r2];
    r4 = [DY778LAClient new];
    r5 = [self setClient:r4];
    r6 = [DY778LAClient new];
    r7 = [self setAudienceClient:r6];
    r8 = [self heading];
    r9 = [(id)r8 setText:@"本场 PK 贡献"];
    r10 = [NSMutableDictionary new];
    r11 = [self setLocalProfiles:r10];
    r12 = [NSMutableSet new];
    r13 = [self setLookedUp:r12];
    r14 = [NSMutableDictionary new];
    r15 = [self setProfileRequests:r14];
    r16 = [self actions];
    r17 = hook_or_fn_0x2c24e4(0, @"chevron.backward", @"返回主播榜单", self);
    r18 = [(id)r16 addArrangedSubview:r17];
    r19 = hook_or_fn_0x2c24e4(@"重连", 0, @"重连这位主播的 PK", self);
    r20 = [self setReconnect:r19];
    r21 = [self actions];
    r22 = [self reconnect];
    r23 = [(id)r21 addArrangedSubview:r22];
    r24 = [self addCloseAction];
    r25 = [NSMutableDictionary new];
    r26 = [self setScoreDeadlines:r25];
    r27 = [DY778LAPKDisclosure new];
    r28 = [self setDisclosure:r27];
    r29 = hook_or_fn_0x29c24c(r27, 0, r27, self);
    r30 = [self setDisplayPreferences:r29];
    r31 = NSNotificationCenter.defaultCenter;
    r32 = [(id)r31 addObserver:self selector:@selector(displayChanged:) name:@"DYInsSparkPreferencesChangedNotification" object:0];
    r33 = [self table];
    r34 = [DY778LAContributorCell class];
    r35 = [(id)r33 registerClass:r34 forCellReuseIdentifier:@"contributor"];
    r36 = [self table];
    r37 = [DY778LAStateCell class];
    r38 = [(id)r36 registerClass:r37 forCellReuseIdentifier:@"status"];
    r39 = [DY778LAStateView new];
    r40 = [self setStateView:r39];
    r41 = [self stateView];
    r42 = [self table];
    r43 = [(id)r42 setBackgroundView:r41];
    r44 = [DY778LAPKScoreView new];
    r45 = [self setScoreCard:r44];
    r46 = [self table];
    r47 = [(id)r46 setEstimatedRowHeight:r44];
    r48 = [self push];
    r49 = [[DY778LAPKContributions alloc] initWithPrimary:r48];
    r50 = [self setContributions:r49];
    *&local_0x58 = /* weak */ self;
    r51 = [self push];
    r52 = [(id)r51 setChanged:&local_0x30];
    r53 = [self contributions];
    r54 = [(id)r53 setChanged:&local_0x8];
    r55 = NSNotificationCenter.defaultCenter;
    r56 = [(id)r55 addObserver:self selector:@selector(stop) name:(*UIApplicationWillResignActiveNotification) object:0];
    r57 = NSNotificationCenter.defaultCenter;
    r58 = [(id)r57 addObserver:self selector:@selector(resume) name:(*UIApplicationDidBecomeActiveNotification) object:0];
    return;
    goto label_0x2ac918;
    goto label_0x2ac91c;
    r59 = __Unwind_Resume(&local_0x58, &local_0x58, self, @selector(resume));

label_0x2ac918: ;
label_0x2ac91c: ;
    return;
}

// [0x2ac928..0x2ac9fc]
- (void)displayChanged:(id)displayChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x30, local_0x8;
    DYVal v30;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x2ac9c8;
    r2 = hook_or_fn_0x29c24c(r1, v30, displayChanged);
    r3 = [self displayPreferences];
    r4 = [(id)r2 isEqual:r3];
    if ((r4 & 1)) goto label_0x2ac9c0;
    r5 = [self setDisplayPreferences:r2];
    r6 = [self isViewLoaded];
    if (!r6) goto label_0x2ac9c0;
    r7 = [self valid];
    if (!r7) goto label_0x2ac9c0;
    r8 = [self setLayoutSignature:0];
    r9 = [UIView performWithoutAnimation:&local_0x8];

label_0x2ac9c0: ;
    goto label_0x2ac9ec;
    r10 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x30);

label_0x2ac9ec: ;
    return;

label_0x2ac9c8: ;
    return;
}

// [0x2ac9fc..0x2acad0]
- (void)toggleTeam:(id)toggleTeam {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x38, local_0x8;
    r1 = [self valid];
    if (!r1) goto label_0x2acab8;
    r2 = [self disclosure];
    r3 = [(id)r2 toggle:toggleTeam];
    if (!r3) goto label_0x2acab8;
    r4 = [self displayTeams];
    r5 = [(id)r4 indexOfObjectPassingTest:&local_0x38];
    if (r5 == 9223372036854775807) goto label_0x2acab4;
    r6 = [self setLayoutSignature:0];
    r7 = [UIView performWithoutAnimation:&local_0x8];

label_0x2acab8: ;
    return;

label_0x2acab4: ;
    return;
}

// [0x2acad0..0x2acb04]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2;
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self resume];
    return;
}

// [0x2acb04..0x2acb34]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2;
    r1 = [super viewWillDisappear:viewWillDisappear];
    r2 = [self stop];
    return;
}

// [0x2acb34..0x2acbbc]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [self->_waitTimer invalidate];
    r4 = [self->_contributionTimer invalidate];
    r5 = [self->_contributions stop];
    r6 = [self->_push close];
    r7 = [self->_client cancel];
    r8 = [self->_audienceClient cancel];
    r9 = [super dealloc];
    return;
}

// [0x2acbbc..0x2acc28]
- (BOOL)valid {
    DYVal r1, r2, r3;
    r1 = [self active];
    if (!r1) goto label_0x2acc0c;
    r2 = [self contextValid];
    if (!r2) goto label_0x2acc14;
    r3 = [self contextValid];
    return (r3[0x10])(r3, _cmd);
    goto label_0x2acc18;

label_0x2acc0c: ;
    goto label_0x2acc1c;

label_0x2acc14: ;

label_0x2acc1c: ;
    return 0;

label_0x2acc18: ;
    return (BOOL)DYVal();
}

// [0x2acc28..0x2acd18]
- (void)resume {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self active];
    if (!(r1 & 1)) goto label_0x2acc4c;

label_0x2acc44: ;
    return;

label_0x2acc4c: ;
    r2 = [self viewIfLoaded];
    r3 = [(id)r2 window];
    if (!r3) goto label_0x2acd0c;
    r4 = [self navigationController];
    r5 = [(id)r4 topViewController];
    if (r5 != self) goto label_0x2acd00;
    r6 = [self contextValid];
    if (!r6) goto label_0x2acd00;
    r7 = [self contextValid];
    (r7[0x10])(r7);
    return;
    if (!r7) goto label_0x2acc44;
    r8 = [self setActive:1];
    [self resolveRoom];
    return;

label_0x2acd0c: ;
    return;

label_0x2acd00: ;
    return;
}

// [0x2acd18..0x2acd78]
- (void)closeGiftDetails {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self giftDetail];
    r2 = [(id)r1 setClose:0];
    r3 = [self giftDetail];
    r4 = [(id)r3 removeFromSuperview];
    r5 = [self setGiftDetail:0];
    r6 = [self setGiftUser:0];
    [self setGiftAnchor:0];
    return;
}

// [0x2acd78..0x2acf28]
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self waitTimer];
    r2 = [(id)r1 invalidate];
    r3 = [self setWaitTimer:0];
    r4 = [self scoreDeadlines];
    r5 = [(id)r4 removeAllObjects];
    r6 = [self contributionTimer];
    r7 = [(id)r6 invalidate];
    r8 = [self setContributionTimer:0];
    r9 = [self contributions];
    r10 = [(id)r9 stop];
    r11 = [self closeGiftDetails];
    r12 = [self setActive:0];
    r13 = [self setRenderQueued:0];
    r14 = [self generation];
    r15 = [self setGeneration:(r14 + 1)];
    r16 = [self resolveTicket];
    r17 = [self setResolveTicket:(r16 + 1)];
    r18 = [self setResolving:0];
    r19 = [self setResolved:0];
    r20 = [self push];
    r21 = [(id)r20 close];
    r22 = [self client];
    r23 = [(id)r22 cancel];
    r24 = [self audienceClient];
    r25 = [(id)r24 cancel];
    r26 = [self profileRequests];
    r27 = [(id)r26 allValues];
    r28 = [(id)r27 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r28) goto label_0x2acee0;

label_0x2aceb4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2acec4;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r27);
    r30 = [(*v8)[0] cancel];
    if ((0 + 1) < r28) goto label_0x2aceb8;
    r31 = [(id)r27 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r31) goto label_0x2aceb4;
    r32 = [self profileRequests];
    r33 = [(id)r32 removeAllObjects];
    r34 = [self lookedUp];
    r35 = [(id)r34 removeAllObjects];
    if ((*stack_chk_guard) != (*v8)) goto label_0x2acf24;
    return;

label_0x2acf24: ;

label_0x2aceb8: ;
label_0x2acec4: ;
label_0x2acee0: ;
    return;
}

// [0x2acf28..0x2acfa4]
- (void)scheduleRender {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v29;
    r1 = [self valid];
    if (!r1) goto label_0x2acf9c;
    r2 = [self renderQueued];
    if ((r2 & 1)) goto label_0x2acf9c;
    r3 = [self setRenderQueued:1];
    r4 = [self generation];
    *(v29 - 0x28) = /* weak */ self;
    r5 = DY_SDK_CALL(dispatch_time, 0, 0x3b9aca00, 1);
    r6 = DY_SDK_CALL(dispatch_after, r5, dispatch_main_q, &local_0x8);

label_0x2acf9c: ;
    return;
}

// [0x2acfa4..0x2acfd8]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2;
    r1 = [super viewDidLayoutSubviews];
    r2 = [self layoutScoreSummary];
    return;
}

// [0x2acfd8..0x2ad1c4]
- (void)layoutScoreSummary {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v2, v3, v30, v4;
    double d10 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [self displaySeats];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x2ad0fc;
    r3 = hook_or_fn_0x29c0fc(@"pkSummary", v30);
    if (!(r3 & 1)) goto label_0x2ad100;
    r4 = [self table];
    r5 = [(id)r4 bounds];
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, v30);
    if (d8 > 1) goto label_0x2ad144;
    r7 = [self scoreCard];
    r8 = [(id)r7 systemLayoutSizeFittingSize:v2 withHorizontalFittingPriority:v3 verticalFittingPriority:v4];
    r9 = [self table];
    r10 = [(id)r9 tableHeaderView];
    r11 = [self scoreCard];
    if (r10 != r11) goto label_0x2ad0c0;
    r12 = [self scoreCard];
    r13 = [(id)r12 frame];
    if (1 <= 0.5) goto label_0x2ad18c;

label_0x2ad0cc: ;
    r14 = [self scoreCard];
    r15 = [(id)r14 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r16 = [self scoreCard];
    goto label_0x2ad164;

label_0x2ad100: ;
    r17 = [self table];
    r18 = [(id)r17 tableHeaderView];
    r19 = [self scoreCard];
    if (r18 == r19) goto label_0x2ad14c;

label_0x2ad144: ;
    return;
    r20 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 1, 0.01)];
    r21 = [self table];
    r22 = [(id)r21 setTableHeaderView:r20];
    return;

label_0x2ad18c: ;
    r23 = [(id)r21 scoreCard];
    r24 = [(id)r23 frame];
    if (d11 > d10) goto label_0x2ad0cc;
    goto label_0x2ad144;

label_0x2ad0c0: ;
label_0x2ad0fc: ;
label_0x2ad14c: ;
label_0x2ad164: ;
    return;
}

// [0x2ad1c4..0x2ad1fc]
- (void)back {
    DYVal r1, r2, r3;
    DYVal v2;
    r1 = [self navigationController];
    r2 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r1);
    r3 = [(id)r1 popViewControllerAnimated:v2];
    return;
}

// [0x2ad1fc..0x2ad4a8]
- (void)acceptRoom:(id)acceptRoom error:(id)error {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v2, v30, v8;
    r1 = [self setResolving:0];
    r2 = [self resolveTicket];
    r3 = [self setResolveTicket:(r2 + 1)];
    r4 = error.length;
    if (!r4) goto label_0x2ad244;
    goto label_0x2ad484;
    r5 = [acceptRoom objectForKeyedSubscript:@"uid"];
    r6 = hook_or_fn_0x2a18cc(r5, v30, @"uid", error);
    r7 = [(id)r6 length];
    if (!r7) goto label_0x2ad334;
    r8 = [self anchor];
    r9 = [(id)r8 objectForKeyedSubscript:@"uid"];
    r10 = hook_or_fn_0x2a18cc(r9, v30, @"uid", error);
    r11 = [(id)r10 length];
    if (!r11) goto label_0x2ad328;
    r12 = [acceptRoom objectForKeyedSubscript:@"uid"];
    r13 = [self anchor];
    r14 = [(id)r13 objectForKeyedSubscript:@"uid"];
    r15 = [(id)r12 isEqual:r14];
    if ((r15 & 1)) goto label_0x2ad33c;
    goto label_0x2ad480;
    r16 = [acceptRoom objectForKeyedSubscript:@"live"];
    r17 = [(id)r16 boolValue];
    if (!(r17 & 1)) goto label_0x2ad474;
    r18 = [acceptRoom objectForKeyedSubscript:@"room"];
    r19 = hook_or_fn_0x2a19ac(r18, v30, @"room", error);
    r20 = [(id)r19 length];
    if (!r20) goto label_0x2ad478;
    r21 = [self anchor];
    r22 = [(id)r21 mutableCopy];
    r23 = [@[@"room", @"uid", @"sec", @"name", @"checked", @"live"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r23) goto label_0x2ad444;

label_0x2ad3d0: ;
    if ((*v8) == (*r15)) goto label_0x2ad3e0;
    r24 = DY_SDK_CALL(objc_enumerationMutation, @[@"room", @"uid", @"sec", @"name", @"checked", @"live"]);
    r25 = [acceptRoom objectForKeyedSubscript:(*v8)[0]];
    r26 = hook_or_fn_0x2a18cc(r25, (*v8)[0]);
    r27 = [(id)r26 length];
    if (!r27) goto label_0x2ad430;
    r28 = [acceptRoom objectForKeyedSubscript:(*v8)[0]];
    r29 = [(id)r22 setObject:r28 forKeyedSubscript:(*v8)[0]];
    if ((0 + 1) < r23) goto label_0x2ad3d4;
    r30 = [@[@"room", @"uid", @"sec", @"name", @"checked", @"live"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r30) goto label_0x2ad3d0;

label_0x2ad444: ;
    r31 = [(id)r8 setAnchor:r22];
    r32 = [(id)r8 setResolved:1];
    r33 = [(id)r8 setRoomStatus:0];
    r34 = [(id)r8 connect];
    goto label_0x2ad48c;

label_0x2ad478: ;

label_0x2ad480: ;

label_0x2ad484: ;
    r35 = [(id)v0 setRoomStatus:v2];
    r36 = [(0 + 1) render];
    if ((*stack_chk_guard) != v8) goto label_0x2ad4a4;
    return;

label_0x2ad4a4: ;

label_0x2ad244: ;
label_0x2ad328: ;
label_0x2ad334: ;
label_0x2ad33c: ;
label_0x2ad3d4: ;
label_0x2ad3e0: ;
label_0x2ad430: ;
label_0x2ad474: ;
label_0x2ad48c: ;
    return;
}

// [0x2ad4a8..0x2ad890]
- (void)resolveRoom {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x0, local_0x28, local_0x60, local_0x98, local_0xa0;
    DYVal stack_chk_guard, v0, v29, v30;
    r1 = [self valid];
    if (!r1) goto label_0x2ad85c;
    r2 = [self resolving];
    if ((r2 & 1)) goto label_0x2ad85c;
    r3 = [self anchor];
    r4 = [(id)r3 objectForKeyedSubscript:@"room"];
    r5 = hook_or_fn_0x2a1c1c(r4, v30, @"room");
    r6 = [self anchor];
    r7 = [(id)r6 objectForKeyedSubscript:@"uid"];
    r8 = hook_or_fn_0x2a1c1c(r7, v30, @"uid");
    if (!r5) goto label_0x2ad5c0;
    if (!r8) goto label_0x2ad5c0;
    r9 = [self anchor];
    r10 = [(id)r9 objectForKeyedSubscript:@"live"];
    if (!r10) goto label_0x2ad770;
    r11 = [self anchor];
    r12 = [(id)r11 objectForKeyedSubscript:@"live"];
    r13 = [(id)r12 boolValue];
    if ((r13 & 1)) goto label_0x2ad774;

label_0x2ad5c0: ;
    r14 = [self anchor];
    r15 = [(id)r14 objectForKeyedSubscript:@"sec"];
    r16 = hook_or_fn_0x2a18cc(r15, @"sec");
    r17 = [(id)r16 length];
    if (r5) goto label_0x2ad628;
    if (r17) goto label_0x2ad628;
    if (r8) goto label_0x2ad628;
    r18 = [self setRoomStatus:@"缺少主播与房间标识"];
    r19 = [self render];
    goto label_0x2ad850;

label_0x2ad628: ;
    r20 = [self setRoomStatus:@"正在确认主播房间…"];
    r21 = [self setResolving:1];
    r22 = [self render];
    r23 = [self generation];
    r24 = [self resolveTicket];
    r25 = [self setResolveTicket:(r24 + 1)];
    *&local_0x98 = /* weak */ self;
    r26 = DY_SDK_CALL(dispatch_time, 0, 0x342770c00, (r24 + 1));
    r27 = DY_SDK_CALL(dispatch_after, r26, dispatch_main_q, &local_0x28);
    r28 = [(id)r16 length];
    if (!r28) goto label_0x2ad734;
    r29 = [self joinRoom];
    if (!r29) goto label_0x2ad734;
    r30 = [self joinRoom];
    r31 = (r30[0x10])(r30, r16, &local_0x60);
    if ((r31 & 1)) goto label_0x2ad840;

label_0x2ad734: ;
    if (!r5) goto label_0x2ad790;
    r32 = [NSDictionary dictionaryWithObjects:(v29 - 0x78) forKeys:(v29 - 0x80) count:1];
    goto label_0x2ad7e8;
    r33 = [self setResolved:1];
    r34 = [self setRoomStatus:0];
    r35 = [self connect];
    goto label_0x2ad854;
    r36 = [(id)r16 length];
    if (!r36) goto label_0x2ad7bc;
    r37 = [NSDictionary dictionaryWithObjects:(v29 - 0x88) forKeys:(v29 - 0x90) count:1];
    goto label_0x2ad7e8;

label_0x2ad7bc: ;
    r38 = [NSDictionary dictionaryWithObjects:(v29 - 0x98) forKeys:&local_0xa0 count:1];

label_0x2ad7e8: ;
    r39 = [self client];
    r40 = [(id)r39 get:((r5 != 0) ? @"room-detail" : @"room") params:v0 completion:&local_0x0];
    if ((*stack_chk_guard) != &local_0x60) goto label_0x2ad86c;
    return;

label_0x2ad86c: ;
    goto label_0x2ad874;

label_0x2ad874: ;
    goto label_0x2ad88c;
    r41 = __Unwind_Resume(&local_0x98);

label_0x2ad770: ;
label_0x2ad774: ;
label_0x2ad790: ;
label_0x2ad840: ;
label_0x2ad850: ;
label_0x2ad854: ;
label_0x2ad85c: ;
label_0x2ad88c: ;
    return;
}

// [0x2ad890..0x2ad8fc]
- (BOOL)waitingForConnection {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self push];
    r2 = [(id)r1 connecting];
    if (!r2) goto label_0x2ad8e8;
    r3 = [NSProcessInfo processInfo];
    r4 = [(id)r3 systemUptime];
    r5 = [self initialDeadline];
    goto label_0x2ad8ec;

label_0x2ad8e8: ;
    return 0;

label_0x2ad8ec: ;
    return (BOOL)DYVal();
}

// [0x2ad8fc..0x2adb20]
- (void)connect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x0, local_0x28;
    DYVal v30, v4;
    r1 = [self valid];
    if (!r1) goto label_0x2adaec;
    r2 = [self resolving];
    if ((r2 & 1)) goto label_0x2adaec;
    r3 = [self waitingForConnection];
    if ((r3 & 1)) goto label_0x2adaec;
    r4 = [self resolved];
    if (!(r4 & 1)) goto label_0x2adaf4;
    r5 = [self closeGiftDetails];
    r6 = [self generation];
    r7 = [self setGeneration:(r6 + 1)];
    r8 = [self setRenderQueued:0];
    r9 = [self setDisplayBattle:0];
    r10 = [self setRoomStatus:0];
    r11 = [self scoreDeadlines];
    r12 = [(id)r11 removeAllObjects];
    r13 = [self audienceGeneration];
    r14 = [self setAudienceGeneration:(r13 + 1)];
    r15 = [self audienceClient];
    r16 = [(id)r15 cancel];
    r17 = [self setAudienceRequested:0];
    r18 = [self setAudienceLoading:0];
    r19 = [self setAudienceRows:0];
    r20 = [self setAudienceStatus:0];
    r21 = [self setAudienceUpdated:0];
    r22 = [NSProcessInfo processInfo];
    r23 = [(id)r22 systemUptime];
    r24 = [self setRosterDeadline:0];
    r25 = [self rosterDeadline];
    r26 = [self setInitialDeadline:0];
    r27 = [self push];
    r28 = [self anchor];
    r29 = [(id)r28 objectForKeyedSubscript:@"room"];
    r30 = hook_or_fn_0x2a18cc(r29, v30, @"room");
    r31 = [(id)r27 connectRoom:r30];
    r32 = [self contributions];
    r33 = [(id)r32 retry];
    r34 = [self contributionTimer];
    r35 = [(id)r34 invalidate];
    *&local_0x28 = /* weak */ self;
    r36 = [NSTimer scheduledTimerWithTimeInterval:1 repeats:&local_0x0 block:v4];
    r37 = [self setContributionTimer:r36];
    r38 = [self loadAudience];
    r39 = [self render];

label_0x2adaec: ;
    return;

label_0x2adaf4: ;
    [self resolveRoom];
    return;
    goto label_0x2adb14;
    r40 = __Unwind_Resume(self);

label_0x2adb14: ;
    return;
}

// [0x2adb20..0x2addd4]
- (void)loadAudience {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x18, local_0x48, local_0x50, local_0x80;
    DYVal stack_chk_guard, v30;
    r1 = [self audienceRequested];
    if ((r1 & 1)) goto label_0x2add9c;
    r2 = [self valid];
    if (!r2) goto label_0x2add9c;
    r3 = [self anchor];
    r4 = [(id)r3 objectForKeyedSubscript:@"uid"];
    r5 = hook_or_fn_0x2a1c1c(r4, v30, @"uid");
    r6 = [(id)r5 length];
    if (!r6) goto label_0x2add9c;
    r7 = [self setAudienceRequested:1];
    r8 = [self setAudienceLoading:1];
    r9 = [self setAudienceStatus:@"正在读取在线观众…"];
    r10 = [self audienceGeneration];
    r11 = [self setAudienceGeneration:(r10 + 1)];
    *&local_0x48 = /* weak */ self;
    r12 = [self audienceClient];
    r13 = [self anchor];
    r14 = [(id)r13 objectForKeyedSubscript:@"room"];
    r15 = hook_or_fn_0x2a18cc(r14, self, @"room");
    r16 = [self anchor];
    r17 = [(id)r16 objectForKeyedSubscript:@"uid"];
    r18 = hook_or_fn_0x2a18cc(r17, self, @"uid");
    r19 = [self anchor];
    r20 = [(id)r19 objectForKeyedSubscript:@"sec"];
    r21 = hook_or_fn_0x2a18cc(r20, self, @"sec");
    r22 = [NSDictionary dictionaryWithObjects:&local_0x80 forKeys:&local_0x50 count:6];
    r23 = [(id)r12 get:@"audience" params:r22 completion:&local_0x18];
    if ((*stack_chk_guard) != &local_0x18) goto label_0x2addac;
    return;

label_0x2addac: ;
    goto label_0x2addc4;
    goto label_0x2addd0;
    r24 = __Unwind_Resume(&local_0x48);

label_0x2add9c: ;
label_0x2addc4: ;
label_0x2addd0: ;
    return;
}

// [0x2addd4..0x2adfb8]
- (void)readLocalProfile:(id)readLocalProfile {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x38, local_0x40;
    r1 = readLocalProfile.length;
    if (!r1) goto label_0x2adf80;
    r2 = [self lookedUp];
    r3 = [(id)r2 containsObject:readLocalProfile];
    if (!r3) goto label_0x2ade18;
    goto label_0x2adf80;

label_0x2ade18: ;
    r4 = [self lookedUp];
    r5 = [(id)r4 count];
    if (r5 hi 31) goto label_0x2adf80;
    r6 = [self lookedUp];
    r7 = [(id)r6 addObject:readLocalProfile];
    *&local_0x38 = /* weak */ self;
    r8 = [self generation];
    r9 = hook_or_fn_0x191df0(r8, self, readLocalProfile);
    r10 = [(id)r9 length];
    if (!r10) goto label_0x2adf38;
    r11 = readLocalProfile.length;
    if (!r11) goto label_0x2adf38;
    r12 = hook_or_fn_0x211e74(r11, &local_0x38, readLocalProfile);
    if (g_data_0x88e1c8 != -1) goto label_0x2adf8c;

label_0x2adedc: ;
    r13 = DY_SDK_CALL(dispatch_async, g_data_0x88e1c0, &local_0x40);
    goto label_0x2adf60;

label_0x2adf38: ;
    r14 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x40);
    return;

label_0x2adf8c: ;
    r15 = DY_SDK_CALL(dispatch_once, 0x88e1c8, __global_block_0x214208);
    goto label_0x2adedc;
    goto label_0x2adfb0;
    r16 = __Unwind_Resume(r15, __global_block_0x214208);

label_0x2adf60: ;
label_0x2adf80: ;
label_0x2adfb0: ;
    return;
}

// [0x2adfb8..0x2ae3e0]
- (void)updateDeadlines {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x100, local_0x40, local_0x68, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v10, v29, v4, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [NSProcessInfo processInfo];
    r2 = [(id)r1 systemUptime];
    r3 = [self initialDeadline];
    r4 = [NSProcessInfo processInfo];
    r5 = [(id)r4 systemUptime];
    if (d9 <= d0) goto label_0x2ae02c;
    r6 = [self initialDeadline];
    goto label_0x2ae030;
    r7 = [NSMutableDictionary new];
    r8 = [self push];
    r9 = [(id)r8 receiving];
    if (!r9) goto label_0x2ae2f8;
    r10 = [self displayTeams];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0x100) count:16];
    if (!r11) goto label_0x2ae2f0;

label_0x2ae094: ;

label_0x2ae098: ;
    if ((*v8) == (*r11)) goto label_0x2ae0b0;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x2ae0b0: ;
    r13 = [v8[v10] objectForKeyedSubscript:@"members"];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x70 objects:&local_0x100 count:16];
    if (!r14) goto label_0x2ae27c;

label_0x2ae0ec: ;
    if ((*v8) == (*v8)) goto label_0x2ae0fc;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x2ae0fc: ;
    r16 = [v8[0] objectForKeyedSubscript:@"contribution"];
    r17 = hook_or_fn_0x2a19ac(r16, @"contribution");
    r18 = [(id)r17 length];
    if (!r18) goto label_0x2ae140;
    goto label_0x2ae188;

label_0x2ae140: ;
    r19 = [v8[0] objectForKeyedSubscript:@"contribution"];
    r20 = hook_or_fn_0x2a1ab4(r19, @"contribution");
    r21 = [(id)r20 length];
    if ((r21 == 0)) goto label_0x2ae194;
    if ((0 + 1) < r14) goto label_0x2ae0f0;
    goto label_0x2ae268;

label_0x2ae194: ;
    r22 = [v8[v10] objectForKeyedSubscript:@"id"];
    r23 = [v8[0] objectForKeyedSubscript:@"uid"];
    r24 = [NSArray arrayWithObjects:&local_0xf0 count:2];
    r25 = [self scoreDeadlines];
    r26 = [(id)r25 objectForKeyedSubscript:r24];
    if (!r26) goto label_0x2ae220;
    goto label_0x2ae23c;

label_0x2ae220: ;
    r27 = [NSNumber numberWithDouble:d0];
    r28 = [(id)r7 setObject:r27 forKeyedSubscript:r24];
    r29 = [(id)r27 doubleValue];
    if (d0 <= d8) goto label_0x2ae134;
    r30 = [(id)r27 doubleValue];
    goto label_0x2ae134;

label_0x2ae268: ;
    r31 = [(id)r13 countByEnumeratingWithState:&local_0x70 objects:&local_0x100 count:16];
    if (r31) goto label_0x2ae0ec;
    r32 = [v8[v10] objectForKeyedSubscript:@"members"];
    r33 = [(id)r32 count];
    if (!r33) goto label_0x2ae2a4;
    goto label_0x2ae2cc;

label_0x2ae2a4: ;
    r34 = [self rosterDeadline];
    if (!(d0 > d8)) goto label_0x2ae2cc;
    r35 = [self rosterDeadline];

label_0x2ae2cc: ;
    if ((v10 + 1) < v8) goto label_0x2ae098;
    r36 = [(id)r10 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0x100) count:16];
    if (r36) goto label_0x2ae094;

label_0x2ae2f8: ;
    r37 = [self setScoreDeadlines:r7];
    r38 = [self waitTimer];
    r39 = [(id)r38 invalidate];
    r40 = [self setWaitTimer:0];
    if (d9 == 1.79769e+308) goto label_0x2ae3ac;
    *&local_0x68 = /* weak */ self;
    r41 = [NSTimer scheduledTimerWithTimeInterval:0 repeats:&local_0x40 block:v4];
    r42 = [self setWaitTimer:r41];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x2ae3c4;
    return;

label_0x2ae3c4: ;
    goto label_0x2ae3dc;
    r43 = __Unwind_Resume(&local_0x68);

label_0x2ae02c: ;
label_0x2ae030: ;
label_0x2ae0f0: ;
label_0x2ae134: ;
label_0x2ae188: ;
label_0x2ae23c: ;
label_0x2ae27c: ;
label_0x2ae2f0: ;
label_0x2ae3ac: ;
label_0x2ae3dc: ;
    return;
}

// [0x2ae3e0..0x2b0ad0]
- (void)render {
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
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r351, r352, r353;
    DYVal r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368, r369;
    DYVal r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384, r385;
    DYVal r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400, r401;
    DYVal r402, r403, r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416, r417;
    DYVal r418, r419, r420, r421, r422, r423, r424, r425, r426, r427, r428, r429, r430, r431, r432, r433;
    DYVal r434, r435, tmp350;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1e0, local_0x220, local_0x260, local_0x2a0, local_0x2e0, local_0x320, local_0x368, local_0x3e8, local_0x410;
    DYVal local_0x490, local_0x510, local_0x540, local_0x570, local_0x578, local_0x5f8, local_0x610, local_0x690, local_0x710, local_0x790, local_0x810, local_0x890;
    DYVal local_0x910, local_0xa8, local_0xe0;
    DYVal stack_chk_guard, v2, v29, v4, v6, v8;
    double d0 = 0.0;
    r1 = [self push];
    r2 = [(id)r1 seats];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x2ae434;
    goto label_0x2ae45c;

label_0x2ae434: ;
    r4 = [self push];
    r5 = [(id)r4 battleFinished];
    if ((r5 & 1)) goto label_0x2ae49c;

label_0x2ae45c: ;
    r6 = [self push];
    r7 = [(id)r6 seats];
    r8 = [(id)r7 copy];
    r9 = [self setDisplaySeats:((r8 == 0) ? NSArray0__struct : r8)];

label_0x2ae49c: ;
    r10 = [self push];
    r11 = [(id)r10 battle];
    r12 = [self push];
    r13 = [(id)r12 battleFinished];
    r14 = [self initialDeadline];
    if (d0 <= 0.0) goto label_0x2ae51c;
    r15 = [NSProcessInfo processInfo];
    r16 = [(id)r15 systemUptime];
    r17 = [self initialDeadline];
    goto label_0x2ae520;

label_0x2ae51c: ;

label_0x2ae520: ;
    r18 = [self displayBattle];
    r19 = [(id)r18 length];
    if (!r19) goto label_0x2ae540;
    r20 = [(id)r11 length];
    if (!r20) goto label_0x2ae698;

label_0x2ae544: ;
    r21 = [self roomStatus];
    if (r21) goto label_0x2ae574;
    r22 = [self resolving];
    if (!(v8 & 1)) goto label_0x2ae6f4;

label_0x2ae57c: ;
    r23 = [self setShowAudience:v2];
    if (0) goto label_0x2ae680;
    if (0) goto label_0x2ae688;

label_0x2ae58c: ;
    if (!0) goto label_0x2ae598;
    r24 = [(id)r11 length];
    if (!r24) goto label_0x2ae60c;
    r25 = [self displayBattle];
    r26 = [(id)r11 isEqual:r25];
    if ((r26 & 1)) goto label_0x2ae60c;
    r27 = [self scoreDeadlines];
    r28 = [(id)r27 removeAllObjects];
    r29 = [NSProcessInfo processInfo];
    r30 = [(id)r29 systemUptime];
    r31 = [self setRosterDeadline:r25];

label_0x2ae60c: ;
    r32 = [self displayBattle];
    r33 = [(id)r32 length];
    if (r33) goto label_0x2ae62c;
    r34 = [(id)r11 length];
    if (!r34) goto label_0x2ae734;

label_0x2ae62c: ;
    r35 = [self displayBattle];
    r36 = [(id)r35 isEqual:r11];
    if ((r36 & 1)) goto label_0x2ae738;
    r37 = [self displayBattle];
    r38 = [(id)r37 length];
    if (!r38) goto label_0x2ae678;
    r39 = [(id)r11 length];
    if (!((r39 == 0) & 1)) goto label_0x2ae770;

label_0x2ae678: ;
    goto label_0x2ae73c;
    if (!0) goto label_0x2ae58c;
    if (self) goto label_0x2ae590;
    goto label_0x2ae598;
    if ((r13 & 1)) goto label_0x2ae544;
    r40 = [0 audienceGeneration];
    r41 = [0 setAudienceGeneration:(r40 + 1)];
    r42 = [0 audienceClient];
    r43 = [(id)r42 cancel];
    r44 = [0 setAudienceRequested:0];
    r45 = [0 setAudienceLoading:0];
    r46 = [0 setAudienceRows:0];
    r47 = [0 setAudienceStatus:0];
    r48 = [0 setAudienceUpdated:0];
    goto label_0x2ae544;

label_0x2ae6f4: ;
    r49 = [0 push];
    r50 = [(id)r49 seats];
    r51 = [(id)r50 count];
    if (r51) goto label_0x2ae724;
    r52 = [(id)r11 length];
    if (!r52) goto label_0x2b0a64;
    goto label_0x2ae57c;

label_0x2ae738: ;

label_0x2ae73c: ;
    r53 = [1 displayFinished];
    if (!(1 & 1)) goto label_0x2ae760;
    if (r49) goto label_0x2ae778;
    goto label_0x2ae780;
    if ((r49 & 1)) goto label_0x2ae778;
    goto label_0x2ae780;

label_0x2ae778: ;
    r54 = [1 closeGiftDetails];
    r55 = [1 setDisplayBattle:r50];
    r56 = [1 setDisplayFinished:r13];
    r57 = [NSMutableDictionary dictionary];
    r58 = [NSMutableOrderedSet new];
    r59 = [1 push];
    r60 = [(id)r59 teams];
    r61 = [(id)r60 countByEnumeratingWithState:&local_0x2a0 objects:&local_0x790 count:16];
    if (!r61) goto label_0x2ae878;

label_0x2ae814: ;

label_0x2ae818: ;
    if ((*v8) == (*&local_0x120)) goto label_0x2ae828;
    r62 = DY_SDK_CALL(objc_enumerationMutation, r60);

label_0x2ae828: ;
    r63 = [v8[0] objectForKeyedSubscript:@"id"];
    r64 = hook_or_fn_0x2a1c1c(r63, @"id");
    if (!r64) goto label_0x2ae858;
    r65 = [(id)r58 addObject:r64];
    if ((0 + 1) < r61) goto label_0x2ae818;
    r66 = [(id)r60 countByEnumeratingWithState:&local_0x2a0 objects:&local_0x790 count:16];
    if (r66) goto label_0x2ae814;
    r67 = [1 push];
    r68 = [(id)r67 seats];
    r69 = [(id)r68 countByEnumeratingWithState:&local_0x260 objects:&local_0x710 count:16];
    if (!r69) goto label_0x2ae934;

label_0x2ae8d0: ;

label_0x2ae8d4: ;
    if ((*v8) == (*&local_0x120)) goto label_0x2ae8e4;
    r70 = DY_SDK_CALL(objc_enumerationMutation, r68);

label_0x2ae8e4: ;
    r71 = [v8[0] objectForKeyedSubscript:@"uid"];
    r72 = hook_or_fn_0x2a1c1c(r71, @"uid");
    if (!r72) goto label_0x2ae914;
    r73 = [(id)r58 addObject:r72];
    if ((0 + 1) < r69) goto label_0x2ae8d4;
    r74 = [(id)r68 countByEnumeratingWithState:&local_0x260 objects:&local_0x710 count:16];
    if (r74) goto label_0x2ae8d0;
    r75 = [(id)r58 countByEnumeratingWithState:&local_0x220 objects:&local_0x690 count:16];
    if (!r75) goto label_0x2aec40;

label_0x2ae978: ;

label_0x2ae980: ;
    if ((*v8) == (*&local_0x120)) goto label_0x2ae990;
    r76 = DY_SDK_CALL(objc_enumerationMutation, r58);

label_0x2ae990: ;
    if (!v8[0]) goto label_0x2aec24;
    r77 = [1 anchor];
    r78 = [(id)r77 objectForKeyedSubscript:@"uid"];
    r79 = [v8[0] isEqual:r78];
    if ((r79 & 1)) goto label_0x2aec24;
    r80 = [NSMutableDictionary new];
    r81 = [1 push];
    r82 = [(id)r81 profiles];
    r83 = [1 knownProfiles];
    r84 = [1 localProfiles];
    r85 = [NSArray arrayWithObjects:&local_0x5f8 count:3];
    r86 = [(id)r85 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x610 count:16];
    if (!r86) goto label_0x2aebbc;

label_0x2aea98: ;

label_0x2aea9c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2aeaac;
    r87 = DY_SDK_CALL(objc_enumerationMutation, r85);

label_0x2aeaac: ;
    r88 = [v8[0] objectForKeyedSubscript:v8[0]];
    r89 = [(id)r80 objectForKeyedSubscript:@"name"];
    r90 = [(id)r89 length];
    if (r90) goto label_0x2aeb20;
    r91 = [(id)r88 objectForKeyedSubscript:@"name"];
    r92 = [(id)r91 length];
    if (!r92) goto label_0x2aeb24;
    r93 = [(id)r88 objectForKeyedSubscript:@"name"];
    r94 = [(id)r80 setObject:r93 forKeyedSubscript:@"name"];

label_0x2aeb24: ;
    r95 = [(id)r80 objectForKeyedSubscript:@"avatarURLs"];
    r96 = [(id)r95 count];
    if (!r96) goto label_0x2aeb50;
    goto label_0x2aeb98;
    r97 = [(id)r88 objectForKeyedSubscript:@"name"];
    r98 = [(id)r97 count];
    if (!r98) goto label_0x2aeb9c;
    r99 = [(id)r88 objectForKeyedSubscript:@"avatarURLs"];
    r100 = [(id)r80 setObject:r99 forKeyedSubscript:@"avatarURLs"];
    if ((0 + 1) < r86) goto label_0x2aea9c;
    r101 = [(id)r85 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x610 count:16];
    if (r101) goto label_0x2aea98;
    r102 = [(id)r80 objectForKeyedSubscript:@"name"];
    r103 = [(id)r102 length];
    if (!r103) goto label_0x2aec04;
    r104 = [(id)r80 objectForKeyedSubscript:@"avatarURLs"];
    r105 = [(id)r104 count];
    if (!r105) goto label_0x2aec0c;
    goto label_0x2aec14;
    r106 = [(id)r85 readLocalProfile:v8[0]];
    r107 = [(id)r57 setObject:r80 forKeyedSubscript:v8[0]];
    if (((0 + 1) + 1) < r75) goto label_0x2ae980;
    r108 = [(id)r58 countByEnumeratingWithState:&local_0x220 objects:&local_0x690 count:16];
    if (r108) goto label_0x2ae978;
    r109 = [(id)r85 contributions];
    r110 = [(id)r85 anchor];
    r111 = [(id)r109 teamsForAnchor:r110 profiles:r57];
    r112 = [(id)r85 showAudience];
    if (!r112) goto label_0x2af514;
    r113 = [(id)r85 audienceRequested];
    if ((r113 & 1)) goto label_0x2aeca0;
    r114 = [(id)r85 loadAudience];

label_0x2aeca0: ;
    r115 = [(id)r85 audienceRows];
    r116 = [(id)r85 push];
    r117 = [(id)r116 audienceScores];
    r118 = [NSMutableDictionary new];
    r119 = hook_or_fn_0x2a1970(r115);
    r120 = [(id)r119 countByEnumeratingWithState:&local_0x910 objects:(v29 - 0xf8) count:16];
    if (!r120) goto label_0x2aee20;

label_0x2aed38: ;

label_0x2aed3c: ;
    if ((*v8) == (*&local_0x120)) goto label_0x2aed4c;
    r121 = DY_SDK_CALL(objc_enumerationMutation, r119);

label_0x2aed4c: ;
    r122 = [v8[0] objectForKeyedSubscript:@"uid"];
    r123 = hook_or_fn_0x2a1c1c(r122, @"uid");
    if (!r123) goto label_0x2aee00;
    r124 = [(id)r118 objectForKeyedSubscript:r123];
    if (!r124) goto label_0x2aedb0;
    r125 = [(id)r118 objectForKeyedSubscript:r123];
    r126 = hook_or_fn_0x2a4374(r125, r123);
    goto label_0x2aedfc;
    r127 = [(id)r125 mutableCopy];
    r128 = [(id)r127 setObject:r123 forKeyedSubscript:@"uid"];
    r129 = [(id)r127 objectForKeyedSubscript:@"hidden"];
    r130 = [(id)r129 boolValue];
    if (!(r130 & 1)) goto label_0x2aeddc;
    goto label_0x2aede8;
    r131 = hook_or_fn_0x2a42bc(r127, @"hidden", @"uid");
    if (!(r131 & 1)) goto label_0x2aedf0;

label_0x2aede8: ;
    r132 = hook_or_fn_0x2a4374(r127);

label_0x2aedf0: ;
    r133 = [(id)r118 setObject:r127 forKeyedSubscript:r123];
    if ((0 + 1) < r120) goto label_0x2aed3c;
    r134 = [(id)r119 countByEnumeratingWithState:&local_0x910 objects:(v29 - 0xf8) count:16];
    if (r134) goto label_0x2aed38;
    r135 = [(id)r117 countByEnumeratingWithState:&local_0x320 objects:&local_0x890 count:16];
    if (!r135) goto label_0x2af2b8;

label_0x2aee68: ;

label_0x2aee70: ;
    if ((*v8) == (*&local_0x120)) goto label_0x2aee80;
    r136 = DY_SDK_CALL(objc_enumerationMutation, r117);

label_0x2aee80: ;
    r137 = [(id)r117 objectForKeyedSubscript:v8[0]];
    r138 = hook_or_fn_0x2a1934(r137, v8[0]);
    r139 = [(id)r138 objectForKeyedSubscript:@"score"];
    r140 = hook_or_fn_0x2a19ac(r139, @"score");
    r141 = hook_or_fn_0x2a1c1c(v8[0], @"score");
    if (!r141) goto label_0x2aef30;
    r142 = [(id)r118 objectForKeyedSubscript:v8[0]];
    if (!r142) goto label_0x2aefe0;
    r143 = [(id)r142 objectForKeyedSubscript:@"hidden"];
    r144 = [(id)r143 boolValue];
    if (!r144) goto label_0x2aef38;
    goto label_0x2aefe0;

label_0x2aef30: ;
    goto label_0x2aefec;

label_0x2aef38: ;
    r145 = [(id)r138 objectForKeyedSubscript:@"uid"];
    if (!r145) goto label_0x2aef94;
    r146 = [(id)r138 objectForKeyedSubscript:@"uid"];
    r147 = [(id)r146 isEqual:v8[0]];
    if ((r147 & 1)) goto label_0x2aef9c;
    goto label_0x2aefdc;

label_0x2aef9c: ;
    r148 = [(id)r138 objectForKeyedSubscript:@"hidden"];
    r149 = [(id)r148 boolValue];
    if (!(r149 & 1)) goto label_0x2aefc4;
    goto label_0x2aefd4;

label_0x2aefc4: ;
    r150 = hook_or_fn_0x2a42bc(r138);
    if (!(r150 & 1)) goto label_0x2af000;

label_0x2aefd4: ;
    r151 = hook_or_fn_0x2a4374(r142);

label_0x2aefdc: ;

label_0x2aefe0: ;
    if ((0 + 1) < r135) goto label_0x2aee70;
    goto label_0x2af2a4;

label_0x2af000: ;
    r152 = [(id)r140 length];
    if (!r152) goto label_0x2af0b8;
    r153 = [(id)r118 setObject:r140 forKeyedSubscript:@"contribution"];
    r154 = [(id)r118 objectForKeyedSubscript:@"name"];
    r155 = hook_or_fn_0x2a18cc(r154, @"name", @"contribution");
    r156 = [(id)r155 length];
    if (!r156) goto label_0x2af070;
    r157 = [(id)r118 objectForKeyedSubscript:@"name"];
    r158 = [(id)r157 isEqual:@"昵称未公开"];
    if (!r158) goto label_0x2af0c0;
    r159 = [(id)r138 objectForKeyedSubscript:@"name"];
    r160 = hook_or_fn_0x2a18cc(r159, @"name", @"contribution");
    r161 = [(id)r160 length];
    if (r156) goto label_0x2af0c4;
    goto label_0x2af0c8;

label_0x2af0b8: ;
    goto label_0x2aefe4;

label_0x2af0c0: ;
    if (!0) goto label_0x2af0fc;
    r162 = [(id)r138 objectForKeyedSubscript:@"name"];
    r163 = [(id)r118 setObject:r162 forKeyedSubscript:@"name"];

label_0x2af0fc: ;
    r164 = [(id)r118 objectForKeyedSubscript:@"avatarURLs"];
    r165 = hook_or_fn_0x2a1970(r164, @"avatarURLs");
    r166 = [(id)r165 count];
    if (!r166) goto label_0x2af138;
    goto label_0x2af190;
    r167 = [(id)r138 objectForKeyedSubscript:@"avatarURLs"];
    r168 = hook_or_fn_0x2a1970(r167, @"avatarURLs");
    r169 = [(id)r168 count];
    if (!r169) goto label_0x2af194;
    r170 = [(id)r138 objectForKeyedSubscript:@"avatarURLs"];
    r171 = [(id)r118 setObject:r170 forKeyedSubscript:@"avatarURLs"];
    r172 = [@[@"source", @"sourceLabel", @"battle", @"anchor", @"finished"] countByEnumeratingWithState:&local_0x2e0 objects:&local_0x810 count:16];
    if (!r172) goto label_0x2af228;

label_0x2af1bc: ;

label_0x2af1c0: ;
    if ((*v8) == (*&local_0x120)) goto label_0x2af1d0;
    r173 = DY_SDK_CALL(objc_enumerationMutation, @[@"source", @"sourceLabel", @"battle", @"anchor", @"finished"]);

label_0x2af1d0: ;
    r174 = [(id)r138 objectForKeyedSubscript:v8[0]];
    if (!r174) goto label_0x2af20c;
    r175 = [(id)r138 objectForKeyedSubscript:v8[0]];
    r176 = [(id)r118 setObject:r175 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r172) goto label_0x2af1c0;
    r177 = [@[@"source", @"sourceLabel", @"battle", @"anchor", @"finished"] countByEnumeratingWithState:&local_0x2e0 objects:&local_0x810 count:16];
    if (r177) goto label_0x2af1bc;

label_0x2af228: ;
    r178 = [(id)r118 objectForKeyedSubscript:@"rank"];
    r179 = hook_or_fn_0x2a19ac(r178, @"rank");
    r180 = [(id)r179 length];
    if (r180) goto label_0x2af294;
    r181 = [(id)r138 objectForKeyedSubscript:@"rank"];
    r182 = hook_or_fn_0x2a19ac(r181, @"rank");
    r183 = [(id)r118 setObject:r182 forKeyedSubscript:@"rank"];
    goto label_0x2aefe0;

label_0x2af2a4: ;
    r184 = [(id)r117 countByEnumeratingWithState:&local_0x320 objects:&local_0x890 count:16];
    if (r184) goto label_0x2aee68;

label_0x2af2b8: ;
    r185 = [(id)r118 allValues];
    r186 = [(id)r185 sortedArrayUsingComparator:__global_block_0x2a64a0];
    r187 = [NSMutableArray new];
    r188 = [(id)r186 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x578 count:16];
    if (!r188) goto label_0x2af3b8;

label_0x2af350: ;

label_0x2af354: ;
    if ((*v8) == (*&local_0x120)) goto label_0x2af364;
    r189 = DY_SDK_CALL(objc_enumerationMutation, r186);

label_0x2af364: ;
    r190 = [v8[0] objectForKeyedSubscript:@"contribution"];
    r191 = hook_or_fn_0x2a19ac(r190, @"contribution");
    r192 = [(id)r191 length];
    if (!r192) goto label_0x2af398;
    r193 = [(id)r187 addObject:r191];
    if ((0 + 1) < r188) goto label_0x2af354;
    r194 = [(id)r186 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x578 count:16];
    if (r194) goto label_0x2af350;

label_0x2af3b8: ;
    r195 = [self anchor];
    r196 = [(id)r195 objectForKeyedSubscript:@"uid"];
    r197 = hook_or_fn_0x2a1c1c(r196, @"uid");
    if (r197) goto label_0x2af450;
    r198 = [self anchor];
    r199 = [(id)r198 objectForKeyedSubscript:@"room"];
    r200 = hook_or_fn_0x2a18cc(r199, @"room");

label_0x2af450: ;
    r201 = [self anchor];
    r202 = [(id)r201 objectForKeyedSubscript:@"name"];
    r203 = hook_or_fn_0x2a18cc(r202, @"name");
    r204 = [self anchor];
    r205 = [(id)r204 objectForKeyedSubscript:@"avatarURLs"];
    r206 = hook_or_fn_0x2a1970(r205, @"avatarURLs");
    r207 = [(id)r187 count];
    if (!r207) goto label_0x2af9d8;
    r208 = hook_or_fn_0x2a6864(r187, @"avatarURLs");
    goto label_0x2af9e0;

label_0x2af514: ;
    if (!r186) goto label_0x2af550;
    r209 = [(id)r205 displayTeams];
    r210 = [(id)r209 valueForKey:@"id"];
    goto label_0x2af554;

label_0x2af550: ;
    r211 = hook_or_fn_0x2b4188(0);
    r212 = [NSMutableArray new];
    r213 = [NSMutableArray new];
    r214 = [NSMutableSet new];
    r215 = hook_or_fn_0x2a1970(r204);
    r216 = [(id)r215 countByEnumeratingWithState:&local_0x890 objects:(v29 - 0xf8) count:16];
    if (!r216) goto label_0x2af68c;

label_0x2af5cc: ;

label_0x2af5d0: ;
    if ((*v8) == (*&local_0x120)) goto label_0x2af5e0;
    r217 = DY_SDK_CALL(objc_enumerationMutation, r215);

label_0x2af5e0: ;
    r218 = hook_or_fn_0x2a1934(v8[0]);
    r219 = [(id)r218 objectForKeyedSubscript:@"id"];
    r220 = hook_or_fn_0x2a1c1c(r219, @"id");
    r221 = [(id)r218 count];
    if (!r221) goto label_0x2af668;
    if (!r220) goto label_0x2af648;
    r222 = [(id)r214 containsObject:r220];
    if ((r222 & 1)) goto label_0x2af668;
    r223 = [(id)r218 mutableCopy];
    r224 = [(id)r223 setObject:r220 forKeyedSubscript:@"id"];
    r225 = [(id)r214 addObject:r220];
    goto label_0x2af660;
    r226 = [(id)r218 mutableCopy];
    r227 = [(id)r226 setObject:@"" forKeyedSubscript:@"id"];
    r228 = [(id)r213 addObject:r226];
    if ((0 + 1) < r216) goto label_0x2af5d0;
    r229 = [(id)r215 countByEnumeratingWithState:&local_0x890 objects:(v29 - 0xf8) count:16];
    if (r229) goto label_0x2af5cc;
    r230 = [(id)r212 sortUsingComparator:&local_0x810];
    r231 = [(id)r212 addObjectsFromArray:r213];
    r232 = [self anchor];
    r233 = [(id)r232 objectForKeyedSubscript:@"uid"];
    r234 = hook_or_fn_0x2a1c1c(r233, @"uid", (v29 - 0xf8));
    r235 = [(id)r232 objectForKeyedSubscript:@"name"];
    r236 = hook_or_fn_0x2a18cc(r235, @"name", (v29 - 0xf8));
    r237 = [(id)r232 objectForKeyedSubscript:@"avatarURLs"];
    r238 = hook_or_fn_0x2a1970(r237, @"avatarURLs", (v29 - 0xf8));
    r239 = [NSDictionary dictionaryWithObjects:&local_0x810 forKeys:&local_0x910 count:5];
    r240 = [(id)r239 mutableCopy];
    r241 = [NSMutableArray arrayWithObject:r240];
    r242 = [(id)r212 countByEnumeratingWithState:&local_0x890 objects:(v29 - 0xf8) count:16];
    if (!r242) goto label_0x2af9a4;

label_0x2af878: ;

label_0x2af87c: ;
    if ((*v8) == (*&local_0x120)) goto label_0x2af88c;
    r243 = DY_SDK_CALL(objc_enumerationMutation, r212);

label_0x2af88c: ;
    r244 = [v8[0] objectForKeyedSubscript:@"id"];
    r245 = hook_or_fn_0x2a1c1c(r244, @"id");
    if (!r234) goto label_0x2af8d8;
    r246 = [(id)r245 isEqual:r234];
    if (!r246) goto label_0x2af8d8;
    r247 = [(id)r240 addEntriesFromDictionary:v8[0]];
    goto label_0x2af984;

label_0x2af8d8: ;
    if (!r245) goto label_0x2af8f4;
    r248 = [(id)r57 objectForKeyedSubscript:r245];
    goto label_0x2af8f8;

label_0x2af8f4: ;
    r249 = [v8[0] mutableCopy];
    r250 = [0 objectForKeyedSubscript:@"name"];
    r251 = hook_or_fn_0x2a18cc(r250, @"name");
    r252 = [(id)r249 setObject:r251 forKeyedSubscript:@"name"];
    r253 = [0 objectForKeyedSubscript:@"avatarURLs"];
    r254 = hook_or_fn_0x2a1970(r253, @"avatarURLs", @"name");
    r255 = [(id)r249 setObject:r254 forKeyedSubscript:@"avatarURLs"];
    r256 = [(id)r241 addObject:r249];
    if ((0 + 1) < r242) goto label_0x2af87c;
    r257 = [(id)r212 countByEnumeratingWithState:&local_0x890 objects:(v29 - 0xf8) count:16];
    if (r257) goto label_0x2af878;

label_0x2af9a4: ;
    r258 = [self setDisplayTeams:r241];
    goto label_0x2afa94;

label_0x2af9d8: ;

label_0x2af9e0: ;
    r259 = [NSDictionary dictionaryWithObjects:&local_0x540 forKeys:&local_0x510 count:6];
    r260 = [NSArray arrayWithObjects:&local_0x570 count:1];
    r261 = [self setDisplayTeams:r260];
    if (!r212) goto label_0x2afa5c;
    if (r234) goto label_0x2afa88;
    r262 = [self disclosure];
    r263 = [self anchor];
    r264 = [(id)r263 objectForKeyedSubscript:@"room"];
    r265 = [self displayBattle];
    r266 = [NSString stringWithFormat:@"%@:%@"];
    r267 = [self displayTeams];
    r268 = [(id)r262 updateScope:r266 teams:r267];
    r269 = [self updateDeadlines];
    r270 = [self anchor];
    r271 = [(id)r270 objectForKeyedSubscript:@"name"];
    r272 = hook_or_fn_0x2a18cc(r271, @"name", r267);
    r273 = [(id)r272 length];
    if (r273) goto label_0x2afbb0;
    r274 = hook_or_fn_0x29c0fc(@"updatedAt", @"name", r267);
    if (!r274) goto label_0x2afc04;
    r275 = [self push];
    r276 = [(id)r275 updated];
    r277 = hook_or_fn_0x2c6884(r276, @"name", r267);
    r278 = [self showAudience];
    if (!r278) goto label_0x2afc84;
    r279 = [self audienceUpdated];
    if (!r279) goto label_0x2afcb8;
    r280 = hook_or_fn_0x29c0fc(@"updatedAt", @"name", r267);
    if (!r280) goto label_0x2afcb8;
    r281 = [self audienceUpdated];
    r282 = hook_or_fn_0x2c6884(r281, @"name", r267);
    r283 = [NSString stringWithFormat:@" · 北京时间 %@ 更新"];
    goto label_0x2afcc0;
    r284 = [(id)r282 length];
    if (!r284) goto label_0x2afd54;
    r285 = [NSString stringWithFormat:@"%@  ·  北京时间 %@ 更新"];
    goto label_0x2afdb8;

label_0x2afcb8: ;
    r286 = [self audienceLoading];
    r287 = [NSString stringWithFormat:@"%@ · %@%@"];
    r288 = [self subtitle];
    r289 = [(id)r288 setText:r287];
    r290 = [self subtitle];
    r291 = [self audienceLoading];
    r292 = hook_or_fn_0x2c9430(r290, r287);
    goto label_0x2afec0;

label_0x2afd54: ;
    r293 = [self push];
    r294 = [(id)r293 teams];
    r295 = [(id)r294 count];
    if (!r295) goto label_0x2afd88;
    r296 = [(id)r11 length];
    if (!r296) goto label_0x2afd94;

label_0x2afd88: ;
    goto label_0x2afdb8;

label_0x2afd94: ;
    r297 = [NSString stringWithFormat:@"%@ · 场次待确认"];

label_0x2afdb8: ;
    r298 = [self subtitle];
    r299 = [(id)r298 setText:r297];
    if (!0) goto label_0x2afddc;

label_0x2afddc: ;
    if (@"") goto label_0x2afde8;
    if (!r13) goto label_0x2afea4;
    r300 = [self push];
    r301 = [(id)r300 battleSettled];
    r302 = [(id)r232 length];
    if (!r302) goto label_0x2afe50;
    r303 = [NSString stringWithFormat:@" · %@"];
    goto label_0x2afe58;

label_0x2afe50: ;

label_0x2afe58: ;
    r304 = [NSString stringWithFormat:@"%@ · %@%@"];
    r305 = [self subtitle];
    r306 = [(id)r305 setText:r304];
    if (!r302) goto label_0x2afea0;

label_0x2afea4: ;
    r307 = [self subtitle];
    r308 = hook_or_fn_0x2c9430(r307, r13);
    r309 = [self knownProfiles];
    r310 = [(id)r309 mutableCopy];
    if (!r310) goto label_0x2afeec;
    goto label_0x2afef8;
    r311 = [NSMutableDictionary new];
    r312 = [(id)r311 addEntriesFromDictionary:r57];
    r313 = [self scoreCard];
    r314 = [self displaySeats];
    r315 = [self push];
    r316 = [(id)r315 teamScores];
    r317 = [self anchor];
    r318 = [self push];
    r319 = [(id)r318 battleSettled];
    r320 = [(id)r313 bindSeats:r314 teamScores:r316 anchor:r317 profiles:r311 finished:r13 settled:r319];
    r321 = [self layoutScoreSummary];
    r322 = [self displayTeams];
    r323 = [(id)r322 countByEnumeratingWithState:&local_0x160 objects:&local_0x490 count:16];
    if (!r323) goto label_0x2b0048;

label_0x2afff0: ;

label_0x2afff4: ;
    if ((*v8) == (*&local_0x120)) goto label_0x2b0004;
    r324 = DY_SDK_CALL(objc_enumerationMutation, r322);

label_0x2b0004: ;
    r325 = [v8[0] objectForKeyedSubscript:@"members"];
    r326 = [(id)r325 count];
    if (r326) goto label_0x2b0044;
    if ((0 + 1) < r323) goto label_0x2afff4;
    r327 = [(id)r322 countByEnumeratingWithState:&local_0x160 objects:&local_0x490 count:16];
    if (r327) goto label_0x2afff0;
    goto label_0x2b0048;

label_0x2b0044: ;
    r328 = [self showingRows];
    if (!(1 & 1)) goto label_0x2b0060;
    goto label_0x2b008c;

label_0x2b0060: ;
    r329 = [self push];
    r330 = [(id)r329 seats];
    r331 = [(id)r330 count];

label_0x2b008c: ;
    r332 = [self setShowingRows:v2];
    if ((1 & 1)) goto label_0x2b00a0;
    r333 = [self showingRows];
    r334 = [self stateView];
    r335 = [(id)r334 setHidden:r333];
    if (!(r13 & 1)) goto label_0x2b00d0;
    goto label_0x2b0120;

label_0x2b00d0: ;
    r336 = [self push];
    r337 = [(id)r336 receiving];
    if (!r337) goto label_0x2b0118;
    r338 = [NSProcessInfo processInfo];
    r339 = [(id)r338 systemUptime];
    r340 = [self rosterDeadline];
    goto label_0x2b011c;

label_0x2b0118: ;

label_0x2b0120: ;
    r341 = [self waitingForConnection];
    r342 = [self resolving];
    if (!(r342 & 1)) goto label_0x2b0140;
    goto label_0x2b01c8;

label_0x2b0140: ;
    r343 = [self roomStatus];
    if (!r343) goto label_0x2b0160;
    goto label_0x2b01c4;

label_0x2b0160: ;
    if (!(v8 & 1)) goto label_0x2b0170;
    goto label_0x2b01c4;

label_0x2b0170: ;
    if (((*&local_0x120) & 1)) goto label_0x2b019c;
    r344 = [self push];
    r345 = [(id)r344 receiving];
    if (!(r345 & 1)) goto label_0x2b019c;
    goto label_0x2b01c0;
    r346 = [self showAudience];
    if (!r346) goto label_0x2b01b8;
    r347 = [self audienceLoading];
    if (!((*&local_0x120) & 1)) goto label_0x2b01c0;
    goto label_0x2b01c4;

label_0x2b01b8: ;
    if (((*&local_0x120) & 1)) goto label_0x2b01c4;
    r348 = [self resolving];
    if (!(r348 & 1)) goto label_0x2b01dc;
    goto label_0x2b022c;

label_0x2b01dc: ;
    r349 = [self roomStatus];
    tmp350 = ((r349 == 0) ? ((r341 != 0) ? @"正在连接直播间" : ((0 != 0) ? @"正在加载贡献榜" : @"暂未取得贡献榜")) : @"暂时无法读取榜单");

label_0x2b022c: ;
    r351 = [self roomStatus];
    if (!r351) goto label_0x2b0254;
    goto label_0x2b02ec;

label_0x2b0254: ;
    if (!(0 & 1)) goto label_0x2b026c;
    goto label_0x2b02b8;
    r352 = [0 showAudience];
    if (!r352) goto label_0x2b0290;
    r353 = [0 audienceStatus];
    goto label_0x2b02b4;

label_0x2b0290: ;
    r354 = [0 push];
    r355 = [(id)r354 status];

label_0x2b02b4: ;

label_0x2b02b8: ;
    if (!0) goto label_0x2b02e0;
    if ((r352 & 1)) goto label_0x2b02e4;
    goto label_0x2b02e8;

label_0x2b02e0: ;
    if (!r352) goto label_0x2b02e8;

label_0x2b02e8: ;
    if ((0 & 1)) goto label_0x2b03c4;
    r356 = [self roomStatus];
    if (r356) goto label_0x2b0314;
    r357 = [self showAudience];
    if (!r357) goto label_0x2b03e4;

label_0x2b0318: ;
    r358 = [self roomStatus];
    if (!((r358 == 0) & 1)) goto label_0x2b03c0;
    r359 = [self push];
    r360 = [(id)r359 receiving];
    if ((r360 & 1)) goto label_0x2b03c4;
    r361 = [self push];
    r362 = [(id)r361 status];
    r363 = [(id)r362 length];
    if (!r363) goto label_0x2b0418;
    r364 = [self push];
    r365 = [(id)r364 status];
    goto label_0x2b0420;

label_0x2b03c4: ;
    if ((v8 & 1)) goto label_0x2b0458;
    goto label_0x2b0448;

label_0x2b03e4: ;
    r366 = [self push];
    r367 = [(id)r366 receiving];
    if ((v8 & 1)) goto label_0x2b0318;
    goto label_0x2b0448;

label_0x2b0418: ;
    if (!@"等待贡献榜推送") goto label_0x2b0434;

label_0x2b0434: ;

label_0x2b0458: ;
    r368 = [self stateView];
    if (!0) goto label_0x2b0480;
    r369 = [self showingRows];
    goto label_0x2b0484;

label_0x2b0480: ;

label_0x2b0484: ;
    r370 = [(id)r368 setTitle:@"连接暂不可用" detail:@"尚未收到有效响应，可点击右上角重连" loading:v4];
    r371 = [self resolving];
    r372 = [self reconnect];
    r373 = [(id)r372 setEnabled:@"连接暂不可用"];
    r374 = [self giftDetail];
    if (!r374) goto label_0x2b0558;
    r375 = [self giftDetail];
    r376 = [self contributions];
    r377 = [self giftAnchor];
    r378 = [self giftUser];
    r379 = [(id)r376 giftDetailsForAnchor:r377 user:r378];
    r380 = [(id)r375 updateDetails:r379];

label_0x2b0558: ;
    r381 = [self showAudience];
    r382 = [NSNumber numberWithBool:r381];
    r383 = [NSNumber numberWithBool:1];
    r384 = [self showingRows];
    r385 = [NSNumber numberWithBool:r384];
    r386 = [self displayPreferences];
    r387 = [NSMutableArray arrayWithObjects:((r11 == 0) ? @"" : r11)];
    r388 = [self displayTeams];
    r389 = [(id)r388 countByEnumeratingWithState:&local_0x120 objects:&local_0x410 count:16];
    if (!r389) goto label_0x2b07ac;

label_0x2b064c: ;
    if ((*v8) == (*&local_0x120)) goto label_0x2b0660;
    r390 = DY_SDK_CALL(objc_enumerationMutation, r388);

label_0x2b0660: ;
    r391 = [v8[0] objectForKeyedSubscript:@"id"];
    r392 = [v8[0] objectForKeyedSubscript:@"name"];
    r393 = [v8[0] objectForKeyedSubscript:@"avatarURLs"];
    r394 = [v8[0] objectForKeyedSubscript:@"members"];
    r395 = [(id)r394 count];
    r396 = [NSNumber numberWithUnsignedInteger:r395];
    r397 = [self disclosure];
    r398 = [v8[0] objectForKeyedSubscript:@"id"];
    r399 = [(id)r397 isExpanded:r398];
    r400 = [NSNumber numberWithBool:r399];
    r401 = [NSArray arrayWithObjects:&local_0x3e8 count:5];
    r402 = [(id)r387 addObject:r401];
    if ((0 + 1) < r389) goto label_0x2b0650;
    r403 = [(id)r388 countByEnumeratingWithState:&local_0x120 objects:&local_0x410 count:16];
    if (r403) goto label_0x2b064c;
    r404 = [self layoutSignature];
    r405 = [(id)r387 isEqual:r404];
    if (!r405) goto label_0x2b090c;
    r406 = [self table];
    r407 = [(id)r406 indexPathsForVisibleRows];
    r408 = [(id)r407 countByEnumeratingWithState:&local_0xe0 objects:&local_0x368 count:16];
    if (!r408) goto label_0x2b0888;

label_0x2b0820: ;
    if ((*v8) == (*r389)) goto label_0x2b0830;
    r409 = DY_SDK_CALL(objc_enumerationMutation, r407);

label_0x2b0830: ;
    r410 = [self table];
    r411 = [(id)r410 cellForRowAtIndexPath:v8[0]];
    r412 = [self bindCell:r411 path:v8[0]];
    if ((0 + 1) < r408) goto label_0x2b0824;
    r413 = [(id)r407 countByEnumeratingWithState:&local_0xe0 objects:&local_0x368 count:16];
    if (r413) goto label_0x2b0820;

label_0x2b0898: ;
    r414 = [self table];
    r415 = [(id)r414 numberOfSections];
    if (0 >= r415) goto label_0x2b09b8;
    r416 = [self table];
    r417 = [(id)r416 headerViewForSection:0];
    r418 = [self badgeForSection:0];
    r419 = hook_or_fn_0x2c9508(r417, r418, 0);
    goto label_0x2b0898;
    r420 = [self setLayoutSignature:r418];
    r421 = [self table];
    r422 = [(id)r421 contentOffset];
    r423 = [self table];
    r424 = [(id)r423 window];
    if (!r424) goto label_0x2b0998;
    r425 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r424, r418, r418);
    if (!(r425 & 1)) goto label_0x2b0a04;
    r426 = [UIView performWithoutAnimation:&local_0xa8];

label_0x2b09ac: ;
    goto label_0x2b09c8;

label_0x2b09b8: ;
    r427 = [self resizeVisibleRowsIfNeeded];
    if ((*stack_chk_guard) != v8) goto label_0x2b0acc;
    return;

label_0x2b0a04: ;
    r428 = [self showingRows];
    if (r328 == r428) goto label_0x2b09a0;
    r429 = [self table];
    r430 = [UIView transitionWithView:r429 duration:0x500002 options:&local_0xa8 animations:0 completion:v6];
    goto label_0x2b09ac;

label_0x2b0a64: ;
    r431 = [(id)r13 push];
    r432 = [(id)r431 teams];
    r433 = [(id)r432 count];
    if ((r433 == 0) != 1) goto label_0x2b0ab8;
    r434 = [(id)r13 audienceRows];
    r435 = [(id)r434 count];
    goto label_0x2b0ac4;

label_0x2b0ab8: ;

label_0x2b0ac4: ;
    goto label_0x2ae57c;

label_0x2b0acc: ;

label_0x2ae540: ;
label_0x2ae574: ;
label_0x2ae590: ;
label_0x2ae598: ;
label_0x2ae680: ;
label_0x2ae688: ;
label_0x2ae698: ;
label_0x2ae724: ;
label_0x2ae734: ;
label_0x2ae760: ;
label_0x2ae770: ;
label_0x2ae780: ;
label_0x2ae858: ;
label_0x2ae878: ;
label_0x2ae914: ;
label_0x2ae934: ;
label_0x2aeb20: ;
label_0x2aeb50: ;
label_0x2aeb98: ;
label_0x2aeb9c: ;
label_0x2aebbc: ;
label_0x2aec04: ;
label_0x2aec0c: ;
label_0x2aec14: ;
label_0x2aec24: ;
label_0x2aec40: ;
label_0x2aedb0: ;
label_0x2aeddc: ;
label_0x2aedfc: ;
label_0x2aee00: ;
label_0x2aee20: ;
label_0x2aef94: ;
label_0x2aefe4: ;
label_0x2aefec: ;
label_0x2af070: ;
label_0x2af0c4: ;
label_0x2af0c8: ;
label_0x2af138: ;
label_0x2af190: ;
label_0x2af194: ;
label_0x2af20c: ;
label_0x2af294: ;
label_0x2af398: ;
label_0x2af554: ;
label_0x2af648: ;
label_0x2af660: ;
label_0x2af668: ;
label_0x2af68c: ;
label_0x2af8f8: ;
label_0x2af984: ;
label_0x2afa5c: ;
label_0x2afa88: ;
label_0x2afa94: ;
label_0x2afbb0: ;
label_0x2afc04: ;
label_0x2afc84: ;
label_0x2afcc0: ;
label_0x2afde8: ;
label_0x2afea0: ;
label_0x2afec0: ;
label_0x2afeec: ;
label_0x2afef8: ;
label_0x2b0048: ;
label_0x2b00a0: ;
label_0x2b011c: ;
label_0x2b019c: ;
label_0x2b01c0: ;
label_0x2b01c4: ;
label_0x2b01c8: ;
label_0x2b026c: ;
label_0x2b02e4: ;
label_0x2b02ec: ;
label_0x2b0314: ;
label_0x2b03c0: ;
label_0x2b0420: ;
label_0x2b0448: ;
label_0x2b0650: ;
label_0x2b07ac: ;
label_0x2b0824: ;
label_0x2b0888: ;
label_0x2b090c: ;
label_0x2b0998: ;
label_0x2b09a0: ;
label_0x2b09c8: ;
    return;
}

// [0x2b0ad0..0x2b0db0]
- (void)resizeVisibleRowsIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x50, local_0x8, local_0x90, local_0xd8;
    DYVal stack_chk_guard, v2, v29, v3, v4, v8;
    double d1 = 0.0, d11 = 0.0, d9 = 0.0;
    r1 = [NSMutableArray new];
    r2 = [self table];
    r3 = [(id)r2 visibleCells];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xf8) count:16];
    if (!r4) goto label_0x2b0b8c;

label_0x2b0b40: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2b0b50;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x2b0b50: ;
    r6 = [v8[0] contentView];
    r7 = [(id)r1 addObject:r6];
    if ((0 + 1) < r4) goto label_0x2b0b44;
    r8 = [(id)r3 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xf8) count:16];
    if (r8) goto label_0x2b0b40;

label_0x2b0b94: ;
    r9 = [self table];
    r10 = [(id)r9 numberOfSections];
    if (0 >= r10) goto label_0x2b0c08;
    r11 = [self table];
    r12 = [(id)r11 headerViewForSection:0];
    if (!r12) goto label_0x2b0bfc;
    r13 = [(id)r12 contentView];
    r14 = [(id)r1 addObject:r13];
    goto label_0x2b0b94;
    r15 = [(id)r1 countByEnumeratingWithState:&local_0x50 objects:&local_0xd8 count:16];
    if (!r15) goto label_0x2b0d90;

label_0x2b0c3c: ;
    if ((*v8) == (*v8)) goto label_0x2b0c4c;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x2b0c4c: ;
    r17 = [v8[0] bounds];
    r18 = DY_SDK_CALL(CGRectGetWidth, r17);
    r19 = [v8[0] bounds];
    r20 = DY_SDK_CALL(CGRectGetHeight, r19);
    if (d9 > d11) goto label_0x2b0ca0;
    r21 = [v8[0] systemLayoutSizeFittingSize:v2 withHorizontalFittingPriority:v3 verticalFittingPriority:v4];
    if (d1 > 0.0) goto label_0x2b0cc0;
    if ((0 + 1) < r15) goto label_0x2b0c40;
    r22 = [(id)r1 countByEnumeratingWithState:&local_0x50 objects:&local_0xd8 count:16];
    if (r22) goto label_0x2b0c3c;
    goto label_0x2b0d90;
    r23 = [self table];
    r24 = [(id)r23 indexPathsForVisibleRows];
    r25 = [(id)r24 firstObject];
    r26 = [self table];
    r27 = [(id)r26 contentOffset];
    if (!r25) goto label_0x2b0d44;
    r28 = [self table];
    r29 = [(id)r28 rectForRowAtIndexPath:r25];
    r30 = DY_SDK_CALL(CGRectGetMinY, r29, r25, &local_0xd8);
    goto label_0x2b0d48;

label_0x2b0d44: ;

label_0x2b0d48: ;
    r31 = [UIView performWithoutAnimation:&local_0x8];
    if ((*stack_chk_guard) != &hook_or_fn_0x2b2564) goto label_0x2b0dac;
    return;

label_0x2b0dac: ;

label_0x2b0b44: ;
label_0x2b0b8c: ;
label_0x2b0bfc: ;
label_0x2b0c08: ;
label_0x2b0c40: ;
label_0x2b0ca0: ;
label_0x2b0cc0: ;
label_0x2b0d90: ;
    return;
}

// [0x2b0db0..0x2b0e04]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [self showingRows];
    if (!r1) goto label_0x2b0df8;
    r2 = hook_or_fn_0x29c0fc(@"pkContributions", numberOfSectionsInTableView);
    if (!r2) goto label_0x2b0df8;
    r3 = [self displayTeams];
    r4 = [(id)r3 count];
    goto label_0x2b0dfc;

label_0x2b0df8: ;

label_0x2b0dfc: ;
    return v0;
}

// [0x2b0e04..0x2b0e68]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3, r4;
    r1 = [self disclosure];
    r2 = [self displayTeams];
    r3 = [(id)r2 objectAtIndexedSubscript:numberOfRowsInSection];
    r4 = [(id)r1 rowCount:r3];
    return r4;
}

// [0x2b0e68..0x2b10bc]
- (id)badgeForSection:(NSInteger)badgeForSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v30;
    r1 = [self displayTeams];
    r2 = [(id)r1 objectAtIndexedSubscript:badgeForSection];
    r3 = [NSMutableArray new];
    r4 = hook_or_fn_0x29c0fc(@"contributorCount", v30, badgeForSection);
    if (!r4) goto label_0x2b0f04;
    r5 = [(id)r2 objectForKeyedSubscript:@"members"];
    r6 = [(id)r5 count];
    r7 = [NSString stringWithFormat:@"%lu 位观众"];
    r8 = [(id)r3 addObject:r7];

label_0x2b0f04: ;
    r9 = [(id)r2 objectForKeyedSubscript:@"visibleSum"];
    r10 = hook_or_fn_0x2a18cc(r9, @"visibleSum");
    r11 = [(id)r2 objectForKeyedSubscript:@"mixedSources"];
    r12 = [(id)r11 boolValue];
    if (!r12) goto label_0x2b0f64;
    r13 = [(id)r3 addObject:@"不同来源，未合计"];
    goto label_0x2b103c;

label_0x2b0f64: ;
    r14 = hook_or_fn_0x29c0fc(@"contributorScore");
    if (!r14) goto label_0x2b103c;
    r15 = [(id)r10 length];
    if (!r15) goto label_0x2b103c;
    r16 = [(id)r10 isEqual:@"未取得"];
    if ((r16 & 1)) goto label_0x2b103c;
    r17 = [(id)r2 objectForKeyedSubscript:@"sourceLabel"];
    r18 = hook_or_fn_0x2a18cc(r17, @"sourceLabel");
    r19 = [(id)r18 length];
    if (!r19) goto label_0x2b0fe4;
    r20 = [(id)r2 objectForKeyedSubscript:@"sourceLabel"];
    goto label_0x2b0fec;

label_0x2b0fe4: ;

label_0x2b0fec: ;
    r21 = hook_or_fn_0x2b3818(r10);
    r22 = [NSString stringWithFormat:@"%@ %@"];
    r23 = [(id)r3 addObject:r22];
    if (!r19) goto label_0x2b1034;

label_0x2b103c: ;
    r24 = [self disclosure];
    r25 = [(id)r2 objectForKeyedSubscript:@"id"];
    r26 = [(id)r24 isExpanded:r25];
    r27 = [(id)r3 addObject:((r26 != 0) ? @"收起 ▴" : @"展开 ▾")];
    r28 = [(id)r3 componentsJoinedByString:@" · "];
    return r28;

label_0x2b1034: ;
    return (id)DYVal();
}

// [0x2b10bc..0x2b13c8]
- (id)tableView:(id)tableView viewForHeaderInSection:(NSInteger)viewForHeaderInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x38, local_0x8;
    r1 = [self displayTeams];
    r2 = [(id)r1 objectAtIndexedSubscript:viewForHeaderInSection];
    r3 = [(id)r2 objectForKeyedSubscript:@"name"];
    r4 = [(id)r2 objectForKeyedSubscript:@"title"];
    r5 = [(id)r4 length];
    if (r5) goto label_0x2b118c;
    r6 = [(id)r2 objectForKeyedSubscript:@"home"];
    r7 = [(id)r6 boolValue];
    if (!r7) goto label_0x2b118c;
    r8 = [(id)r3 length];
    if (!r8) goto label_0x2b1204;
    r9 = [@"本方 · " stringByAppendingString:r3];
    goto label_0x2b120c;
    r10 = [(id)r4 length];
    if (r10) goto label_0x2b11bc;
    r11 = [(id)r3 length];
    if (!r11) goto label_0x2b11bc;
    r12 = [(id)r3 stringByAppendingString:@"的贡献榜"];
    goto label_0x2b121c;
    r13 = [(id)r4 length];
    if (!r13) goto label_0x2b11cc;
    goto label_0x2b1220;
    r14 = [(id)r2 objectForKeyedSubscript:@"id"];
    r15 = [(id)r14 length];
    goto label_0x2b121c;

label_0x2b1204: ;
    if (!r14) goto label_0x2b1220;
    *&local_0x38 = /* weak */ self;
    r16 = [(id)r2 objectForKeyedSubscript:@"id"];
    r17 = [self badgeForSection:viewForHeaderInSection];
    r18 = [(id)r2 objectForKeyedSubscript:@"avatarURLs"];
    r19 = [self disclosure];
    r20 = [(id)r19 isExpanded:r16];
    r21 = hook_or_fn_0x2c9630(@"本方贡献榜", @"person.crop.circle", r17, ((r18 == 0) ? NSArray0__struct : r18));
    r22 = [(id)r21 setToggle:&local_0x8];
    r23 = [(id)r21 setUserInteractionEnabled:1];
    r24 = [(id)r21 setAccessibilityTraits:1];
    r25 = [(id)r21 setAccessibilityValue:((r20 != 0) ? @"已展开" : @"已收起")];
    r26 = [(id)r21 setAccessibilityHint:((r20 != 0) ? @"点按收起此主播的贡献名单" : @"点按展开此主播的贡献名单")];
    r27 = [[UITapGestureRecognizer alloc] initWithTarget:r21 action:@selector(togglePressed)];
    r28 = [(id)r21 addGestureRecognizer:r27];
    return r21;
    goto label_0x2b13c0;
    r29 = __Unwind_Resume(r21, @"person.crop.circle", r27, @selector(togglePressed));

label_0x2b118c: ;
label_0x2b11bc: ;
label_0x2b11cc: ;
label_0x2b120c: ;
label_0x2b121c: ;
label_0x2b1220: ;
label_0x2b13c0: ;
    return (id)DYVal();
}

// [0x2b13c8..0x2b13d8]
- (double)tableView:(id)tableView heightForHeaderInSection:(NSInteger)heightForHeaderInSection {
    return (*UITableViewAutomaticDimension);
}

// [0x2b13d8..0x2b13e8]
- (double)tableView:(id)tableView estimatedHeightForHeaderInSection:(NSInteger)estimatedHeightForHeaderInSection {
    return 92;
}

// [0x2b13e8..0x2b13f0]
- (double)tableView:(id)tableView heightForFooterInSection:(NSInteger)heightForFooterInSection {
    return 10;
}

// [0x2b13f0..0x2b1430]
- (id)tableView:(id)tableView viewForFooterInSection:(NSInteger)viewForFooterInSection {
    DYVal r1, r2, r3;
    r1 = [UIView new];
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    return r1;
}

// [0x2b1430..0x2b14e0]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self displayTeams];
    r2 = [cellForRowAtIndexPath section];
    r3 = [(id)r1 objectAtIndexedSubscript:r2];
    r4 = [(id)r3 objectForKeyedSubscript:@"members"];
    r5 = [(id)r4 count];
    r6 = [tableView dequeueReusableCellWithIdentifier:((r5 == 0) ? @"status" : @"contributor") forIndexPath:cellForRowAtIndexPath];
    r7 = [self bindCell:r6 path:cellForRowAtIndexPath];
    return r6;
}

// [0x2b14e0..0x2b17b4]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x30, local_0x58, local_0x8;
    DYVal v0;
    double d2 = 0.0, d3 = 0.0;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:0];
    r2 = [self valid];
    if (!r2) goto label_0x2b1788;
    r3 = [self giftDetail];
    if (r3) goto label_0x2b1784;
    r4 = [didSelectRowAtIndexPath section];
    r5 = [self displayTeams];
    r6 = [(id)r5 count];
    if (r4 >= r6) goto label_0x2b1788;
    r7 = [self displayTeams];
    r8 = [didSelectRowAtIndexPath section];
    r9 = [(id)r7 objectAtIndexedSubscript:r8];
    r10 = [(id)r9 objectForKeyedSubscript:@"members"];
    r11 = [didSelectRowAtIndexPath row];
    r12 = [(id)r10 count];
    if (r11 >= r12) goto label_0x2b177c;
    r13 = [didSelectRowAtIndexPath row];
    r14 = [(id)r10 objectAtIndexedSubscript:r13];
    r15 = [self setGiftUser:r14];
    r16 = [(id)r9 objectForKeyedSubscript:@"id"];
    r17 = [self setGiftAnchor:r16];
    r18 = [self view];
    r19 = [(id)r18 bounds];
    r20 = [[DY778LAGiftDetailView alloc] initWithFrame:CGRectMake(tableView, didSelectRowAtIndexPath, d2, d3)];
    r21 = [self setGiftDetail:r20];
    r22 = [self giftDetail];
    r23 = [(id)r22 setAutoresizingMask:18];
    *&local_0x58 = /* weak */ self;
    r24 = [self giftDetail];
    r25 = [(id)r24 setClose:&local_0x30];
    r26 = [self giftDetail];
    r27 = [self contributions];
    r28 = [self giftAnchor];
    r29 = [self giftUser];
    r30 = [(id)r27 giftDetailsForAnchor:r28 user:r29];
    r31 = [(id)r26 updateDetails:r30];
    r32 = [self view];
    r33 = [self giftDetail];
    r34 = [(id)r32 addSubview:r33];
    r35 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r32, &local_0x58, r33, r29);
    if ((r35 & 1)) goto label_0x2b1774;
    r36 = [self giftDetail];
    r37 = [(id)r36 setAlpha:0.0];
    r38 = [UIView animateWithDuration:&local_0x8 animations:r29];

label_0x2b1784: ;
    return;
    goto label_0x2b17a8;
    goto label_0x2b17a4;

label_0x2b17a4: ;
    r39 = __Unwind_Resume(v0);

label_0x2b1774: ;
label_0x2b177c: ;
label_0x2b1788: ;
label_0x2b17a8: ;
    return;
}

// [0x2b17b4..0x2b1e28]
- (void)bindCell:(id)bindCell path:(id)path {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal local_0x38;
    DYVal stack_chk_guard, v2;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self displayTeams];
    r2 = [path section];
    r3 = [(id)r1 objectAtIndexedSubscript:r2];
    r4 = [(id)r3 objectForKeyedSubscript:@"members"];
    r5 = [self showAudience];
    r6 = [self push];
    r7 = [(id)r6 receiving];
    if (!r7) goto label_0x2b1868;
    if ((r5 & 1)) goto label_0x2b1868;
    r8 = [self push];
    r9 = [(id)r8 battleFinished];
    r10 = [NSProcessInfo processInfo];
    r11 = [(id)r10 systemUptime];
    r12 = [DY778LAContributorCell class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, bindCell, r12, @"members", path);
    if (!(r13 & 1)) goto label_0x2b1994;
    r14 = [path row];
    r15 = [(id)r4 count];
    if (r14 >= r15) goto label_0x2b1994;
    r16 = [path row];
    r17 = [(id)r4 objectAtIndexedSubscript:r16];
    r18 = [(id)r17 mutableCopy];
    r19 = [self displayTeams];
    r20 = [path section];
    r21 = [(id)r19 objectAtIndexedSubscript:r20];
    r22 = [(id)r21 objectForKeyedSubscript:@"name"];
    r23 = hook_or_fn_0x2a18cc(r22, r12, @"name", path);
    r24 = [(id)r23 length];
    if (!r24) goto label_0x2b1a18;
    r25 = [(id)r21 objectForKeyedSubscript:@"home"];
    r26 = [(id)r25 boolValue];
    r27 = [NSString stringWithFormat:@"%@ · %@"];
    r28 = [(id)r18 setObject:r27 forKeyedSubscript:@"groupLabel"];
    goto label_0x2b1b2c;

label_0x2b1994: ;
    r29 = [self rosterDeadline];
    if (!r5) goto label_0x2b19b0;
    r30 = [self audienceLoading];
    goto label_0x2b19b8;

label_0x2b19b0: ;

label_0x2b19b8: ;
    r31 = [self roomStatus];
    if (!r31) goto label_0x2b19dc;
    goto label_0x2b1a94;

label_0x2b19dc: ;
    if (!(r5 & 1)) goto label_0x2b19f8;
    r32 = [self audienceStatus];
    goto label_0x2b1a94;

label_0x2b19f8: ;
    if (!0) goto label_0x2b1a70;
    goto label_0x2b19d4;
    r33 = [(id)r31 objectForKeyedSubscript:@"id"];
    r34 = [(id)r33 length];
    if (!r34) goto label_0x2b1b0c;
    r35 = [(id)r31 objectForKeyedSubscript:@"id"];
    r36 = [@"主播 UID " stringByAppendingString:r35];
    goto label_0x2b1b14;

label_0x2b1a70: ;
    r37 = [self push];
    r38 = [(id)r37 status];
    r39 = [bindCell setGrouped:1 last:1];
    if (!(((d8 <= d0) ? 0 : 0) & 1)) goto label_0x2b1ab0;
    goto label_0x2b1ae0;

label_0x2b1ab0: ;
    r40 = [self push];
    r41 = [(id)r40 battleFinished];

label_0x2b1ae0: ;
    r42 = [bindCell setTitle:v2 detail:((r38 == 0) ? @"收到名单后会自动显示" : r38) loading:((d8 <= d0) ? 0 : 0)];
    if ((((d8 <= d0) ? 0 : 0) & 1)) goto label_0x2b1b04;
    goto label_0x2b1dac;

label_0x2b1b0c: ;

label_0x2b1b14: ;
    r43 = [((d8 <= d0) ? 0 : 0) setObject:@"主播归属待确认" forKeyedSubscript:@"groupLabel"];
    if (!r38) goto label_0x2b1b30;
    r44 = [((d8 <= d0) ? 0 : 0) objectForKeyedSubscript:@"sourceLabel"];
    r45 = hook_or_fn_0x2a18cc(r44, @"sourceLabel", @"groupLabel");
    r46 = [(id)r45 length];
    if (r46) goto label_0x2b1ba0;
    r47 = [((d8 <= d0) ? 0 : 0) mutableCopy];
    r48 = [(id)r47 setObject:((r37 != 0) ? @"房间贡献" : @"本场 PK") forKeyedSubscript:@"sourceLabel"];

label_0x2b1ba0: ;
    r49 = [(id)r40 displayTeams];
    r50 = [path section];
    r51 = [(id)r49 objectAtIndexedSubscript:r50];
    r52 = [(id)r51 objectForKeyedSubscript:@"id"];
    r53 = [(id)r47 objectForKeyedSubscript:@"uid"];
    r54 = [NSArray arrayWithObjects:&local_0x38 count:2];
    r55 = [(id)r47 objectForKeyedSubscript:@"contribution"];
    r56 = [(id)r40 scoreDeadlines];
    r57 = [(id)r56 objectForKeyedSubscript:r54];
    r58 = [(id)r57 doubleValue];
    if (!0) goto label_0x2b1c90;
    r59 = hook_or_fn_0x2a19ac(r55, r54, 2);
    r60 = [(id)r59 length];
    if (!r60) goto label_0x2b1dc8;
    r61 = [path row];
    r62 = [(id)r4 count];
    r63 = [bindCell setGrouped:1 last:((r61 + 1) == r62)];
    r64 = [(id)r47 objectForKeyedSubscript:@"avatarURLs"];
    r65 = [(id)r47 objectForKeyedSubscript:@"rank"];
    r66 = hook_or_fn_0x2a1c1c(r65, @"rank", ((r61 + 1) == r62));
    if (r66) goto label_0x2b1d34;
    r67 = [path row];
    r68 = [NSNumber numberWithInteger:(r67 + 1)];
    r69 = [(id)r68 stringValue];

label_0x2b1d34: ;
    r70 = [(id)r47 objectForKeyedSubscript:@"source"];
    r71 = [(id)r70 isEqual:@"pk_contribution"];
    r72 = [bindCell bind:r47 avatarURLs:r64 rank:r69 pk:r71];
    if (r66) goto label_0x2b1d7c;
    r73 = [bindCell setAccessibilityHint:@"点按查看该观众已记录的礼物明细"];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2b1e24;
    return;

label_0x2b1dc8: ;
    r74 = hook_or_fn_0x2a1ab4(r4);
    r75 = [(id)r74 length];
    if (d8 <= d9) goto label_0x2b1ca0;
    if (r75) goto label_0x2b1ca0;
    r76 = [(id)r47 mutableCopy];
    r77 = [(id)r76 setObject:kCFBooleanTrue forKeyedSubscript:@"pending"];
    goto label_0x2b1c9c;

label_0x2b1e24: ;

label_0x2b1868: ;
label_0x2b19d4: ;
label_0x2b1a18: ;
label_0x2b1a94: ;
label_0x2b1b04: ;
label_0x2b1b2c: ;
label_0x2b1b30: ;
label_0x2b1c90: ;
label_0x2b1c9c: ;
label_0x2b1ca0: ;
label_0x2b1d7c: ;
label_0x2b1dac: ;
    return;
}

// [0x2b1e28..0x2b1e34]
- (id)anchor {
    return self->_anchor;
}

// [0x2b1e34..0x2b1e40]
- (void)setAnchor:(id)anchor {
    self->_anchor = anchor;
    return;
}

// [0x2b1e40..0x2b1e4c]
- (id /* block */)contextValid {
    return self->_contextValid;
}

// [0x2b1e4c..0x2b1e58]
- (void)setContextValid:(id /* block */)contextValid {
    self->_contextValid = contextValid;
    return;
}

// [0x2b1e58..0x2b1e64]
- (id)knownProfiles {
    return self->_knownProfiles;
}

// [0x2b1e64..0x2b1e70]
- (void)setKnownProfiles:(id)knownProfiles {
    self->_knownProfiles = knownProfiles;
    return;
}

// [0x2b1e70..0x2b1e7c]
- (id /* block */)joinRoom {
    return self->_joinRoom;
}

// [0x2b1e7c..0x2b1e88]
- (void)setJoinRoom:(id /* block */)joinRoom {
    self->_joinRoom = joinRoom;
    return;
}

// [0x2b1e88..0x2b1e94]
- (id)push {
    return self->_push;
}

// [0x2b1e94..0x2b1ec0]
- (void)setPush:(id)push {
    self->_push = push;
    return;
}

// [0x2b1ec0..0x2b1ecc]
- (id)disclosure {
    return self->_disclosure;
}

// [0x2b1ecc..0x2b1ef8]
- (void)setDisclosure:(id)disclosure {
    self->_disclosure = disclosure;
    return;
}

// [0x2b1ef8..0x2b1f04]
- (id)displayPreferences {
    return self->_displayPreferences;
}

// [0x2b1f04..0x2b1f10]
- (void)setDisplayPreferences:(id)displayPreferences {
    self->_displayPreferences = displayPreferences;
    return;
}

// [0x2b1f10..0x2b1f1c]
- (id)contributions {
    return self->_contributions;
}

// [0x2b1f1c..0x2b1f48]
- (void)setContributions:(id)contributions {
    self->_contributions = contributions;
    return;
}

// [0x2b1f48..0x2b1f54]
- (id)giftDetail {
    return self->_giftDetail;
}

// [0x2b1f54..0x2b1f80]
- (void)setGiftDetail:(id)giftDetail {
    self->_giftDetail = giftDetail;
    return;
}

// [0x2b1f80..0x2b1f8c]
- (id)giftUser {
    return self->_giftUser;
}

// [0x2b1f8c..0x2b1f98]
- (void)setGiftUser:(id)giftUser {
    self->_giftUser = giftUser;
    return;
}

// [0x2b1f98..0x2b1fa4]
- (id)giftAnchor {
    return self->_giftAnchor;
}

// [0x2b1fa4..0x2b1fb0]
- (void)setGiftAnchor:(id)giftAnchor {
    self->_giftAnchor = giftAnchor;
    return;
}

// [0x2b1fb0..0x2b1fbc]
- (id)contributionTimer {
    return self->_contributionTimer;
}

// [0x2b1fbc..0x2b1fe8]
- (void)setContributionTimer:(id)contributionTimer {
    self->_contributionTimer = contributionTimer;
    return;
}

// [0x2b1fe8..0x2b1ff4]
- (id)client {
    return self->_client;
}

// [0x2b1ff4..0x2b2020]
- (void)setClient:(id)client {
    self->_client = client;
    return;
}

// [0x2b2020..0x2b202c]
- (id)audienceClient {
    return self->_audienceClient;
}

// [0x2b202c..0x2b2058]
- (void)setAudienceClient:(id)audienceClient {
    self->_audienceClient = audienceClient;
    return;
}

// [0x2b2058..0x2b2064]
- (id)stateView {
    return self->_stateView;
}

// [0x2b2064..0x2b2090]
- (void)setStateView:(id)stateView {
    self->_stateView = stateView;
    return;
}

// [0x2b2090..0x2b209c]
- (id)scoreCard {
    return self->_scoreCard;
}

// [0x2b209c..0x2b20c8]
- (void)setScoreCard:(id)scoreCard {
    self->_scoreCard = scoreCard;
    return;
}

// [0x2b20c8..0x2b20d4]
- (BOOL)renderQueued {
    return self->_renderQueued;
}

// [0x2b20d4..0x2b20e0]
- (void)setRenderQueued:(BOOL)renderQueued {
    self->_renderQueued = renderQueued;
    return;
}

// [0x2b20e0..0x2b20ec]
- (BOOL)showAudience {
    return self->_showAudience;
}

// [0x2b20ec..0x2b20f8]
- (void)setShowAudience:(BOOL)showAudience {
    self->_showAudience = showAudience;
    return;
}

// [0x2b20f8..0x2b2104]
- (BOOL)showingRows {
    return self->_showingRows;
}

// [0x2b2104..0x2b2110]
- (void)setShowingRows:(BOOL)showingRows {
    self->_showingRows = showingRows;
    return;
}

// [0x2b2110..0x2b211c]
- (BOOL)displayFinished {
    return self->_displayFinished;
}

// [0x2b211c..0x2b2128]
- (void)setDisplayFinished:(BOOL)displayFinished {
    self->_displayFinished = displayFinished;
    return;
}

// [0x2b2128..0x2b2134]
- (double)initialDeadline {
    return self->_initialDeadline;
}

// [0x2b2134..0x2b2140]
- (void)setInitialDeadline:(double)initialDeadline {
    self->_initialDeadline = initialDeadline;
    return;
}

// [0x2b2140..0x2b214c]
- (NSUInteger)resolveTicket {
    return self->_resolveTicket;
}

// [0x2b214c..0x2b2158]
- (void)setResolveTicket:(NSUInteger)resolveTicket {
    self->_resolveTicket = resolveTicket;
    return;
}

// [0x2b2158..0x2b2164]
- (id)layoutSignature {
    return self->_layoutSignature;
}

// [0x2b2164..0x2b2170]
- (void)setLayoutSignature:(id)layoutSignature {
    self->_layoutSignature = layoutSignature;
    return;
}

// [0x2b2170..0x2b217c]
- (id)displayTeams {
    return self->_displayTeams;
}

// [0x2b217c..0x2b2188]
- (void)setDisplayTeams:(id)displayTeams {
    self->_displayTeams = displayTeams;
    return;
}

// [0x2b2188..0x2b2194]
- (id)displaySeats {
    return self->_displaySeats;
}

// [0x2b2194..0x2b21a0]
- (void)setDisplaySeats:(id)displaySeats {
    self->_displaySeats = displaySeats;
    return;
}

// [0x2b21a0..0x2b21ac]
- (id)audienceRows {
    return self->_audienceRows;
}

// [0x2b21ac..0x2b21b8]
- (void)setAudienceRows:(id)audienceRows {
    self->_audienceRows = audienceRows;
    return;
}

// [0x2b21b8..0x2b21c4]
- (id)displayBattle {
    return self->_displayBattle;
}

// [0x2b21c4..0x2b21d0]
- (void)setDisplayBattle:(id)displayBattle {
    self->_displayBattle = displayBattle;
    return;
}

// [0x2b21d0..0x2b21dc]
- (id)roomStatus {
    return self->_roomStatus;
}

// [0x2b21dc..0x2b21e8]
- (void)setRoomStatus:(id)roomStatus {
    self->_roomStatus = roomStatus;
    return;
}

// [0x2b21e8..0x2b21f4]
- (id)audienceStatus {
    return self->_audienceStatus;
}

// [0x2b21f4..0x2b2200]
- (void)setAudienceStatus:(id)audienceStatus {
    self->_audienceStatus = audienceStatus;
    return;
}

// [0x2b2200..0x2b220c]
- (id)audienceUpdated {
    return self->_audienceUpdated;
}

// [0x2b220c..0x2b2238]
- (void)setAudienceUpdated:(id)audienceUpdated {
    self->_audienceUpdated = audienceUpdated;
    return;
}

// [0x2b2238..0x2b2244]
- (id)reconnect {
    return self->_reconnect;
}

// [0x2b2244..0x2b2270]
- (void)setReconnect:(id)reconnect {
    self->_reconnect = reconnect;
    return;
}

// [0x2b2270..0x2b227c]
- (id)localProfiles {
    return self->_localProfiles;
}

// [0x2b227c..0x2b22a8]
- (void)setLocalProfiles:(id)localProfiles {
    self->_localProfiles = localProfiles;
    return;
}

// [0x2b22a8..0x2b22b4]
- (id)lookedUp {
    return self->_lookedUp;
}

// [0x2b22b4..0x2b22e0]
- (void)setLookedUp:(id)lookedUp {
    self->_lookedUp = lookedUp;
    return;
}

// [0x2b22e0..0x2b22ec]
- (id)profileRequests {
    return self->_profileRequests;
}

// [0x2b22ec..0x2b2318]
- (void)setProfileRequests:(id)profileRequests {
    self->_profileRequests = profileRequests;
    return;
}

// [0x2b2318..0x2b2324]
- (id)scoreDeadlines {
    return self->_scoreDeadlines;
}

// [0x2b2324..0x2b2350]
- (void)setScoreDeadlines:(id)scoreDeadlines {
    self->_scoreDeadlines = scoreDeadlines;
    return;
}

// [0x2b2350..0x2b235c]
- (id)waitTimer {
    return self->_waitTimer;
}

// [0x2b235c..0x2b2388]
- (void)setWaitTimer:(id)waitTimer {
    self->_waitTimer = waitTimer;
    return;
}

// [0x2b2388..0x2b2394]
- (double)rosterDeadline {
    return self->_rosterDeadline;
}

// [0x2b2394..0x2b23a0]
- (void)setRosterDeadline:(double)rosterDeadline {
    self->_rosterDeadline = rosterDeadline;
    return;
}

// [0x2b23a0..0x2b23ac]
- (BOOL)active {
    return self->_active;
}

// [0x2b23ac..0x2b23b8]
- (void)setActive:(BOOL)active {
    self->_active = active;
    return;
}

// [0x2b23b8..0x2b23c4]
- (BOOL)resolving {
    return self->_resolving;
}

// [0x2b23c4..0x2b23d0]
- (void)setResolving:(BOOL)resolving {
    self->_resolving = resolving;
    return;
}

// [0x2b23d0..0x2b23dc]
- (BOOL)resolved {
    return self->_resolved;
}

// [0x2b23dc..0x2b23e8]
- (void)setResolved:(BOOL)resolved {
    self->_resolved = resolved;
    return;
}

// [0x2b23e8..0x2b23f4]
- (BOOL)audienceRequested {
    return self->_audienceRequested;
}

// [0x2b23f4..0x2b2400]
- (void)setAudienceRequested:(BOOL)audienceRequested {
    self->_audienceRequested = audienceRequested;
    return;
}

// [0x2b2400..0x2b240c]
- (BOOL)audienceLoading {
    return self->_audienceLoading;
}

// [0x2b240c..0x2b2418]
- (void)setAudienceLoading:(BOOL)audienceLoading {
    self->_audienceLoading = audienceLoading;
    return;
}

// [0x2b2418..0x2b2424]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x2b2424..0x2b2430]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x2b2430..0x2b243c]
- (NSUInteger)audienceGeneration {
    return self->_audienceGeneration;
}

// [0x2b243c..0x2b2448]
- (void)setAudienceGeneration:(NSUInteger)audienceGeneration {
    self->_audienceGeneration = audienceGeneration;
    return;
}

// [0x2b2448..0x2b24e8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
