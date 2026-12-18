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
    return ((r2 == 0) ? DYVal(@"#FFFFFF" ) : DYVal(r2));
}

// [0x2ab680..0x2ab6e4] // Keys: DYInsDanmakuGradientColors
DYVal hook_or_fn_0x2ab680(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x02aa58(@"DYInsDanmakuGradientColors", 1, arg2, arg3);
    r2 = hook_or_fn_0x02a828(r1, 1, 0, 0);
    return ((r2 == 0) ? DYVal(@"#FF2C55,#25F4EE,#FE2C55" ) : DYVal(r2));
}

// [0x2ab6e4..0x2aba78] // Refs: NSAttributedString, NSDictionary, NSString, UIColor
DYVal hook_or_fn_0x2ab6e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x48, local_0x90;
    DYVal stack_chk_guard, v0, v2, v29, v3, v30, w1;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@/%.4.0f/%.4.0f/%.4.0f/%.2.0f");
    r2 = DYMsg(arg1, @selector(applied));
    if (!r2) goto label_0x2ab77c;
    r3 = DYMsg(arg1, @selector(renderKey));
    r4 = DYMsg(r3, @selector(isEqual:), r1);
    if ((r4 & 1)) goto label_0x2ab9fc;

label_0x2ab77c: ;
    r5 = DYMsg(arg1, @selector(nativeAttributed));
    if (!r5) goto label_0x2ab7a0;
    goto label_0x2ab850;
    r6 = DYMsg(arg1, @selector(nativeText));
    r7 = DYMsg(arg0, @selector(font));
    if (r7) goto label_0x2ab800;
    r8 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14);

label_0x2ab800: ;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x88), &local_0x90, 1);
    r10 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)), r9);
    if (!(r7 == 0)) goto label_0x2ab848;
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x2ab9f8;
    r12 = DYMsg(arg2, @selector(count));
    if (r12 != 1) goto label_0x2ab884;
    r13 = DYMsg(arg2, @selector(firstObject));
    goto label_0x2ab94c;

label_0x2ab884: ;
    r14 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(defaultFormat));
    r15 = DYMsg(r14, @selector(setScale:), v2);
    r16 = DYMsg(r14, @selector(setOpaque:), 1);
    r17 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r14, v3);
    r18 = DYMsg(r17, @selector(imageWithActions:), &local_0x48);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(colorWithPatternImage:), r18);
    r20 = DYMsg(r10, @selector(mutableCopy));
    r21 = DYMsg(r20, @selector(length));
    r22 = DYMsg(r20, @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), r19, 0);
    r23 = DYMsg(r20, @selector(removeAttribute:range:), DYVal(NSStrokeWidthAttributeName), 0);
    r24 = DYMsg(r20, @selector(removeAttribute:range:), DYVal(NSStrokeColorAttributeName), 0);
    r25 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be6a, kCFBooleanTrue, 1);
    r26 = DYMsg(arg0, @selector(setTextColor:), r19);
    r27 = DYMsg(arg0, @selector(setAttributedText:), r20);
    r28 = DYMsg(arg0, @selector(setStrokeWidth:), r20);
    r29 = DYMsg(arg0, @selector(setStrokeColor:), 0);
    r30 = DYMsg(arg1, @selector(setApplied:), 1);
    r31 = DYMsg(arg1, @selector(setRenderKey:), r1);
    r32 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be6a, 0, 1);
    if (0) goto label_0x2aba34;
    r33 = DYMsg(arg0, @selector(setNeedsDisplay));
    if (stack_chk_guard != NSStrokeColorAttributeName) goto label_0x2aba30;
    return v30;

label_0x2aba30: ;

label_0x2aba34: ;
    r34 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2aba4c;
    if (!0) goto label_0x2aba74;

label_0x2aba4c: ;
    r35 = DYCallSDK(objc_end_catch);
    goto label_0x2aba74;
    if (!w1) goto label_0x2aba70;
    r36 = DYCallSDK(objc_terminate, r35);
    if (!w1) goto label_0x2aba74;
    r37 = DYCallSDK(objc_begin_catch, r36);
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
    r1 = DYMsg(arg0[0x20], @selector(size));
    r2 = DYMsg(arg0[0x20], @selector(imageWithRenderingMode:), 1);
    r3 = DYMsg(r2, @selector(drawInRect:), 1);
    r4 = DYMsg(arg1, @selector(CGContext));
    r5 = DYCallSDK(CGContextSetBlendMode, r4, 18, 1, arg3);
    r6 = DYMsg(arg0[0x20], @selector(size));
    return hook_or_fn_0x2abb0c(arg0[0x28], v30, 1, arg3);
}

// [0x2abb0c..0x2abc38] // Refs: NSMutableArray
DYVal hook_or_fn_0x2abb0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(count));
    if (r1 != 1) goto label_0x2abb6c;
    r2 = DYMsg(arg0, @selector(firstObject));
    r3 = DYMsg(r2, @selector(setFill));
    r4 = DYCallSDK(UIGraphicsGetCurrentContext, r2, arg1, arg2, arg3);
    r5 = DYCallSDK(CGContextFillRect, r4, arg1, arg2, arg3);
    goto label_0x2abc08;

label_0x2abb6c: ;
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r7 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x2abbcc;

label_0x2abb94: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2abba4;
    r8 = DYCallSDK(objc_enumerationMutation, arg0);
    r9 = DYMsg((*DYVal(v8))[0], @selector(CGColor));
    r10 = DYMsg(r6, @selector(addObject:), r9);
    if ((0 + 1) < r7) goto label_0x2abb98;
    r11 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r11) goto label_0x2abb94;
    r12 = DYCallSDK(CGColorSpaceCreateDeviceRGB, arg0, &local_0x0, &local_0x48);
    r13 = DYCallSDK(CGGradientCreateWithColors, r12, r6, 0, &local_0x48);
    r14 = DYCallSDK(UIGraphicsGetCurrentContext, r13, r6, 0, &local_0x48);
    r15 = DYCallSDK(CGContextDrawLinearGradient, r14, r13, 3, &local_0x48);
    r16 = DYCallSDK(CGGradientRelease, r13, r13, 3, &local_0x48);
    r17 = DYCallSDK(CGColorSpaceRelease, r12, r13, 3, &local_0x48);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2abc34;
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
    r1 = DYMsg(arg1, @selector(applied));
    if (!r1) goto label_0x2abd40;
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be6a, kCFBooleanTrue, 1);
    r3 = DYMsg(arg1, @selector(nativeColor));
    r4 = DYMsg(arg0, @selector(setTextColor:), r3);
    r5 = DYMsg(arg1, @selector(nativeAttributed));
    if (!r5) goto label_0x2abcdc;
    r6 = DYMsg(arg1, @selector(nativeAttributed));
    r7 = DYMsg(arg0, @selector(setAttributedText:), r6);
    goto label_0x2abcf4;

label_0x2abcdc: ;
    r8 = DYMsg(arg1, @selector(nativeText));
    r9 = DYMsg(arg0, @selector(setText:), r8);
    r10 = DYMsg(arg1, @selector(nativeStrokeColor));
    r11 = DYMsg(arg0, @selector(setStrokeColor:), r10);
    r12 = DYMsg(arg1, @selector(nativeStrokeWidth));
    r13 = DYMsg(arg0, @selector(setStrokeWidth:), r10);
    r14 = DYMsg(arg1, @selector(setApplied:), 0);
    r15 = DYMsg(arg0, @selector(setNeedsDisplay));
    r16 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be6a, 0, 1);
    if (0) goto label_0x2abd50;
    return arg0;

label_0x2abd50: ;
    r17 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2abd68;
    if (!0) goto label_0x2abd6c;

label_0x2abd68: ;
    r18 = DYCallSDK(objc_end_catch);
    r19 = __Unwind_Resume(r17);
    r20 = DYCallSDK(objc_terminate, r19);
    r21 = DYCallSDK(objc_begin_catch, r20);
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x2abe48;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg1, @selector(danmakuModel), arg2, arg3);
    if (!(r2 & 1)) goto label_0x2abdcc;
    r3 = DYMsg(arg1, @selector(danmakuModel));
    goto label_0x2abdd4;

label_0x2abdd4: ;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be66);
    if (!r4) goto label_0x2abe10;
    r5 = DYMsg(r4, @selector(model));
    goto label_0x2abe20;

label_0x2abe10: ;
    r6 = DYMsg(objc_getClass("DKDanmakuIdentity"), @selector(new));
    r7 = DYMsg(r6, @selector(setModel:), arg1);
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be66, r6, 1);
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x2abf68;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be67, arg2, arg3);
    r3 = DYMsg(r2, @selector(unsignedIntegerValue));
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), (r3 + 1));
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be67, r4, 1);
    if (r3) goto label_0x2abf68;
    r6 = hook_or_fn_0x2abf74(r4, 0x88be67, r4, 1);
    r7 = DYMsg(r6, @selector(addObject:), arg0);
    r8 = DYMsg(arg0, @selector(contentLabel));
    r9 = hook_or_fn_0x2ab380(arg0, 0x88be67, arg0, 1);
    if (!arg1) goto label_0x2abf64;
    r10 = DYCallSDK(objc_setAssociatedObject, r8, 0x88be68, 0, 1);
    r11 = hook_or_fn_0x2ab30c(arg0, 0x88be68, 0, 1);
    r12 = DYMsg(r11, @selector(diggNumLabel));
    r13 = DYCallSDK(objc_setAssociatedObject, r12, 0x88be68, 0, 1);
    r14 = hook_or_fn_0x2ab30c(arg0, 0x88be68, 0, 1);
    r15 = DYMsg(r14, @selector(diggImageView));
    r16 = DYCallSDK(objc_setAssociatedObject, r15, 0x88be69, 0, 1);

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
    r1 = DYCallSDK(dispatch_once, 0x88e658, __global_block_0x2abfc0);
    goto label_0x2abf90;
    return (DYVal)DYVal();
}

// [0x2abfc0..0x2abff4] // GlobalBlock struct @ 0x7457c0 | Refs: NSHashTable
DYVal __global_block_invoke_0x2abfc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e650 = r1;
    return g_data_0x88e650;
}

// [0x2abff4..0x2ac118] // Refs: NSNumber, NSThread
DYVal hook_or_fn_0x2abff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x2ac10c;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be67, arg2, arg3);
    r3 = DYMsg(r2, @selector(unsignedIntegerValue));
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), ((cond < 0) ? 0 : (r3 - 1)));
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be67, r4, 1);
    if (r3 != 1) goto label_0x2ac10c;
    r6 = DYMsg(arg0, @selector(contentLabel));
    r7 = hook_or_fn_0x2ab300(r6, 0x88be67, r4, 1);
    if (!r7) goto label_0x2ac0a4;
    r8 = hook_or_fn_0x2ab300(r6, 0x88be67, r4, 1);
    r9 = hook_or_fn_0x2ab4e0(r6, r8, r4, 1);

label_0x2ac0a4: ;
    r10 = hook_or_fn_0x2ab30c(arg0);
    r11 = DYMsg(r10, @selector(diggNumLabel));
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
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be66);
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x2ac1f4;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be6a, arg2, arg3);
    r3 = DYMsg(r2, @selector(boolValue));
    if (!(r3 & 1)) goto label_0x2ac1fc;
    goto label_0x2ac260;

label_0x2ac1f4: ;
    goto label_0x2ac264;

label_0x2ac1fc: ;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be6b);
    r5 = DYMsg(r4, @selector(unsignedIntegerValue));
    if (!r5) goto label_0x2ac224;
    goto label_0x2ac25c;

label_0x2ac224: ;
    r6 = hook_or_fn_0x2ab244(arg0);
    r7 = DYCallSDK(objc_getAssociatedObject, r6, 0x88be67);
    r8 = DYMsg(r7, @selector(unsignedIntegerValue));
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
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be6a, kCFBooleanTrue, 1);

label_0x2ac2b4: ;
    return arg0;
}

// [0x2ac2c0..0x2ac330]
DYVal hook_or_fn_0x2ac2c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be6a, 0, 1);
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x2ac430;
    r2 = hook_or_fn_0x02a9ec(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x2ab58c(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x2abf74(r3, arg1, arg2, arg3);
    r5 = DYMsg(r4, @selector(allObjects));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x2ac418;

label_0x2ac394: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2ac3a4;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x2ac3a4: ;
    r8 = DYMsg(v8[0], @selector(contentLabel));
    r9 = hook_or_fn_0x2ab300(r8);
    if (!r9) goto label_0x2ac3f8;
    r10 = DYMsg(r9, @selector(configuration));
    r11 = DYMsg(r10, @selector(isEqual:), r3);
    if ((r11 & 1)) goto label_0x2ac3f8;
    r12 = hook_or_fn_0x2ab380(v8[0], r3);
    r13 = hook_or_fn_0x2aa710(v8[0], 1, r3);
    if ((0 + 1) < r6) goto label_0x2ac398;
    r14 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r14) goto label_0x2ac394;
    if (stack_chk_guard != v8) goto label_0x2ac458;
    return r3;
    if (stack_chk_guard != v8) goto label_0x2ac458;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x2ac45c, v30, &local_0x48);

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
    r1 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEDanmakuConfigSettingManager"), @selector(sharedInstance), arg2, arg3);
    if (!(r1 & 1)) goto label_0x2ac51c;
    r2 = DYMsg(DYCallSDK(NSClassFromString, @"AWEDanmakuConfigSettingManager"), @selector(sharedInstance));
    r3 = DYCallSDK(objc_opt_respondsToSelector, r2, @selector(verticalStylesInfo), arg2, arg3);
    if (!(r3 & 1)) goto label_0x2ac518;
    r4 = DYMsg(r2, @selector(verticalStylesInfo));
    r5 = DYCallSDK(objc_opt_respondsToSelector, r4, @selector(danmakuAlpha), arg2, arg3);
    if (!(r5 & 1)) goto label_0x2ac514;
    r6 = DYMsg(r4, @selector(danmakuAlpha));

label_0x2ac51c: ;
    return v0;

label_0x2ac514: ;
label_0x2ac518: ;
    return (DYVal)DYVal();
}

// [0x2b24e8..0x2b250c]
DYVal hook_or_fn_0x2b24e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(closeGiftDetails));
    return *(arg0 + 0x20);
}

// [0x2b250c..0x2b2540]
DYVal hook_or_fn_0x2b250c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(giftDetail));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    return *(arg0 + 0x20);
}

// [0x2b2540..0x2b2564]
DYVal hook_or_fn_0x2b2540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(toggleTeam:), arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x2b2564..0x2b26dc]
DYVal hook_or_fn_0x2b2564(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v0, v3;
    r1 = DYMsg(arg0[0x20], @selector(table));
    r2 = DYMsg(r1, @selector(beginUpdates));
    r3 = DYMsg(arg0[0x20], @selector(table));
    r4 = DYMsg(r3, @selector(endUpdates));
    r5 = DYMsg(arg0[0x20], @selector(table));
    r6 = DYMsg(r5, @selector(layoutIfNeeded));
    r7 = DYMsg(arg0[0x20], @selector(table));
    r8 = DYMsg(r7, @selector(isDragging));
    if (!(r8 & 1)) goto label_0x2b25f0;

label_0x2b25e4: ;
    return r7;

label_0x2b25f0: ;
    r9 = DYMsg(arg0[0x20], @selector(table));
    r10 = DYMsg(r9, @selector(isDecelerating));
    if ((r10 & 1)) goto label_0x2b26d4;
    if (!arg0[0x28]) goto label_0x2b2648;
    r11 = DYMsg(arg0[0x20], @selector(table));
    r12 = DYMsg(r11, @selector(rectForRowAtIndexPath:), arg0[0x28]);
    r13 = DYCallSDK(CGRectGetMinY, r12, arg0[0x28]);
    goto label_0x2b264c;

label_0x2b2648: ;

label_0x2b264c: ;
    r14 = DYMsg(arg0[0x20], @selector(table));
    r15 = DYMsg(r14, @selector(contentSize));
    r16 = DYMsg(arg0[0x20], @selector(table));
    r17 = DYMsg(r16, @selector(bounds));
    r18 = DYMsg(arg0[0x20], @selector(table));
    r19 = DYMsg(r18, @selector(contentOffset));
    if (0.0 <= 0.5) goto label_0x2b26d4;
    r20 = DYMsg(arg0[0x20], @selector(table));
    r21 = DYMsg(r20, @selector(setContentOffset:animated:), 0, v3);
    goto label_0x2b25e4;

label_0x2b26d4: ;
    return v0;
}

