// ============================================================================
//  TKKSCommentWallpaper.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSCommentWallpaper : NSObject
//  Layout    : Binary Class @ 0x880b60 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 22 methods, 103 helper/hook funcs
//  Pref Keys : DYInsCommentWallpaperBlur
//  Class Refs: CATransaction, CIContext, CIFilter, CIImage, NSCharacterSet, NSDictionary, NSMapTable, NSNotificationCenter (+22 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x07ad14..0x07ad34]
DYVal hook_or_fn_0x07ad14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x28][0x8][0x18]) goto label_0x07ad30;
    return (arg0[0x28][0x8][0x18])(arg0[0x20], arg1, arg2, arg0[0x28][0x8][0x18]);

label_0x07ad30: ;
    return v0;
}

// [0x07ad34..0x07aed4] // Refs: CATransaction, NSObject, TKKSConfig, UIView
DYVal hook_or_fn_0x07ad34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x30, local_0x38;
    DYVal v0, v30;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!(r2 & 1)) goto label_0x07ae94;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b278, v30, arg3);
    if (r3) goto label_0x07ae98;
    r4 = hook_or_fn_0x075704(arg0, g_data_0x88b278, v30, arg3);
    if (!r4) goto label_0x07aeac;
    r5 = [[NSObject alloc] init];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b1b0, r5, 1);
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b278, kCFBooleanTrue, 1);
    r8 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b1b8, kCFBooleanTrue, 1);
    r9 = [UIView performWithoutAnimation:&local_0x38];
    *&local_0x30 = /* weak */ arg0;
    r10 = [CATransaction begin];
    r11 = [CATransaction setCompletionBlock:&local_0x0];
    return (arg1[0x10])(arg1, &local_0x30, &local_0x0, 1);
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b278, 0, 1);
    r13 = [CATransaction commit];
    goto label_0x07aeb0;
    return (arg1[0x10])(arg1, g_data_0x88b278, 0, 1);
    return arg0;
    return (arg1[0x10])(arg1, g_data_0x88b278, 0, 1);
    goto label_0x07ae9c;
    goto label_0x07aec4;
    goto label_0x07aecc;

label_0x07aec4: ;
    r14 = __Unwind_Resume(v0);

label_0x07ae94: ;
label_0x07ae98: ;
label_0x07ae9c: ;
label_0x07aeac: ;
label_0x07aeb0: ;
label_0x07aecc: ;
    return (DYVal)DYVal();
}

// [0x07aed4..0x07aedc]
DYVal hook_or_fn_0x07aed4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] pauseDockButtonOffsets];
}

// [0x07aedc..0x07af28]
DYVal hook_or_fn_0x07aedc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x28);
}

// [0x07af28..0x07af98]
DYVal hook_or_fn_0x07af28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!*(arg0 + 0x28)) goto label_0x07af8c;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x28), g_data_0x88b1b0, arg2, arg3);
    if (r1 != arg0[0x20]) goto label_0x07af8c;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, *(arg0 + 0x28), g_data_0x88b1b0, 0, 1);
    r3 = hook_or_fn_0x075704(*(arg0 + 0x28), g_data_0x88b1b0, 0, 1);
    r4 = [(id)r3 polishInputBar];
    r5 = [(id)r3 reconcileOutgoingTail];

label_0x07af8c: ;
    return *(arg0 + 0x28);
}

// [0x07af98..0x07afb8]
DYVal hook_or_fn_0x07af98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x30][0x8][0x18]) goto label_0x07afb4;
    return (arg0[0x30][0x8][0x18])(arg0[0x30][0x8], arg0[0x38], arg2, arg0[0x30][0x8][0x18]);

label_0x07afb4: ;
    return v0;
}

// [0x07afb8..0x07afd8]
DYVal hook_or_fn_0x07afb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
}

// [0x07afd8..0x07affc]
DYVal hook_or_fn_0x07afd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x30], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x07affc..0x07b0a4]
DYVal hook_or_fn_0x07affc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (arg0[0x40] != 1) goto label_0x07b08c;
    r1 = hook_or_fn_0x075704(arg0[0x20], arg1, arg2, arg3);
    r2 = [(id)r1 setDidLogDockPair:0];
    r3 = hook_or_fn_0x07ad34(arg0[0x20], &local_0x0, 0, arg3);
    goto label_0x07b090;
    return (&local_0x0[0x10])(&local_0x0, &local_0x0, 0, arg3);
    return arg0[0x20];

label_0x07b08c: ;
label_0x07b090: ;
    return (DYVal)DYVal();
}

// [0x07b0a4..0x07b240] // Refs: TKKSRuntime
DYVal hook_or_fn_0x07b0a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    double d0 = 0.0, d1 = 0.0;
    r1 = [(id)*(arg0 + 0x40) window];
    if (!r1) goto label_0x07b224;
    r2 = [(id)*(arg0 + 0x38) viewIfLoaded];
    r3 = [(id)r2 window];
    r4 = [(id)*(arg0 + 0x40) window];
    if (r3 != r4) goto label_0x07b214;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x38), g_data_0x88a298, arg2, arg3);
    if (r5 != arg0[0x20]) goto label_0x07b210;
    r6 = [arg0[0x28] chatGlassEnabled];
    if (!r6) goto label_0x07b210;
    r7 = [arg0[0x28] chatInputBarStyle];
    if (r7 != 1) goto label_0x07b210;
    r8 = [TKKSRuntime safeBoolFrom:*(arg0 + 0x38) selectors:@[@"keyboardShowing"] defaultValue:0];
    if ((r8 & 1)) goto label_0x07b224;
    r9 = [(id)*(arg0 + 0x38) viewIfLoaded];
    r10 = [(id)r9 bounds];
    r11 = [(id)r9 convertRect:*(arg0 + 0x40) toView:@[@"keyboardShowing"]];
    r12 = DY_SDK_CALL(CGRectGetHeight, r11, g_data_0x88a298, *(arg0 + 0x40), @[@"keyboardShowing"]);
    r13 = DY_SDK_CALL(CGRectGetHeight, r12, g_data_0x88a298, *(arg0 + 0x40), @[@"keyboardShowing"]);
    if (d0 > 2) goto label_0x07b220;
    r14 = DY_SDK_CALL(CGRectGetMaxY, r13, g_data_0x88a298, *(arg0 + 0x40), @[@"keyboardShowing"]);
    r15 = DY_SDK_CALL(CGRectGetMaxY, r14, g_data_0x88a298, *(arg0 + 0x40), @[@"keyboardShowing"]);
    if (d0 > 2) goto label_0x07b220;
    return (arg0[0x30][0x10])(arg0[0x30], g_data_0x88a298, *(arg0 + 0x40), @[@"keyboardShowing"]);
    if (d1 <= 1) goto label_0x07b220;
    r16 = [TKKSRuntime log:@"[ChatDock] voice tap kept list position (adjustment %.1fpt)"];
    goto label_0x07b220;
    return *(arg0 + 0x38);

label_0x07b210: ;
label_0x07b214: ;
label_0x07b220: ;
label_0x07b224: ;
    return (DYVal)DYVal();
}

// [0x07b240..0x07b2a8]
DYVal hook_or_fn_0x07b240(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x30);
}

// [0x07b2a8..0x07b2c8]
DYVal hook_or_fn_0x07b2a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x30), (arg1 + 0x30), 7, arg3);
}

// [0x07b2c8..0x07b32c]
DYVal hook_or_fn_0x07b2c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x30)) goto label_0x07b320;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x30), g_data_0x88a298, arg2, arg3);
    if (r1 != arg0[0x20]) goto label_0x07b320;
    return (arg0[0x28][0x10])(arg0[0x28], g_data_0x88a298, arg2, arg3);
    r2 = DY_SDK_CALL(objc_setAssociatedObject, *(arg0 + 0x30), g_data_0x88a298, 0, 1);

label_0x07b320: ;
    return *(arg0 + 0x30);
}

// [0x07b32c..0x07b354]
DYVal hook_or_fn_0x07b32c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), 7, arg3);
}

// [0x07b354..0x07b37c]
DYVal hook_or_fn_0x07b354(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x07b37c..0x07b390]
DYVal hook_or_fn_0x07b37c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x8][0x18])(v8[0x8], arg1, arg2, v8[0x8][0x18]);
}

// [0x07b390..0x07b520] // Refs: TKKSRuntime, UIViewController
DYVal hook_or_fn_0x07b390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x07b4dc;
    r1 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"hostVC", @"viewController", @"parentViewController"]];
    r2 = [UIViewController class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg0, @[@"hostVC", @"viewController", @"parentViewController"]);
    if (!(r3 & 1)) goto label_0x07b3fc;
    r4 = hook_or_fn_0x075790(r1, r2, arg0, @[@"hostVC", @"viewController", @"parentViewController"]);
    if (r4) goto label_0x07b500;

label_0x07b3fc: ;
    r5 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"context", @"componentContext"]];
    r6 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"hostVC", @"viewController"]];
    r7 = [UIViewController class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, r5, @[@"hostVC", @"viewController"]);
    if (!(r8 & 1)) goto label_0x07b464;
    r9 = hook_or_fn_0x075790(r6, r7, r5, @[@"hostVC", @"viewController"]);
    if (r9) goto label_0x07b4f8;

label_0x07b464: ;
    if (!g_data_0x88b948) goto label_0x07b4e4;
    r10 = [(id)g_data_0x88b948 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r10) goto label_0x07b4ec;

label_0x07b48c: ;
    if ((*v8) == g_data_0x88b000) goto label_0x07b49c;
    r11 = DY_SDK_CALL(objc_enumerationMutation, g_data_0x88b948);
    r12 = [(*v8)[0] baseVC];
    if (!r12) goto label_0x07b4c4;
    if ((0 + 1) < r10) goto label_0x07b490;
    r13 = [(id)g_data_0x88b948 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r13) goto label_0x07b48c;
    goto label_0x07b4f0;

label_0x07b4dc: ;
    goto label_0x07b504;

label_0x07b4e4: ;
    goto label_0x07b4f8;

label_0x07b4ec: ;
    if ((*stack_chk_guard) != v8) goto label_0x07b51c;
    return 0;

label_0x07b51c: ;

label_0x07b490: ;
label_0x07b49c: ;
label_0x07b4c4: ;
label_0x07b4f0: ;
label_0x07b4f8: ;
label_0x07b500: ;
label_0x07b504: ;
    return (DYVal)DYVal();
}

// [0x07b520..0x07b538] // GlobalBlock struct @ 0x73c058 | Refs: TKKSRuntime
DYVal __global_block_invoke_0x07b520(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [TKKSRuntime log:@"[ChatDock] default input prompt suppressed"];
}

// [0x07b538..0x07b590] // GlobalBlock struct @ 0x73c2f8 | Refs: NSCharacterSet
DYVal __global_block_invoke_0x07b538(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r2 = [(id)r1 mutableCopy];
    r3 = [(id)r2 addCharactersInString:@".…．"];
    r4 = [(id)r2 copy];
    g_data_0x88cfb0 = r4;
    return r2;
}

