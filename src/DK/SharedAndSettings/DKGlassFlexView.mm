// ============================================================================
//  DKGlassFlexView.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKGlassFlexView : UIVisualEffectView
//  Layout    : Binary Class @ 0x88a110 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 4 methods, 8 helper/hook funcs
//  Pref Keys : DYInsCommentGlass
//  Class Refs: NSSet, NSString, NSThread, NSValue
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x02aeb8..0x02afa0] // Refs: NSThread
DYVal hook_or_fn_0x02aeb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x88ce30)(arg0, arg1, arg2, v30);
    if (!arg2) goto label_0x02af6c;
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x02af6c;
    r3 = DYCallSDK(objc_getAssociatedObject, arg2, 0x88bdd2, arg2, v30);
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x02af64;

label_0x02af20: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x02af30;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(rect));
    r7 = DYCallSDK(CGRectContainsPoint, r6);
    if ((r7 & 1)) goto label_0x02af58;
    if ((0 + 1) < r4) goto label_0x02af24;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x02af20;
    goto label_0x02af64;

label_0x02af58: ;
    r9 = DYMsg((*DYVal(v8))[0], @selector(target));
    if (stack_chk_guard != v8) goto label_0x02af9c;
    return arg2;

label_0x02af9c: ;

label_0x02af24: ;
label_0x02af30: ;
label_0x02af64: ;
label_0x02af6c: ;
    return (DYVal)DYVal();
}

// [0x02afa0..0x02aff4] // Refs: NSThread
DYVal hook_or_fn_0x02afa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88ce40)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdd1, arg2, arg3);
    if (!r2) goto label_0x02afe8;
    r3 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r3) goto label_0x02afe8;
    return (r2[0x10])(r2, arg0, arg2, arg3);

label_0x02afe8: ;
    return r2;
}

// [0x02aff4..0x02b008]
DYVal hook_or_fn_0x02aff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdd2, arg1, 3);
}

// [0x02b0c8..0x02b0e4] // GlobalBlock struct @ 0x739cc8
DYVal __global_block_invoke_0x02b0c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    g_data_0x88bdd3 = r1;
    return r1;
}

// [0x02b0e4..0x02b124]
DYVal hook_or_fn_0x02b0e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88ce48 != -1) goto label_0x02b100;

label_0x02b0f4: ;
    return g_data_0x88bdd3;

label_0x02b100: ;
    r1 = DYCallSDK(dispatch_once, 0x88ce48, __global_block_0x02b0c8);
    goto label_0x02b0f4;
    return (DYVal)DYVal();
}

// [0x02b124..0x02b334] // GlobalBlock struct @ 0x739ce8 | Keys: DYInsCommentGlass | Refs: NSSet
DYVal __global_block_invoke_0x02b124(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSSet"), @selector(setWithObjects:), @"DYInsCommentGlass");
    g_data_0x88ce50 = r1;
    return g_data_0x88ce50;
}

// [0x02b334..0x02b5ac] // Refs: NSValue
DYVal hook_or_fn_0x02b334(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r16, r17, r18;
    DYVal r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, tmp14, tmp15;
    DYVal v10, v2, v30, v8, v9;
    r1 = DYMsg(arg0, @selector(image));
    if (!r1) goto label_0x02b370;
    r2 = DYMsg(arg0, @selector(bounds));
    r3 = DYCallSDK(CGRectIsEmpty, r2, v30, arg2, arg3);
    if (!r3) goto label_0x02b398;
    return v30;
    r4 = DYMsg(r1, @selector(CGImage));
    if (!r4) goto label_0x02b3d8;
    r5 = DYCallSDK(objc_getAssociatedObject, r1, 0x88b921, arg2, arg3);
    if (!r5) goto label_0x02b3e0;
    r6 = DYMsg(r5, @selector(CGRectValue));
    goto label_0x02b524;
    goto label_0x02b528;

label_0x02b3e0: ;
    r7 = DYCallSDK(CGImageGetWidth, r4);
    r8 = DYCallSDK(CGImageGetHeight, r4);
    if (!r7) goto label_0x02b4f0;
    if (!r8) goto label_0x02b4f0;
    r9 = DYCallSDK(calloc, r8, 1);
    if (!r9) goto label_0x02b4f0;
    r10 = DYCallSDK(CGBitmapContextCreate, r9, r7, r8, 8);
    if (!r10) goto label_0x02b4ec;
    r11 = DYCallSDK(CGContextDrawImage, r10, r4, r8, 8);
    r12 = DYCallSDK(CGContextRelease, r10, r4, r8, 8);

label_0x02b45c: ;
    if (v8 == r8) goto label_0x02b4bc;

label_0x02b468: ;
    if (r7 == v10) goto label_0x02b4b0;
    goto label_0x02b468;

label_0x02b4b0: ;
    goto label_0x02b45c;
    r13 = DYCallSDK(free, r9);
    tmp14 = (((v9[v10] == 0) ? 0 : ((v10 > 0) ? DYVal(v10 ) : DYVal(0))) - ((v9[v10] == 0) ? r7 : ((v10 < r7) ? DYVal(v10 ) : DYVal(r7))));
    if (v9[v10] < 0) goto label_0x02b4f0;
    tmp15 = (((v9[v10] == 0) ? 0 : ((v8 > 0) ? DYVal(v8 ) : DYVal(0))) - ((v9[v10] == 0) ? r8 : ((v8 < r8) ? DYVal(v8 ) : DYVal(r8))));
    goto label_0x02b4f4;
    r16 = DYCallSDK(free, r9);

label_0x02b4f4: ;
    r17 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGRect:), v2);
    r18 = DYCallSDK(objc_setAssociatedObject, r1, 0x88b921, r17, 1);
    r19 = DYCallSDK(CGRectIsNull, r1, 0x88b921, r17, 1);
    r20 = DYMsg(arg0, @selector(bounds));
    if ((r19 & 1)) goto label_0x02b378;
    r21 = DYCallSDK(CGRectGetWidth, r20, 0x88b921, r17, 1);
    r22 = DYMsg(r1, @selector(size));
    r23 = DYMsg(r1, @selector(scale));
    r24 = DYMsg(arg0, @selector(bounds));
    r25 = DYCallSDK(CGRectGetHeight, r24, 0x88b921, r17, 1);
    r26 = DYMsg(r1, @selector(size));
    r27 = DYMsg(r1, @selector(scale));
    r28 = DYCallSDK(CGRectGetMinX, r27, 0x88b921, r17, 1);
    r29 = DYCallSDK(CGRectGetMinY, r28, 0x88b921, r17, 1);
    r30 = DYCallSDK(CGRectGetWidth, r29, 0x88b921, r17, 1);
    r31 = DYCallSDK(CGRectGetHeight, r30, 0x88b921, r17, 1);
    goto label_0x02b378;