// [0x2b26dc..0x2b2798]
DYVal hook_or_fn_0x2b26dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(arg0[0x20], @selector(table));
    r2 = DYMsg(r1, @selector(reloadData));
    r3 = DYMsg(arg0[0x20], @selector(table));
    r4 = DYMsg(r3, @selector(layoutIfNeeded));
    r5 = DYMsg(arg0[0x20], @selector(table));
    r6 = DYMsg(arg0[0x20], @selector(table));
    r7 = DYMsg(r6, @selector(contentSize));
    r8 = DYMsg(arg0[0x20], @selector(table));
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYMsg(r5, @selector(setContentOffset:animated:), 0, arg3);
    return r5;
}

// [0x2b2798..0x2b27d4]
DYVal hook_or_fn_0x2b2798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(valid));
    if (!r1) goto label_0x2b27cc;
    r2 = DYMsg(*(arg0 + 0x20), @selector(scheduleRender));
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
    r1 = DYMsg(*(arg0 + 0x28), @selector(valid));
    if (!(r1 & 1)) goto label_0x2b28d8;
    r2 = DYMsg(*(arg0 + 0x28), @selector(generation));
    if (r2 != arg0[0x30]) goto label_0x2b2bc8;
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r4 = DYMsg(r3, @selector(isEqual:), arg0[0x20]);
    if (!r4) goto label_0x2b2998;
    r5 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"avatar");
    r6 = hook_or_fn_0x2a18cc(r5, arg1, @"avatar", arg3);
    r7 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"name");
    r8 = hook_or_fn_0x2a18cc(r7, arg1, @"name", arg3);
    r9 = DYMsg(r6, @selector(length));
    if (!r9) goto label_0x2b28e0;
    r10 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x90), 1);
    goto label_0x2b28e4;
    goto label_0x2b2bc8;

label_0x2b28e4: ;
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x78), (v29 - 0x88), 2);
    r12 = DYMsg(*(arg0 + 0x28), @selector(localProfiles));
    r13 = DYMsg(r12, @selector(setObject:forKeyedSubscript:), r11, arg0[0x20]);
    if (((r9 == 0) & 1)) goto label_0x2b2944;
    r14 = DYMsg(r6, @selector(length));
    if (!r14) goto label_0x2b2994;
    r15 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"name");
    r16 = DYMsg(r15, @selector(length));
    if (((r16 == 0) & 1)) goto label_0x2b2994;
    r17 = DYMsg(*(arg0 + 0x28), @selector(scheduleRender));
    goto label_0x2b2bc8;

label_0x2b2998: ;
    r18 = DYMsg(*(*(arg0 + 0x28) + 0x28), @selector(push));
    r19 = DYMsg(r18, @selector(teams));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x150, 16);
    if (!r20) goto label_0x2b2a4c;

label_0x2b29f4: ;
    if ((*DYVal(v8)) == (*&local_0x80)) goto label_0x2b2a04;
    r21 = DYCallSDK(objc_enumerationMutation, r19);

label_0x2b2a04: ;
    r22 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r23 = DYMsg(r22, @selector(isEqual:), *(arg0 + 0x28)[0x20]);
    if ((r23 & 1)) goto label_0x2b2b00;
    if ((0 + 1) < r20) goto label_0x2b29f8;
    r24 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x150, 16);
    if (r24) goto label_0x2b29f4;
    r25 = DYMsg(*(*(arg0 + 0x28) + 0x28), @selector(push));
    r26 = DYMsg(r25, @selector(seats));
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xd0, 16);
    if (!r27) goto label_0x2b2af8;

label_0x2b2aa0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2b2ab0;
    r28 = DYCallSDK(objc_enumerationMutation, r26);

label_0x2b2ab0: ;
    r29 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r30 = DYMsg(r29, @selector(isEqual:), *(arg0 + 0x28)[0x20]);
    if ((r30 & 1)) goto label_0x2b2b00;
    if ((0 + 1) < r27) goto label_0x2b2aa4;
    r31 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xd0, 16);
    if (r31) goto label_0x2b2aa0;
    goto label_0x2b2bc8;
    r32 = DYMsg(objc_getClass("DY778LAClient"), @selector(new));
    r33 = DYMsg(*(*(arg0 + 0x28) + 0x28), @selector(profileRequests));
    r34 = DYMsg(r33, @selector(setObject:forKeyedSubscript:), r32, &local_0xd0);
    r35 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xc8, &local_0xc0, 1);
    r36 = DYMsg(r32, @selector(get:params:completion:), @"room", r35, &local_0x8);
    if (stack_chk_guard != *(arg0 + 0x28)[0x30]) goto label_0x2b2be0;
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
    r1 = DYMsg(*(arg0 + 0x28), @selector(generation));
    if (r1 != arg0[0x30]) goto label_0x2b2c74;
    r2 = DYMsg(*(arg0 + 0x28), @selector(valid));
    if (!r2) goto label_0x2b2e68;
    r3 = DYMsg(*(arg0 + 0x28), @selector(profileRequests));
    r4 = DYMsg(r3, @selector(removeObjectForKey:), arg0[0x20]);
    if (!arg2) goto label_0x2b2c7c;
    goto label_0x2b2c90;

label_0x2b2c74: ;
    goto label_0x2b2e64;

label_0x2b2c7c: ;
    r5 = hook_or_fn_0x2a388c(arg1);
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"uid");
    r7 = DYMsg(r6, @selector(isEqual:), arg0[0x20]);
    if (!(r7 & 1)) goto label_0x2b2e5c;
    r8 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"live");
    r9 = DYMsg(r8, @selector(boolValue));
    if (!r9) goto label_0x2b2e60;
    r10 = DYMsg(*(arg0 + 0x28), @selector(localProfiles));
    r11 = DYMsg(r10, @selector(objectForKeyedSubscript:), arg0[0x20]);
    r12 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"name");
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x2b2d4c;
    r14 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"name");
    goto label_0x2b2d70;

label_0x2b2d4c: ;
    r15 = DYMsg(r11, @selector(objectForKeyedSubscript:), v2);
    r16 = hook_or_fn_0x2a18cc(r15);
    r17 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r18 = DYMsg(r17, @selector(count));
    if (!r18) goto label_0x2b2db4;
    r19 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"avatarURLs");
    goto label_0x2b2dd8;

label_0x2b2db4: ;
    r20 = DYMsg(r11, @selector(objectForKeyedSubscript:), v2);
    r21 = hook_or_fn_0x2a1970(r20);

label_0x2b2dd8: ;
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x38, &local_0x28, 2);
    r23 = DYMsg(*(arg0 + 0x28), @selector(localProfiles));
    r24 = DYMsg(r23, @selector(setObject:forKeyedSubscript:), r22, arg0[0x20]);
    if (r18) goto label_0x2b2e2c;
    if (r13) goto label_0x2b2e44;
    r25 = DYMsg(*(arg0 + 0x28), @selector(scheduleRender));

label_0x2b2e60: ;

label_0x2b2e64: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x2b2e7c;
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(valid));
    if (!r1) goto label_0x2b33a8;
    r2 = DYMsg(*(arg0 + 0x20), @selector(audienceGeneration));
    if (r2 != arg0[0x28]) goto label_0x2b33a8;
    r3 = DYMsg(*(arg0 + 0x20), @selector(setAudienceLoading:), 0);
    r4 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r5 = DYMsg(*(arg0 + 0x20), @selector(setAudienceUpdated:), r4);
    if (!arg2) goto label_0x2b2f78;
    r6 = DYMsg(arg2, @selector(code));
    if (r6 != 0x191) goto label_0x2b2f38;
    r7 = DYMsg(arg2, @selector(domain));
    r8 = DYMsg(r7, @selector(isEqual:), @"DY778.LiveAnalysis");
    if (!(r8 & 1)) goto label_0x2b2f38;
    goto label_0x2b2f5c;

label_0x2b2f38: ;
    r9 = DYMsg(arg2, @selector(localizedDescription));
    r10 = DYMsg(*(arg0 + 0x20), @selector(setAudienceStatus:), ((r9 == 0) ? DYVal(@"在线观众贡献榜暂不可用" ) : DYVal(r9)));
    if (!1) goto label_0x2b2f68;

label_0x2b2f68: ;
    if (r6 != 0x191) goto label_0x2b33a0;
    goto label_0x2b33a0;

label_0x2b2f78: ;
    r11 = DYMsg(*(arg0 + 0x20), @selector(anchor));
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"room");
    r13 = hook_or_fn_0x2a4b8c(arg1, r12, @"room");
    if (!(r13 & 1)) goto label_0x2b3394;
    r14 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r15 = hook_or_fn_0x2a3e50(arg1, r12, @"room");
    r16 = hook_or_fn_0x2a1934(arg1, r12, @"room");
    r17 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"data");
    r18 = hook_or_fn_0x2a1934(r17, r12, @"data");
    r19 = DYMsg(r18, @selector(objectForKeyedSubscript:), @"ranks");
    r20 = hook_or_fn_0x2a1970(r19, r12, @"ranks");
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r21) goto label_0x2b3334;

label_0x2b305c: ;

label_0x2b3060: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2b3070;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x2b3070: ;
    r23 = hook_or_fn_0x2a1934(v8[0]);
    r24 = DYMsg(r23, @selector(objectForKeyedSubscript:), @"user");
    if (r24) goto label_0x2b30b4;
    r25 = DYMsg(r23, @selector(objectForKeyedSubscript:), @"simple_user");

label_0x2b30b4: ;
    r26 = hook_or_fn_0x2a1c74();
    r27 = DYMsg(r26, @selector(mutableCopy));
    if (r24) goto label_0x2b30d0;
    r28 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"uid");
    r29 = DYMsg(r15, @selector(objectForKeyedSubscript:), r28);
    r30 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"score");
    r31 = hook_or_fn_0x2a19ac(r30, @"score");
    r32 = DYMsg(r23, @selector(objectForKeyedSubscript:), @"user");
    if (r32) goto label_0x2b3158;
    r33 = DYMsg(r23, @selector(objectForKeyedSubscript:), @"simple_user");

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
    r37 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"hidden");
    r38 = DYMsg(r37, @selector(boolValue));
    r39 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r38);
    r40 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), r39, @"hidden");
    r41 = DYMsg(r23, @selector(objectForKeyedSubscript:), @"rank");
    r42 = hook_or_fn_0x2a19ac(r41, @"rank", @"hidden");
    r43 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), r42, @"rank");
    if (!(r38 & 1)) goto label_0x2b3280;
    r44 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), @"未公开", @"contribution");
    r45 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), @"room_contribution", @"source");
    r46 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), @"房间贡献", @"sourceLabel");
    r47 = DYMsg(r23, @selector(objectForKeyedSubscript:), @"score_description");
    r48 = hook_or_fn_0x2a18cc(r47, @"score_description", @"sourceLabel");
    r49 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), r48, @"description");
    r50 = hook_or_fn_0x2a4374(r27, r48, @"description");
    goto label_0x2b32e4;
    r51 = DYMsg(r31, @selector(length));
    r52 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), ((r51 == 0) ? DYVal(@"未公开" ) : DYVal(r31)), @"contribution");
    r53 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), @"room_contribution", @"source");
    r54 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), @"房间贡献", @"sourceLabel");
    r55 = DYMsg(r23, @selector(objectForKeyedSubscript:), @"score_description");
    r56 = hook_or_fn_0x2a18cc(r55, @"score_description", @"sourceLabel");
    r57 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), r56, @"description");
    r58 = DYMsg(r14, @selector(addObject:), r27);
    r59 = DYMsg(r14, @selector(count));
    if (r59 == 0x64) goto label_0x2b3334;
    if ((0 + 1) < r21) goto label_0x2b3060;
    r60 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r60) goto label_0x2b305c;
    r61 = DYMsg(@"rank", @selector(setAudienceRows:), r14);
    r62 = DYMsg(@"rank", @selector(audienceRows));
    r63 = DYMsg(r62, @selector(count));
    r64 = DYMsg(@"rank", @selector(setAudienceStatus:), ((r63 == 0) ? DYVal(@"暂未返回在线观众" ) : DYVal(@"在线观众已更新，精确贡献随推送补全")));
    goto label_0x2b33a0;

label_0x2b3394: ;
    r65 = DYMsg(@"rank", @selector(setAudienceStatus:), @"房间数据已变化，请重新进入榜单");

label_0x2b33a0: ;
    r66 = DYMsg(@"rank", @selector(scheduleRender));
    if (stack_chk_guard != v8) goto label_0x2b33c4;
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(valid));
    if (!r1) goto label_0x2b33fc;
    r2 = DYMsg(*(arg0 + 0x20), @selector(scheduleRender));
    return *(arg0 + 0x20);

label_0x2b33fc: ;
    return v0;
}

// [0x2b3404..0x2b349c]
DYVal hook_or_fn_0x2b3404(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r1 != arg0[0x28]) goto label_0x2b348c;
    r2 = DYMsg(*(arg0 + 0x20), @selector(resolveTicket));
    if (r2 != arg0[0x30]) goto label_0x2b3488;
    r3 = DYMsg(*(arg0 + 0x20), @selector(valid));
    if (!r3) goto label_0x2b3490;
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"error");
    r5 = DYMsg(*(arg0 + 0x20), @selector(acceptRoom:error:), arg1, r4);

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
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r1 != arg0[0x28]) goto label_0x2b354c;
    r2 = DYMsg(*(arg0 + 0x20), @selector(resolveTicket));
    if (r2 != arg0[0x30]) goto label_0x2b3548;
    r3 = DYMsg(*(arg0 + 0x20), @selector(valid));
    if (!r3) goto label_0x2b3544;
    r4 = DYMsg(*(arg0 + 0x20), @selector(resolving));
    if (!r4) goto label_0x2b3558;
    r5 = DYMsg(*(arg0 + 0x20), @selector(client));
    r6 = DYMsg(r5, @selector(cancel));
    r7 = DYMsg(*(arg0 + 0x20), @selector(acceptRoom:error:), 0, @"确认房间超时，请点击重连再试");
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
    r1 = DYMsg(arg2, @selector(localizedDescription));
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    goto label_0x2b35e8;

label_0x2b35d4: ;
    r3 = hook_or_fn_0x2a388c(arg1);
    r4 = (arg0[0x20][0x10])(arg0[0x20], r3);
    if (!arg2) goto label_0x2b35fc;
    if (stack_chk_guard != stack_chk_guard) goto label_0x2b3618;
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r1 != arg0[0x28]) goto label_0x2b367c;
    r2 = DYMsg(*(arg0 + 0x20), @selector(setRenderQueued:), 0);
    r3 = DYMsg(*(arg0 + 0x20), @selector(valid));
    if (!r3) goto label_0x2b367c;
    r4 = DYMsg(*(arg0 + 0x20), @selector(render));
    return *(arg0 + 0x20);

label_0x2b367c: ;
    return v0;
}

// [0x2b3684..0x2b36c0]
DYVal hook_or_fn_0x2b3684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"id");
    r2 = DYMsg(r1, @selector(isEqual:), arg0[0x20]);
    return r2;
}

