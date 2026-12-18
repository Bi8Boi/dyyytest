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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(arg1, @selector(length));
    r3 = DYMsg(r1, @selector(updateCustomMessageGroupId:name:members:style:), arg0[0x20], ((r2 == 0) ? DYVal(@"自定义分组" ) : DYVal(arg1)), 0, arg0[0x30]);
    r4 = DYMsg(*(arg0 + 0x28), @selector(notifyUpdated));
    return *(arg0 + 0x28);
}

// [0x117d2c..0x117d80] // Refs: TKKSConfig
DYVal hook_or_fn_0x117d2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(updateCustomMessageGroupId:name:members:style:), arg0[0x20], 0, arg1, arg0[0x30]);
    r3 = DYMsg(*(arg0 + 0x28), @selector(notifyUpdated));
    return *(arg0 + 0x28);
}

// [0x117d80..0x117dd8] // Refs: TKKSConfig
DYVal hook_or_fn_0x117d80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setMessageSectionTitle:forId:style:), arg1, @"special", arg0[0x28]);
    r3 = DYMsg(*(arg0 + 0x20), @selector(notifyUpdated));
    return *(arg0 + 0x20);
}

// [0x117dd8..0x117e54] // Refs: TKKSConfig
DYVal hook_or_fn_0x117dd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setSpecialCareMemberIDs:forStyle:), arg1, arg0[0x28]);
    if (arg0[0x28]) goto label_0x117e38;
    r3 = DYMsg(arg1, @selector(count));
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(setSpecialCareEnabled:), (r3 != 0));
    r6 = DYMsg(*(arg0 + 0x20), @selector(notifyUpdated));
    return arg1;

label_0x117e38: ;
    return (DYVal)DYVal();
}

// [0x117e54..0x117e90]
DYVal hook_or_fn_0x117e54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), arg0[0x20]);
    r2 = DYMsg(arg1, @selector(setText:), ((arg0[0x28] == 0) ? DYVal(@"" ) : DYVal(arg0[0x28])));
    r3 = DYMsg(arg1, @selector(setClearButtonMode:), 1);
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
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    return (arg0[0x28][0x10])(arg0[0x28], ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), arg2, arg3);
    return r1;

label_0x117f10: ;
    return v0;
}

// [0x117f18..0x1180c0] // Refs: DIDYskinFriendSelectVC, NSCharacterSet, NSMutableSet, NSString
DYVal hook_or_fn_0x117f18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = DYMsg(r5, @selector(length));
    if (r6) goto label_0x117fac;
    r7 = DYMsg(objc_getClass("DIDYskinFriendSelectVC"), @selector(new));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"选择「%@」成员");
    r9 = DYMsg(r7, @selector(setPageTitle:), r8);
    r10 = DYMsg(r7, @selector(setMutualPriorityMode:), 0);
    r11 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r12 = DYMsg(r7, @selector(setSelectedIDs:), r11);
    r13 = DYMsg(r7, @selector(setOnSave:), &local_0x10);
    r14 = DYMsg(*(arg0 + 0x28), @selector(navigationController));
    if (!r14) goto label_0x11808c;
    r15 = DYMsg(*(arg0 + 0x28), @selector(navigationController));
    r16 = DYMsg(r15, @selector(pushViewController:animated:), r7, 1);
    goto label_0x118094;

label_0x11808c: ;
    r17 = DYMsg(*(arg0 + 0x28), @selector(presentViewController:animated:completion:), r7, 1, 0);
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(*(arg0 + 0x28), @selector(groupStyleScope));
    r3 = DYMsg(r1, @selector(createCustomMessageGroupWithName:members:style:), arg0[0x20], arg1, r2);
    r4 = DYMsg(*(arg0 + 0x28), @selector(notifyUpdated));
    return arg1;
}

// [0x118138..0x118148] // GlobalBlock struct @ 0x73df68
DYVal __global_block_invoke_0x118138(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg1, @selector(setPlaceholder:), @"输入分组名称（如：闺蜜、家人、工作）");
}

#pragma mark - @implementation DIDYskinProfileLiveWindow

@implementation DIDYskinProfileLiveWindow

// [0x118148..0x118208]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    r1 = DYMsg(self, @selector(interactiveRegionView));
    if (!r1) goto label_0x1181e0;
    r2 = DYMsg(r1, @selector(isHidden));
    if ((r2 & 1)) goto label_0x1181e0;
    r3 = DYMsg(r1, @selector(alpha));
    if (hitTest > 0.05) goto label_0x1181e0;
    r4 = DYMsg(self, @selector(convertPoint:toView:), r1, withEvent);
    r5 = DYMsg(r1, @selector(bounds));
    r6 = DYCallSDK(CGRectContainsPoint, r5, v30, r1, withEvent);
    if (!r6) goto label_0x1181e0;
    r7 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDYskinProfileLiveWindow")), @selector(hitTest:withEvent:), hitTest, withEvent);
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


@end
