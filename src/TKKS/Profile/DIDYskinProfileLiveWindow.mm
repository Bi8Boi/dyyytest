// ============================================================================
//  DIDYskinProfileLiveWindow.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : DIDYskinProfileLiveWindow : UIWindow
//  Layout    : Binary Class @ 0x881740 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 4 methods, 10 helper/hook funcs
//  Class Refs: DIDYskinFriendSelectVC, NSCharacterSet, NSMutableSet, NSString, TKKSConfig
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x117cc0..0x117d2c] // Refs: TKKSConfig
DYVal hook_or_fn_0x117cc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [TKKSConfig shared];
    r2 = [(id)arg1 length];
    r3 = [(id)r1 updateCustomMessageGroupId:arg0[0x20] name:((r2 == 0) ? @"自定义分组" : arg1) members:0 style:arg0[0x30]];
    r4 = [(id)*(arg0 + 0x28) notifyUpdated];
    return *(arg0 + 0x28);
}

// [0x117d2c..0x117d80] // Refs: TKKSConfig
DYVal hook_or_fn_0x117d2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 updateCustomMessageGroupId:arg0[0x20] name:0 members:arg1 style:arg0[0x30]];
    r3 = [(id)*(arg0 + 0x28) notifyUpdated];
    return *(arg0 + 0x28);
}

// [0x117d80..0x117dd8] // Refs: TKKSConfig
DYVal hook_or_fn_0x117d80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setMessageSectionTitle:arg1 forId:@"special" style:arg0[0x28]];
    r3 = [(id)*(arg0 + 0x20) notifyUpdated];
    return *(arg0 + 0x20);
}

// [0x117dd8..0x117e54] // Refs: TKKSConfig
DYVal hook_or_fn_0x117dd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setSpecialCareMemberIDs:arg1 forStyle:arg0[0x28]];
    if (arg0[0x28]) goto label_0x117e38;
    r3 = [(id)arg1 count];
    r4 = [TKKSConfig shared];
    r5 = [(id)r4 setSpecialCareEnabled:(r3 != 0)];
    r6 = [(id)*(arg0 + 0x20) notifyUpdated];
    return arg1;

label_0x117e38: ;
    return (DYVal)DYVal();
}

// [0x117e54..0x117e90]
DYVal hook_or_fn_0x117e54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 setPlaceholder:arg0[0x20]];
    r2 = [(id)arg1 setText:((arg0[0x28] == 0) ? @"" : arg0[0x28])];
    r3 = [(id)arg1 setClearButtonMode:1];
    return arg1;
}

// [0x117e90..0x117ea0]
DYVal hook_or_fn_0x117e90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x117e9c;
    return (arg0[0x20][0x10])(arg0[0x20], @"", arg0[0x20][0x10], arg3);

label_0x117e9c: ;
    return v0;
}

// [0x117ea0..0x117f18]
DYVal hook_or_fn_0x117ea0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!arg0[0x28]) goto label_0x117f10;
    r1 = [arg0[0x20] textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    return (arg0[0x28][0x10])(arg0[0x28], ((r3 == 0) ? @"" : r3), arg2, arg3);
    return r1;

label_0x117f10: ;
    return v0;
}

// [0x117f18..0x1180c0] // Refs: DIDYskinFriendSelectVC, NSCharacterSet, NSMutableSet, NSString
DYVal hook_or_fn_0x117f18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10;
    r1 = [arg0[0x20] textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)r3 stringByTrimmingCharactersInSet:r4];
    r6 = [(id)r5 length];
    if (r6) goto label_0x117fac;
    r7 = [DIDYskinFriendSelectVC new];
    r8 = [NSString stringWithFormat:@"选择「%@」成员"];
    r9 = [(id)r7 setPageTitle:r8];
    r10 = [(id)r7 setMutualPriorityMode:0];
    r11 = [NSMutableSet set];
    r12 = [(id)r7 setSelectedIDs:r11];
    r13 = [(id)r7 setOnSave:&local_0x10];
    r14 = [(id)*(arg0 + 0x28) navigationController];
    if (!r14) goto label_0x11808c;
    r15 = [(id)*(arg0 + 0x28) navigationController];
    r16 = [(id)r15 pushViewController:r7 animated:1];
    goto label_0x118094;

label_0x11808c: ;
    r17 = [(id)*(arg0 + 0x28) presentViewController:r7 animated:1 completion:0];
    return arg1;
    goto label_0x1180b8;
    r18 = __Unwind_Resume(arg1, r7, 1);

label_0x117fac: ;
label_0x118094: ;
label_0x1180b8: ;
    return (DYVal)DYVal();
}

// [0x1180c0..0x118138] // Refs: TKKSConfig
DYVal hook_or_fn_0x1180c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [TKKSConfig shared];
    r2 = [(id)*(arg0 + 0x28) groupStyleScope];
    r3 = [(id)r1 createCustomMessageGroupWithName:arg0[0x20] members:arg1 style:r2];
    r4 = [(id)*(arg0 + 0x28) notifyUpdated];
    return arg1;
}

// [0x118138..0x118148] // GlobalBlock struct @ 0x73df68
DYVal __global_block_invoke_0x118138(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [(id)arg1 setPlaceholder:@"输入分组名称（如：闺蜜、家人、工作）"];
}

#pragma mark - @implementation DIDYskinProfileLiveWindow

@implementation DIDYskinProfileLiveWindow

// [0x118148..0x118208]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    r1 = [self interactiveRegionView];
    if (!r1) goto label_0x1181e0;
    r2 = [(id)r1 isHidden];
    if ((r2 & 1)) goto label_0x1181e0;
    r3 = [(id)r1 alpha];
    if (hitTest > 0.05) goto label_0x1181e0;
    r4 = [self convertPoint:r1 toView:withEvent];
    r5 = [(id)r1 bounds];
    r6 = DY_SDK_CALL(CGRectContainsPoint, r5, v30, r1, withEvent);
    if (!r6) goto label_0x1181e0;
    r7 = [super hitTest:hitTest withEvent:withEvent];
    goto label_0x1181e4;

label_0x1181e0: ;
    return 0;

label_0x1181e4: ;
    return (id)DYVal();
}

// [0x118208..0x118224]
- (id)interactiveRegionView {
    return self->_interactiveRegionView;
}

// [0x118224..0x118234]
- (void)setInteractiveRegionView:(id)interactiveRegionView {
    self->_interactiveRegionView = interactiveRegionView;
    return;
}

// [0x118234..0x118240]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