// [0x2b36c0..0x2b37cc]
DYVal hook_or_fn_0x2b36c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    r1 = DYMsg(arg0[0x20], @selector(render));
    r2 = DYMsg(arg0[0x20], @selector(table));
    r3 = DYMsg(r2, @selector(layoutIfNeeded));
    r4 = DYMsg(arg0[0x20], @selector(table));
    r5 = DYMsg(r4, @selector(rectForHeaderInSection:), arg0[0x28]);
    r6 = DYCallSDK(CGRectGetMinY, r5, v30, arg0[0x28], arg3);
    r7 = DYMsg(arg0[0x20], @selector(table));
    r8 = DYMsg(r7, @selector(adjustedContentInset));
    r9 = DYMsg(arg0[0x20], @selector(table));
    r10 = DYMsg(r9, @selector(contentSize));
    r11 = DYMsg(arg0[0x20], @selector(table));
    r12 = DYMsg(r11, @selector(bounds));
    r13 = DYMsg(arg0[0x20], @selector(table));
    r14 = DYMsg(r13, @selector(adjustedContentInset));
    r15 = DYMsg(arg0[0x20], @selector(table));
    r16 = DYMsg(r15, @selector(setContentOffset:animated:), 0, arg3);
    return r15;
}

// [0x2b37cc..0x2b37d0]
DYVal hook_or_fn_0x2b37cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(displayChanged:), arg2);
}

// [0x2b37d0..0x2b37d8]
DYVal hook_or_fn_0x2b37d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(render));
}

// [0x2b37d8..0x2b37f8]
DYVal hook_or_fn_0x2b37d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(scheduleRender));
    return *(arg0 + 0x20);
}

// [0x2b37f8..0x2b3818]
DYVal hook_or_fn_0x2b37f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(scheduleRender));
    return *(arg0 + 0x20);
}

// [0x2b3818..0x2b38d4] // Refs: NSString
DYVal hook_or_fn_0x2b3818(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2b3890;
    r3 = DYMsg(arg0, @selector(hasPrefix:), @"-");
    r4 = DYMsg(arg0, @selector(length));
    if (cond <= 0) goto label_0x2b3890;
    r5 = DYMsg(arg0, @selector(length));
    if (r3 >= r5) goto label_0x2b38a8;
    r6 = DYMsg(arg0, @selector(characterAtIndex:), r3);
    if (r6 < 48) goto label_0x2b3890;
    r7 = DYMsg(arg0, @selector(characterAtIndex:), r3);
    if (r7 <= 57) goto label_0x2b3868;
    return arg0;
    r8 = DYMsg(arg0, @selector(mutableCopy));
    r9 = DYMsg(r8, @selector(length));

label_0x2b38bc: ;
    if ((r9 - 3) <= r3) goto label_0x2b3898;
    r10 = DYMsg(r8, @selector(insertString:atIndex:), @",", (r9 - 3));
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
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x2b3934;
    r4 = DYMsg(r2, @selector(length));
    if (r4 <= 48) goto label_0x2b393c;

label_0x2b3934: ;
    goto label_0x2b3bd4;

label_0x2b393c: ;
    r5 = DYCallSDK(pthread_once, 0x88a818, &hook_or_fn_0x2b3d7c);
    r6 = DYMsg(r2, @selector(length));
    r7 = DYMsg(g_data_0x88bb88, @selector(firstMatchInString:options:range:), r2, 0, 0);
    if (!r7) goto label_0x2b3a38;
    r8 = (DYVal(&local_0x30[0x10]))(&local_0x30, 4, r2, 0);
    r9 = DYMsg(r8, @selector(isEqual:), @"万");
    if ((r9 & 1)) goto label_0x2b3a0c;
    r10 = (DYVal(&local_0x30[0x10]))(&local_0x30, 4, @"万", 0);
    r11 = DYMsg(r10, @selector(isEqual:), @"亿");
    r12 = (DYVal(&local_0x30[0x10]))(&local_0x30, 3, @"亿", 0);
    r13 = DYMsg(r12, @selector(length));
    if (r13 ls ((r11 != 0) ? DYVal(8 ) : DYVal(0))) goto label_0x2b3a40;
    goto label_0x2b3bc0;

label_0x2b3a38: ;
    goto label_0x2b3bd0;
    r14 = DYMsg(r12, @selector(length));
    r15 = DYMsg(@"00000000", @selector(substringToIndex:), (0 - r14));
    r16 = (DYVal(&local_0x30[0x10]))(&local_0x30, 2, (0 - r14));
    r17 = DYMsg(r16, @selector(stringByReplacingOccurrencesOfString:withString:), @",", @"");
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%@%@");
    r19 = hook_or_fn_0x2a19ac(r18, 2, @"%@%@%@", @"");
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x2b3b44;
    r21 = hook_or_fn_0x2b3c84(r18, 2, @"%@%@%@", @"");
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), r21);
    r23 = DYMsg(r22, @selector(stringValue));
    r24 = (DYVal(&local_0x30[0x10]))(&local_0x30, 1, r21, @"");
    r25 = DYMsg(r24, @selector(length));
    if (!r25) goto label_0x2b3b4c;
    goto label_0x2b3b88;

label_0x2b3b44: ;
    goto label_0x2b3bb8;
    r26 = (DYVal(&local_0x30[0x10]))(&local_0x30, 5);
    r27 = DYMsg(r26, @selector(length));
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
    r30 = DYMsg(r29, @selector(mutableCopy));
    r31 = DYMsg(@"1", @selector(stringByAppendingString:), r15);
    r32 = DYMsg(r31, @selector(integerValue));
    r33 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r32);
    r34 = DYMsg(r30, @selector(setObject:forKeyedSubscript:), r33, @"step");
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPKPage")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DY778LAPush"), @selector(new));
    r3 = DYMsg(self, @selector(setPush:), r2);
    r4 = DYMsg(objc_getClass("DY778LAClient"), @selector(new));
    r5 = DYMsg(self, @selector(setClient:), r4);
    r6 = DYMsg(objc_getClass("DY778LAClient"), @selector(new));
    r7 = DYMsg(self, @selector(setAudienceClient:), r6);
    r8 = DYMsg(self, @selector(heading));
    r9 = DYMsg(r8, @selector(setText:), @"本场 PK 贡献");
    r10 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r11 = DYMsg(self, @selector(setLocalProfiles:), r10);
    r12 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r13 = DYMsg(self, @selector(setLookedUp:), r12);
    r14 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r15 = DYMsg(self, @selector(setProfileRequests:), r14);
    r16 = DYMsg(self, @selector(actions));
    r17 = hook_or_fn_0x2c24e4(0, @"chevron.backward", @"返回主播榜单", self);
    r18 = DYMsg(r16, @selector(addArrangedSubview:), r17);
    r19 = hook_or_fn_0x2c24e4(@"重连", 0, @"重连这位主播的 PK", self);
    r20 = DYMsg(self, @selector(setReconnect:), r19);
    r21 = DYMsg(self, @selector(actions));
    r22 = DYMsg(self, @selector(reconnect));
    r23 = DYMsg(r21, @selector(addArrangedSubview:), r22);
    r24 = DYMsg(self, @selector(addCloseAction));
    r25 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r26 = DYMsg(self, @selector(setScoreDeadlines:), r25);
    r27 = DYMsg(objc_getClass("DY778LAPKDisclosure"), @selector(new));
    r28 = DYMsg(self, @selector(setDisclosure:), r27);
    r29 = hook_or_fn_0x29c24c(r27, 0, r27, self);
    r30 = DYMsg(self, @selector(setDisplayPreferences:), r29);
    r31 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r32 = DYMsg(r31, @selector(addObserver:selector:name:object:), self, @selector(displayChanged:), @"DYInsSparkPreferencesChangedNotification", 0);
    r33 = DYMsg(self, @selector(table));
    r34 = DYMsg(objc_getClass("DY778LAContributorCell"), @selector(class));
    r35 = DYMsg(r33, @selector(registerClass:forCellReuseIdentifier:), r34, @"contributor");
    r36 = DYMsg(self, @selector(table));
    r37 = DYMsg(objc_getClass("DY778LAStateCell"), @selector(class));
    r38 = DYMsg(r36, @selector(registerClass:forCellReuseIdentifier:), r37, @"status");
    r39 = DYMsg(objc_getClass("DY778LAStateView"), @selector(new));
    r40 = DYMsg(self, @selector(setStateView:), r39);
    r41 = DYMsg(self, @selector(stateView));
    r42 = DYMsg(self, @selector(table));
    r43 = DYMsg(r42, @selector(setBackgroundView:), r41);
    r44 = DYMsg(objc_getClass("DY778LAPKScoreView"), @selector(new));
    r45 = DYMsg(self, @selector(setScoreCard:), r44);
    r46 = DYMsg(self, @selector(table));
    r47 = DYMsg(r46, @selector(setEstimatedRowHeight:), r44);
    r48 = DYMsg(self, @selector(push));
    r49 = DYMsg(DYMsg(objc_getClass("DY778LAPKContributions"), @selector(alloc)), @selector(initWithPrimary:), r48);
    r50 = DYMsg(self, @selector(setContributions:), r49);
    *&local_0x58 = /* weak */ self;
    r51 = DYMsg(self, @selector(push));
    r52 = DYMsg(r51, @selector(setChanged:), &local_0x30);
    r53 = DYMsg(self, @selector(contributions));
    r54 = DYMsg(r53, @selector(setChanged:), &local_0x8);
    r55 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r56 = DYMsg(r55, @selector(addObserver:selector:name:object:), self, @selector(stop), DYVal(UIApplicationWillResignActiveNotification), 0);
    r57 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r58 = DYMsg(r57, @selector(addObserver:selector:name:object:), self, @selector(resume), DYVal(UIApplicationDidBecomeActiveNotification), 0);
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x2ac9c8;
    r2 = hook_or_fn_0x29c24c(r1, v30, displayChanged);
    r3 = DYMsg(self, @selector(displayPreferences));
    r4 = DYMsg(r2, @selector(isEqual:), r3);
    if ((r4 & 1)) goto label_0x2ac9c0;
    r5 = DYMsg(self, @selector(setDisplayPreferences:), r2);
    r6 = DYMsg(self, @selector(isViewLoaded));
    if (!r6) goto label_0x2ac9c0;
    r7 = DYMsg(self, @selector(valid));
    if (!r7) goto label_0x2ac9c0;
    r8 = DYMsg(self, @selector(setLayoutSignature:), 0);
    r9 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);

label_0x2ac9c0: ;
    goto label_0x2ac9ec;
    r10 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x30);

label_0x2ac9ec: ;
    return;

label_0x2ac9c8: ;
    return;
}

// [0x2ac9fc..0x2acad0]
- (void)toggleTeam:(id)toggleTeam {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x38, local_0x8;
    r1 = DYMsg(self, @selector(valid));
    if (!r1) goto label_0x2acab8;
    r2 = DYMsg(self, @selector(disclosure));
    r3 = DYMsg(r2, @selector(toggle:), toggleTeam);
    if (!r3) goto label_0x2acab8;
    r4 = DYMsg(self, @selector(displayTeams));
    r5 = DYMsg(r4, @selector(indexOfObjectPassingTest:), &local_0x38);
    if (r5 == 9223372036854775807) goto label_0x2acab4;
    r6 = DYMsg(self, @selector(setLayoutSignature:), 0);
    r7 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);

label_0x2acab8: ;
    return;

label_0x2acab4: ;
    return;
}

// [0x2acad0..0x2acb04]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPKPage")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(resume));
    return;
}

// [0x2acb04..0x2acb34]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPKPage")), @selector(viewWillDisappear:), viewWillDisappear);
    r2 = DYMsg(self, @selector(stop));
    return;
}

// [0x2acb34..0x2acbbc]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsg(self->_waitTimer, @selector(invalidate));
    r4 = DYMsg(self->_contributionTimer, @selector(invalidate));
    r5 = DYMsg(self->_contributions, @selector(stop));
    r6 = DYMsg(self->_push, @selector(close));
    r7 = DYMsg(self->_client, @selector(cancel));
    r8 = DYMsg(self->_audienceClient, @selector(cancel));
    r9 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPKPage")), @selector(dealloc));
    return;
}

// [0x2acbbc..0x2acc28]
- (BOOL)valid {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(active));
    if (!r1) goto label_0x2acc0c;
    r2 = DYMsg(self, @selector(contextValid));
    if (!r2) goto label_0x2acc14;
    r3 = DYMsg(self, @selector(contextValid));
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
    r1 = DYMsg(self, @selector(active));
    if (!(r1 & 1)) goto label_0x2acc4c;

label_0x2acc44: ;
    return;

label_0x2acc4c: ;
    r2 = DYMsg(self, @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x2acd0c;
    r4 = DYMsg(self, @selector(navigationController));
    r5 = DYMsg(r4, @selector(topViewController));
    if (r5 != self) goto label_0x2acd00;
    r6 = DYMsg(self, @selector(contextValid));
    if (!r6) goto label_0x2acd00;
    r7 = DYMsg(self, @selector(contextValid));
    (r7[0x10])(r7);
    return;
    if (!r7) goto label_0x2acc44;
    r8 = DYMsg(self, @selector(setActive:), 1);
    DYMsg(self, @selector(resolveRoom));
    return;

label_0x2acd0c: ;
    return;

label_0x2acd00: ;
    return;
}

// [0x2acd18..0x2acd78]
- (void)closeGiftDetails {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(giftDetail));
    r2 = DYMsg(r1, @selector(setClose:), 0);
    r3 = DYMsg(self, @selector(giftDetail));
    r4 = DYMsg(r3, @selector(removeFromSuperview));
    r5 = DYMsg(self, @selector(setGiftDetail:), 0);
    r6 = DYMsg(self, @selector(setGiftUser:), 0);
    DYMsg(self, @selector(setGiftAnchor:), 0);
    return;
}

// [0x2acd78..0x2acf28]
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(waitTimer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setWaitTimer:), 0);
    r4 = DYMsg(self, @selector(scoreDeadlines));
    r5 = DYMsg(r4, @selector(removeAllObjects));
    r6 = DYMsg(self, @selector(contributionTimer));
    r7 = DYMsg(r6, @selector(invalidate));
    r8 = DYMsg(self, @selector(setContributionTimer:), 0);
    r9 = DYMsg(self, @selector(contributions));
    r10 = DYMsg(r9, @selector(stop));
    r11 = DYMsg(self, @selector(closeGiftDetails));
    r12 = DYMsg(self, @selector(setActive:), 0);
    r13 = DYMsg(self, @selector(setRenderQueued:), 0);
    r14 = DYMsg(self, @selector(generation));
    r15 = DYMsg(self, @selector(setGeneration:), (r14 + 1));
    r16 = DYMsg(self, @selector(resolveTicket));
    r17 = DYMsg(self, @selector(setResolveTicket:), (r16 + 1));
    r18 = DYMsg(self, @selector(setResolving:), 0);
    r19 = DYMsg(self, @selector(setResolved:), 0);
    r20 = DYMsg(self, @selector(push));
    r21 = DYMsg(r20, @selector(close));
    r22 = DYMsg(self, @selector(client));
    r23 = DYMsg(r22, @selector(cancel));
    r24 = DYMsg(self, @selector(audienceClient));
    r25 = DYMsg(r24, @selector(cancel));
    r26 = DYMsg(self, @selector(profileRequests));
    r27 = DYMsg(r26, @selector(allValues));
    r28 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r28) goto label_0x2acee0;

label_0x2aceb4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2acec4;
    r29 = DYCallSDK(objc_enumerationMutation, r27);
    r30 = DYMsg((*DYVal(v8))[0], @selector(cancel));
    if ((0 + 1) < r28) goto label_0x2aceb8;
    r31 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r31) goto label_0x2aceb4;
    r32 = DYMsg(self, @selector(profileRequests));
    r33 = DYMsg(r32, @selector(removeAllObjects));
    r34 = DYMsg(self, @selector(lookedUp));
    r35 = DYMsg(r34, @selector(removeAllObjects));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2acf24;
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
    r1 = DYMsg(self, @selector(valid));
    if (!r1) goto label_0x2acf9c;
    r2 = DYMsg(self, @selector(renderQueued));
    if ((r2 & 1)) goto label_0x2acf9c;
    r3 = DYMsg(self, @selector(setRenderQueued:), 1);
    r4 = DYMsg(self, @selector(generation));
    *(v29 - 0x28) = /* weak */ self;
    r5 = DYCallSDK(dispatch_time, 0, 0x3b9aca00, 1);
    r6 = DYCallSDK(dispatch_after, r5, dispatch_main_q, &local_0x8);