// [0x07b590..0x07b594]
DYVal hook_or_fn_0x07b590(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x07b594..0x07b598]
DYVal hook_or_fn_0x07b594(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x07b598..0x07b674]
DYVal hook_or_fn_0x07b598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [(id)arg1 objectForKeyedSubscript:(*NSForegroundColorAttributeName)];
    r2 = [arg0[0x20] ink];
    r3 = [(id)r1 isEqual:r2];
    if (!(r3 & 1)) goto label_0x07b5f0;
    goto label_0x07b664;

label_0x07b5f0: ;
    r4 = [arg0[0x28] traitCollection];
    r5 = hook_or_fn_0x072550(arg1, r4);
    if (!r5) goto label_0x07b668;
    if (arg0[0x38][0x8][0x28]) goto label_0x07b648;
    r6 = [arg0[0x30] mutableCopy];
    *(arg0[0x38][0x8] + 0x28) = r6;

label_0x07b648: ;
    r7 = [arg0[0x20] ink];
    r8 = [arg0[0x38][0x8][0x28] addAttribute:(*NSForegroundColorAttributeName) value:r7 range:arg2];

label_0x07b668: ;
    return arg1;

label_0x07b664: ;
    return (DYVal)DYVal();
}

// [0x07b674..0x07b698]
DYVal hook_or_fn_0x07b674(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x38), arg1[0x38], 8, arg3);
}

// [0x07b698..0x07b6c0]
DYVal hook_or_fn_0x07b698(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x38], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x07b6c0..0x07b71c]
DYVal hook_or_fn_0x07b6c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07b6e4;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);

label_0x07b6e4: ;
    r1 = hook_or_fn_0x06fc8c();
    if (!r1) goto label_0x07b710;
    r2 = hook_or_fn_0x075818(arg1);
    if (!r2) goto label_0x07b70c;
    r3 = [(id)r2 polishMessageCell:arg1];

label_0x07b710: ;
    return arg1;

label_0x07b70c: ;
    return (DYVal)DYVal();
}

// [0x07b71c..0x07b774]
DYVal hook_or_fn_0x07b71c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07b73c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07b73c: ;
    r1 = hook_or_fn_0x06fc8c();
    if (!r1) goto label_0x07b768;
    r2 = hook_or_fn_0x075818(arg1);
    if (!r2) goto label_0x07b764;
    r3 = [(id)r2 polishMessageCell:arg1];

label_0x07b768: ;
    return arg1;

label_0x07b764: ;
    return (DYVal)DYVal();
}

// [0x07b774..0x07b7d4]
DYVal hook_or_fn_0x07b774(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07b798;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07b798: ;
    r1 = hook_or_fn_0x06fc8c();
    if (!r1) goto label_0x07b7c4;
    r2 = hook_or_fn_0x075818(arg1);
    if (!r2) goto label_0x07b7c0;
    r3 = [(id)r2 polishMessageCell:arg1];
    return arg1;

label_0x07b7c0: ;
label_0x07b7c4: ;
    return (DYVal)DYVal();
}

// [0x07b7d4..0x07b834]
DYVal hook_or_fn_0x07b7d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07b7f8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07b7f8: ;
    r1 = hook_or_fn_0x06fc8c();
    if (!r1) goto label_0x07b824;
    r2 = hook_or_fn_0x075818(arg1);
    if (!r2) goto label_0x07b820;
    r3 = [(id)r2 polishMessageCell:arg1];
    return arg1;

label_0x07b820: ;
label_0x07b824: ;
    return (DYVal)DYVal();
}

// [0x07b834..0x07b970] // Refs: TKKSConfig, TKKSRuntime, UIControl, UITableViewCell
DYVal hook_or_fn_0x07b834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07b860;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [UIControl class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x07b95c;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg2, g_data_0x88b258, arg2, arg3);
    r4 = [TKKSRuntime safeStringFrom:arg1 selectors:@[@"identifier"]];
    r5 = [(id)r4 isEqualToString:@"AWEIMMessageTailAddEmoticonComponent"];
    if (((r3 == 0) & 1)) goto label_0x07b958;
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg2, g_data_0x88b258, ((r5 != 0) ? kCFBooleanTrue : 0), 1);
    r7 = hook_or_fn_0x06fc8c(r6, g_data_0x88b258, ((r5 != 0) ? kCFBooleanTrue : 0), 1);
    if (!r7) goto label_0x07b958;
    r8 = [TKKSConfig shared];
    r9 = [(id)r8 chatStyle];
    if (r9) goto label_0x07b958;
    r10 = [(id)arg2 superview];
    if (!r10) goto label_0x07b954;

label_0x07b91c: ;
    r11 = [UITableViewCell class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11);
    if ((r12 & 1)) goto label_0x07b94c;
    r13 = [(id)r10 superview];
    if (!r13) goto label_0x07b954;
    goto label_0x07b91c;

label_0x07b94c: ;
    r14 = [(id)r13 setNeedsLayout];
    return arg1;

label_0x07b860: ;
label_0x07b954: ;
label_0x07b958: ;
label_0x07b95c: ;
    return (DYVal)DYVal();
}

// [0x07b970..0x07ba18] // Refs: TKKSConfig, TKKSRuntime
DYVal hook_or_fn_0x07b970(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07b994;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07b994: ;
    if (!arg2) goto label_0x07ba0c;
    r1 = hook_or_fn_0x06fc8c();
    if (!r1) goto label_0x07ba0c;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 chatStyle];
    if (r3) goto label_0x07ba0c;
    r4 = [TKKSRuntime safeObjectFrom:arg1 selectors:@[@"context"]];
    *&local_0x28 = /* weak */ r4;
    r5 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg1, @[@"context"]);
    return arg1;

label_0x07ba0c: ;
    return (DYVal)DYVal();
}

// [0x07ba18..0x07bb48] // Refs: TKKSConfig, UITableViewCell
DYVal hook_or_fn_0x07ba18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal w8;
    r1 = hook_or_fn_0x06fc8c(arg3, arg1, arg2, arg3);
    if (!r1) goto label_0x07ba64;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 chatStyle];
    if (!r3) goto label_0x07ba94;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07ba74;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07ba74: ;
    if (!0) goto label_0x07bb1c;
    r4 = hook_or_fn_0x07116c(arg2);
    if (!r4) goto label_0x07ba8c;
    r5 = [(id)arg2 isHidden];
    if (!(r5 & 1)) goto label_0x07bab0;

label_0x07ba8c: ;
    goto label_0x07bac0;

label_0x07ba94: ;
    r6 = hook_or_fn_0x07116c(arg2);
    if (!r6) goto label_0x07baa8;
    r7 = [(id)arg2 isHidden];
    if (!(r7 & 1)) goto label_0x07bb30;

label_0x07baa8: ;
    goto label_0x07bb40;
    r8 = [(id)arg2 alpha];

label_0x07bac0: ;
    if (0 == w8) goto label_0x07bb1c;
    r9 = [(id)arg2 superview];
    if (!r9) goto label_0x07bb18;

label_0x07bae4: ;
    r10 = [UITableViewCell class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10);
    if ((r11 & 1)) goto label_0x07bb14;
    r12 = [(id)r9 superview];
    if (!r12) goto label_0x07bb18;
    goto label_0x07bae4;
    r13 = [(id)r12 setNeedsLayout];
    return arg1;
    r14 = [(id)arg2 alpha];

label_0x07bb40: ;
    goto label_0x07ba68;

label_0x07ba64: ;
label_0x07ba68: ;
label_0x07bab0: ;
label_0x07bb14: ;
label_0x07bb18: ;
label_0x07bb1c: ;
label_0x07bb30: ;
    return (DYVal)DYVal();
}

// [0x07bb48..0x07bba4]
DYVal hook_or_fn_0x07bb48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07bb6c;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);

label_0x07bb6c: ;
    r1 = hook_or_fn_0x06fc8c();
    if (!r1) goto label_0x07bb98;
    r2 = hook_or_fn_0x075818(arg1);
    if (!r2) goto label_0x07bb94;
    r3 = [(id)r2 polishMessageCell:arg1];

label_0x07bb98: ;
    return arg1;

label_0x07bb94: ;
    return (DYVal)DYVal();
}

// [0x07bba4..0x07bc04]
DYVal hook_or_fn_0x07bba4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07bbc8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07bbc8: ;
    r1 = hook_or_fn_0x06fc8c();
    if (!r1) goto label_0x07bbf4;
    r2 = hook_or_fn_0x075818(arg1);
    if (!r2) goto label_0x07bbf0;
    r3 = [(id)r2 polishMessageCell:arg1];
    return arg1;

label_0x07bbf0: ;
label_0x07bbf4: ;
    return (DYVal)DYVal();
}

// [0x07bc04..0x07bc5c]
DYVal hook_or_fn_0x07bc04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x075818(arg1, arg1, arg2, arg3);
    r2 = [(id)r1 restoreCellToNative:arg1 container:0];
    r3 = hook_or_fn_0x070618(arg1, arg1, arg1, 0);
    if (!arg0[0x20][0x8][0x18]) goto label_0x07bc4c;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(prepareForReuse), arg1, 0);
    return arg1;

label_0x07bc4c: ;
    return (DYVal)DYVal();
}

// [0x07bc5c..0x07bd00] // Refs: TKKSRuntime, UITableViewCell
DYVal hook_or_fn_0x07bc5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [TKKSRuntime safeObjectFrom:*(arg0 + 0x20) selectors:@[@"attachCell"]];
    r2 = [UITableViewCell class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, *(arg0 + 0x20), @[@"attachCell"]);
    if (!(r3 & 1)) goto label_0x07bcf0;
    r4 = [(id)r1 window];
    if (!r4) goto label_0x07bcf0;
    r5 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"currentContext"]];
    if (r5 != *(arg0 + 0x20)) goto label_0x07bcf0;
    r6 = [(id)r1 setNeedsLayout];
    return *(arg0 + 0x20);

label_0x07bcf0: ;
    return (DYVal)DYVal();
}

// [0x07bd00..0x07bd5c]
DYVal hook_or_fn_0x07bd00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07bd24;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07bd24: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07bd48;
    r2 = [(id)r1 setBgComponent:arg1];
    r3 = [(id)r1 scheduleRefresh];
    return arg1;

label_0x07bd48: ;
    return (DYVal)DYVal();
}

// [0x07bd5c..0x07bdb8]
DYVal hook_or_fn_0x07bd5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07bd80;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07bd80: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07bda4;
    r2 = [(id)r1 setBgComponent:arg1];
    r3 = [(id)r1 scheduleRefresh];
    return arg1;

label_0x07bda4: ;
    return (DYVal)DYVal();
}

// [0x07bdb8..0x07be18]
DYVal hook_or_fn_0x07bdb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07bddc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07bddc: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07be04;
    r2 = [(id)r1 setNaviBarComponent:arg1];
    r3 = [(id)r1 applyNativeNaviBarMaskState];
    r4 = [(id)r1 scheduleRefresh];
    return arg1;

label_0x07be04: ;
    return (DYVal)DYVal();
}

// [0x07be18..0x07be6c]
DYVal hook_or_fn_0x07be18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07be34;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07be34: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07be5c;
    r2 = [(id)r1 setNaviBarComponent:arg1];
    r3 = [(id)r1 applyNativeNaviBarMaskState];
    r4 = [(id)r1 scheduleRefresh];
    return arg1;