label_0x02b370: ;
label_0x02b378: ;
label_0x02b398: ;
label_0x02b3d8: ;
label_0x02b4bc: ;
label_0x02b4ec: ;
label_0x02b4f0: ;
label_0x02b524: ;
label_0x02b528: ;
    return (DYVal)DYVal();
}

// [0x02b5ac..0x02b800] // Refs: NSString
DYVal hook_or_fn_0x02b5ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v30;
    r1 = hook_or_fn_0x02b800(arg0, v30, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (r2 != 6) goto label_0x02b694;
    if (g_data_0x88ce68 != -1) goto label_0x02b7a0;
    r3 = DYMsg(r1, @selector(length));
    if (!r3) goto label_0x02b69c;
    r4 = DYMsg(r1, @selector(rangeOfCharacterFromSet:), g_data_0x88ce60);
    if (r4 != 9223372036854775807) goto label_0x02b694;
    if (g_data_0x88ce78 != -1) goto label_0x02b7b8;

label_0x02b61c: ;
    r5 = DYMsg(r1, @selector(substringToIndex:), 2);
    r6 = DYMsg(g_data_0x88ce70, @selector(objectForKeyedSubscript:), r5);
    if (!r6) goto label_0x02b6a8;
    if (g_data_0x88ce98 != -1) goto label_0x02b7d0;

label_0x02b664: ;
    r7 = DYMsg(g_data_0x88ce90, @selector(objectForKeyedSubscript:), r1);
    if (!r7) goto label_0x02b6b0;
    goto label_0x02b6f4;

label_0x02b694: ;
    goto label_0x02b768;

label_0x02b69c: ;
    goto label_0x02b764;

label_0x02b6a8: ;
    goto label_0x02b764;

label_0x02b6b0: ;
    if (g_data_0x88ce88 != -1) goto label_0x02b7e8;

label_0x02b6c0: ;
    r8 = DYMsg(r1, @selector(substringToIndex:), 4);
    r9 = DYMsg(g_data_0x88ce80, @selector(objectForKeyedSubscript:), r8);
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x02b758;
    r11 = DYMsg(r9, @selector(isEqualToString:), @"市辖区");
    if ((r11 & 1)) goto label_0x02b758;
    r12 = DYMsg(r9, @selector(isEqualToString:), @"县");
    if (r12) goto label_0x02b758;
    r13 = hook_or_fn_0x02b87c(r9, @"县");
    r14 = hook_or_fn_0x02b87c(r1, @"县");
    r15 = DYMsg(r13, @selector(isEqualToString:), r14);
    if (!r15) goto label_0x02b778;
    return r1;

label_0x02b778: ;
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@");
    goto label_0x02b760;

label_0x02b7a0: ;
    r17 = DYCallSDK(dispatch_once, 0x88ce68, __global_block_0x02b964);
    goto label_0x02b5ec;

label_0x02b7b8: ;
    r18 = DYCallSDK(dispatch_once, 0x88ce78, __global_block_0x02bb08);
    goto label_0x02b61c;

label_0x02b7d0: ;
    r19 = DYCallSDK(dispatch_once, 0x88ce98, __global_block_0x02bb38);
    goto label_0x02b664;

label_0x02b7e8: ;
    r20 = DYCallSDK(dispatch_once, 0x88ce88, __global_block_0x02bb20);
    goto label_0x02b6c0;

label_0x02b5ec: ;
label_0x02b6f4: ;
label_0x02b758: ;
label_0x02b760: ;
label_0x02b764: ;
label_0x02b768: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKGlassFlexView

@implementation DKGlassFlexView

// [0x02b008..0x02b090]
- (id)_flexInteractionGestureView {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(flexSourceView));
    if (!r1) goto label_0x02b058;
    r2 = DYMsg(r1, @selector(window));
    if (!r2) goto label_0x02b058;
    goto label_0x02b080;

label_0x02b058: ;
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKGlassFlexView")), @selector(_flexInteractionGestureView));
    return r3;

label_0x02b080: ;
    return (id)DYVal();
}

// [0x02b090..0x02b0ac]
- (id)flexSourceView {
    return self->_flexSourceView;
}

// [0x02b0ac..0x02b0bc]
- (void)setFlexSourceView:(id)flexSourceView {
    self->_flexSourceView = flexSourceView;
    return;
}


@end