label_0x2acf9c: ;
    return;
}

// [0x2acfa4..0x2acfd8]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPKPage")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(layoutScoreSummary));
    return;
}

// [0x2acfd8..0x2ad1c4]
- (void)layoutScoreSummary {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v2, v3, v30, v4;
    double d10 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(displaySeats));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x2ad0fc;
    r3 = hook_or_fn_0x29c0fc(@"pkSummary", v30);
    if (!(r3 & 1)) goto label_0x2ad100;
    r4 = DYMsg(self, @selector(table));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5, v30);
    if (d8 > 1) goto label_0x2ad144;
    r7 = DYMsg(self, @selector(scoreCard));
    r8 = DYMsg(r7, @selector(systemLayoutSizeFittingSize:withHorizontalFittingPriority:verticalFittingPriority:), v2, v3, v4);
    r9 = DYMsg(self, @selector(table));
    r10 = DYMsg(r9, @selector(tableHeaderView));
    r11 = DYMsg(self, @selector(scoreCard));
    if (r10 != r11) goto label_0x2ad0c0;
    r12 = DYMsg(self, @selector(scoreCard));
    r13 = DYMsg(r12, @selector(frame));
    if (1 <= 0.5) goto label_0x2ad18c;

label_0x2ad0cc: ;
    r14 = DYMsg(self, @selector(scoreCard));
    r15 = DYMsg(r14, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r16 = DYMsg(self, @selector(scoreCard));
    goto label_0x2ad164;

label_0x2ad100: ;
    r17 = DYMsg(self, @selector(table));
    r18 = DYMsg(r17, @selector(tableHeaderView));
    r19 = DYMsg(self, @selector(scoreCard));
    if (r18 == r19) goto label_0x2ad14c;

label_0x2ad144: ;
    return;
    r20 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 1, 0.01));
    r21 = DYMsg(self, @selector(table));
    r22 = DYMsg(r21, @selector(setTableHeaderView:), r20);
    return;

label_0x2ad18c: ;
    r23 = DYMsg(r21, @selector(scoreCard));
    r24 = DYMsg(r23, @selector(frame));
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
    r1 = DYMsg(self, @selector(navigationController));
    r2 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r1);
    r3 = DYMsg(r1, @selector(popViewControllerAnimated:), v2);
    return;
}

// [0x2ad1fc..0x2ad4a8]
- (void)acceptRoom:(id)acceptRoom error:(id)error {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v2, v30, v8;
    r1 = DYMsg(self, @selector(setResolving:), 0);
    r2 = DYMsg(self, @selector(resolveTicket));
    r3 = DYMsg(self, @selector(setResolveTicket:), (r2 + 1));
    r4 = DYMsg(error, @selector(length));
    if (!r4) goto label_0x2ad244;
    goto label_0x2ad484;
    r5 = DYMsg(acceptRoom, @selector(objectForKeyedSubscript:), @"uid");
    r6 = hook_or_fn_0x2a18cc(r5, v30, @"uid", error);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x2ad334;
    r8 = DYMsg(self, @selector(anchor));
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"uid");
    r10 = hook_or_fn_0x2a18cc(r9, v30, @"uid", error);
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x2ad328;
    r12 = DYMsg(acceptRoom, @selector(objectForKeyedSubscript:), @"uid");
    r13 = DYMsg(self, @selector(anchor));
    r14 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"uid");
    r15 = DYMsg(r12, @selector(isEqual:), r14);
    if ((r15 & 1)) goto label_0x2ad33c;
    goto label_0x2ad480;
    r16 = DYMsg(acceptRoom, @selector(objectForKeyedSubscript:), @"live");
    r17 = DYMsg(r16, @selector(boolValue));
    if (!(r17 & 1)) goto label_0x2ad474;
    r18 = DYMsg(acceptRoom, @selector(objectForKeyedSubscript:), @"room");
    r19 = hook_or_fn_0x2a19ac(r18, v30, @"room", error);
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x2ad478;
    r21 = DYMsg(self, @selector(anchor));
    r22 = DYMsg(r21, @selector(mutableCopy));
    r23 = DYMsg(@[@"room", @"uid", @"sec", @"name", @"checked", @"live"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r23) goto label_0x2ad444;

label_0x2ad3d0: ;
    if ((*DYVal(v8)) == (*DYVal(r15))) goto label_0x2ad3e0;
    r24 = DYCallSDK(objc_enumerationMutation, @[@"room", @"uid", @"sec", @"name", @"checked", @"live"]);
    r25 = DYMsg(acceptRoom, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r26 = hook_or_fn_0x2a18cc(r25, (*DYVal(v8))[0]);
    r27 = DYMsg(r26, @selector(length));
    if (!r27) goto label_0x2ad430;
    r28 = DYMsg(acceptRoom, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r29 = DYMsg(r22, @selector(setObject:forKeyedSubscript:), r28, (*DYVal(v8))[0]);
    if ((0 + 1) < r23) goto label_0x2ad3d4;
    r30 = DYMsg(@[@"room", @"uid", @"sec", @"name", @"checked", @"live"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r30) goto label_0x2ad3d0;

label_0x2ad444: ;
    r31 = DYMsg(r8, @selector(setAnchor:), r22);
    r32 = DYMsg(r8, @selector(setResolved:), 1);
    r33 = DYMsg(r8, @selector(setRoomStatus:), 0);
    r34 = DYMsg(r8, @selector(connect));
    goto label_0x2ad48c;

label_0x2ad478: ;

label_0x2ad480: ;

label_0x2ad484: ;
    r35 = DYMsg(v0, @selector(setRoomStatus:), v2);
    r36 = DYMsg((0 + 1), @selector(render));
    if (stack_chk_guard != v8) goto label_0x2ad4a4;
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
    r1 = DYMsg(self, @selector(valid));
    if (!r1) goto label_0x2ad85c;
    r2 = DYMsg(self, @selector(resolving));
    if ((r2 & 1)) goto label_0x2ad85c;
    r3 = DYMsg(self, @selector(anchor));
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"room");
    r5 = hook_or_fn_0x2a1c1c(r4, v30, @"room");
    r6 = DYMsg(self, @selector(anchor));
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"uid");
    r8 = hook_or_fn_0x2a1c1c(r7, v30, @"uid");
    if (!r5) goto label_0x2ad5c0;
    if (!r8) goto label_0x2ad5c0;
    r9 = DYMsg(self, @selector(anchor));
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"live");
    if (!r10) goto label_0x2ad770;
    r11 = DYMsg(self, @selector(anchor));
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"live");
    r13 = DYMsg(r12, @selector(boolValue));
    if ((r13 & 1)) goto label_0x2ad774;

label_0x2ad5c0: ;
    r14 = DYMsg(self, @selector(anchor));
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"sec");
    r16 = hook_or_fn_0x2a18cc(r15, @"sec");
    r17 = DYMsg(r16, @selector(length));
    if (r5) goto label_0x2ad628;
    if (r17) goto label_0x2ad628;
    if (r8) goto label_0x2ad628;
    r18 = DYMsg(self, @selector(setRoomStatus:), @"缺少主播与房间标识");
    r19 = DYMsg(self, @selector(render));
    goto label_0x2ad850;

label_0x2ad628: ;
    r20 = DYMsg(self, @selector(setRoomStatus:), @"正在确认主播房间…");
    r21 = DYMsg(self, @selector(setResolving:), 1);
    r22 = DYMsg(self, @selector(render));
    r23 = DYMsg(self, @selector(generation));
    r24 = DYMsg(self, @selector(resolveTicket));
    r25 = DYMsg(self, @selector(setResolveTicket:), (r24 + 1));
    *&local_0x98 = /* weak */ self;
    r26 = DYCallSDK(dispatch_time, 0, 0x342770c00, (r24 + 1));
    r27 = DYCallSDK(dispatch_after, r26, dispatch_main_q, &local_0x28);
    r28 = DYMsg(r16, @selector(length));
    if (!r28) goto label_0x2ad734;
    r29 = DYMsg(self, @selector(joinRoom));
    if (!r29) goto label_0x2ad734;
    r30 = DYMsg(self, @selector(joinRoom));
    r31 = (r30[0x10])(r30, r16, &local_0x60);
    if ((r31 & 1)) goto label_0x2ad840;

label_0x2ad734: ;
    if (!r5) goto label_0x2ad790;
    r32 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x78), (v29 - 0x80), 1);
    goto label_0x2ad7e8;
    r33 = DYMsg(self, @selector(setResolved:), 1);
    r34 = DYMsg(self, @selector(setRoomStatus:), 0);
    r35 = DYMsg(self, @selector(connect));
    goto label_0x2ad854;
    r36 = DYMsg(r16, @selector(length));
    if (!r36) goto label_0x2ad7bc;
    r37 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x88), (v29 - 0x90), 1);
    goto label_0x2ad7e8;

label_0x2ad7bc: ;
    r38 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x98), &local_0xa0, 1);

label_0x2ad7e8: ;
    r39 = DYMsg(self, @selector(client));
    r40 = DYMsg(r39, @selector(get:params:completion:), ((r5 != 0) ? DYVal(@"room-detail" ) : DYVal(@"room")), v0, &local_0x0);
    if (stack_chk_guard != &local_0x60) goto label_0x2ad86c;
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
    r1 = DYMsg(self, @selector(push));
    r2 = DYMsg(r1, @selector(connecting));
    if (!r2) goto label_0x2ad8e8;
    r3 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r4 = DYMsg(r3, @selector(systemUptime));
    r5 = DYMsg(self, @selector(initialDeadline));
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
    r1 = DYMsg(self, @selector(valid));
    if (!r1) goto label_0x2adaec;
    r2 = DYMsg(self, @selector(resolving));
    if ((r2 & 1)) goto label_0x2adaec;
    r3 = DYMsg(self, @selector(waitingForConnection));
    if ((r3 & 1)) goto label_0x2adaec;
    r4 = DYMsg(self, @selector(resolved));
    if (!(r4 & 1)) goto label_0x2adaf4;
    r5 = DYMsg(self, @selector(closeGiftDetails));
    r6 = DYMsg(self, @selector(generation));
    r7 = DYMsg(self, @selector(setGeneration:), (r6 + 1));
    r8 = DYMsg(self, @selector(setRenderQueued:), 0);
    r9 = DYMsg(self, @selector(setDisplayBattle:), 0);
    r10 = DYMsg(self, @selector(setRoomStatus:), 0);
    r11 = DYMsg(self, @selector(scoreDeadlines));
    r12 = DYMsg(r11, @selector(removeAllObjects));
    r13 = DYMsg(self, @selector(audienceGeneration));
    r14 = DYMsg(self, @selector(setAudienceGeneration:), (r13 + 1));
    r15 = DYMsg(self, @selector(audienceClient));
    r16 = DYMsg(r15, @selector(cancel));
    r17 = DYMsg(self, @selector(setAudienceRequested:), 0);
    r18 = DYMsg(self, @selector(setAudienceLoading:), 0);
    r19 = DYMsg(self, @selector(setAudienceRows:), 0);
    r20 = DYMsg(self, @selector(setAudienceStatus:), 0);
    r21 = DYMsg(self, @selector(setAudienceUpdated:), 0);
    r22 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r23 = DYMsg(r22, @selector(systemUptime));
    r24 = DYMsg(self, @selector(setRosterDeadline:), 0);
    r25 = DYMsg(self, @selector(rosterDeadline));
    r26 = DYMsg(self, @selector(setInitialDeadline:), 0);
    r27 = DYMsg(self, @selector(push));
    r28 = DYMsg(self, @selector(anchor));
    r29 = DYMsg(r28, @selector(objectForKeyedSubscript:), @"room");
    r30 = hook_or_fn_0x2a18cc(r29, v30, @"room");
    r31 = DYMsg(r27, @selector(connectRoom:), r30);
    r32 = DYMsg(self, @selector(contributions));
    r33 = DYMsg(r32, @selector(retry));
    r34 = DYMsg(self, @selector(contributionTimer));
    r35 = DYMsg(r34, @selector(invalidate));
    *&local_0x28 = /* weak */ self;
    r36 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, &local_0x0, v4);
    r37 = DYMsg(self, @selector(setContributionTimer:), r36);
    r38 = DYMsg(self, @selector(loadAudience));
    r39 = DYMsg(self, @selector(render));

label_0x2adaec: ;
    return;

label_0x2adaf4: ;
    DYMsg(self, @selector(resolveRoom));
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
    r1 = DYMsg(self, @selector(audienceRequested));
    if ((r1 & 1)) goto label_0x2add9c;
    r2 = DYMsg(self, @selector(valid));
    if (!r2) goto label_0x2add9c;
    r3 = DYMsg(self, @selector(anchor));
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"uid");
    r5 = hook_or_fn_0x2a1c1c(r4, v30, @"uid");
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x2add9c;
    r7 = DYMsg(self, @selector(setAudienceRequested:), 1);
    r8 = DYMsg(self, @selector(setAudienceLoading:), 1);
    r9 = DYMsg(self, @selector(setAudienceStatus:), @"正在读取在线观众…");
    r10 = DYMsg(self, @selector(audienceGeneration));
    r11 = DYMsg(self, @selector(setAudienceGeneration:), (r10 + 1));
    *&local_0x48 = /* weak */ self;
    r12 = DYMsg(self, @selector(audienceClient));
    r13 = DYMsg(self, @selector(anchor));
    r14 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"room");
    r15 = hook_or_fn_0x2a18cc(r14, self, @"room");
    r16 = DYMsg(self, @selector(anchor));
    r17 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"uid");
    r18 = hook_or_fn_0x2a18cc(r17, self, @"uid");
    r19 = DYMsg(self, @selector(anchor));
    r20 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"sec");
    r21 = hook_or_fn_0x2a18cc(r20, self, @"sec");
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x80, &local_0x50, 6);
    r23 = DYMsg(r12, @selector(get:params:completion:), @"audience", r22, &local_0x18);
    if (stack_chk_guard != &local_0x18) goto label_0x2addac;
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
    r1 = DYMsg(readLocalProfile, @selector(length));
    if (!r1) goto label_0x2adf80;
    r2 = DYMsg(self, @selector(lookedUp));
    r3 = DYMsg(r2, @selector(containsObject:), readLocalProfile);
    if (!r3) goto label_0x2ade18;
    goto label_0x2adf80;

label_0x2ade18: ;
    r4 = DYMsg(self, @selector(lookedUp));
    r5 = DYMsg(r4, @selector(count));
    if (r5 > 31) goto label_0x2adf80;
    r6 = DYMsg(self, @selector(lookedUp));
    r7 = DYMsg(r6, @selector(addObject:), readLocalProfile);
    *&local_0x38 = /* weak */ self;
    r8 = DYMsg(self, @selector(generation));
    r9 = hook_or_fn_0x191df0(r8, self, readLocalProfile);
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x2adf38;
    r11 = DYMsg(readLocalProfile, @selector(length));
    if (!r11) goto label_0x2adf38;
    r12 = hook_or_fn_0x211e74(r11, &local_0x38, readLocalProfile);
    if (g_data_0x88e1c8 != -1) goto label_0x2adf8c;

label_0x2adedc: ;
    r13 = DYCallSDK(dispatch_async, g_data_0x88e1c0, &local_0x40);
    goto label_0x2adf60;

label_0x2adf38: ;
    r14 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x40);
    return;

label_0x2adf8c: ;
    r15 = DYCallSDK(dispatch_once, 0x88e1c8, __global_block_0x214208);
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
    r1 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r2 = DYMsg(r1, @selector(systemUptime));
    r3 = DYMsg(self, @selector(initialDeadline));
    r4 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r5 = DYMsg(r4, @selector(systemUptime));
    if (d9 <= d0) goto label_0x2ae02c;
    r6 = DYMsg(self, @selector(initialDeadline));
    goto label_0x2ae030;
    r7 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r8 = DYMsg(self, @selector(push));
    r9 = DYMsg(r8, @selector(receiving));
    if (!r9) goto label_0x2ae2f8;
    r10 = DYMsg(self, @selector(displayTeams));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0x100), 16);
    if (!r11) goto label_0x2ae2f0;

