// ============================================================================
//  DIProfPreviewLongPressHandler.mm
//  Subsystem : DIPro / ProTools
//  Hierarchy : DIProfPreviewLongPressHandler : NSObject
//  Layout    : Binary Class @ 0x888540 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 4 methods, 15 helper/hook funcs
//  Class Refs: NSDictionary, NSMutableDictionary, NSMutableSet, NSNumber, NSString, UIColor, UIImage, UIImageView (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x432670..0x4327a0] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x432670(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v2, v30;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x432778;
    r2 = hook_or_fn_0x42c810(arg0, @"currentItemId", v30, arg3);
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x4326e8;
    r5 = DYMsg(r2, @selector(length));
    if (!r5) goto label_0x4326e8;
    r6 = DYMsg(r2, @selector(copy));
    r7 = hook_or_fn_0x4327a0(r6, r3, v30, arg3);
    r8 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r6, arg1);

label_0x4326e8: ;
    r9 = hook_or_fn_0x42c810(arg0, @"transitionManager");
    r10 = DYCallSDK(NSSelectorFromString, @"generateTransitionParams", @"transitionManager");
    if (!r9) goto label_0x432770;
    r11 = DYCallSDK(objc_opt_respondsToSelector, r9, r10);
    if (!(r11 & 1)) goto label_0x432770;
    r12 = DYMsg(r9, r10, v2);
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13);
    if (!(r14 & 1)) goto label_0x43276c;
    r15 = DYMsg(r12, @selector(count));
    if (!r15) goto label_0x43276c;
    r16 = DYMsg(r12, @selector(copy));
    r17 = hook_or_fn_0x4327ec(r16, r13);
    r18 = DYMsg(r17, @selector(setObject:forKeyedSubscript:), r16, arg1);
    return arg0;
    if (r13 != 1) goto label_0x43279c;
    r19 = DYCallSDK(objc_begin_catch, arg0, r13, r16, arg1);
    r20 = DYCallSDK(objc_end_catch, r19, r13, r16, arg1);
    goto label_0x432770;

label_0x43279c: ;
    r21 = __Unwind_Resume();

label_0x43276c: ;
label_0x432770: ;
label_0x432778: ;
    return (DYVal)DYVal();
}

// [0x4327a0..0x4327ec]
DYVal hook_or_fn_0x4327a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x8901b8 != -1) goto label_0x4327d4;

label_0x4327bc: ;
    return g_data_0x8901b0;

label_0x4327d4: ;
    r1 = DYCallSDK(dispatch_once, 0x8901b8, __global_block_0x43286c);
    goto label_0x4327bc;
    return (DYVal)DYVal();
}

// [0x4327ec..0x432838]
DYVal hook_or_fn_0x4327ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x890198 != -1) goto label_0x432820;

label_0x432808: ;
    return g_data_0x890190;

label_0x432820: ;
    r1 = DYCallSDK(dispatch_once, 0x890198, __global_block_0x432838);
    goto label_0x432808;
    return (DYVal)DYVal();
}

// [0x432838..0x43286c] // GlobalBlock struct @ 0x74c508 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x432838(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x890190 = r1;
    return g_data_0x890190;
}

// [0x43286c..0x4328a0] // GlobalBlock struct @ 0x74c568 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x43286c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x8901b0 = r1;
    return g_data_0x8901b0;
}

// [0x4328a0..0x4328c8]
DYVal hook_or_fn_0x4328a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    r1 = DYMsg(v8, arg1, arg2);
    return r1;
    r2 = DYCallSDK(objc_begin_catch, r1, arg1, arg2, arg3);
    return DYCallSDK(objc_end_catch, r2, arg1, arg2, arg3);
}

// [0x4328c8..0x43293c]
DYVal hook_or_fn_0x4328c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg1) goto label_0x432930;
    r1 = DYMsg(*(arg0 + 0x28), @selector(bridge));
    if (r1 != arg0[0x20]) goto label_0x432930;
    r2 = DYMsg(*(arg0 + 0x28), @selector(avatarImageView));
    r3 = DYMsg(r2, @selector(setImage:), arg1);

label_0x432930: ;
    return arg1;
}

// [0x43293c..0x4329ec] // Refs: UIImage
DYVal hook_or_fn_0x43293c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    if (!arg3) goto label_0x432974;
    return arg1;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x432960;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    if (!r2) goto label_0x432960;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg1, arg3);
    goto label_0x432960;

label_0x432960: ;
label_0x432974: ;
    return (DYVal)DYVal();
}

// [0x4329ec..0x432a38]
DYVal hook_or_fn_0x4329ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x8901a8 != -1) goto label_0x432a20;

label_0x432a08: ;
    return g_data_0x8901a0;