label_0x07be5c: ;
    return (DYVal)DYVal();
}

// [0x07be6c..0x07bebc]
DYVal hook_or_fn_0x07be6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07be88;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07be88: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07beac;
    r2 = [(id)r1 setNaviBarComponent:arg1];
    r3 = [(id)r1 applyNativeNaviBarMaskState];
    return arg1;

label_0x07beac: ;
    return (DYVal)DYVal();
}

// [0x07bebc..0x07bf0c]
DYVal hook_or_fn_0x07bebc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07bed8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07bed8: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07befc;
    r2 = [(id)r1 setNaviBarComponent:arg1];
    r3 = [(id)r1 applyNativeNaviBarMaskState];
    return arg1;

label_0x07befc: ;
    return (DYVal)DYVal();
}

// [0x07bf0c..0x07bf70]
DYVal hook_or_fn_0x07bf0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07bf34;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07bf34: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07bf5c;
    r2 = [(id)r1 setIsMultiselectMode:arg3];
    r3 = [(id)r1 attachAndRefresh];
    return arg1;

label_0x07bf5c: ;
    return (DYVal)DYVal();
}

// [0x07bf70..0x07bfd4]
DYVal hook_or_fn_0x07bf70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a280, arg2, arg3);
    if (!r1) goto label_0x07bfb0;
    r2 = [(id)r1 boolValue];
    if ((r2 & 1)) goto label_0x07bfb4;

label_0x07bfb0: ;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07bfc4;
    r3 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28]);
    return arg1;

label_0x07bfb4: ;
label_0x07bfc4: ;
    return (DYVal)DYVal();
}

// [0x07bfd4..0x07c028]
DYVal hook_or_fn_0x07bfd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07bff0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a280, arg2, arg3);
    if (!r1) goto label_0x07c018;
    r2 = [(id)r1 boolValue];
    if (!r2) goto label_0x07c018;
    r3 = hook_or_fn_0x0732ec(arg1, 1, arg2, arg3);
    return arg1;

label_0x07bff0: ;
label_0x07c018: ;
    return (DYVal)DYVal();
}

// [0x07c028..0x07c120] // Refs: TKKSChatTelegramOverlayView
DYVal hook_or_fn_0x07c028(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c054;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], v30, arg3);
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a280, v30, arg3);
    if (!r1) goto label_0x07c080;
    r2 = [(id)r1 boolValue];
    if (!r2) goto label_0x07c080;
    r3 = hook_or_fn_0x0732ec(arg1, 1, v30, arg3);
    goto label_0x07c104;
    r4 = [(id)arg1 superview];
    r5 = [(id)r4 subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x07c100;

label_0x07c0b4: ;
    if ((*v8) == g_data_0x88a000) goto label_0x07c0c4;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [TKKSChatTelegramOverlayView class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r8);
    if (!(r9 & 1)) goto label_0x07c0e0;
    r10 = [(*v8)[0] isHidden];
    if (!(r10 & 1)) goto label_0x07c0f8;
    if ((0 + 1) < r6) goto label_0x07c0b8;
    r11 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x07c0b4;
    goto label_0x07c100;
    r12 = hook_or_fn_0x0732ec(arg1, 1, &local_0x0, &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x07c11c;
    return arg1;

label_0x07c11c: ;

label_0x07c054: ;
label_0x07c080: ;
label_0x07c0b8: ;
label_0x07c0c4: ;
label_0x07c0e0: ;
label_0x07c0f8: ;
label_0x07c100: ;
label_0x07c104: ;
    return (DYVal)DYVal();
}

// [0x07c120..0x07c17c]
DYVal hook_or_fn_0x07c120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c144;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07c144: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07c168;
    r2 = [(id)r1 setConsecutiveComponent:arg1];
    r3 = [(id)r1 scheduleRefresh];
    return arg1;

label_0x07c168: ;
    return (DYVal)DYVal();
}

// [0x07c17c..0x07c1d8]
DYVal hook_or_fn_0x07c17c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c1a0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07c1a0: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07c1c4;
    r2 = [(id)r1 setConsecutiveComponent:arg1];
    r3 = [(id)r1 scheduleRefresh];
    return arg1;

label_0x07c1c4: ;
    return (DYVal)DYVal();
}

// [0x07c1d8..0x07c228]
DYVal hook_or_fn_0x07c1d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c1f4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07c1f4: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07c218;
    r2 = [(id)r1 setConsecutiveComponent:arg1];
    r3 = [(id)r1 scheduleRefresh];
    return arg1;

label_0x07c218: ;
    return (DYVal)DYVal();
}

// [0x07c228..0x07c284]
DYVal hook_or_fn_0x07c228(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c24c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07c24c: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07c270;
    r2 = [(id)r1 setBackComponent:arg1];
    r3 = [(id)r1 scheduleRefresh];
    return arg1;

label_0x07c270: ;
    return (DYVal)DYVal();
}

// [0x07c284..0x07c2d4]
DYVal hook_or_fn_0x07c284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c2a0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07c2a0: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07c2c4;
    r2 = [(id)r1 setTitleNameComponent:arg1];
    r3 = [(id)r1 scheduleRefresh];
    return arg1;

label_0x07c2c4: ;
    return (DYVal)DYVal();
}

// [0x07c2d4..0x07c324]
DYVal hook_or_fn_0x07c2d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c2f0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07c2f0: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07c314;
    r2 = [(id)r1 setTitleAvatarComponent:arg1];
    r3 = [(id)r1 scheduleRefresh];
    return arg1;

label_0x07c314: ;
    return (DYVal)DYVal();
}

// [0x07c324..0x07c374]
DYVal hook_or_fn_0x07c324(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c340;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07c340: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07c364;
    r2 = [(id)r1 setTitleAvatarComponent:arg1];
    r3 = [(id)r1 scheduleRefresh];
    return arg1;

label_0x07c364: ;
    return (DYVal)DYVal();
}

// [0x07c374..0x07c3c4]
DYVal hook_or_fn_0x07c374(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c390;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07c390: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07c3b4;
    r2 = [(id)r1 setVoipComponent:arg1];
    r3 = [(id)r1 scheduleRefresh];
    return arg1;

label_0x07c3b4: ;
    return (DYVal)DYVal();
}

// [0x07c3c4..0x07c420]
DYVal hook_or_fn_0x07c3c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c3e8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07c3e8: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07c40c;
    r2 = [(id)r1 setVoipComponent:arg1];
    r3 = [(id)r1 scheduleRefresh];
    return arg1;

label_0x07c40c: ;
    return (DYVal)DYVal();
}

// [0x07c420..0x07c47c]
DYVal hook_or_fn_0x07c420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c444;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07c444: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07c468;
    r2 = [(id)r1 setChatDetailComponent:arg1];
    r3 = [(id)r1 scheduleRefresh];
    return arg1;

label_0x07c468: ;
    return (DYVal)DYVal();
}

// [0x07c47c..0x07c4cc]
DYVal hook_or_fn_0x07c47c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x075790(arg1, arg1, arg2, arg3);
    r2 = [(id)r1 beginKeyboardHide:arg2];
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c4bc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x07c4bc: ;
    return (DYVal)DYVal();
}

// [0x07c4cc..0x07c588]
DYVal hook_or_fn_0x07c4cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    double d0 = 0.0, d11 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c51c;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], v30, arg3);
    r2 = DY_SDK_CALL(CGRectGetHeight, r1, arg0[0x28], v30, arg3);
    r3 = DY_SDK_CALL(CGRectGetHeight, r2, arg0[0x28], v30, arg3);
    if (d11 <= (d0 + 0.5)) goto label_0x07c57c;
    r4 = hook_or_fn_0x075790(arg1, arg0[0x28], v30, arg3);
    r5 = [(id)r4 keyboardHiding];
    if (!r5) goto label_0x07c578;
    r6 = [(id)r4 resolvedTableView];
    r7 = [(id)r4 applyFoldedLayoutDuringKeyboardHideForTable:r6];

label_0x07c57c: ;
    return arg1;

label_0x07c51c: ;
label_0x07c578: ;
    return (DYVal)DYVal();
}

// [0x07c588..0x07c5f8] // Refs: TKKSConfig
DYVal hook_or_fn_0x07c588(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x07c5dc;
    r3 = hook_or_fn_0x075790(arg1, arg1, arg2, arg3);
    r4 = [(id)r3 trackOutgoingTail];
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c5e8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x07c5dc: ;
label_0x07c5e8: ;
    return (DYVal)DYVal();
}

// [0x07c5f8..0x07c6a8] // Refs: TKKSConfig
DYVal hook_or_fn_0x07c5f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x07c648;
    r3 = hook_or_fn_0x075790(arg1, arg1, arg2, arg3);
    goto label_0x07c64c;

label_0x07c648: ;
    r4 = [0 resolvedTableView];
    r5 = [0 followsOutgoingTailInTable:r4];
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c688;
    r6 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2);

label_0x07c688: ;
    if (!r5) goto label_0x07c694;
    r7 = [0 reconcileOutgoingTail];
    return arg1;

label_0x07c64c: ;
label_0x07c694: ;
    return (DYVal)DYVal();
}

// [0x07c6a8..0x07c70c] // Refs: TKKSConfig
DYVal hook_or_fn_0x07c6a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c6c8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x07c700;
    r3 = hook_or_fn_0x075790(arg1, arg0[0x28], arg2, arg3);
    r4 = [(id)r3 reconcileOutgoingTail];

label_0x07c700: ;
    return arg1;

label_0x07c6c8: ;
    return (DYVal)DYVal();
}

// [0x07c70c..0x07c77c]
DYVal hook_or_fn_0x07c70c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x075790(arg1, arg1, arg2, arg3);
    r2 = [(id)r1 outgoingTailTable];
    if (arg2 != r2) goto label_0x07c75c;
    r3 = [(id)r1 cancelOutgoingTail];
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c768;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x07c75c: ;
label_0x07c768: ;
    return (DYVal)DYVal();
}

// [0x07c77c..0x07c820] // Refs: TKKSConfig
DYVal hook_or_fn_0x07c77c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c7a4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x07c80c;
    r3 = [(id)arg1 viewIfLoaded];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x07c810;
    r5 = hook_or_fn_0x075790(arg1, arg0[0x28], arg2, arg3);
    r6 = [(id)r5 usesNativeKeyboardLayout];
    if ((r6 & 1)) goto label_0x07c80c;
    r7 = [(id)r5 scheduleRefresh];
    return arg1;

label_0x07c7a4: ;
label_0x07c80c: ;
label_0x07c810: ;
    return (DYVal)DYVal();
}

// [0x07c820..0x07c9e8] // Refs: TKKSConfig, TKKSRuntime
DYVal hook_or_fn_0x07c820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x20, local_0x58;
    DYVal v30, v8, w8;
    double d0 = 0.0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x07c86c;
    r3 = hook_or_fn_0x075790(arg1, arg1, arg2, v30);
    goto label_0x07c870;