label_0x2ae094: ;

label_0x2ae098: ;
    if ((*DYVal(v8)) == (*DYVal(r11))) goto label_0x2ae0b0;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x2ae0b0: ;
    r13 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"members");
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x100, 16);
    if (!r14) goto label_0x2ae27c;

label_0x2ae0ec: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2ae0fc;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x2ae0fc: ;
    r16 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"contribution");
    r17 = hook_or_fn_0x2a19ac(r16, @"contribution");
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x2ae140;
    goto label_0x2ae188;

label_0x2ae140: ;
    r19 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"contribution");
    r20 = hook_or_fn_0x2a1ab4(r19, @"contribution");
    r21 = DYMsg(r20, @selector(length));
    if ((r21 == 0)) goto label_0x2ae194;
    if ((0 + 1) < r14) goto label_0x2ae0f0;
    goto label_0x2ae268;

label_0x2ae194: ;
    r22 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"id");
    r23 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r24 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xf0, 2);
    r25 = DYMsg(self, @selector(scoreDeadlines));
    r26 = DYMsg(r25, @selector(objectForKeyedSubscript:), r24);
    if (!r26) goto label_0x2ae220;
    goto label_0x2ae23c;

label_0x2ae220: ;
    r27 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r28 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r27, r24);
    r29 = DYMsg(r27, @selector(doubleValue));
    if (d0 <= d8) goto label_0x2ae134;
    r30 = DYMsg(r27, @selector(doubleValue));
    goto label_0x2ae134;

label_0x2ae268: ;
    r31 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x100, 16);
    if (r31) goto label_0x2ae0ec;
    r32 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"members");
    r33 = DYMsg(r32, @selector(count));
    if (!r33) goto label_0x2ae2a4;
    goto label_0x2ae2cc;

label_0x2ae2a4: ;
    r34 = DYMsg(self, @selector(rosterDeadline));
    if (!(d0 > d8)) goto label_0x2ae2cc;
    r35 = DYMsg(self, @selector(rosterDeadline));

label_0x2ae2cc: ;
    if ((v10 + 1) < v8) goto label_0x2ae098;
    r36 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0x100), 16);
    if (r36) goto label_0x2ae094;

label_0x2ae2f8: ;
    r37 = DYMsg(self, @selector(setScoreDeadlines:), r7);
    r38 = DYMsg(self, @selector(waitTimer));
    r39 = DYMsg(r38, @selector(invalidate));
    r40 = DYMsg(self, @selector(setWaitTimer:), 0);
    if (d9 == 1.79769e+308) goto label_0x2ae3ac;
    *&local_0x68 = /* weak */ self;
    r41 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 0, &local_0x40, v4);
    r42 = DYMsg(self, @selector(setWaitTimer:), r41);
    if (stack_chk_guard != 0x5c0000) goto label_0x2ae3c4;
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
    r1 = DYMsg(self, @selector(push));
    r2 = DYMsg(r1, @selector(seats));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x2ae434;
    goto label_0x2ae45c;

label_0x2ae434: ;
    r4 = DYMsg(self, @selector(push));
    r5 = DYMsg(r4, @selector(battleFinished));
    if ((r5 & 1)) goto label_0x2ae49c;

label_0x2ae45c: ;
    r6 = DYMsg(self, @selector(push));
    r7 = DYMsg(r6, @selector(seats));
    r8 = DYMsg(r7, @selector(copy));
    r9 = DYMsg(self, @selector(setDisplaySeats:), ((r8 == 0) ? DYVal(NSArray0__struct ) : DYVal(r8)));

label_0x2ae49c: ;
    r10 = DYMsg(self, @selector(push));
    r11 = DYMsg(r10, @selector(battle));
    r12 = DYMsg(self, @selector(push));
    r13 = DYMsg(r12, @selector(battleFinished));
    r14 = DYMsg(self, @selector(initialDeadline));
    if (d0 <= 0.0) goto label_0x2ae51c;
    r15 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r16 = DYMsg(r15, @selector(systemUptime));
    r17 = DYMsg(self, @selector(initialDeadline));
    goto label_0x2ae520;

label_0x2ae51c: ;

label_0x2ae520: ;
    r18 = DYMsg(self, @selector(displayBattle));
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x2ae540;
    r20 = DYMsg(r11, @selector(length));
    if (!r20) goto label_0x2ae698;

label_0x2ae544: ;
    r21 = DYMsg(self, @selector(roomStatus));
    if (r21) goto label_0x2ae574;
    r22 = DYMsg(self, @selector(resolving));
    if (!(v8 & 1)) goto label_0x2ae6f4;

label_0x2ae57c: ;
    r23 = DYMsg(self, @selector(setShowAudience:), v2);
    if (0) goto label_0x2ae680;
    if (0) goto label_0x2ae688;

label_0x2ae58c: ;
    if (!0) goto label_0x2ae598;
    r24 = DYMsg(r11, @selector(length));
    if (!r24) goto label_0x2ae60c;
    r25 = DYMsg(self, @selector(displayBattle));
    r26 = DYMsg(r11, @selector(isEqual:), r25);
    if ((r26 & 1)) goto label_0x2ae60c;
    r27 = DYMsg(self, @selector(scoreDeadlines));
    r28 = DYMsg(r27, @selector(removeAllObjects));
    r29 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r30 = DYMsg(r29, @selector(systemUptime));
    r31 = DYMsg(self, @selector(setRosterDeadline:), r25);

label_0x2ae60c: ;
    r32 = DYMsg(self, @selector(displayBattle));
    r33 = DYMsg(r32, @selector(length));
    if (r33) goto label_0x2ae62c;
    r34 = DYMsg(r11, @selector(length));
    if (!r34) goto label_0x2ae734;

label_0x2ae62c: ;
    r35 = DYMsg(self, @selector(displayBattle));
    r36 = DYMsg(r35, @selector(isEqual:), r11);
    if ((r36 & 1)) goto label_0x2ae738;
    r37 = DYMsg(self, @selector(displayBattle));
    r38 = DYMsg(r37, @selector(length));
    if (!r38) goto label_0x2ae678;
    r39 = DYMsg(r11, @selector(length));
    if (!((r39 == 0) & 1)) goto label_0x2ae770;

label_0x2ae678: ;
    goto label_0x2ae73c;
    if (!0) goto label_0x2ae58c;
    if (self) goto label_0x2ae590;
    goto label_0x2ae598;
    if ((r13 & 1)) goto label_0x2ae544;
    r40 = DYMsg(0, @selector(audienceGeneration));
    r41 = DYMsg(0, @selector(setAudienceGeneration:), (r40 + 1));
    r42 = DYMsg(0, @selector(audienceClient));
    r43 = DYMsg(r42, @selector(cancel));
    r44 = DYMsg(0, @selector(setAudienceRequested:), 0);
    r45 = DYMsg(0, @selector(setAudienceLoading:), 0);
    r46 = DYMsg(0, @selector(setAudienceRows:), 0);
    r47 = DYMsg(0, @selector(setAudienceStatus:), 0);
    r48 = DYMsg(0, @selector(setAudienceUpdated:), 0);
    goto label_0x2ae544;

label_0x2ae6f4: ;
    r49 = DYMsg(0, @selector(push));
    r50 = DYMsg(r49, @selector(seats));
    r51 = DYMsg(r50, @selector(count));
    if (r51) goto label_0x2ae724;
    r52 = DYMsg(r11, @selector(length));
    if (!r52) goto label_0x2b0a64;
    goto label_0x2ae57c;

label_0x2ae738: ;

label_0x2ae73c: ;
    r53 = DYMsg(1, @selector(displayFinished));
    if (!(1 & 1)) goto label_0x2ae760;
    if (r49) goto label_0x2ae778;
    goto label_0x2ae780;
    if ((r49 & 1)) goto label_0x2ae778;
    goto label_0x2ae780;

label_0x2ae778: ;
    r54 = DYMsg(1, @selector(closeGiftDetails));
    r55 = DYMsg(1, @selector(setDisplayBattle:), r50);
    r56 = DYMsg(1, @selector(setDisplayFinished:), r13);
    r57 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r58 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    r59 = DYMsg(1, @selector(push));
    r60 = DYMsg(r59, @selector(teams));
    r61 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x2a0, &local_0x790, 16);
    if (!r61) goto label_0x2ae878;

label_0x2ae814: ;

label_0x2ae818: ;
    if ((*DYVal(v8)) == (*&local_0x120)) goto label_0x2ae828;
    r62 = DYCallSDK(objc_enumerationMutation, r60);

label_0x2ae828: ;
    r63 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r64 = hook_or_fn_0x2a1c1c(r63, @"id");
    if (!r64) goto label_0x2ae858;
    r65 = DYMsg(r58, @selector(addObject:), r64);
    if ((0 + 1) < r61) goto label_0x2ae818;
    r66 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x2a0, &local_0x790, 16);
    if (r66) goto label_0x2ae814;
    r67 = DYMsg(1, @selector(push));
    r68 = DYMsg(r67, @selector(seats));
    r69 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x710, 16);
    if (!r69) goto label_0x2ae934;

label_0x2ae8d0: ;

label_0x2ae8d4: ;
    if ((*DYVal(v8)) == (*&local_0x120)) goto label_0x2ae8e4;
    r70 = DYCallSDK(objc_enumerationMutation, r68);

label_0x2ae8e4: ;
    r71 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r72 = hook_or_fn_0x2a1c1c(r71, @"uid");
    if (!r72) goto label_0x2ae914;
    r73 = DYMsg(r58, @selector(addObject:), r72);
    if ((0 + 1) < r69) goto label_0x2ae8d4;
    r74 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x710, 16);
    if (r74) goto label_0x2ae8d0;
    r75 = DYMsg(r58, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x690, 16);
    if (!r75) goto label_0x2aec40;

label_0x2ae978: ;

label_0x2ae980: ;
    if ((*DYVal(v8)) == (*&local_0x120)) goto label_0x2ae990;
    r76 = DYCallSDK(objc_enumerationMutation, r58);

label_0x2ae990: ;
    if (!v8[0]) goto label_0x2aec24;
    r77 = DYMsg(1, @selector(anchor));
    r78 = DYMsg(r77, @selector(objectForKeyedSubscript:), @"uid");
    r79 = DYMsg(v8[0], @selector(isEqual:), r78);
    if ((r79 & 1)) goto label_0x2aec24;
    r80 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r81 = DYMsg(1, @selector(push));
    r82 = DYMsg(r81, @selector(profiles));
    r83 = DYMsg(1, @selector(knownProfiles));
    r84 = DYMsg(1, @selector(localProfiles));
    r85 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x5f8, 3);
    r86 = DYMsg(r85, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x610, 16);
    if (!r86) goto label_0x2aebbc;

label_0x2aea98: ;

label_0x2aea9c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2aeaac;
    r87 = DYCallSDK(objc_enumerationMutation, r85);

label_0x2aeaac: ;
    r88 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    r89 = DYMsg(r80, @selector(objectForKeyedSubscript:), @"name");
    r90 = DYMsg(r89, @selector(length));
    if (r90) goto label_0x2aeb20;
    r91 = DYMsg(r88, @selector(objectForKeyedSubscript:), @"name");
    r92 = DYMsg(r91, @selector(length));
    if (!r92) goto label_0x2aeb24;
    r93 = DYMsg(r88, @selector(objectForKeyedSubscript:), @"name");
    r94 = DYMsg(r80, @selector(setObject:forKeyedSubscript:), r93, @"name");

