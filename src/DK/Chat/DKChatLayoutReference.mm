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
    if (!DY_SDK_CALL(NSClassFromString, arg1)) goto label_0x4e499c;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, arg1), arg2, arg3);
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
    r1 = DY_SDK_CALL(object_getClass, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(class_getInstanceVariable, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4e4a08;
    r3 = DY_SDK_CALL(ivar_getTypeEncoding, r2, arg1, arg2, arg3);
    if (!r3) goto label_0x4e4a04;
    if ((*r3) != 64) goto label_0x4e4a04;
    r4 = DY_SDK_CALL(object_getIvar, arg0, r2, arg2, arg3);
    goto label_0x4e4a08;

label_0x4e4a04: ;
    return 0;

label_0x4e4a08: ;
    return (DYVal)DYVal();
}

// [0x4e4a18..0x4e4a68]
DYVal hook_or_fn_0x4e4a18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 context];
    r2 = [(id)r1 hostViewController];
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
    r2 = [(id)arg0 childViewControllers];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x4e4ae8;

label_0x4e4ab4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4e4ac4;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4e4978((*v8)[0], @"IESIMInputViewController");
    if (r5) goto label_0x4e4af8;
    if ((0 + 1) < r3) goto label_0x4e4ab8;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4e4ab4;

label_0x4e4ae8: ;
    goto label_0x4e4b34;

label_0x4e4af0: ;
    goto label_0x4e4b38;
    r7 = [(*v8)[0] isCompanyChat];
    if ((r7 & 1)) goto label_0x4e4b2c;
    r8 = [(*v8)[0] isShowingInPOIIMConversationViewController];
    if ((r8 & 1)) goto label_0x4e4b2c;
    r9 = [(*v8)[0] isShowingInFeedDetailViewController];
    if ((r9 & 1)) goto label_0x4e4b2c;
    r10 = [(*v8)[0] isShowingInImageVideoDisplayViewController];
    if (!(r10 & 1)) goto label_0x4e4b50;

label_0x4e4b2c: ;
    if ((*stack_chk_guard) != v8) goto label_0x4e4b5c;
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
    r2 = [(id)arg0 nextResponder];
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
    r3 = [(id)arg0 isViewLoaded];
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
    r4 = [(id)arg0 isViewLoaded];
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
    return DKPrefBool(((r1 != 0) ? @"DYInsChatPanelGlassClear" : @"DYInsChatInputGlassClear"), arg1, arg2, arg3);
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

// [0x4e4974..0x4e4978]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