label_0x07c86c: ;
    r4 = [0 usesNativeKeyboardLayout];
    if (!(r4 & 1)) goto label_0x07c88c;
    goto label_0x07c894;
    r5 = [0 isGuardingCallList];

label_0x07c894: ;
    r6 = [0 resolvedTableView];
    r7 = [0 followsOutgoingTailInTable:r6];
    if (!r7) goto label_0x07c918;
    r8 = [0 isDeferringOutgoingScroll];
    if (!r8) goto label_0x07c918;
    *&local_0x58 = /* weak */ arg1;
    r9 = [0 setDeferredOutgoingScroll:&local_0x20];
    goto label_0x07c9c8;
    r10 = [(id)r6 contentOffset];
    if (!arg0[0x20][0x8][0x18]) goto label_0x07c93c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], &local_0x20);

label_0x07c93c: ;
    if ((((r6 != 0) ? w8 : (0 + 1)) & 1)) goto label_0x07c980;
    if ((&local_0x20 & 1)) goto label_0x07c960;
    r11 = [(id)r6 contentOffset];
    if (d0 <= 1) goto label_0x07c980;

label_0x07c960: ;
    r12 = [(id)r6 contentOffset];
    r13 = [TKKSRuntime log:@"[ChatKeyboard] native scroll to latest animated=%d offset=%.0f->%.0f"];

label_0x07c980: ;
    if (!r5) goto label_0x07c988;
    r14 = [0 restoreCallListAnchor];

label_0x07c988: ;
    if (!r7) goto label_0x07c990;
    r15 = [0 reconcileOutgoingTail];

label_0x07c990: ;
    if ((v8 & 1)) goto label_0x07c9c8;
    r16 = [(id)arg1 viewIfLoaded];
    r17 = [(id)r16 window];
    if (!r17) goto label_0x07c9c8;
    r18 = [0 scheduleRefresh];
    return arg1;
    r19 = __Unwind_Resume(arg1);

label_0x07c870: ;
label_0x07c88c: ;
label_0x07c918: ;
label_0x07c9c8: ;
    return (DYVal)DYVal();
}

// [0x07c9e8..0x07ca40]
DYVal hook_or_fn_0x07c9e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07ca0c;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLoad), arg2, arg3);

label_0x07ca0c: ;
    r1 = hook_or_fn_0x075790(arg1);
    if (!r1) goto label_0x07ca30;
    r2 = [(id)r1 setMessageListVC:arg1];
    r3 = [(id)r1 scheduleRefresh];
    return arg1;

label_0x07ca30: ;
    return (DYVal)DYVal();
}

// [0x07ca40..0x07cb84] // Refs: TKKSConfig
DYVal hook_or_fn_0x07ca40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30;
    double d1 = 0.0, d8 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07ca6c;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLayoutSubviews), v30, arg3);
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x07cb78;
    r3 = hook_or_fn_0x075790(arg1, @selector(viewDidLayoutSubviews), v30, arg3);
    if (!r3) goto label_0x07cb74;
    r4 = [(id)r3 isMultiselectMode];
    if ((r4 & 1)) goto label_0x07cb74;
    r5 = [(id)r3 resolvedTableView];
    r6 = [(id)arg1 view];
    r7 = [(id)r6 frame];
    if (d1 <= 4) goto label_0x07cae0;
    goto label_0x07caf8;

label_0x07cae0: ;
    if (!r5) goto label_0x07cb00;
    r8 = [(id)r5 frame];
    if (d8 <= 4) goto label_0x07cb04;
    r9 = [(id)r3 layoutOverlays];
    goto label_0x07cb04;
    r10 = [(id)r3 restoreCallListAnchor];
    r11 = [(id)r3 keyboardHiding];
    if (!r11) goto label_0x07cb18;
    r12 = [(id)r3 applyFoldedLayoutDuringKeyboardHideForTable:r5];

label_0x07cb18: ;
    r13 = [(id)r3 resolvedInputVC];
    r14 = DY_SDK_CALL(objc_getAssociatedObject, r13, g_data_0x88b1b8);
    r15 = [(id)r3 followsOutgoingTailInTable:r5];
    if (!r15) goto label_0x07cb54;
    r16 = [(id)r3 reconcileOutgoingTail];
    goto label_0x07cb68;

label_0x07cb54: ;
    r17 = [(id)r14 hasFoldedTail];
    if (!r17) goto label_0x07cb68;
    r18 = [(id)r3 syncTableBottomSpacingForDock:r14 idle:1];

label_0x07cb78: ;
    return arg1;

label_0x07ca6c: ;
label_0x07caf8: ;
label_0x07cb00: ;
label_0x07cb04: ;
label_0x07cb68: ;
label_0x07cb74: ;
    return (DYVal)DYVal();
}

// [0x07cb84..0x07cc00]
DYVal hook_or_fn_0x07cb84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07cbc4;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07cbc4: ;
    r2 = hook_or_fn_0x075790(arg1);
    if (!r2) goto label_0x07cbec;
    r3 = [(id)r2 setIsMultiselectMode:arg2];
    r4 = [(id)r2 attachAndRefresh];
    return arg1;

label_0x07cbec: ;
    return (DYVal)DYVal();
}

// [0x07cc00..0x07cd14] // Refs: TKKSConfig
DYVal hook_or_fn_0x07cc00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07cc38;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x07cc3c;
    r2 = [TKKSConfig shared];
    r3 = hook_or_fn_0x06fc8c(r2, arg0[0x28], arg2, arg3);
    if (!r3) goto label_0x07cc98;
    r4 = [(id)r2 chatStyle];
    if (r4 < 0) goto label_0x07cc98;
    r5 = hook_or_fn_0x075790(arg1, arg0[0x28], arg2, arg3);
    if (!r5) goto label_0x07cc98;
    r6 = [(id)r5 isMultiselectMode];
    if (!r6) goto label_0x07ccf0;

label_0x07cc98: ;
    r7 = hook_or_fn_0x06fc8c();
    if (!r7) goto label_0x07ccf8;
    r8 = [(id)r2 chatStyle];
    if (r8 < 2) goto label_0x07ccf8;
    r9 = hook_or_fn_0x075790(arg1);
    if (!r9) goto label_0x07cce8;
    r10 = [(id)r9 isMultiselectMode];
    if ((r10 & 1)) goto label_0x07cce8;
    r11 = [(id)r9 telegramExtraHeightForIndexPath:arg3];
    goto label_0x07ccf8;

label_0x07ccf0: ;
    return arg1;

label_0x07cc38: ;
label_0x07cc3c: ;
label_0x07cce8: ;
label_0x07ccf8: ;
    return (DYVal)DYVal();
}

// [0x07cd14..0x07cda0]
DYVal hook_or_fn_0x07cd14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07cd84;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    if (!r1) goto label_0x07cd88;
    r2 = hook_or_fn_0x06fc8c(r1, arg0[0x28], arg2, arg3);
    if (!r2) goto label_0x07cd88;
    r3 = hook_or_fn_0x075790(arg1, arg0[0x28], arg2, arg3);
    if (!r3) goto label_0x07cd7c;
    r4 = [(id)r3 polishMessageCell:r1];
    goto label_0x07cd88;

label_0x07cd84: ;
    return 0;

label_0x07cd7c: ;
label_0x07cd88: ;
    return (DYVal)DYVal();
}

// [0x07cda0..0x07ce24]
DYVal hook_or_fn_0x07cda0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07cddc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07cddc: ;
    r1 = hook_or_fn_0x06fc8c();
    if (!r1) goto label_0x07ce0c;
    r2 = hook_or_fn_0x075790(arg1);
    if (!arg3) goto label_0x07ce08;
    if (!r2) goto label_0x07ce08;
    r3 = [(id)r2 polishMessageCell:arg3];
    return arg1;

label_0x07ce08: ;
label_0x07ce0c: ;
    return (DYVal)DYVal();
}

// [0x07ce24..0x07ce5c]
DYVal hook_or_fn_0x07ce24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!*(arg0 + 0x28)) goto label_0x07ce50;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07ce50;
    r1 = (arg0[0x20][0x8][0x18])(*(arg0 + 0x28), arg0[0x30], 0, arg3);

label_0x07ce50: ;
    return *(arg0 + 0x28);
}

// [0x07ce5c..0x07ce7c]
DYVal hook_or_fn_0x07ce5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 8, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x28), (arg1 + 0x28), 8, arg3);
}

// [0x07ce7c..0x07ce98]
DYVal hook_or_fn_0x07ce7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_dispose(arg0[0x20], 8, arg2, arg3);
}

// [0x07ce98..0x07cf14] // Refs: TKKSChatCoordinator
DYVal hook_or_fn_0x07ce98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a290, arg2, arg3);
    if (r1) goto label_0x07ceec;
    r2 = [[TKKSChatCoordinator alloc] initWithBaseVC:arg1];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg1, g_data_0x88a290, r2, 1);
    if (!arg0[0x20][0x8][0x18]) goto label_0x07cf00;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLoad), r2, 1);
    r4 = [(id)r2 scheduleRefresh];
    return arg1;

label_0x07ceec: ;
label_0x07cf00: ;
    return (DYVal)DYVal();
}

// [0x07cf14..0x07cf64]
DYVal hook_or_fn_0x07cf14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07cf3c;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewWillAppear:), arg2, arg3);
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a290, arg2, arg3);
    r2 = [(id)r1 attachAndRefresh];
    return arg1;

label_0x07cf3c: ;
    return (DYVal)DYVal();
}

// [0x07cf64..0x07d01c]
DYVal hook_or_fn_0x07cf64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a290, arg2, arg3);
    r2 = [(id)r1 setDidShowChat:1];
    if (!arg0[0x20][0x8][0x18]) goto label_0x07cfa8;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidAppear:), arg2, arg3);

label_0x07cfa8: ;
    r3 = [(id)r1 attachAndRefresh];
    r4 = [(id)r1 popRecoveryToken];
    if (!r4) goto label_0x07d008;
    r5 = [(id)r1 observingUIKitPop];
    if ((r5 & 1)) goto label_0x07d008;
    r6 = [(id)r1 popGesture];
    if (r6) goto label_0x07d00c;
    r7 = [(id)r1 popRecoveryToken];
    r8 = [(id)r1 finishPopWithToken:r7 cancelled:1];
    return arg1;

label_0x07d008: ;
label_0x07d00c: ;
    return (DYVal)DYVal();
}

// [0x07d01c..0x07d0dc] // Refs: UIPanGestureRecognizer
DYVal hook_or_fn_0x07d01c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07d0c4;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    if (!r1) goto label_0x07d0c4;
    r2 = [UIPanGestureRecognizer class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg3, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x07d0bc;
    r4 = [(id)arg1 viewIfLoaded];
    r5 = [(id)arg3 velocityInView:r4];
    if (d8 <= d0) goto label_0x07d0b8;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a290, r4, arg3);
    r7 = [(id)r6 captureInputBeforePop];
    r8 = [(id)r6 watchPopGesture:arg3];

label_0x07d0bc: ;
    goto label_0x07d0c8;

label_0x07d0c4: ;
    return 0;

label_0x07d0b8: ;
label_0x07d0c8: ;
    return (DYVal)DYVal();
}