label_0x2aeb24: ;
    r95 = DYMsg(r80, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r96 = DYMsg(r95, @selector(count));
    if (!r96) goto label_0x2aeb50;
    goto label_0x2aeb98;
    r97 = DYMsg(r88, @selector(objectForKeyedSubscript:), @"name");
    r98 = DYMsg(r97, @selector(count));
    if (!r98) goto label_0x2aeb9c;
    r99 = DYMsg(r88, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r100 = DYMsg(r80, @selector(setObject:forKeyedSubscript:), r99, @"avatarURLs");
    if ((0 + 1) < r86) goto label_0x2aea9c;
    r101 = DYMsg(r85, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x610, 16);
    if (r101) goto label_0x2aea98;
    r102 = DYMsg(r80, @selector(objectForKeyedSubscript:), @"name");
    r103 = DYMsg(r102, @selector(length));
    if (!r103) goto label_0x2aec04;
    r104 = DYMsg(r80, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r105 = DYMsg(r104, @selector(count));
    if (!r105) goto label_0x2aec0c;
    goto label_0x2aec14;
    r106 = DYMsg(r85, @selector(readLocalProfile:), v8[0]);
    r107 = DYMsg(r57, @selector(setObject:forKeyedSubscript:), r80, v8[0]);
    if (((0 + 1) + 1) < r75) goto label_0x2ae980;
    r108 = DYMsg(r58, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x690, 16);
    if (r108) goto label_0x2ae978;
    r109 = DYMsg(r85, @selector(contributions));
    r110 = DYMsg(r85, @selector(anchor));
    r111 = DYMsg(r109, @selector(teamsForAnchor:profiles:), r110, r57);
    r112 = DYMsg(r85, @selector(showAudience));
    if (!r112) goto label_0x2af514;
    r113 = DYMsg(r85, @selector(audienceRequested));
    if ((r113 & 1)) goto label_0x2aeca0;
    r114 = DYMsg(r85, @selector(loadAudience));

label_0x2aeca0: ;
    r115 = DYMsg(r85, @selector(audienceRows));
    r116 = DYMsg(r85, @selector(push));
    r117 = DYMsg(r116, @selector(audienceScores));
    r118 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r119 = hook_or_fn_0x2a1970(r115);
    r120 = DYMsg(r119, @selector(countByEnumeratingWithState:objects:count:), &local_0x910, (v29 - 0xf8), 16);
    if (!r120) goto label_0x2aee20;

label_0x2aed38: ;

label_0x2aed3c: ;
    if ((*DYVal(v8)) == (*&local_0x120)) goto label_0x2aed4c;
    r121 = DYCallSDK(objc_enumerationMutation, r119);

label_0x2aed4c: ;
    r122 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r123 = hook_or_fn_0x2a1c1c(r122, @"uid");
    if (!r123) goto label_0x2aee00;
    r124 = DYMsg(r118, @selector(objectForKeyedSubscript:), r123);
    if (!r124) goto label_0x2aedb0;
    r125 = DYMsg(r118, @selector(objectForKeyedSubscript:), r123);
    r126 = hook_or_fn_0x2a4374(r125, r123);
    goto label_0x2aedfc;
    r127 = DYMsg(r125, @selector(mutableCopy));
    r128 = DYMsg(r127, @selector(setObject:forKeyedSubscript:), r123, @"uid");
    r129 = DYMsg(r127, @selector(objectForKeyedSubscript:), @"hidden");
    r130 = DYMsg(r129, @selector(boolValue));
    if (!(r130 & 1)) goto label_0x2aeddc;
    goto label_0x2aede8;
    r131 = hook_or_fn_0x2a42bc(r127, @"hidden", @"uid");
    if (!(r131 & 1)) goto label_0x2aedf0;

label_0x2aede8: ;
    r132 = hook_or_fn_0x2a4374(r127);

label_0x2aedf0: ;
    r133 = DYMsg(r118, @selector(setObject:forKeyedSubscript:), r127, r123);
    if ((0 + 1) < r120) goto label_0x2aed3c;
    r134 = DYMsg(r119, @selector(countByEnumeratingWithState:objects:count:), &local_0x910, (v29 - 0xf8), 16);
    if (r134) goto label_0x2aed38;
    r135 = DYMsg(r117, @selector(countByEnumeratingWithState:objects:count:), &local_0x320, &local_0x890, 16);
    if (!r135) goto label_0x2af2b8;

label_0x2aee68: ;

label_0x2aee70: ;
    if ((*DYVal(v8)) == (*&local_0x120)) goto label_0x2aee80;
    r136 = DYCallSDK(objc_enumerationMutation, r117);

label_0x2aee80: ;
    r137 = DYMsg(r117, @selector(objectForKeyedSubscript:), v8[0]);
    r138 = hook_or_fn_0x2a1934(r137, v8[0]);
    r139 = DYMsg(r138, @selector(objectForKeyedSubscript:), @"score");
    r140 = hook_or_fn_0x2a19ac(r139, @"score");
    r141 = hook_or_fn_0x2a1c1c(v8[0], @"score");
    if (!r141) goto label_0x2aef30;
    r142 = DYMsg(r118, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r142) goto label_0x2aefe0;
    r143 = DYMsg(r142, @selector(objectForKeyedSubscript:), @"hidden");
    r144 = DYMsg(r143, @selector(boolValue));
    if (!r144) goto label_0x2aef38;
    goto label_0x2aefe0;

label_0x2aef30: ;
    goto label_0x2aefec;

label_0x2aef38: ;
    r145 = DYMsg(r138, @selector(objectForKeyedSubscript:), @"uid");
    if (!r145) goto label_0x2aef94;
    r146 = DYMsg(r138, @selector(objectForKeyedSubscript:), @"uid");
    r147 = DYMsg(r146, @selector(isEqual:), v8[0]);
    if ((r147 & 1)) goto label_0x2aef9c;
    goto label_0x2aefdc;

label_0x2aef9c: ;
    r148 = DYMsg(r138, @selector(objectForKeyedSubscript:), @"hidden");
    r149 = DYMsg(r148, @selector(boolValue));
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
    r152 = DYMsg(r140, @selector(length));
    if (!r152) goto label_0x2af0b8;
    r153 = DYMsg(r118, @selector(setObject:forKeyedSubscript:), r140, @"contribution");
    r154 = DYMsg(r118, @selector(objectForKeyedSubscript:), @"name");
    r155 = hook_or_fn_0x2a18cc(r154, @"name", @"contribution");
    r156 = DYMsg(r155, @selector(length));
    if (!r156) goto label_0x2af070;
    r157 = DYMsg(r118, @selector(objectForKeyedSubscript:), @"name");
    r158 = DYMsg(r157, @selector(isEqual:), @"昵称未公开");
    if (!r158) goto label_0x2af0c0;
    r159 = DYMsg(r138, @selector(objectForKeyedSubscript:), @"name");
    r160 = hook_or_fn_0x2a18cc(r159, @"name", @"contribution");
    r161 = DYMsg(r160, @selector(length));
    if (r156) goto label_0x2af0c4;
    goto label_0x2af0c8;

label_0x2af0b8: ;
    goto label_0x2aefe4;

label_0x2af0c0: ;
    if (!0) goto label_0x2af0fc;
    r162 = DYMsg(r138, @selector(objectForKeyedSubscript:), @"name");
    r163 = DYMsg(r118, @selector(setObject:forKeyedSubscript:), r162, @"name");

label_0x2af0fc: ;
    r164 = DYMsg(r118, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r165 = hook_or_fn_0x2a1970(r164, @"avatarURLs");
    r166 = DYMsg(r165, @selector(count));
    if (!r166) goto label_0x2af138;
    goto label_0x2af190;
    r167 = DYMsg(r138, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r168 = hook_or_fn_0x2a1970(r167, @"avatarURLs");
    r169 = DYMsg(r168, @selector(count));
    if (!r169) goto label_0x2af194;
    r170 = DYMsg(r138, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r171 = DYMsg(r118, @selector(setObject:forKeyedSubscript:), r170, @"avatarURLs");
    r172 = DYMsg(@[@"source", @"sourceLabel", @"battle", @"anchor", @"finished"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2e0, &local_0x810, 16);
    if (!r172) goto label_0x2af228;

label_0x2af1bc: ;

label_0x2af1c0: ;
    if ((*DYVal(v8)) == (*&local_0x120)) goto label_0x2af1d0;
    r173 = DYCallSDK(objc_enumerationMutation, @[@"source", @"sourceLabel", @"battle", @"anchor", @"finished"]);

label_0x2af1d0: ;
    r174 = DYMsg(r138, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r174) goto label_0x2af20c;
    r175 = DYMsg(r138, @selector(objectForKeyedSubscript:), v8[0]);
    r176 = DYMsg(r118, @selector(setObject:forKeyedSubscript:), r175, v8[0]);
    if ((0 + 1) < r172) goto label_0x2af1c0;
    r177 = DYMsg(@[@"source", @"sourceLabel", @"battle", @"anchor", @"finished"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2e0, &local_0x810, 16);
    if (r177) goto label_0x2af1bc;

label_0x2af228: ;
    r178 = DYMsg(r118, @selector(objectForKeyedSubscript:), @"rank");
    r179 = hook_or_fn_0x2a19ac(r178, @"rank");
    r180 = DYMsg(r179, @selector(length));
    if (r180) goto label_0x2af294;
    r181 = DYMsg(r138, @selector(objectForKeyedSubscript:), @"rank");
    r182 = hook_or_fn_0x2a19ac(r181, @"rank");
    r183 = DYMsg(r118, @selector(setObject:forKeyedSubscript:), r182, @"rank");
    goto label_0x2aefe0;

label_0x2af2a4: ;
    r184 = DYMsg(r117, @selector(countByEnumeratingWithState:objects:count:), &local_0x320, &local_0x890, 16);
    if (r184) goto label_0x2aee68;

label_0x2af2b8: ;
    r185 = DYMsg(r118, @selector(allValues));
    r186 = DYMsg(r185, @selector(sortedArrayUsingComparator:), __global_block_0x2a64a0);
    r187 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r188 = DYMsg(r186, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x578, 16);
    if (!r188) goto label_0x2af3b8;

label_0x2af350: ;

label_0x2af354: ;
    if ((*DYVal(v8)) == (*&local_0x120)) goto label_0x2af364;
    r189 = DYCallSDK(objc_enumerationMutation, r186);

label_0x2af364: ;
    r190 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"contribution");
    r191 = hook_or_fn_0x2a19ac(r190, @"contribution");
    r192 = DYMsg(r191, @selector(length));
    if (!r192) goto label_0x2af398;
    r193 = DYMsg(r187, @selector(addObject:), r191);
    if ((0 + 1) < r188) goto label_0x2af354;
    r194 = DYMsg(r186, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x578, 16);
    if (r194) goto label_0x2af350;

label_0x2af3b8: ;
    r195 = DYMsg(self, @selector(anchor));
    r196 = DYMsg(r195, @selector(objectForKeyedSubscript:), @"uid");
    r197 = hook_or_fn_0x2a1c1c(r196, @"uid");
    if (r197) goto label_0x2af450;
    r198 = DYMsg(self, @selector(anchor));
    r199 = DYMsg(r198, @selector(objectForKeyedSubscript:), @"room");
    r200 = hook_or_fn_0x2a18cc(r199, @"room");

label_0x2af450: ;
    r201 = DYMsg(self, @selector(anchor));
    r202 = DYMsg(r201, @selector(objectForKeyedSubscript:), @"name");
    r203 = hook_or_fn_0x2a18cc(r202, @"name");
    r204 = DYMsg(self, @selector(anchor));
    r205 = DYMsg(r204, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r206 = hook_or_fn_0x2a1970(r205, @"avatarURLs");
    r207 = DYMsg(r187, @selector(count));
    if (!r207) goto label_0x2af9d8;
    r208 = hook_or_fn_0x2a6864(r187, @"avatarURLs");
    goto label_0x2af9e0;

label_0x2af514: ;
    if (!r186) goto label_0x2af550;
    r209 = DYMsg(r205, @selector(displayTeams));
    r210 = DYMsg(r209, @selector(valueForKey:), @"id");
    goto label_0x2af554;

label_0x2af550: ;
    r211 = hook_or_fn_0x2b4188(0);
    r212 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r213 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r214 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r215 = hook_or_fn_0x2a1970(r204);
    r216 = DYMsg(r215, @selector(countByEnumeratingWithState:objects:count:), &local_0x890, (v29 - 0xf8), 16);
    if (!r216) goto label_0x2af68c;

label_0x2af5cc: ;

label_0x2af5d0: ;
    if ((*DYVal(v8)) == (*&local_0x120)) goto label_0x2af5e0;
    r217 = DYCallSDK(objc_enumerationMutation, r215);

label_0x2af5e0: ;
    r218 = hook_or_fn_0x2a1934(v8[0]);
    r219 = DYMsg(r218, @selector(objectForKeyedSubscript:), @"id");
    r220 = hook_or_fn_0x2a1c1c(r219, @"id");
    r221 = DYMsg(r218, @selector(count));
    if (!r221) goto label_0x2af668;
    if (!r220) goto label_0x2af648;
    r222 = DYMsg(r214, @selector(containsObject:), r220);
    if ((r222 & 1)) goto label_0x2af668;
    r223 = DYMsg(r218, @selector(mutableCopy));
    r224 = DYMsg(r223, @selector(setObject:forKeyedSubscript:), r220, @"id");
    r225 = DYMsg(r214, @selector(addObject:), r220);
    goto label_0x2af660;
    r226 = DYMsg(r218, @selector(mutableCopy));
    r227 = DYMsg(r226, @selector(setObject:forKeyedSubscript:), @"", @"id");
    r228 = DYMsg(r213, @selector(addObject:), r226);
    if ((0 + 1) < r216) goto label_0x2af5d0;
    r229 = DYMsg(r215, @selector(countByEnumeratingWithState:objects:count:), &local_0x890, (v29 - 0xf8), 16);
    if (r229) goto label_0x2af5cc;
    r230 = DYMsg(r212, @selector(sortUsingComparator:), &local_0x810);
    r231 = DYMsg(r212, @selector(addObjectsFromArray:), r213);
    r232 = DYMsg(self, @selector(anchor));
    r233 = DYMsg(r232, @selector(objectForKeyedSubscript:), @"uid");
    r234 = hook_or_fn_0x2a1c1c(r233, @"uid", (v29 - 0xf8));
    r235 = DYMsg(r232, @selector(objectForKeyedSubscript:), @"name");
    r236 = hook_or_fn_0x2a18cc(r235, @"name", (v29 - 0xf8));
    r237 = DYMsg(r232, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r238 = hook_or_fn_0x2a1970(r237, @"avatarURLs", (v29 - 0xf8));
    r239 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x810, &local_0x910, 5);
    r240 = DYMsg(r239, @selector(mutableCopy));
    r241 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r240);
    r242 = DYMsg(r212, @selector(countByEnumeratingWithState:objects:count:), &local_0x890, (v29 - 0xf8), 16);
    if (!r242) goto label_0x2af9a4;

label_0x2af878: ;

label_0x2af87c: ;
    if ((*DYVal(v8)) == (*&local_0x120)) goto label_0x2af88c;
    r243 = DYCallSDK(objc_enumerationMutation, r212);

label_0x2af88c: ;
    r244 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r245 = hook_or_fn_0x2a1c1c(r244, @"id");
    if (!r234) goto label_0x2af8d8;
    r246 = DYMsg(r245, @selector(isEqual:), r234);
    if (!r246) goto label_0x2af8d8;
    r247 = DYMsg(r240, @selector(addEntriesFromDictionary:), v8[0]);
    goto label_0x2af984;

label_0x2af8d8: ;
    if (!r245) goto label_0x2af8f4;
    r248 = DYMsg(r57, @selector(objectForKeyedSubscript:), r245);
    goto label_0x2af8f8;

label_0x2af8f4: ;
    r249 = DYMsg(v8[0], @selector(mutableCopy));
    r250 = DYMsg(0, @selector(objectForKeyedSubscript:), @"name");
    r251 = hook_or_fn_0x2a18cc(r250, @"name");
    r252 = DYMsg(r249, @selector(setObject:forKeyedSubscript:), r251, @"name");
    r253 = DYMsg(0, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r254 = hook_or_fn_0x2a1970(r253, @"avatarURLs", @"name");
    r255 = DYMsg(r249, @selector(setObject:forKeyedSubscript:), r254, @"avatarURLs");
    r256 = DYMsg(r241, @selector(addObject:), r249);
    if ((0 + 1) < r242) goto label_0x2af87c;
    r257 = DYMsg(r212, @selector(countByEnumeratingWithState:objects:count:), &local_0x890, (v29 - 0xf8), 16);
    if (r257) goto label_0x2af878;

label_0x2af9a4: ;
    r258 = DYMsg(self, @selector(setDisplayTeams:), r241);
    goto label_0x2afa94;

label_0x2af9d8: ;

label_0x2af9e0: ;
    r259 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x540, &local_0x510, 6);
    r260 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x570, 1);
    r261 = DYMsg(self, @selector(setDisplayTeams:), r260);
    if (!r212) goto label_0x2afa5c;
    if (r234) goto label_0x2afa88;
    r262 = DYMsg(self, @selector(disclosure));
    r263 = DYMsg(self, @selector(anchor));
    r264 = DYMsg(r263, @selector(objectForKeyedSubscript:), @"room");
    r265 = DYMsg(self, @selector(displayBattle));
    r266 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@:%@");
    r267 = DYMsg(self, @selector(displayTeams));
    r268 = DYMsg(r262, @selector(updateScope:teams:), r266, r267);
    r269 = DYMsg(self, @selector(updateDeadlines));
    r270 = DYMsg(self, @selector(anchor));
    r271 = DYMsg(r270, @selector(objectForKeyedSubscript:), @"name");
    r272 = hook_or_fn_0x2a18cc(r271, @"name", r267);
    r273 = DYMsg(r272, @selector(length));
    if (r273) goto label_0x2afbb0;
    r274 = hook_or_fn_0x29c0fc(@"updatedAt", @"name", r267);
    if (!r274) goto label_0x2afc04;
    r275 = DYMsg(self, @selector(push));
    r276 = DYMsg(r275, @selector(updated));
    r277 = hook_or_fn_0x2c6884(r276, @"name", r267);
    r278 = DYMsg(self, @selector(showAudience));
    if (!r278) goto label_0x2afc84;
    r279 = DYMsg(self, @selector(audienceUpdated));
    if (!r279) goto label_0x2afcb8;
    r280 = hook_or_fn_0x29c0fc(@"updatedAt", @"name", r267);
    if (!r280) goto label_0x2afcb8;
    r281 = DYMsg(self, @selector(audienceUpdated));
    r282 = hook_or_fn_0x2c6884(r281, @"name", r267);
    r283 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @" · 北京时间 %@ 更新");
    goto label_0x2afcc0;
    r284 = DYMsg(r282, @selector(length));
    if (!r284) goto label_0x2afd54;
    r285 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@  ·  北京时间 %@ 更新");
    goto label_0x2afdb8;

label_0x2afcb8: ;
    r286 = DYMsg(self, @selector(audienceLoading));
    r287 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@%@");
    r288 = DYMsg(self, @selector(subtitle));
    r289 = DYMsg(r288, @selector(setText:), r287);
    r290 = DYMsg(self, @selector(subtitle));
    r291 = DYMsg(self, @selector(audienceLoading));
    r292 = hook_or_fn_0x2c9430(r290, r287);
    goto label_0x2afec0;

label_0x2afd54: ;
    r293 = DYMsg(self, @selector(push));
    r294 = DYMsg(r293, @selector(teams));
    r295 = DYMsg(r294, @selector(count));
    if (!r295) goto label_0x2afd88;
    r296 = DYMsg(r11, @selector(length));
    if (!r296) goto label_0x2afd94;

label_0x2afd88: ;
    goto label_0x2afdb8;

label_0x2afd94: ;
    r297 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · 场次待确认");

label_0x2afdb8: ;
    r298 = DYMsg(self, @selector(subtitle));
    r299 = DYMsg(r298, @selector(setText:), r297);
    if (!0) goto label_0x2afddc;

label_0x2afddc: ;
    if (@"") goto label_0x2afde8;
    if (!r13) goto label_0x2afea4;
    r300 = DYMsg(self, @selector(push));
    r301 = DYMsg(r300, @selector(battleSettled));
    r302 = DYMsg(r232, @selector(length));
    if (!r302) goto label_0x2afe50;
    r303 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @" · %@");
    goto label_0x2afe58;

label_0x2afe50: ;

label_0x2afe58: ;
    r304 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@%@");
    r305 = DYMsg(self, @selector(subtitle));
    r306 = DYMsg(r305, @selector(setText:), r304);
    if (!r302) goto label_0x2afea0;

label_0x2afea4: ;
    r307 = DYMsg(self, @selector(subtitle));
    r308 = hook_or_fn_0x2c9430(r307, r13);
    r309 = DYMsg(self, @selector(knownProfiles));
    r310 = DYMsg(r309, @selector(mutableCopy));
    if (!r310) goto label_0x2afeec;
    goto label_0x2afef8;
    r311 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r312 = DYMsg(r311, @selector(addEntriesFromDictionary:), r57);
    r313 = DYMsg(self, @selector(scoreCard));
    r314 = DYMsg(self, @selector(displaySeats));
    r315 = DYMsg(self, @selector(push));
    r316 = DYMsg(r315, @selector(teamScores));
    r317 = DYMsg(self, @selector(anchor));
    r318 = DYMsg(self, @selector(push));
    r319 = DYMsg(r318, @selector(battleSettled));
    r320 = DYMsg(r313, @selector(bindSeats:teamScores:anchor:profiles:finished:settled:), r314, r316, r317, r311, r13, r319);
    r321 = DYMsg(self, @selector(layoutScoreSummary));
    r322 = DYMsg(self, @selector(displayTeams));
    r323 = DYMsg(r322, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x490, 16);
    if (!r323) goto label_0x2b0048;

label_0x2afff0: ;

label_0x2afff4: ;
    if ((*DYVal(v8)) == (*&local_0x120)) goto label_0x2b0004;
    r324 = DYCallSDK(objc_enumerationMutation, r322);

label_0x2b0004: ;
    r325 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"members");
    r326 = DYMsg(r325, @selector(count));
    if (r326) goto label_0x2b0044;
    if ((0 + 1) < r323) goto label_0x2afff4;
    r327 = DYMsg(r322, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x490, 16);
    if (r327) goto label_0x2afff0;
    goto label_0x2b0048;

label_0x2b0044: ;
    r328 = DYMsg(self, @selector(showingRows));
    if (!(1 & 1)) goto label_0x2b0060;
    goto label_0x2b008c;

label_0x2b0060: ;
    r329 = DYMsg(self, @selector(push));
    r330 = DYMsg(r329, @selector(seats));
    r331 = DYMsg(r330, @selector(count));

label_0x2b008c: ;
    r332 = DYMsg(self, @selector(setShowingRows:), v2);
    if ((1 & 1)) goto label_0x2b00a0;
    r333 = DYMsg(self, @selector(showingRows));
    r334 = DYMsg(self, @selector(stateView));
    r335 = DYMsg(r334, @selector(setHidden:), r333);
    if (!(r13 & 1)) goto label_0x2b00d0;
    goto label_0x2b0120;

label_0x2b00d0: ;
    r336 = DYMsg(self, @selector(push));
    r337 = DYMsg(r336, @selector(receiving));
    if (!r337) goto label_0x2b0118;
    r338 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r339 = DYMsg(r338, @selector(systemUptime));
    r340 = DYMsg(self, @selector(rosterDeadline));
    goto label_0x2b011c;

label_0x2b0118: ;

label_0x2b0120: ;
    r341 = DYMsg(self, @selector(waitingForConnection));
    r342 = DYMsg(self, @selector(resolving));
    if (!(r342 & 1)) goto label_0x2b0140;
    goto label_0x2b01c8;

label_0x2b0140: ;
    r343 = DYMsg(self, @selector(roomStatus));
    if (!r343) goto label_0x2b0160;
    goto label_0x2b01c4;

label_0x2b0160: ;
    if (!(v8 & 1)) goto label_0x2b0170;
    goto label_0x2b01c4;

label_0x2b0170: ;
    if (((*&local_0x120) & 1)) goto label_0x2b019c;
    r344 = DYMsg(self, @selector(push));
    r345 = DYMsg(r344, @selector(receiving));
    if (!(r345 & 1)) goto label_0x2b019c;
    goto label_0x2b01c0;
    r346 = DYMsg(self, @selector(showAudience));
    if (!r346) goto label_0x2b01b8;
    r347 = DYMsg(self, @selector(audienceLoading));
    if (!((*&local_0x120) & 1)) goto label_0x2b01c0;
    goto label_0x2b01c4;

label_0x2b01b8: ;
    if (((*&local_0x120) & 1)) goto label_0x2b01c4;
    r348 = DYMsg(self, @selector(resolving));
    if (!(r348 & 1)) goto label_0x2b01dc;
    goto label_0x2b022c;

label_0x2b01dc: ;
    r349 = DYMsg(self, @selector(roomStatus));
    tmp350 = ((r349 == 0) ? ((r341 != 0) ? @"正在连接直播间" : ((0 != 0) ? DYVal(@"正在加载贡献榜" ) : DYVal(@"暂未取得贡献榜"))) : @"暂时无法读取榜单");

label_0x2b022c: ;
    r351 = DYMsg(self, @selector(roomStatus));
    if (!r351) goto label_0x2b0254;
    goto label_0x2b02ec;

label_0x2b0254: ;
    if (!(0 & 1)) goto label_0x2b026c;
    goto label_0x2b02b8;
    r352 = DYMsg(0, @selector(showAudience));
    if (!r352) goto label_0x2b0290;
    r353 = DYMsg(0, @selector(audienceStatus));
    goto label_0x2b02b4;

label_0x2b0290: ;
    r354 = DYMsg(0, @selector(push));
    r355 = DYMsg(r354, @selector(status));

label_0x2b02b4: ;

label_0x2b02b8: ;
    if (!0) goto label_0x2b02e0;
    if ((r352 & 1)) goto label_0x2b02e4;
    goto label_0x2b02e8;

label_0x2b02e0: ;
    if (!r352) goto label_0x2b02e8;

label_0x2b02e8: ;
    if ((0 & 1)) goto label_0x2b03c4;
    r356 = DYMsg(self, @selector(roomStatus));
    if (r356) goto label_0x2b0314;
    r357 = DYMsg(self, @selector(showAudience));
    if (!r357) goto label_0x2b03e4;

label_0x2b0318: ;
    r358 = DYMsg(self, @selector(roomStatus));
    if (!((r358 == 0) & 1)) goto label_0x2b03c0;
    r359 = DYMsg(self, @selector(push));
    r360 = DYMsg(r359, @selector(receiving));
    if ((r360 & 1)) goto label_0x2b03c4;
    r361 = DYMsg(self, @selector(push));
    r362 = DYMsg(r361, @selector(status));
    r363 = DYMsg(r362, @selector(length));
    if (!r363) goto label_0x2b0418;
    r364 = DYMsg(self, @selector(push));
    r365 = DYMsg(r364, @selector(status));
    goto label_0x2b0420;

label_0x2b03c4: ;
    if ((v8 & 1)) goto label_0x2b0458;
    goto label_0x2b0448;

label_0x2b03e4: ;
    r366 = DYMsg(self, @selector(push));
    r367 = DYMsg(r366, @selector(receiving));
    if ((v8 & 1)) goto label_0x2b0318;
    goto label_0x2b0448;

label_0x2b0418: ;
    if (!@"等待贡献榜推送") goto label_0x2b0434;

label_0x2b0434: ;

label_0x2b0458: ;
    r368 = DYMsg(self, @selector(stateView));
    if (!0) goto label_0x2b0480;
    r369 = DYMsg(self, @selector(showingRows));
    goto label_0x2b0484;

label_0x2b0480: ;

label_0x2b0484: ;
    r370 = DYMsg(r368, @selector(setTitle:detail:loading:), @"连接暂不可用", @"尚未收到有效响应，可点击右上角重连", v4);
    r371 = DYMsg(self, @selector(resolving));
    r372 = DYMsg(self, @selector(reconnect));
    r373 = DYMsg(r372, @selector(setEnabled:), @"连接暂不可用");
    r374 = DYMsg(self, @selector(giftDetail));
    if (!r374) goto label_0x2b0558;
    r375 = DYMsg(self, @selector(giftDetail));
    r376 = DYMsg(self, @selector(contributions));
    r377 = DYMsg(self, @selector(giftAnchor));
    r378 = DYMsg(self, @selector(giftUser));
    r379 = DYMsg(r376, @selector(giftDetailsForAnchor:user:), r377, r378);
    r380 = DYMsg(r375, @selector(updateDetails:), r379);

label_0x2b0558: ;
    r381 = DYMsg(self, @selector(showAudience));
    r382 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r381);
    r383 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 1);
    r384 = DYMsg(self, @selector(showingRows));
    r385 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r384);
    r386 = DYMsg(self, @selector(displayPreferences));
    r387 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObjects:), ((r11 == 0) ? DYVal(@"" ) : DYVal(r11)));
    r388 = DYMsg(self, @selector(displayTeams));
    r389 = DYMsg(r388, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x410, 16);
    if (!r389) goto label_0x2b07ac;