label_0x432a20: ;
    r1 = DYCallSDK(dispatch_once, 0x8901a8, __global_block_0x432bd8);
    goto label_0x432a08;
    return (DYVal)DYVal();
}

// [0x432a38..0x432acc] // Refs: NSNumber, UILabel
DYVal hook_or_fn_0x432a38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), arg1);
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), r1);
    r3 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, r1, arg3);
    if (!(r4 & 1)) goto label_0x432ab8;
    r5 = DYMsg(r2, @selector(text));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x432ab8;
    r7 = DYMsg(r2, @selector(text));
    goto label_0x432abc;

label_0x432ab8: ;
    return 0;

label_0x432abc: ;
    return (DYVal)DYVal();
}

// [0x432acc..0x432b94] // Refs: NSString
DYVal hook_or_fn_0x432acc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v2;
    if (arg0 > 0x270f) goto label_0x432b00;
    goto label_0x432b80;

label_0x432b00: ;
    if (v0 < 0xf4240) goto label_0x432b30;
    goto label_0x432b74;

label_0x432b30: ;
    if (!10) goto label_0x432b74;
    goto label_0x432b80;

label_0x432b74: ;

label_0x432b80: ;
    r1 = DYMsg(v0, @selector(stringWithFormat:), v2);
    return r1;
}

// [0x432b94..0x432bd8] // GlobalBlock struct @ 0x74c548 | Refs: UIColor
DYVal __global_block_invoke_0x432b94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x432bb8;
    goto label_0x432bc4;

label_0x432bb8: ;

label_0x432bc4: ;
    r2 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    return r2;
}

// [0x432bd8..0x432c0c] // GlobalBlock struct @ 0x74c528 | Refs: NSMutableSet
DYVal __global_block_invoke_0x432bd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x8901a0 = r1;
    return g_data_0x8901a0;
}

// [0x432c0c..0x432c58]
DYVal hook_or_fn_0x432c0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x30)) goto label_0x432c4c;
    r1 = DYMsg(*(arg0 + 0x30), @selector(setCapturedAvatarImage:), arg0[0x20]);
    r2 = DYMsg(*(arg0 + 0x30), @selector(isMine));
    if (!r2) goto label_0x432c3c;
    r3 = hook_or_fn_0x4467f0(arg0[0x20], arg1, arg0[0x20], arg3);

label_0x432c3c: ;
    if (!arg0[0x28]) goto label_0x432c4c;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x20]);

label_0x432c4c: ;
    return *(arg0 + 0x30);
}

// [0x432c58..0x432cb8] // GlobalBlock struct @ 0x74c488 | Refs: UIColor
DYVal __global_block_invoke_0x432c58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x432c88;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    goto label_0x432cb0;

label_0x432c88: ;
    r3 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x432cb0: ;
    return v0;
}

#pragma mark - @implementation DIProfPreviewLongPressHandler

@implementation DIProfPreviewLongPressHandler

// [0x432cb8..0x432db4]
- (void)handleLongPress:(id)handleLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v2, w1;
    r1 = DYMsg(handleLongPress, @selector(state));
    if (r1 != 1) goto label_0x432d90;
    r2 = DYMsg(self, @selector(previewView));
    if (!r2) goto label_0x432d8c;
    r3 = hook_or_fn_0x45c5d0(r2, handleLongPress);
    if (!r3) goto label_0x432d0c;
    r4 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r5 = DYMsg(r4, @selector(impactOccurred));

label_0x432d0c: ;
    r6 = hook_or_fn_0x42c810(r2, @"avatarImageView");
    r7 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7);
    if (!(r8 & 1)) goto label_0x432d70;
    r9 = DYMsg(r6, @selector(image));
    if (!r9) goto label_0x432d70;
    r10 = DYMsg(r2, @selector(window));
    r11 = hook_or_fn_0x432468(r9, r10);
    goto label_0x432d88;

label_0x432d70: ;
    r12 = DYCallSDK(NSSelectorFromString, @"downloadButtonPressed");
    r13 = DYCallSDK(objc_opt_respondsToSelector, r2, r12);
    if (!(r13 & 1)) goto label_0x432d88;
    r14 = DYMsg(r2, r12, v2);

label_0x432d90: ;
    return;
    if (w1 != 1) goto label_0x432db0;
    r15 = DYCallSDK(objc_begin_catch, handleLongPress);
    r16 = DYCallSDK(objc_end_catch, r15);
    goto label_0x432d88;

label_0x432db0: ;
    r17 = __Unwind_Resume();

label_0x432d88: ;
label_0x432d8c: ;
    return;
}

// [0x432db4..0x432dc8]
- (id)previewView {
    return self->_previewView;
}

// [0x432dc8..0x432dcc]
- (void)setPreviewView:(id)previewView {
    self->_previewView = previewView;
    return;
}


@end