// [0x07d0dc..0x07d214]
DYVal hook_or_fn_0x07d0dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x38, local_0x8;
    DYVal v30;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a290, arg2, v30);
    r2 = [(id)r1 cancelOutgoingTail];
    r3 = [(id)arg1 transitionCoordinator];
    if (!r1) goto label_0x07d1e0;
    r4 = [(id)r1 observingUIKitPop];
    if ((r4 & 1)) goto label_0x07d1e0;
    r5 = [(id)r3 initiallyInteractive];
    if (!r5) goto label_0x07d1e0;
    r6 = [(id)r3 viewControllerForKey:(*UITransitionContextFromViewControllerKey)];
    if (r6 != arg1) goto label_0x07d1e0;
    r7 = [(id)r1 captureInputBeforePop];
    r8 = [(id)r1 popRecoveryToken];
    if (!r8) goto label_0x07d1dc;
    *&local_0x38 = /* weak */ r1;
    r9 = [(id)r3 animateAlongsideTransition:0 completion:&local_0x8];
    r10 = [(id)r1 setObservingUIKitPop:r9];
    if (!arg0[0x20][0x8][0x18]) goto label_0x07d1f4;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewWillDisappear:), arg2, &local_0x8);
    return arg1;
    r11 = __Unwind_Resume(arg1, @selector(viewWillDisappear:), arg2, &local_0x8);

label_0x07d1dc: ;
label_0x07d1e0: ;
label_0x07d1f4: ;
    return (DYVal)DYVal();
}

// [0x07d214..0x07d304] // Refs: TKKSRuntime
DYVal hook_or_fn_0x07d214(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a290, arg2, v30);
    r2 = [TKKSRuntime safeObjectFrom:arg2 selectors:@[@"fromViewController"]];
    if (!r1) goto label_0x07d2e0;
    if (r2 != 0) goto label_0x07d2e0;
    r3 = [(id)r1 observingUIKitPop];
    if ((r3 & 1)) goto label_0x07d2d0;
    r4 = [(id)r1 customPopContext];
    if (!r4) goto label_0x07d2d0;
    r5 = [(id)r1 customPopContext];
    if (r5 == arg2) goto label_0x07d2d0;
    r6 = [(id)r1 popRecoveryToken];
    r7 = [(id)r1 finishPopWithToken:r6 cancelled:0];

label_0x07d2d0: ;
    r8 = [(id)r1 captureInputBeforePop];
    r9 = [(id)r1 setCustomPopContext:arg2];
    if (!arg0[0x20][0x8][0x18]) goto label_0x07d2ec;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2);
    return arg1;

label_0x07d2e0: ;
label_0x07d2ec: ;
    return (DYVal)DYVal();
}

// [0x07d304..0x07d468] // Refs: TKKSConfig, TKKSRuntime
DYVal hook_or_fn_0x07d304(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x38, local_0x8;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07d32c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, v30);
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a290, arg2, v30);
    r2 = [TKKSRuntime safeObjectFrom:arg2 selectors:@[@"fromViewController"]];
    if (!r1) goto label_0x07d450;
    r3 = [(id)r1 observingUIKitPop];
    if ((r3 & 1)) goto label_0x07d450;
    if (!r2) goto label_0x07d37c;
    if (r2 != arg1) goto label_0x07d450;

label_0x07d37c: ;
    r4 = [(id)r1 customPopContext];
    if (!r4) goto label_0x07d3b4;
    r5 = [(id)r1 customPopContext];
    if (r5 == arg2) goto label_0x07d3b4;
    goto label_0x07d44c;
    r6 = [TKKSConfig shared];
    r7 = [(id)r6 chatGlassEnabled];
    if (!r4) goto label_0x07d3e4;
    if ((r7 & 1)) goto label_0x07d3e8;
    goto label_0x07d450;

label_0x07d3e4: ;
    if (!r7) goto label_0x07d450;

label_0x07d3e8: ;
    r8 = [(id)r1 popRecoveryToken];
    if (!r8) goto label_0x07d44c;
    *&local_0x38 = /* weak */ r1;
    r9 = DY_SDK_CALL(dispatch_time, 0, 0x14dc9380);
    r10 = DY_SDK_CALL(dispatch_after, r9, dispatch_main_q, &local_0x8);
    return arg1;

label_0x07d32c: ;
label_0x07d3b4: ;
label_0x07d44c: ;
label_0x07d450: ;
    return (DYVal)DYVal();
}

// [0x07d468..0x07d504]
DYVal hook_or_fn_0x07d468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07d490;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a290, arg2, arg3);
    r2 = [(id)r1 customPopContext];
    if (!r2) goto label_0x07d4d4;
    r3 = [(id)r1 customPopContext];
    if (r3 != arg2) goto label_0x07d4f0;

label_0x07d4d4: ;
    r4 = [(id)r1 popRecoveryToken];
    r5 = [(id)r1 finishPopWithToken:r4 cancelled:0];
    return arg1;

label_0x07d490: ;
label_0x07d4f0: ;
    return (DYVal)DYVal();
}

// [0x07d504..0x07d608] // Refs: TKKSConfig
DYVal hook_or_fn_0x07d504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07d530;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLayoutSubviews), arg2, arg3);
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a290, arg2, arg3);
    if (!r1) goto label_0x07d5f8;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 chatGlassEnabled];
    if ((r3 & 1)) goto label_0x07d58c;
    r4 = [(id)r1 syncTimelineAxis];
    r5 = [(id)r1 nativeTopTip];
    r6 = [(id)r1 layoutTopTip:r5];

label_0x07d58c: ;
    r7 = [TKKSConfig shared];
    r8 = [(id)r7 chatGlassEnabled];
    if (!r8) goto label_0x07d5f8;
    r9 = [(id)r1 layoutOverlays];
    r10 = [(id)r1 polishInputBar];
    r11 = [TKKSConfig shared];
    r12 = [(id)r11 chatHidePushGuide];
    if (!r12) goto label_0x07d5f4;
    r13 = [(id)arg1 isViewLoaded];
    if (!r13) goto label_0x07d5f8;
    r14 = [(id)arg1 view];
    r15 = [(id)r1 hidePushGuideBannersInView:r14 depth:9];
    return arg1;

label_0x07d530: ;
label_0x07d5f4: ;
label_0x07d5f8: ;
    return (DYVal)DYVal();
}

// [0x07d608..0x07d698] // Refs: TKKSConfig
DYVal hook_or_fn_0x07d608(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a290, arg2, arg3);
    if (!r1) goto label_0x07d664;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 chatGlassEnabled];
    if (!r3) goto label_0x07d664;
    r4 = [(id)r1 effectiveLightBackdrop];
    goto label_0x07d684;
    if (!((r4 != 0) ? 3 : (0 + 1))[0x20][0x8][0x18]) goto label_0x07d680;
    return (((r4 != 0) ? 3 : (0 + 1))[0x20][0x8][0x18])(arg1, @selector(preferredStatusBarStyle), arg2, arg3);
    goto label_0x07d684;

label_0x07d680: ;
    return 0;

label_0x07d664: ;
label_0x07d684: ;
    return (DYVal)DYVal();
}

// [0x07d698..0x07d8e8] // Refs: TKKSConfig
DYVal hook_or_fn_0x07d698(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal v2, v8;
    double d0 = 0.0, d12 = 0.0, d13 = 0.0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a290, arg2, arg3);
    r2 = [(id)r1 usesNativeKeyboardLayout];
    if (!r2) goto label_0x07d708;
    r3 = [(id)r1 keyboardHiding];
    if ((r3 & 1)) goto label_0x07d708;
    r4 = [TKKSConfig shared];
    r5 = [(id)r4 chatGlassEnabled];
    if (!r5) goto label_0x07d708;
    r6 = [(id)r1 releaseIdleTailForKeyboard];

label_0x07d708: ;
    r7 = [(id)r1 resolvedTableView];
    r8 = [(id)r1 followsOutgoingTailInTable:r7];
    r9 = [(id)r1 didShowChat];
    if ((v8 & 1)) goto label_0x07d750;
    r10 = [(id)r1 restoreKeyboardTail];
    if ((v8 & 1)) goto label_0x07d750;
    r11 = [(id)r1 isGuardingCallList];
    if (!(r11 & 1)) goto label_0x07d7e8;

label_0x07d750: ;

label_0x07d754: ;
    r12 = [(id)r1 setLastNotifiedInputFrame:v2];
    r13 = [(id)r1 setHasNotifiedInputFrame:1];
    if (!arg0[0x20][0x8][0x18]) goto label_0x07d784;
    r14 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07d784: ;
    if (!r1) goto label_0x07d7ac;
    r15 = [TKKSConfig shared];
    r16 = [(id)r15 chatGlassEnabled];
    if (!r16) goto label_0x07d7ac;
    r17 = [(id)r1 layoutOverlays];
    r18 = [(id)r1 polishInputBar];
    r19 = [(id)r1 isGuardingCallList];
    if (!r19) goto label_0x07d7bc;
    r20 = [(id)r1 restoreCallListAnchor];
    goto label_0x07d7cc;

label_0x07d7bc: ;
    if (!0) goto label_0x07d7cc;
    r21 = (0[0x10])(0);

label_0x07d7cc: ;
    if (!r8) goto label_0x07d7d4;
    r22 = [(id)r1 reconcileOutgoingTail];
    return arg1;

label_0x07d7e8: ;
    r23 = [(id)r1 hasNotifiedInputFrame];
    if (v8) goto label_0x07d754;
    if (!r23) goto label_0x07d754;
    r24 = DY_SDK_CALL(CGRectGetHeight, r23);
    r25 = [(id)r1 lastNotifiedInputFrame];
    r26 = DY_SDK_CALL(CGRectGetHeight, r25);
    if (d0 <= 12) goto label_0x07d750;
    r27 = [(id)r1 resolvedInputVC];
    r28 = [(id)arg1 viewIfLoaded];
    r29 = [(id)r1 canRecoverFoldedInput:r27 inChatView:r28];
    if (!r29) goto label_0x07d750;
    r30 = [(id)r1 resolvedTableView];
    if (!r30) goto label_0x07d8dc;
    r31 = [(id)r30 adjustedContentInset];
    r32 = [(id)r30 contentSize];
    r33 = [(id)r30 bounds];
    r34 = DY_SDK_CALL(CGRectGetHeight, r33, r27, r28);
    r35 = [(id)r30 contentOffset];
    if ((d12 + (d13 - d0)) <= 5) goto label_0x07d8dc;
    r36 = [(id)arg1 viewIfLoaded];
    r37 = hook_or_fn_0x072d64(r30, r36, r27, r28);
    goto label_0x07d8e0;

label_0x07d8dc: ;
    goto label_0x07d754;

label_0x07d7ac: ;
label_0x07d7d4: ;
label_0x07d8e0: ;
    return (DYVal)DYVal();
}