label_0x2b064c: ;
    if ((*DYVal(v8)) == (*&local_0x120)) goto label_0x2b0660;
    r390 = DYCallSDK(objc_enumerationMutation, r388);

label_0x2b0660: ;
    r391 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r392 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"name");
    r393 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"avatarURLs");
    r394 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"members");
    r395 = DYMsg(r394, @selector(count));
    r396 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r395);
    r397 = DYMsg(self, @selector(disclosure));
    r398 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r399 = DYMsg(r397, @selector(isExpanded:), r398);
    r400 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r399);
    r401 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x3e8, 5);
    r402 = DYMsg(r387, @selector(addObject:), r401);
    if ((0 + 1) < r389) goto label_0x2b0650;
    r403 = DYMsg(r388, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x410, 16);
    if (r403) goto label_0x2b064c;
    r404 = DYMsg(self, @selector(layoutSignature));
    r405 = DYMsg(r387, @selector(isEqual:), r404);
    if (!r405) goto label_0x2b090c;
    r406 = DYMsg(self, @selector(table));
    r407 = DYMsg(r406, @selector(indexPathsForVisibleRows));
    r408 = DYMsg(r407, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x368, 16);
    if (!r408) goto label_0x2b0888;

label_0x2b0820: ;
    if ((*DYVal(v8)) == (*DYVal(r389))) goto label_0x2b0830;
    r409 = DYCallSDK(objc_enumerationMutation, r407);

label_0x2b0830: ;
    r410 = DYMsg(self, @selector(table));
    r411 = DYMsg(r410, @selector(cellForRowAtIndexPath:), v8[0]);
    r412 = DYMsg(self, @selector(bindCell:path:), r411, v8[0]);
    if ((0 + 1) < r408) goto label_0x2b0824;
    r413 = DYMsg(r407, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x368, 16);
    if (r413) goto label_0x2b0820;

label_0x2b0898: ;
    r414 = DYMsg(self, @selector(table));
    r415 = DYMsg(r414, @selector(numberOfSections));
    if (0 >= r415) goto label_0x2b09b8;
    r416 = DYMsg(self, @selector(table));
    r417 = DYMsg(r416, @selector(headerViewForSection:), 0);
    r418 = DYMsg(self, @selector(badgeForSection:), 0);
    r419 = hook_or_fn_0x2c9508(r417, r418, 0);
    goto label_0x2b0898;
    r420 = DYMsg(self, @selector(setLayoutSignature:), r418);
    r421 = DYMsg(self, @selector(table));
    r422 = DYMsg(r421, @selector(contentOffset));
    r423 = DYMsg(self, @selector(table));
    r424 = DYMsg(r423, @selector(window));
    if (!r424) goto label_0x2b0998;
    r425 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r424, r418, r418);
    if (!(r425 & 1)) goto label_0x2b0a04;
    r426 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0xa8);

label_0x2b09ac: ;
    goto label_0x2b09c8;

label_0x2b09b8: ;
    r427 = DYMsg(self, @selector(resizeVisibleRowsIfNeeded));
    if (stack_chk_guard != v8) goto label_0x2b0acc;
    return;

label_0x2b0a04: ;
    r428 = DYMsg(self, @selector(showingRows));
    if (r328 == r428) goto label_0x2b09a0;
    r429 = DYMsg(self, @selector(table));
    r430 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), r429, 0x500002, &local_0xa8, 0, v6);
    goto label_0x2b09ac;

label_0x2b0a64: ;
    r431 = DYMsg(r13, @selector(push));
    r432 = DYMsg(r431, @selector(teams));
    r433 = DYMsg(r432, @selector(count));
    if ((r433 == 0) != 1) goto label_0x2b0ab8;
    r434 = DYMsg(r13, @selector(audienceRows));
    r435 = DYMsg(r434, @selector(count));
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
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r2 = DYMsg(self, @selector(table));
    r3 = DYMsg(r2, @selector(visibleCells));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf8), 16);
    if (!r4) goto label_0x2b0b8c;

label_0x2b0b40: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2b0b50;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x2b0b50: ;
    r6 = DYMsg(v8[0], @selector(contentView));
    r7 = DYMsg(r1, @selector(addObject:), r6);
    if ((0 + 1) < r4) goto label_0x2b0b44;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf8), 16);
    if (r8) goto label_0x2b0b40;

label_0x2b0b94: ;
    r9 = DYMsg(self, @selector(table));
    r10 = DYMsg(r9, @selector(numberOfSections));
    if (0 >= r10) goto label_0x2b0c08;
    r11 = DYMsg(self, @selector(table));
    r12 = DYMsg(r11, @selector(headerViewForSection:), 0);
    if (!r12) goto label_0x2b0bfc;
    r13 = DYMsg(r12, @selector(contentView));
    r14 = DYMsg(r1, @selector(addObject:), r13);
    goto label_0x2b0b94;
    r15 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd8, 16);
    if (!r15) goto label_0x2b0d90;

label_0x2b0c3c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2b0c4c;
    r16 = DYCallSDK(objc_enumerationMutation, r1);

label_0x2b0c4c: ;
    r17 = DYMsg(v8[0], @selector(bounds));
    r18 = DYCallSDK(CGRectGetWidth, r17);
    r19 = DYMsg(v8[0], @selector(bounds));
    r20 = DYCallSDK(CGRectGetHeight, r19);
    if (d9 > d11) goto label_0x2b0ca0;
    r21 = DYMsg(v8[0], @selector(systemLayoutSizeFittingSize:withHorizontalFittingPriority:verticalFittingPriority:), v2, v3, v4);
    if (d1 > 0.0) goto label_0x2b0cc0;
    if ((0 + 1) < r15) goto label_0x2b0c40;
    r22 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd8, 16);
    if (r22) goto label_0x2b0c3c;
    goto label_0x2b0d90;
    r23 = DYMsg(self, @selector(table));
    r24 = DYMsg(r23, @selector(indexPathsForVisibleRows));
    r25 = DYMsg(r24, @selector(firstObject));
    r26 = DYMsg(self, @selector(table));
    r27 = DYMsg(r26, @selector(contentOffset));
    if (!r25) goto label_0x2b0d44;
    r28 = DYMsg(self, @selector(table));
    r29 = DYMsg(r28, @selector(rectForRowAtIndexPath:), r25);
    r30 = DYCallSDK(CGRectGetMinY, r29, r25, &local_0xd8);
    goto label_0x2b0d48;

label_0x2b0d44: ;

label_0x2b0d48: ;
    r31 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    if (stack_chk_guard != &hook_or_fn_0x2b2564) goto label_0x2b0dac;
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
    r1 = DYMsg(self, @selector(showingRows));
    if (!r1) goto label_0x2b0df8;
    r2 = hook_or_fn_0x29c0fc(@"pkContributions", numberOfSectionsInTableView);
    if (!r2) goto label_0x2b0df8;
    r3 = DYMsg(self, @selector(displayTeams));
    r4 = DYMsg(r3, @selector(count));
    goto label_0x2b0dfc;

