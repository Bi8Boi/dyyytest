// ============================================================================
//  DKChatLayoutReference.mm
//  Subsystem : DK / Chat
//  Hierarchy : DKChatLayoutReference : NSObject
//  Layout    : Binary Class @ 0x889c10 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 3 methods, 9 helper/hook funcs
//  Pref Keys : DYInsChatInputGlass, DYInsChatInputGlassClear, DYInsChatPanelGlass, DYInsChatPanelGlassClear
//  Class Refs: arg1
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4e4978..0x4e49b0] // Refs: arg1
DYVal hook_or_fn_0x4e4978(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!DYCallSDK(NSClassFromString, arg1)) goto label_0x4e499c;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, arg1), arg2, arg3);
    goto label_0x4e49a0;

label_0x4e499c: ;
    return arg0;

label_0x4e49a0: ;
    return (DYVal)DYVal();
}

// [0x4e49b0..0x4e4a18]
DYVal hook_or_fn_0x4e49b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x4e4a04;
    r1 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(class_getInstanceVariable, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4e4a08;
    r3 = DYCallSDK(ivar_getTypeEncoding, r2, arg1, arg2, arg3);
    if (!r3) goto label_0x4e4a04;
    if ((*DYVal(r3)) != 64) goto label_0x4e4a04;
    r4 = DYCallSDK(object_getIvar, arg0, r2, arg2, arg3);
    goto label_0x4e4a08;

label_0x4e4a04: ;
    return 0;

label_0x4e4a08: ;
    return (DYVal)DYVal();
}

// [0x4e4a18..0x4e4a68]
DYVal hook_or_fn_0x4e4a18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(context));
    r2 = DYMsg(r1, @selector(hostViewController));
    r3 = hook_or_fn_0x4e4a68(r2, arg1, arg2, arg3);
    return r3;
}

// [0x4e4a68..0x4e4b60]
DYVal hook_or_fn_0x4e4a68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x4e4978(arg0, @"AWEIMMessageBaseViewController", arg2, arg3);
    if (!r1) goto label_0x4e4af0;
    r2 = DYMsg(arg0, @selector(childViewControllers));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x4e4ae8;

label_0x4e4ab4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4e4ac4;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4e4978((*DYVal(v8))[0], @"IESIMInputViewController");
    if (r5) goto label_0x4e4af8;
    if ((0 + 1) < r3) goto label_0x4e4ab8;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x4e4ab4;

label_0x4e4ae8: ;
    goto label_0x4e4b34;

label_0x4e4af0: ;
    goto label_0x4e4b38;
    r7 = DYMsg((*DYVal(v8))[0], @selector(isCompanyChat));
    if ((r7 & 1)) goto label_0x4e4b2c;
    r8 = DYMsg((*DYVal(v8))[0], @selector(isShowingInPOIIMConversationViewController));
    if ((r8 & 1)) goto label_0x4e4b2c;
    r9 = DYMsg((*DYVal(v8))[0], @selector(isShowingInFeedDetailViewController));
    if ((r9 & 1)) goto label_0x4e4b2c;
    r10 = DYMsg((*DYVal(v8))[0], @selector(isShowingInImageVideoDisplayViewController));
    if (!(r10 & 1)) goto label_0x4e4b50;

label_0x4e4b2c: ;
    if (stack_chk_guard != v8) goto label_0x4e4b5c;
    return 0;
    goto label_0x4e4b30;

label_0x4e4b5c: ;

label_0x4e4ab8: ;
label_0x4e4ac4: ;
label_0x4e4af8: ;
label_0x4e4b30: ;
label_0x4e4b34: ;
label_0x4e4b38: ;
label_0x4e4b50: ;
    return (DYVal)DYVal();
}

// [0x4e4b60..0x4e4be0]
DYVal hook_or_fn_0x4e4b60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x4e4bb0;
    r1 = hook_or_fn_0x4e4978(arg0, @"AWEIMMessageBaseViewController", arg2, arg3);
    if (r1) goto label_0x4e4bb8;
    r2 = DYMsg(arg0, @selector(nextResponder));
    if (r2) goto label_0x4e4b88;

label_0x4e4bb0: ;
    goto label_0x4e4bcc;

label_0x4e4bb8: ;
    r3 = hook_or_fn_0x4e4a68(r2);
    return r3;

label_0x4e4b88: ;
label_0x4e4bcc: ;
    return (DYVal)DYVal();
}

// [0x4e4be0..0x4e4c24] // Keys: DYInsChatInputGlass
DYVal hook_or_fn_0x4e4be0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x4e4c10;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4e4c10;
    r2 = DKPrefBool(@"DYInsChatInputGlass", arg1, arg2, arg3);
    if (!r2) goto label_0x4e4c10;
    r3 = DYMsg(arg0, @selector(isViewLoaded));
    goto label_0x4e4c14;

label_0x4e4c10: ;
    return 0;

label_0x4e4c14: ;
    return (DYVal)DYVal();
}

// [0x4e4c24..0x4e4c30] // Keys: DYInsChatInputGlassClear
DYVal hook_or_fn_0x4e4c24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsChatInputGlassClear", arg1, arg2, arg3);
}

// [0x4e4c30..0x4e4c7c] // Keys: DYInsChatInputGlass, DYInsChatPanelGlass
DYVal hook_or_fn_0x4e4c30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x4e4c68;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4e4c68;
    r2 = DKPrefBool(@"DYInsChatInputGlass", arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x4e4c5c;
    r3 = DKPrefBool(@"DYInsChatPanelGlass", arg1, arg2, arg3);
    if (!r3) goto label_0x4e4c68;
    r4 = DYMsg(arg0, @selector(isViewLoaded));
    goto label_0x4e4c6c;

label_0x4e4c68: ;
    return 0;

label_0x4e4c5c: ;
label_0x4e4c6c: ;
    return (DYVal)DYVal();
}

// [0x4e4c7c..0x4e4ca4] // Keys: DYInsChatInputGlassClear, DYInsChatPanelGlass, DYInsChatPanelGlassClear
DYVal hook_or_fn_0x4e4c7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DKPrefBool(@"DYInsChatPanelGlass", arg1, arg2, arg3);
    return DKPrefBool(((r1 != 0) ? DYVal(@"DYInsChatPanelGlassClear" ) : DYVal(@"DYInsChatInputGlassClear")), arg1, arg2, arg3);
}

#pragma mark - @implementation DKChatLayoutReference

@implementation DKChatLayoutReference

// [0x4e495c..0x4e4970]
- (id)layout {
    return self->_layout;
}

// [0x4e4970..0x4e4974]
- (void)setLayout:(id)layout {
    self->_layout = layout;
    return;
}


@end