// [0x07d8e8..0x07d9fc] // Refs: TKKSConfig
DYVal hook_or_fn_0x07d8e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v2, v30;
    double d0 = 0.0, d11 = 0.0, d9 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07d918;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], v30, arg3);
    goto label_0x07d91c;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a290, v30, arg3);
    r3 = [(id)r2 isGuardingCallList];
    if (!r3) goto label_0x07d95c;
    r4 = [(id)r2 guardedCallListFrame];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, g_data_0x88a290, v30, arg3);
    if (d0 <= 100) goto label_0x07d95c;
    r6 = [(id)r2 guardedCallListFrame];
    goto label_0x07d9e8;

label_0x07d95c: ;
    if (!r2) goto label_0x07d9e8;
    r7 = [TKKSConfig shared];
    r8 = [(id)r7 chatGlassEnabled];
    if (!(r8 & 1)) goto label_0x07d9e4;
    r9 = [(id)r2 isMultiselectMode];
    if ((r9 & 1)) goto label_0x07d9e8;
    if (d11 <= 100) goto label_0x07d9e8;
    r10 = [(id)r2 usesNativeKeyboardLayout];
    if ((r10 & 1)) goto label_0x07d9b8;
    r11 = [(id)r2 nativeTailAfterKeyboard];
    if ((r11 & 1)) goto label_0x07d9b8;
    r12 = DY_SDK_CALL(CGRectGetMaxY, r11);
    r13 = [(id)r2 extraListHeightForNativeBottom:v2];

label_0x07d9b8: ;
    if (d9 <= 4) goto label_0x07d9e8;
    r14 = [(id)r2 setNativeNavTopOffset:v2];
    goto label_0x07d9e8;
    return arg1;

label_0x07d918: ;
label_0x07d91c: ;
label_0x07d9e4: ;
label_0x07d9e8: ;
    return (DYVal)DYVal();
}

// [0x07d9fc..0x07da20]
DYVal hook_or_fn_0x07d9fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) finishPopWithToken:arg0[0x20] cancelled:1];
    return *(arg0 + 0x28);
}

// [0x07da20..0x07da90]
DYVal hook_or_fn_0x07da20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [(id)arg1 isCancelled];
    if (!r1) goto label_0x07da78;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x28);
    r3 = [(id)*(arg0[0x20] + 0x28) finishPopWithToken:arg0[0x20][0x20] cancelled:0];
    return *(arg0[0x20] + 0x28);

label_0x07da78: ;
    return (DYVal)DYVal();
}

// [0x07da90..0x07dab4]
DYVal hook_or_fn_0x07da90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) finishPopWithToken:arg0[0x20] cancelled:1];
    return *(arg0 + 0x28);
}

// [0x07dab4..0x07db44] // Refs: TKKSRuntime, UIView
DYVal hook_or_fn_0x07dab4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07dad4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSRuntime safeObjectFrom:arg1 selectors:@[@"tipsContainer"]];
    r2 = [UIView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg1, @[@"tipsContainer"]);
    if (!(r3 & 1)) goto label_0x07db34;
    r4 = [(id)r1 window];
    if (!r4) goto label_0x07db34;
    r5 = hook_or_fn_0x075818(r1, r2, arg1, @[@"tipsContainer"]);
    r6 = [(id)r5 layoutTopTip:r1];
    return arg1;

label_0x07dad4: ;
label_0x07db34: ;
    return (DYVal)DYVal();
}

// [0x07db44..0x07dd90] // Refs: TKKSRuntime
DYVal hook_or_fn_0x07db44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x28, local_0x70;
    DYVal v29, v8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07dd7c;
    r1 = [*0x88b950 baseVC];
    r2 = [(id)r1 viewIfLoaded];
    r3 = [*0x88b950 resolvedInputVC];
    r4 = [*0x88b950 callListAnchor];
    if (!r4) goto label_0x07dcf0;

label_0x07dbe8: ;
    r5 = [*0x88b950 callMenuGeneration];
    r6 = [TKKSRuntime safeIntegerFrom:r3 selectors:@[@"currentInputType"] defaultValue:-1];
    *(v29 - 0x70) = /* weak */ *0x88b950;
    *(v29 - 0x78) = /* weak */ r3;
    goto label_0x07dd4c;
    r7 = [*0x88b950 canRecoverFoldedInput:r3 inChatView:&local_0x28];
    if (!(r7 & 1)) goto label_0x07dd40;
    r8 = [*0x88b950 resolvedTableView];
    r9 = hook_or_fn_0x072d64(r8, &local_0x28, r3, &local_0x28);
    if (!r9) goto label_0x07dd4c;
    goto label_0x07dbe8;

label_0x07dd4c: ;
    r10 = (v8[0x8][0x18])(arg1, &local_0x70, &local_0x70);
    return arg1;

label_0x07dcf0: ;
label_0x07dd40: ;
label_0x07dd7c: ;
    return (DYVal)DYVal();
}

// [0x07dd90..0x07de94] // Refs: TKKSRuntime
DYVal hook_or_fn_0x07dd90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v30;
    double d1 = 0.0;
    if (!*(arg0 + 0x28)) goto label_0x07de84;
    r1 = [(id)*(arg0 + 0x28) callMenuGeneration];
    if (r1 != arg0[0x38]) goto label_0x07de84;
    r2 = [(id)*(arg0 + 0x28) isShowingChatAfterPop];
    if (!r2) goto label_0x07de84;
    r3 = [(id)*(arg0 + 0x28) resolvedInputVC];
    if (r3 != *(arg0 + 0x30)) goto label_0x07de80;
    r4 = [(id)*(arg0 + 0x28) baseVC];
    r5 = [(id)r4 viewIfLoaded];
    r6 = [(id)*(arg0 + 0x28) canRecoverFoldedInput:*(arg0 + 0x30) inChatView:r5];
    if (!r6) goto label_0x07de78;
    r7 = [TKKSRuntime safeIntegerFrom:*(arg0 + 0x30) selectors:@[@"currentInputType"] defaultValue:-1];
    if (r7 != arg0[0x40]) goto label_0x07de84;
    return (arg0[0x20][0x10])(arg0[0x20], v30, *(arg0 + 0x30), @[@"currentInputType"]);
    if (d1 <= 1) goto label_0x07de84;
    r8 = [TKKSRuntime log:@"[ChatDock] call menu cancel kept message position (adjustment %.1fpt)"];
    goto label_0x07de84;
    return *(arg0 + 0x28);

label_0x07de78: ;
label_0x07de80: ;
label_0x07de84: ;
    return (DYVal)DYVal();
}

// [0x07de94..0x07df20]
DYVal hook_or_fn_0x07de94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [(id)*(arg0 + 0x38) callMenuGeneration];
    if (r1 != arg0[0x40]) goto label_0x07dec4;
    r2 = [(id)*(arg0 + 0x38) beginCallListGuardWithAnchor:arg0[0x20]];

label_0x07dec4: ;
    if (!arg0[0x28]) goto label_0x07ded0;
    return (arg0[0x28][0x10])(arg0[0x28]);
    r3 = [(id)*(arg0 + 0x38) restoreCallListAnchor];
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0);
    return *(arg0 + 0x38);

label_0x07ded0: ;
    return (DYVal)DYVal();
}

// [0x07df20..0x07df44]
DYVal hook_or_fn_0x07df20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    r3 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), 7, arg3);
}

// [0x07df44..0x07dfe8]
DYVal hook_or_fn_0x07df44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    r1 = [(id)*(arg0 + 0x28) baseVC];
    r2 = [(id)r1 transitionCoordinator];
    r3 = [(id)r2 animateAlongsideTransition:0 completion:&local_0x8];
    if ((r3 & 1)) goto label_0x07dfd8;
    r4 = DY_SDK_CALL(dispatch_time, 0, 0x17d78400, 0, &local_0x8);
    r5 = DY_SDK_CALL(dispatch_after, r4, dispatch_main_q, arg0[0x20], &local_0x8);
    return r2;

label_0x07dfd8: ;
    return (DYVal)DYVal();
}

// [0x07dfe8..0x07dfec]
DYVal hook_or_fn_0x07dfe8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, arg0[0x20], arg2, arg3);
}

// [0x07dfec..0x07e00c]
DYVal hook_or_fn_0x07dfec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 7, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x30), (arg1 + 0x30), 7, arg3);
}

// [0x07e00c..0x07e02c]
DYVal hook_or_fn_0x07e00c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x07e02c..0x07e100] // Refs: TKKSConfig
DYVal hook_or_fn_0x07e02c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v8;
    r1 = (v8[0x8][0x18])(arg1, arg1, arg2, arg3);
    r2 = [(id)arg1 window];
    if (!r2) goto label_0x07e07c;
    r3 = hook_or_fn_0x075818(arg1, arg1, arg2, arg3);
    goto label_0x07e080;

label_0x07e07c: ;
    r4 = [0 setGroupTabsBar:arg1];
    r5 = [0 backgroundView];
    if (!r5) goto label_0x07e0b0;
    r6 = [0 effectiveLightBackdrop];
    goto label_0x07e0e4;
    r7 = [TKKSConfig shared];
    r8 = [(id)arg1 traitCollection];
    r9 = [(id)r7 isDarkActiveForTraitCollection:r8];
    r10 = hook_or_fn_0x073c34(arg1, r6, r8);
    return arg1;

label_0x07e080: ;
label_0x07e0b0: ;
label_0x07e0e4: ;
    return (DYVal)DYVal();
}

// [0x07e100..0x07e1a0]
DYVal hook_or_fn_0x07e100(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v8;
    r1 = (v8[0x8][0x18])(arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a288, arg2, arg3);
    if (!r2) goto label_0x07e18c;
    if (!r1) goto label_0x07e18c;
    r3 = [(id)r2 nativeBackgrounds];
    r4 = [(id)r1 contentView];
    r5 = [(id)r3 removeObjectForKey:r4];
    r6 = [(id)arg1 setNeedsLayout];
    return r1;

label_0x07e18c: ;
    return (DYVal)DYVal();
}

// [0x07e1a0..0x07e21c] // Refs: TKKSRuntime
DYVal hook_or_fn_0x07e1a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [arg0[0x20] hookChatBaseVC];
    r2 = [arg0[0x20] hookMessageListVC];
    r3 = [arg0[0x20] hookNaviBarComponents];
    r4 = [arg0[0x20] hookGroupChatTabs];
    r5 = [arg0[0x20] hookCallMenuCancellation];
    r6 = [arg0[0x20] hookBackgroundComponent];
    r7 = [arg0[0x20] hookMessageBaseCell];
    r8 = [arg0[0x20] hookTopMessageTips];
    r9 = [arg0[0x20] hookInputBarAndPurify];
    r10 = [TKKSRuntime log:@"[ChatHook] chat hooks installed (%@)"];
    return r10;
}

// [0x07e21c..0x07e298] // GlobalBlock struct @ 0x73bc18
DYVal __global_block_invoke_0x07e21c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x88b948 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x07e280;

label_0x07e254: ;
    if ((*v8) == g_data_0x88b000) goto label_0x07e264;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] attachAndRefresh];
    if ((0 + 1) < r2) goto label_0x07e258;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x07e254;
    if ((*stack_chk_guard) != (*v8)) goto label_0x07e294;
    return r1;

label_0x07e294: ;

label_0x07e258: ;
label_0x07e264: ;
label_0x07e280: ;
    return (DYVal)DYVal();
}