label_0x2b0df8: ;

label_0x2b0dfc: ;
    return v0;
}

// [0x2b0e04..0x2b0e68]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(disclosure));
    r2 = DYMsg(self, @selector(displayTeams));
    r3 = DYMsg(r2, @selector(objectAtIndexedSubscript:), numberOfRowsInSection);
    r4 = DYMsg(r1, @selector(rowCount:), r3);
    return r4;
}

// [0x2b0e68..0x2b10bc]
- (id)badgeForSection:(NSInteger)badgeForSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v30;
    r1 = DYMsg(self, @selector(displayTeams));
    r2 = DYMsg(r1, @selector(objectAtIndexedSubscript:), badgeForSection);
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r4 = hook_or_fn_0x29c0fc(@"contributorCount", v30, badgeForSection);
    if (!r4) goto label_0x2b0f04;
    r5 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"members");
    r6 = DYMsg(r5, @selector(count));
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 位观众");
    r8 = DYMsg(r3, @selector(addObject:), r7);

label_0x2b0f04: ;
    r9 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"visibleSum");
    r10 = hook_or_fn_0x2a18cc(r9, @"visibleSum");
    r11 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"mixedSources");
    r12 = DYMsg(r11, @selector(boolValue));
    if (!r12) goto label_0x2b0f64;
    r13 = DYMsg(r3, @selector(addObject:), @"不同来源，未合计");
    goto label_0x2b103c;

label_0x2b0f64: ;
    r14 = hook_or_fn_0x29c0fc(@"contributorScore");
    if (!r14) goto label_0x2b103c;
    r15 = DYMsg(r10, @selector(length));
    if (!r15) goto label_0x2b103c;
    r16 = DYMsg(r10, @selector(isEqual:), @"未取得");
    if ((r16 & 1)) goto label_0x2b103c;
    r17 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"sourceLabel");
    r18 = hook_or_fn_0x2a18cc(r17, @"sourceLabel");
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x2b0fe4;
    r20 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"sourceLabel");
    goto label_0x2b0fec;

label_0x2b0fe4: ;

label_0x2b0fec: ;
    r21 = hook_or_fn_0x2b3818(r10);
    r22 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@");
    r23 = DYMsg(r3, @selector(addObject:), r22);
    if (!r19) goto label_0x2b1034;

label_0x2b103c: ;
    r24 = DYMsg(self, @selector(disclosure));
    r25 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"id");
    r26 = DYMsg(r24, @selector(isExpanded:), r25);
    r27 = DYMsg(r3, @selector(addObject:), ((r26 != 0) ? DYVal(@"收起 ▴" ) : DYVal(@"展开 ▾")));
    r28 = DYMsg(r3, @selector(componentsJoinedByString:), @" · ");
    return r28;

label_0x2b1034: ;
    return (id)DYVal();
}

// [0x2b10bc..0x2b13c8]
- (id)tableView:(id)tableView viewForHeaderInSection:(NSInteger)viewForHeaderInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x38, local_0x8;
    r1 = DYMsg(self, @selector(displayTeams));
    r2 = DYMsg(r1, @selector(objectAtIndexedSubscript:), viewForHeaderInSection);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"name");
    r4 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"title");
    r5 = DYMsg(r4, @selector(length));
    if (r5) goto label_0x2b118c;
    r6 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"home");
    r7 = DYMsg(r6, @selector(boolValue));
    if (!r7) goto label_0x2b118c;
    r8 = DYMsg(r3, @selector(length));
    if (!r8) goto label_0x2b1204;
    r9 = DYMsg(@"本方 · ", @selector(stringByAppendingString:), r3);
    goto label_0x2b120c;
    r10 = DYMsg(r4, @selector(length));
    if (r10) goto label_0x2b11bc;
    r11 = DYMsg(r3, @selector(length));
    if (!r11) goto label_0x2b11bc;
    r12 = DYMsg(r3, @selector(stringByAppendingString:), @"的贡献榜");
    goto label_0x2b121c;
    r13 = DYMsg(r4, @selector(length));
    if (!r13) goto label_0x2b11cc;
    goto label_0x2b1220;
    r14 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"id");
    r15 = DYMsg(r14, @selector(length));
    goto label_0x2b121c;

label_0x2b1204: ;
    if (!r14) goto label_0x2b1220;
    *&local_0x38 = /* weak */ self;
    r16 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"id");
    r17 = DYMsg(self, @selector(badgeForSection:), viewForHeaderInSection);
    r18 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r19 = DYMsg(self, @selector(disclosure));
    r20 = DYMsg(r19, @selector(isExpanded:), r16);
    r21 = hook_or_fn_0x2c9630(@"本方贡献榜", @"person.crop.circle", r17, ((r18 == 0) ? DYVal(NSArray0__struct ) : DYVal(r18)));
    r22 = DYMsg(r21, @selector(setToggle:), &local_0x8);
    r23 = DYMsg(r21, @selector(setUserInteractionEnabled:), 1);
    r24 = DYMsg(r21, @selector(setAccessibilityTraits:), 1);
    r25 = DYMsg(r21, @selector(setAccessibilityValue:), ((r20 != 0) ? DYVal(@"已展开" ) : DYVal(@"已收起")));
    r26 = DYMsg(r21, @selector(setAccessibilityHint:), ((r20 != 0) ? DYVal(@"点按收起此主播的贡献名单" ) : DYVal(@"点按展开此主播的贡献名单")));
    r27 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r21, @selector(togglePressed));
    r28 = DYMsg(r21, @selector(addGestureRecognizer:), r27);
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
    return DYVal(UITableViewAutomaticDimension);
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
    r1 = DYMsg(objc_getClass("UIView"), @selector(new));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    return r1;
}

// [0x2b1430..0x2b14e0]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(displayTeams));
    r2 = DYMsg(cellForRowAtIndexPath, @selector(section));
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), r2);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"members");
    r5 = DYMsg(r4, @selector(count));
    r6 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), ((r5 == 0) ? DYVal(@"status" ) : DYVal(@"contributor")), cellForRowAtIndexPath);
    r7 = DYMsg(self, @selector(bindCell:path:), r6, cellForRowAtIndexPath);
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
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 0);
    r2 = DYMsg(self, @selector(valid));
    if (!r2) goto label_0x2b1788;
    r3 = DYMsg(self, @selector(giftDetail));
    if (r3) goto label_0x2b1784;
    r4 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    r5 = DYMsg(self, @selector(displayTeams));
    r6 = DYMsg(r5, @selector(count));
    if (r4 >= r6) goto label_0x2b1788;
    r7 = DYMsg(self, @selector(displayTeams));
    r8 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    r9 = DYMsg(r7, @selector(objectAtIndexedSubscript:), r8);
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"members");
    r11 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r12 = DYMsg(r10, @selector(count));
    if (r11 >= r12) goto label_0x2b177c;
    r13 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r14 = DYMsg(r10, @selector(objectAtIndexedSubscript:), r13);
    r15 = DYMsg(self, @selector(setGiftUser:), r14);
    r16 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"id");
    r17 = DYMsg(self, @selector(setGiftAnchor:), r16);
    r18 = DYMsg(self, @selector(view));
    r19 = DYMsg(r18, @selector(bounds));
    r20 = DYMsg(DYMsg(objc_getClass("DY778LAGiftDetailView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(tableView, didSelectRowAtIndexPath, d2, d3));
    r21 = DYMsg(self, @selector(setGiftDetail:), r20);
    r22 = DYMsg(self, @selector(giftDetail));
    r23 = DYMsg(r22, @selector(setAutoresizingMask:), 18);
    *&local_0x58 = /* weak */ self;
    r24 = DYMsg(self, @selector(giftDetail));
    r25 = DYMsg(r24, @selector(setClose:), &local_0x30);
    r26 = DYMsg(self, @selector(giftDetail));
    r27 = DYMsg(self, @selector(contributions));
    r28 = DYMsg(self, @selector(giftAnchor));
    r29 = DYMsg(self, @selector(giftUser));
    r30 = DYMsg(r27, @selector(giftDetailsForAnchor:user:), r28, r29);
    r31 = DYMsg(r26, @selector(updateDetails:), r30);
    r32 = DYMsg(self, @selector(view));
    r33 = DYMsg(self, @selector(giftDetail));
    r34 = DYMsg(r32, @selector(addSubview:), r33);
    r35 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r32, &local_0x58, r33, r29);
    if ((r35 & 1)) goto label_0x2b1774;
    r36 = DYMsg(self, @selector(giftDetail));
    r37 = DYMsg(r36, @selector(setAlpha:), 0.0);
    r38 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, r29);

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
    r1 = DYMsg(self, @selector(displayTeams));
    r2 = DYMsg(path, @selector(section));
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), r2);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"members");
    r5 = DYMsg(self, @selector(showAudience));
    r6 = DYMsg(self, @selector(push));
    r7 = DYMsg(r6, @selector(receiving));
    if (!r7) goto label_0x2b1868;
    if ((r5 & 1)) goto label_0x2b1868;
    r8 = DYMsg(self, @selector(push));
    r9 = DYMsg(r8, @selector(battleFinished));
    r10 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r11 = DYMsg(r10, @selector(systemUptime));
    r12 = DYMsg(objc_getClass("DY778LAContributorCell"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, bindCell, r12, @"members", path);
    if (!(r13 & 1)) goto label_0x2b1994;
    r14 = DYMsg(path, @selector(row));
    r15 = DYMsg(r4, @selector(count));
    if (r14 >= r15) goto label_0x2b1994;
    r16 = DYMsg(path, @selector(row));
    r17 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r16);
    r18 = DYMsg(r17, @selector(mutableCopy));
    r19 = DYMsg(self, @selector(displayTeams));
    r20 = DYMsg(path, @selector(section));
    r21 = DYMsg(r19, @selector(objectAtIndexedSubscript:), r20);
    r22 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"name");
    r23 = hook_or_fn_0x2a18cc(r22, r12, @"name", path);
    r24 = DYMsg(r23, @selector(length));
    if (!r24) goto label_0x2b1a18;
    r25 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"home");
    r26 = DYMsg(r25, @selector(boolValue));
    r27 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    r28 = DYMsg(r18, @selector(setObject:forKeyedSubscript:), r27, @"groupLabel");
    goto label_0x2b1b2c;

label_0x2b1994: ;
    r29 = DYMsg(self, @selector(rosterDeadline));
    if (!r5) goto label_0x2b19b0;
    r30 = DYMsg(self, @selector(audienceLoading));
    goto label_0x2b19b8;

label_0x2b19b0: ;

label_0x2b19b8: ;
    r31 = DYMsg(self, @selector(roomStatus));
    if (!r31) goto label_0x2b19dc;
    goto label_0x2b1a94;

label_0x2b19dc: ;
    if (!(r5 & 1)) goto label_0x2b19f8;
    r32 = DYMsg(self, @selector(audienceStatus));
    goto label_0x2b1a94;

label_0x2b19f8: ;
    if (!0) goto label_0x2b1a70;
    goto label_0x2b19d4;
    r33 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"id");
    r34 = DYMsg(r33, @selector(length));
    if (!r34) goto label_0x2b1b0c;
    r35 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"id");
    r36 = DYMsg(@"主播 UID ", @selector(stringByAppendingString:), r35);
    goto label_0x2b1b14;

label_0x2b1a70: ;
    r37 = DYMsg(self, @selector(push));
    r38 = DYMsg(r37, @selector(status));
    r39 = DYMsg(bindCell, @selector(setGrouped:last:), 1, 1);
    if (!(((d8 <= d0) ? DYVal(0 ) : DYVal(0)) & 1)) goto label_0x2b1ab0;
    goto label_0x2b1ae0;

label_0x2b1ab0: ;
    r40 = DYMsg(self, @selector(push));
    r41 = DYMsg(r40, @selector(battleFinished));

label_0x2b1ae0: ;
    r42 = DYMsg(bindCell, @selector(setTitle:detail:loading:), v2, ((r38 == 0) ? DYVal(@"收到名单后会自动显示" ) : DYVal(r38)), ((d8 <= d0) ? DYVal(0 ) : DYVal(0)));
    if ((((d8 <= d0) ? DYVal(0 ) : DYVal(0)) & 1)) goto label_0x2b1b04;
    goto label_0x2b1dac;

label_0x2b1b0c: ;

label_0x2b1b14: ;
    r43 = DYMsg(((d8 <= d0) ? DYVal(0 ) : DYVal(0)), @selector(setObject:forKeyedSubscript:), @"主播归属待确认", @"groupLabel");
    if (!r38) goto label_0x2b1b30;
    r44 = DYMsg(((d8 <= d0) ? DYVal(0 ) : DYVal(0)), @selector(objectForKeyedSubscript:), @"sourceLabel");
    r45 = hook_or_fn_0x2a18cc(r44, @"sourceLabel", @"groupLabel");
    r46 = DYMsg(r45, @selector(length));
    if (r46) goto label_0x2b1ba0;
    r47 = DYMsg(((d8 <= d0) ? DYVal(0 ) : DYVal(0)), @selector(mutableCopy));
    r48 = DYMsg(r47, @selector(setObject:forKeyedSubscript:), ((r37 != 0) ? DYVal(@"房间贡献" ) : DYVal(@"本场 PK")), @"sourceLabel");

label_0x2b1ba0: ;
    r49 = DYMsg(r40, @selector(displayTeams));
    r50 = DYMsg(path, @selector(section));
    r51 = DYMsg(r49, @selector(objectAtIndexedSubscript:), r50);
    r52 = DYMsg(r51, @selector(objectForKeyedSubscript:), @"id");
    r53 = DYMsg(r47, @selector(objectForKeyedSubscript:), @"uid");
    r54 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x38, 2);
    r55 = DYMsg(r47, @selector(objectForKeyedSubscript:), @"contribution");
    r56 = DYMsg(r40, @selector(scoreDeadlines));
    r57 = DYMsg(r56, @selector(objectForKeyedSubscript:), r54);
    r58 = DYMsg(r57, @selector(doubleValue));
    if (!0) goto label_0x2b1c90;
    r59 = hook_or_fn_0x2a19ac(r55, r54, 2);
    r60 = DYMsg(r59, @selector(length));
    if (!r60) goto label_0x2b1dc8;
    r61 = DYMsg(path, @selector(row));
    r62 = DYMsg(r4, @selector(count));
    r63 = DYMsg(bindCell, @selector(setGrouped:last:), 1, ((r61 + 1) == r62));
    r64 = DYMsg(r47, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r65 = DYMsg(r47, @selector(objectForKeyedSubscript:), @"rank");
    r66 = hook_or_fn_0x2a1c1c(r65, @"rank", ((r61 + 1) == r62));
    if (r66) goto label_0x2b1d34;
    r67 = DYMsg(path, @selector(row));
    r68 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), (r67 + 1));
    r69 = DYMsg(r68, @selector(stringValue));

label_0x2b1d34: ;
    r70 = DYMsg(r47, @selector(objectForKeyedSubscript:), @"source");
    r71 = DYMsg(r70, @selector(isEqual:), @"pk_contribution");
    r72 = DYMsg(bindCell, @selector(bind:avatarURLs:rank:pk:), r47, r64, r69, r71);
    if (r66) goto label_0x2b1d7c;
    r73 = DYMsg(bindCell, @selector(setAccessibilityHint:), @"点按查看该观众已记录的礼物明细");
    if (stack_chk_guard != stack_chk_guard) goto label_0x2b1e24;
    return;

label_0x2b1dc8: ;
    r74 = hook_or_fn_0x2a1ab4(r4);
    r75 = DYMsg(r74, @selector(length));
    if (d8 <= d9) goto label_0x2b1ca0;
    if (r75) goto label_0x2b1ca0;
    r76 = DYMsg(r47, @selector(mutableCopy));
    r77 = DYMsg(r76, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"pending");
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


@end