// [0x07f3a4..0x07f3a8]
DYVal hook_or_fn_0x07f3a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] drawInRect:arg2];
}

// [0x07f3a8..0x07f428] // GlobalBlock struct @ 0x73c388 | Refs: CIContext, NSDictionary
DYVal __global_block_invoke_0x07f3a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r2 = [CIContext contextWithOptions:r1];
    g_data_0x88cfd8 = r2;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x07f424;
    return r1;

label_0x07f424: ;
    return (DYVal)DYVal();
}

// [0x07f428..0x07f54c] // Refs: UIColor
DYVal hook_or_fn_0x07f428(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x10, local_0x18, local_0x20, local_0x28, local_0x8;
    double d0 = 0.0;
    if (!arg0) goto label_0x07f46c;
    r1 = [UIColor clearColor];
    r2 = [(id)arg0 isEqual:r1];
    if (!(r2 & 1)) goto label_0x07f474;

label_0x07f46c: ;
    goto label_0x07f514;

label_0x07f474: ;
    if (!arg1) goto label_0x07f494;
    r3 = [(id)arg0 resolvedColorWithTraitCollection:arg1];
    goto label_0x07f49c;

label_0x07f494: ;
    r4 = [(id)arg0 getRed:&local_0x28 green:&local_0x20 blue:&local_0x18 alpha:&local_0x10];
    if ((r4 & 1)) goto label_0x07f4c0;
    r5 = [(id)arg0 getWhite:&local_0x8 alpha:&local_0x10];
    if (!r5) goto label_0x07f50c;

label_0x07f4c0: ;
    if (d0 ls 0.02) goto label_0x07f50c;
    if ((d0 - 0.02) <= 0.08) goto label_0x07f528;

label_0x07f50c: ;
    return 0;

label_0x07f528: ;
    goto label_0x07f510;

label_0x07f49c: ;
label_0x07f510: ;
label_0x07f514: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSCommentWallpaper

@implementation TKKSCommentWallpaper

// [0x07e298..0x07e324]
- (id)init {
    DYVal r1, r2, r3, r4;
    r1 = [super init];
    if (!r1) goto label_0x07e314;
    r2 = [NSMapTable weakToStrongObjectsMapTable];
    *(r1 + 0x18) = r2;
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [(id)r3 addObserver:r1 selector:@selector(refresh) name:@"TKKSConfigDidChangeNotification" object:0];
    return r1;

label_0x07e314: ;
    return (id)DYVal();
}

// [0x07e324..0x07e374]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x07e374..0x07e47c]
- (void)clearBackgroundOfView:(id)clearBackgroundOfView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30;
    if (!clearBackgroundOfView) goto label_0x07e470;
    r1 = [clearBackgroundOfView backgroundColor];
    if (!r1) goto label_0x07e46c;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 isEqual:r2];
    if ((r3 & 1)) goto label_0x07e46c;
    r4 = [clearBackgroundOfView traitCollection];
    r5 = [(id)r1 resolvedColorWithTraitCollection:r4];
    r6 = [(id)r5 CGColor];
    r7 = DY_SDK_CALL(CGColorGetAlpha, r6, v30, r4);
    if (clearBackgroundOfView ls 0.01) goto label_0x07e468;
    r8 = [self nativeColors];
    r9 = [(id)r8 objectForKey:clearBackgroundOfView];
    if (r9) goto label_0x07e450;
    r10 = [self nativeColors];
    r11 = [(id)r10 setObject:r1 forKey:clearBackgroundOfView];

label_0x07e450: ;
    r12 = [UIColor clearColor];
    r13 = [clearBackgroundOfView setBackgroundColor:r12];

label_0x07e470: ;
    return;

label_0x07e468: ;
label_0x07e46c: ;
    return;
}

// [0x07e47c..0x07e74c]
- (void)clearCoversInView:(id)clearCoversInView panel:(id)panel depth:(NSUInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!panel) goto label_0x07e730;
    if (!clearCoversInView) goto label_0x07e730;
    if (!depth) goto label_0x07e730;
    r1 = panel.bounds;
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30, clearCoversInView, panel);
    r3 = clearCoversInView.subviews;
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r4) goto label_0x07e728;

label_0x07e510: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x07e520;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x07e520: ;
    r6 = [self imageView];
    if (v8[0] == r6) goto label_0x07e58c;
    r7 = [v8[0] isHidden];
    if ((r7 & 1)) goto label_0x07e58c;
    r8 = [v8[0] alpha];
    if (d0 > d9) goto label_0x07e58c;
    r9 = [UIImageView class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if ((r10 & 1)) goto label_0x07e58c;
    r11 = [UIVisualEffectView class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r11);
    if ((r12 & 1)) goto label_0x07e58c;
    r13 = [UITextView class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r13);
    if (!(r14 & 1)) goto label_0x07e59c;
    if ((0 + 1) < r4) goto label_0x07e514;
    goto label_0x07e71c;

label_0x07e59c: ;
    r15 = [UITextField class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r15);
    if ((r16 & 1)) goto label_0x07e590;
    r17 = [UILabel class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r17);
    if (!(r18 & 1)) goto label_0x07e634;
    r19 = [v8[0] layer];
    r20 = [(id)r19 cornerRadius];
    if (d0 <= d10) goto label_0x07e58c;
    r21 = [v8[0] backgroundColor];
    r22 = [v8[0] traitCollection];
    r23 = hook_or_fn_0x07f428(r21, r22);
    if (!r23) goto label_0x07e590;
    r24 = [self clearBackgroundOfView:v8[0]];
    goto label_0x07e590;

label_0x07e634: ;
    r25 = [UIControl class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r25);
    if (!(r26 & 1)) goto label_0x07e668;
    r27 = [v8[0] layer];
    r28 = [(id)r27 cornerRadius];
    if (d0 <= d10) goto label_0x07e6b4;
    goto label_0x07e6bc;
    r29 = [v8[0] bounds];
    r30 = DY_SDK_CALL(CGRectGetWidth, r29, r25);
    if (d0 < d8) goto label_0x07e688;
    r31 = [v8[0] bounds];
    r32 = DY_SDK_CALL(CGRectGetHeight, r31, r25);
    if (d0 >= d12) goto label_0x07e700;

label_0x07e688: ;
    r33 = [v8[0] layer];
    r34 = [(id)r33 cornerRadius];
    if (d0 <= d10) goto label_0x07e6b4;
    r35 = [v8[0] bounds];
    r36 = DY_SDK_CALL(CGRectGetHeight, r35);
    if (d0 >= d11) goto label_0x07e6bc;
    goto label_0x07e708;

label_0x07e6bc: ;
    r37 = [v8[0] backgroundColor];
    r38 = [v8[0] traitCollection];
    r39 = hook_or_fn_0x07f428(r37, r38);
    if (!r39) goto label_0x07e708;
    r40 = [self clearBackgroundOfView:v8[0]];
    r41 = [self clearCoversInView:v8[0] panel:panel depth:(depth - 1)];
    goto label_0x07e590;
    r42 = [(id)r3 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r42) goto label_0x07e510;
    if ((*stack_chk_guard) != r39) goto label_0x07e748;
    return;

label_0x07e748: ;

label_0x07e514: ;
label_0x07e58c: ;
label_0x07e590: ;
label_0x07e668: ;
label_0x07e6b4: ;
label_0x07e700: ;
label_0x07e708: ;
label_0x07e71c: ;
label_0x07e728: ;
label_0x07e730: ;
    return;
}

// [0x07e74c..0x07ea10]
- (void)clearSiblingInputBarBackdropForPanel:(id)clearSiblingInputBarBackdropForPanel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = clearSiblingInputBarBackdropForPanel.superview;
    if (!r1) goto label_0x07e9f0;
    r2 = clearSiblingInputBarBackdropForPanel.bounds;
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, v30, clearSiblingInputBarBackdropForPanel);
    r4 = [(id)r1 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0x100) count:16];
    if (!r5) goto label_0x07e9e8;

label_0x07e7e8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x07e7fc;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x07e7fc: ;
    if (v8[0] == clearSiblingInputBarBackdropForPanel) goto label_0x07e9d0;
    r7 = [v8[0] isHidden];
    if ((r7 & 1)) goto label_0x07e9d0;
    r8 = [v8[0] alpha];
    if (d0 > d9) goto label_0x07e9d0;
    r9 = [v8[0] class];
    r10 = DY_SDK_CALL(NSStringFromClass, r9);
    r11 = [((r10 == 0) ? @"" : r10) containsString:@"CommentInputContainerView"];
    if (!r11) goto label_0x07e9cc;
    r12 = [v8[0] backgroundColor];
    r13 = [v8[0] traitCollection];
    r14 = hook_or_fn_0x07f428(r12, r13, @"CommentInputContainerView");
    if (!r14) goto label_0x07e88c;
    r15 = [self clearBackgroundOfView:v8[0]];
    r16 = [v8[0] subviews];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (!r17) goto label_0x07e9ac;

label_0x07e8bc: ;
    if ((*v8) == (*v8)) goto label_0x07e8cc;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x07e8cc: ;
    r19 = [v8[0] isHidden];
    if ((r19 & 1)) goto label_0x07e994;
    r20 = [v8[0] alpha];
    if (d0 > d9) goto label_0x07e994;
    r21 = [UIVisualEffectView class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r21);
    if ((r22 & 1)) goto label_0x07e994;
    r23 = [v8[0] bounds];
    r24 = DY_SDK_CALL(CGRectGetWidth, r23, r21);
    if (d0 < d8) goto label_0x07e994;
    r25 = [v8[0] bounds];
    r26 = DY_SDK_CALL(CGRectGetHeight, r25, r21);
    if (d0 < 36) goto label_0x07e994;
    r27 = [v8[0] layer];
    r28 = [(id)r27 cornerRadius];
    if (d0 <= d10) goto label_0x07e990;
    r29 = [v8[0] backgroundColor];
    r30 = [v8[0] traitCollection];
    r31 = hook_or_fn_0x07f428(r29, r30);
    if (!r31) goto label_0x07e994;
    r32 = [self clearBackgroundOfView:v8[0]];
    goto label_0x07e994;
    if ((0 + 1) < r17) goto label_0x07e8c0;
    r33 = [(id)r16 countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (r33) goto label_0x07e8bc;
    if ((0 + 1) < 0x4042000000000000) goto label_0x07e7f0;
    r34 = [@selector(iconOnlyMode) countByEnumeratingWithState:&local_0x80 objects:(v29 - 0x100) count:16];
    if (r34) goto label_0x07e7e8;
    if ((*stack_chk_guard) != v8) goto label_0x07ea0c;
    return;

label_0x07ea0c: ;

label_0x07e7f0: ;
label_0x07e88c: ;
label_0x07e8c0: ;
label_0x07e990: ;
label_0x07e994: ;
label_0x07e9ac: ;
label_0x07e9cc: ;
label_0x07e9d0: ;
label_0x07e9e8: ;
label_0x07e9f0: ;
    return;
}

// [0x07ea10..0x07eb74]
- (void)restoreColorsOutsidePanel:(id)restoreColorsOutsidePanel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = restoreColorsOutsidePanel.superview;
    r2 = [self nativeColors];
    r3 = [(id)r2 keyEnumerator];
    r4 = [(id)r3 allObjects];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r5) goto label_0x07eb54;

label_0x07ea90: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x07eaa0;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    if (!((r1 == 0) ? restoreColorsOutsidePanel : r1)) goto label_0x07eabc;
    if ((*v8)[0] == ((r1 == 0) ? restoreColorsOutsidePanel : r1)) goto label_0x07eb40;
    r7 = [(*v8)[0] isDescendantOfView:((r1 == 0) ? restoreColorsOutsidePanel : r1)];
    if ((r7 & 1)) goto label_0x07eb40;

label_0x07eabc: ;
    r8 = [(*v8)[0] backgroundColor];
    r9 = [UIColor clearColor];
    r10 = [(id)r8 isEqual:r9];
    if (!r10) goto label_0x07eb28;
    r11 = [self nativeColors];
    r12 = [(id)r11 objectForKey:(*v8)[0]];
    r13 = [(*v8)[0] setBackgroundColor:r12];

label_0x07eb28: ;
    r14 = [self nativeColors];
    r15 = [(id)r14 removeObjectForKey:(*v8)[0]];
    if ((0 + 1) < r5) goto label_0x07ea94;
    r16 = [(id)r4 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r16) goto label_0x07ea90;
    if ((*stack_chk_guard) != v8) goto label_0x07eb70;
    return;

label_0x07eb70: ;

label_0x07ea94: ;
label_0x07eaa0: ;
label_0x07eb40: ;
label_0x07eb54: ;
    return;
}

// [0x07eb74..0x07f2d4] // Keys: DYInsCommentWallpaperBlur
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89;
    DYVal local_0x30, local_0x60;
    DYVal v0, v2, v3, v4, v9;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self controller];
    r2 = [(id)r1 viewIfLoaded];
    r3 = [TKKSConfig shared];
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 objectForKey:@"DYInsCommentWallpaperBlur"];
    if (!r5) goto label_0x07ec20;
    r6 = [(id)r4 integerForKey:@"DYInsCommentWallpaperBlur"];
    r7 = [self revision];
    r8 = [(id)r3 wallpaperRevision];
    if (r7 == r8) goto label_0x07ec68;
    r9 = [(id)r3 wallpaperRevision];
    r10 = [self setRevision:r9];
    r11 = [(id)r3 wallpaperImageForSlot:8];
    r12 = [self setRawImage:r11];

label_0x07ec68: ;
    r13 = [self rawImage];
    if (!r13) goto label_0x07efd4;
    r14 = [(id)r2 window];
    if (!r14) goto label_0x07efd4;
    if (r7 != r8) goto label_0x07ecc8;
    r15 = [self appliedBlurPercent];
    if (r15 != ((@selector(iconOnlyMode) < 0x64) ? @selector(iconOnlyMode) : 100)) goto label_0x07ecc8;
    r16 = [self renderedImage];
    if (r16) goto label_0x07f0b4;

label_0x07ecc8: ;
    r17 = [self rawImage];
    if (!r17) goto label_0x07f028;
    if (!((@selector(iconOnlyMode) < 0x64) ? @selector(iconOnlyMode) : 100)) goto label_0x07f030;
    if (g_data_0x88cfc8 == r17) goto label_0x07f03c;

label_0x07ecf8: ;
    r18 = [(id)r17 size];
    r19 = [(id)r17 scale];
    if (d0 <= 0.0) goto label_0x07ed24;
    r20 = [(id)r17 scale];

label_0x07ed24: ;
    r21 = [UIGraphicsImageRendererFormat defaultFormat];
    r22 = [(id)r21 setScale:v2];
    r23 = [(id)r21 setOpaque:1];
    r24 = [[UIGraphicsImageRenderer alloc] initWithSize:r21 format:v3];
    r25 = [(id)r24 imageWithActions:&local_0x60];
    r26 = [[CIImage alloc] initWithImage:r25];
    if (!r26) goto label_0x07f07c;
    r27 = [(id)r26 extent];
    r28 = [CIFilter filterWithName:@"CIAffineClamp"];
    r29 = [(id)r28 setValue:r26 forKey:(*kCIInputImageKey)];
    r30 = [NSValue valueWithCGAffineTransform:&local_0x30];
    r31 = [(id)r28 setValue:r30 forKey:@"inputTransform"];
    r32 = [(id)r28 outputImage];
    r33 = [CIFilter filterWithName:@"CIGaussianBlur"];
    r34 = [(id)r33 setValue:((r32 == 0) ? r26 : r32) forKey:(*kCIInputImageKey)];
    r35 = [NSNumber numberWithDouble:(CGAffineTransformIdentity[0x20] / 100)];
    r36 = [(id)r33 setValue:r35 forKey:(*kCIInputRadiusKey)];
    r37 = [(id)r33 outputImage];
    if (!r37) goto label_0x07f05c;
    if (g_data_0x88cfe0 != -1) goto label_0x07f2bc;

label_0x07ef4c: ;
    r38 = [(id)g_data_0x88cfd8 createCGImage:r37 fromRect:v3];
    if (!r38) goto label_0x07f05c;
    r39 = [UIImage imageWithCGImage:r38 scale:0 orientation:v4];
    r40 = DY_SDK_CALL(CGImageRelease, r38, r38, 0);
    g_data_0x88cfc8 = r17;
    g_data_0x88a2a8 = ((@selector(iconOnlyMode) < 0x64) ? @selector(iconOnlyMode) : 100);
    g_data_0x88cfd0 = ((r39 == 0) ? r17 : r39);
    goto label_0x07f064;

label_0x07efd4: ;
    r41 = [self imageView];
    r42 = [(id)r41 removeFromSuperview];
    r43 = [self imageView];
    r44 = [(id)r43 setImage:0];
    r45 = [self setRenderedImage:0];
    r46 = [self setAppliedBlurPercent:-1];
    r47 = [self restoreColorsOutsidePanel:0];
    goto label_0x07f298;

label_0x07f028: ;
    goto label_0x07f098;
    goto label_0x07f098;

label_0x07f03c: ;
    if (v9[0x2a8] != r43) goto label_0x07ecf8;
    if (!g_data_0x88cfd0) goto label_0x07ecf8;
    goto label_0x07f098;

label_0x07f064: ;
    goto label_0x07f084;
    r48 = [self setRenderedImage:r17];
    r49 = [self setAppliedBlurPercent:r43];
    r50 = [self restoreColorsOutsidePanel:r2];
    r51 = [(id)r2 bounds];
    r52 = DY_SDK_CALL(CGRectIsEmpty, r51, r2);
    if ((r52 & 1)) goto label_0x07f298;
    r53 = [self imageView];
    if (r53) goto label_0x07f120;
    r54 = [(id)r2 bounds];
    r55 = [[UIImageView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r56 = [(id)r55 setContentMode:2];
    r57 = [(id)r55 setClipsToBounds:1];
    r58 = [(id)r55 setUserInteractionEnabled:0];
    r59 = [(id)r55 setAccessibilityElementsHidden:1];
    r60 = [(id)r55 setAutoresizingMask:18];
    r61 = [self setImageView:r55];

label_0x07f120: ;
    r62 = [self imageView];
    r63 = [(id)r62 image];
    r64 = [self renderedImage];
    if (r63 == r64) goto label_0x07f17c;
    r65 = [self renderedImage];
    r66 = [(id)r62 setImage:r65];
    r67 = [(id)r62 frame];
    r68 = [(id)r2 bounds];
    r69 = DY_SDK_CALL(CGRectEqualToRect, r68, r65);
    if ((r69 & 1)) goto label_0x07f198;
    r70 = [(id)r2 bounds];
    r71 = [(id)r62 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x07f198: ;
    r72 = [(id)r2 layer];
    r73 = [(id)r72 cornerRadius];
    r74 = [(id)r62 layer];
    r75 = [(id)r74 setCornerRadius:d0];
    r76 = [(id)r2 layer];
    r77 = [(id)r76 maskedCorners];
    r78 = [(id)r62 layer];
    r79 = [(id)r78 setMaskedCorners:r77];
    r80 = [(id)r62 superview];
    if (r80 == r2) goto label_0x07f240;
    r81 = [(id)r2 insertSubview:r62 atIndex:0];
    r82 = [TKKSRuntime log:@"[CommentWallpaper] attached to the native comment panel"];
    goto label_0x07f274;

label_0x07f240: ;
    r83 = [(id)v0 subviews];
    r84 = [(id)r83 firstObject];
    if (r84 == r62) goto label_0x07f274;
    r85 = [(id)r2 sendSubviewToBack:r62];
    r86 = [self clearBackgroundOfView:r2];
    r87 = [self clearCoversInView:r2 panel:r2 depth:16];
    r88 = [self clearSiblingInputBarBackdropForPanel:r2];
    return;

label_0x07f2bc: ;
    r89 = DY_SDK_CALL(dispatch_once, 0x88cfe0, __global_block_0x07f3a8);
    goto label_0x07ef4c;

label_0x07ec20: ;
label_0x07f030: ;
label_0x07f05c: ;
label_0x07f07c: ;
label_0x07f084: ;
label_0x07f098: ;
label_0x07f0b4: ;
label_0x07f17c: ;
label_0x07f274: ;
label_0x07f298: ;
    return;
}

// [0x07f2d4..0x07f2e8]
- (id)controller {
    return self->_controller;
}

// [0x07f2e8..0x07f2ec]
- (void)setController:(id)controller {
    self->_controller = controller;
    return;
}

// [0x07f2ec..0x07f2f0]
- (id)imageView {
    return self->_imageView;
}

// [0x07f2f0..0x07f30c]
- (void)setImageView:(id)imageView {
    self->_imageView = imageView;
    return;
}

// [0x07f30c..0x07f310]
- (id)nativeColors {
    return self->_nativeColors;
}

// [0x07f310..0x07f32c]
- (void)setNativeColors:(id)nativeColors {
    self->_nativeColors = nativeColors;
    return;
}

// [0x07f32c..0x07f330]
- (NSUInteger)revision {
    return self->_revision;
}

// [0x07f330..0x07f334]
- (void)setRevision:(NSUInteger)revision {
    self->_revision = revision;
    return;
}

// [0x07f334..0x07f338]
- (NSInteger)appliedBlurPercent {
    return self->_appliedBlurPercent;
}

// [0x07f338..0x07f33c]
- (void)setAppliedBlurPercent:(NSInteger)appliedBlurPercent {
    self->_appliedBlurPercent = appliedBlurPercent;
    return;
}

// [0x07f33c..0x07f340]
- (id)rawImage {
    return self->_rawImage;
}

// [0x07f340..0x07f35c]
- (void)setRawImage:(id)rawImage {
    self->_rawImage = rawImage;
    return;
}

// [0x07f35c..0x07f360]
- (id)renderedImage {
    return self->_renderedImage;
}

// [0x07f360..0x07f37c]
- (void)setRenderedImage:(id)renderedImage {
    self->_renderedImage = renderedImage;
    return;
}

// [0x07f37c..0x07f3a4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
