// ============================================================================
//  TKKSHomeTopState.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSHomeTopState : NSObject <UIGestureRecognizerDelegate, UIScrollViewDelegate>
//  Layout    : Binary Class @ 0x880cf0 | Instance Size: 272 bytes
//  Members   : 38 ivars, 42 properties, 100 methods, 14 helper/hook funcs
//  Class Refs: NSArray, NSDictionary, NSIndexSet, NSMutableArray, NSNotificationCenter, NSString, TKKSConfig, TKKSHomeChannelWheel (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x083078..0x0830c8]
DYVal hook_or_fn_0x083078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(channelMenu));
    if (r1 != arg0[0x28]) goto label_0x0830c0;
    r2 = DYMsg(arg0[0x20], @selector(closeChannels));
    if (!arg0[0x30]) goto label_0x0830c0;
    return (arg0[0x30][0x10])(arg0[0x30], arg0[0x30][0x10], arg2, arg3);

label_0x0830c0: ;
    return v0;
}

// [0x0830c8..0x083130]
DYVal hook_or_fn_0x0830c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeTranslation, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(CGAffineTransformScale, &local_0x0, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(channelMenuPlate));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
    r5 = DYMsg(arg0[0x20], @selector(channelArrow));
    r6 = DYMsg(r5, @selector(setTransform:), &local_0x0);
    return r5;
}

// [0x083130..0x083134]
DYVal hook_or_fn_0x083130(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);
}

// [0x083134..0x0831d4]
DYVal hook_or_fn_0x083134(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    if (!*(arg0 + 0x40)) goto label_0x0831c8;
    r1 = DYMsg(*(arg0 + 0x40), @selector(channelMenu));
    if (r1 != arg0[0x20]) goto label_0x0831c8;
    r2 = DYMsg(*(arg0 + 0x40), @selector(dismissChannelMenuWithCompletion:), &local_0x8);
    return *(arg0 + 0x40);

label_0x0831c8: ;
    return (DYVal)DYVal();
}

// [0x0831d4..0x0831fc]
DYVal hook_or_fn_0x0831d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), arg2, arg3);
}

// [0x0831fc..0x083224]
DYVal hook_or_fn_0x0831fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x083224..0x083228]
DYVal hook_or_fn_0x083224(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x083228..0x083274]
DYVal hook_or_fn_0x083228(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v30;
    r1 = DYMsg(arg0, @selector(contentSize));
    r2 = DYMsg(arg0, @selector(bounds));
    r3 = DYCallSDK(CGRectGetHeight, arg0, v30, arg2, arg3);
    return r3;
}

// [0x083274..0x0832c0]
DYVal hook_or_fn_0x083274(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v2, v3;
    double d0 = 0.0, d2 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(contentOffset));
    if (d2 == d0) goto label_0x0832a8;
    r2 = DYMsg(arg0[0x20], @selector(setContentOffset:animated:), 0, arg3);

label_0x0832a8: ;
    return DYMsg(arg0[0x28], @selector(drawChannelWheelAtPosition:offset:), v2, v3);
}

// [0x0832c0..0x0832d0]
DYVal hook_or_fn_0x0832c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x0832cc;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x0832cc: ;
    return v0;
}

// [0x0832d0..0x083310]
DYVal hook_or_fn_0x0832d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    double d1 = 0.0;
    if (d1 < 0.0) goto label_0x083308;

label_0x083308: ;
    return v0;
}

// [0x083310..0x083320]
DYVal hook_or_fn_0x083310(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(drawChannelWheelAtPosition:offset:), arg2, arg3);
}

// [0x083320..0x0833d4] // Refs: NSArray, TKKSRuntime
DYVal hook_or_fn_0x083320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal cond;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"items"]);
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg0, @[@"items"]);
    if (!(r3 & 1)) goto label_0x083384;
    r4 = DYMsg(r1, @selector(count));
    if (!r4) goto label_0x083384;
    goto label_0x0833c0;

label_0x083384: ;
    r5 = DYMsg(r1[0xf60], @selector(safeObjectFrom:selectors:), arg0, @[@"itemViews"]);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, arg0, @[@"itemViews"]);
    return ((cond != 0) ? DYVal(r5 ) : DYVal(NSArray0__struct));

label_0x0833c0: ;
    return (DYVal)DYVal();
}

// [0x0833d4..0x0836f4] // Refs: NSArray, NSDictionary, NSMutableArray, NSString
DYVal hook_or_fn_0x0833d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x28, local_0x38;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x083320(arg0, v30, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"tabIdentiferList"]);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg0, @[@"tabIdentiferList"]);
    r5 = DYMsg(r1, @selector(count));
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r5);
    r7 = DYMsg(r1, @selector(count));
    if (0 >= r7) goto label_0x0836cc;
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"itemViews"]);
    r9 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, arg0, @[@"itemViews"]);
    if (((0 >> 63) & 1)) goto label_0x083588;
    if (!(r10 & 1)) goto label_0x083588;
    r11 = DYMsg(r8, @selector(count));
    if (0 >= r11) goto label_0x083588;
    r12 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 0);
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r12, @[@"item"]);
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r13, @[@"title"]);
    if (!r14) goto label_0x083518;
    goto label_0x083564;

label_0x083518: ;
    r15 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 0);
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r15, @[@"accessibilityLabel"]);
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x083578;
    if (r17) goto label_0x08358c;

label_0x083588: ;
    if (!0) goto label_0x0835a0;
    goto label_0x083614;

label_0x0835a0: ;
    r18 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r18, @[@"title"]);
    if (!r19) goto label_0x0835e0;
    goto label_0x083608;

label_0x0835e0: ;
    r20 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"频道 %lu");
    r21 = DYMsg(r18, @selector(count));
    r22 = DYMsg(r1, @selector(count));
    if (r21 != r22) goto label_0x083640;
    r23 = DYMsg(r18, @selector(objectAtIndexedSubscript:), 0);
    goto label_0x083644;

label_0x083640: ;

label_0x083644: ;
    r24 = DYMsg(objc_getClass("NSString"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, 0, r24);
    if (!(r25 & 1)) goto label_0x083660;
    r26 = DYMsg(0, @selector(length));
    if (r26) goto label_0x083680;

label_0x083660: ;
    r27 = DYMsg(@"title:", @selector(stringByAppendingString:), r20);

label_0x083680: ;
    r28 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x38, &local_0x28, 2);
    r29 = DYMsg(@selector(iconOnlyMode), @selector(addObject:), r28);
    goto label_0x08346c;
    if (stack_chk_guard != stack_chk_guard) goto label_0x0836f0;
    return @selector(iconOnlyMode);

label_0x0836f0: ;

label_0x08346c: ;
label_0x083564: ;
label_0x083578: ;
label_0x08358c: ;
label_0x083608: ;
label_0x083614: ;
label_0x0836cc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSHomeTopState

@implementation TKKSHomeTopState

// [0x080824..0x0808d8]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSHomeTopState")), @selector(init));
    if (!r1) goto label_0x0808c8;
    r2 = DYMsg(DYMsg(objc_getClass("TKKSHomeNativePresentation"), @selector(alloc)), @selector(init));
    *(r1 + 0x20) = r2;
    r3 = DYMsg(DYMsg(objc_getClass("TKKSHomeNativePresentation"), @selector(alloc)), @selector(init));
    *(r1 + 0x28) = r3;
    r4 = DYMsg(DYMsg(objc_getClass("TKKSHomeNativePresentation"), @selector(alloc)), @selector(init));
    *(r1 + 0x30) = r4;
    r5 = DYMsg(DYMsg(objc_getClass("TKKSHomeNativePresentation"), @selector(alloc)), @selector(init));
    *(r1 + 0x38) = r5;
    r6 = DYMsg(DYMsg(objc_getClass("TKKSHomeNativePresentation"), @selector(alloc)), @selector(init));
    *(r1 + 0x40) = r6;
    r7 = DYMsg(DYMsg(objc_getClass("TKKSHomeNativePresentation"), @selector(alloc)), @selector(init));
    *(r1 + 0x48) = r7;
    r8 = DYMsg(DYMsg(objc_getClass("TKKSHomeNativePresentation"), @selector(alloc)), @selector(init));
    *(r1 + 0x50) = r8;
    *(r1 + 0x108) = 9223372036854775807;
    *(r1 + 0xd8) = 9223372036854775807;
    r9 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r10 = DYMsg(r9, @selector(addObserver:selector:name:object:), r1, @selector(syncTop), @"TKKSConfigDidChangeNotification", 0);
    return r1;

label_0x0808c8: ;
    return (id)DYVal();
}

// [0x0808d8..0x080918]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSHomeTopState")), @selector(dealloc));
    return;
}

// [0x080918..0x080a3c]
- (void)restoreGlassTop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = DYMsg(self, @selector(channelMenu));
    if (!r1) goto label_0x080944;
    r2 = DYMsg(self, @selector(closeChannels));

label_0x080944: ;
    r3 = DYMsg(self, @selector(searchPresentation));
    r4 = DYMsg(r3, @selector(restore));
    r5 = DYMsg(self, @selector(searchTextPresentation));
    r6 = DYMsg(r5, @selector(restore));
    r7 = DYMsg(self, @selector(searchBackgroundPresentation));
    r8 = DYMsg(r7, @selector(restore));
    r9 = DYMsg(self, @selector(menuPresentation));
    r10 = DYMsg(r9, @selector(restore));
    r11 = DYMsg(self, @selector(hiddenSearch));
    r12 = DYMsg(r11, @selector(restore));
    r13 = DYMsg(self, @selector(hiddenMenu));
    r14 = DYMsg(r13, @selector(restore));
    r15 = DYMsg(self, @selector(channelButton));
    r16 = DYMsg(r15, @selector(setHidden:), 1);
    r17 = DYMsg(self, @selector(channelPlate));
    r18 = DYMsg(r17, @selector(setHidden:), 1);
    r19 = DYMsg(self, @selector(searchPlate));
    r20 = DYMsg(r19, @selector(setHidden:), 1);
    r21 = DYMsg(self, @selector(menuPlate));
    r22 = DYMsg(r21, @selector(setHidden:), 1);
    return;
}

// [0x080a3c..0x080c74]
- (void)syncTop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    r1 = DYMsg(self, @selector(bar));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(homeHideChannelTabs));
    r5 = hook_or_fn_0x08380c(r1, @"segmentControlView");
    r6 = DYMsg(self, @selector(owner));
    r7 = hook_or_fn_0x08380c(r6, @"segmentControl");
    r8 = hook_or_fn_0x0838b0(r5, r1);
    r9 = hook_or_fn_0x0838b0(((r8 == 0) ? DYVal(r7 ) : DYVal(r5)), r1);
    if (r9) goto label_0x080b04;

label_0x080b04: ;
    r10 = hook_or_fn_0x083320(r7);
    r11 = DYMsg(r10, @selector(count));
    r12 = hook_or_fn_0x083320(((r11 == 0) ? DYVal(r5 ) : DYVal(r7)));
    r13 = DYMsg(r12, @selector(count));
    if (r13) goto label_0x080b4c;
    r14 = DYMsg(self, @selector(setChannelModelView:), 0);
    r15 = hook_or_fn_0x083320(0, 0);
    r16 = DYMsg(r15, @selector(count));
    if (!r16) goto label_0x080bb0;
    r17 = DYMsg(self, @selector(recordedChannelItems));
    r18 = DYMsg(r17, @selector(isEqualToArray:), r15);
    if ((r18 & 1)) goto label_0x080bb0;
    r19 = DYMsg(self, @selector(setRecordedChannelItems:), r15);
    r20 = hook_or_fn_0x0833d4(0, r15);
    r21 = DYMsg(r3, @selector(recordHomeChannelChoices:), r20);

label_0x080bb0: ;
    r22 = DYMsg(self, @selector(channelPresentation));
    r23 = DYMsg(r22, @selector(view));
    if (r23 == ((r4 != 0) ? DYVal(0 ) : DYVal(0))) goto label_0x080c28;
    r24 = DYMsg(self, @selector(channelPresentation));
    r25 = DYMsg(r24, @selector(restore));
    r26 = DYMsg(self, @selector(channelPresentation));
    r27 = DYMsg(r26, @selector(setView:), ((r4 != 0) ? DYVal(0 ) : DYVal(0)));

label_0x080c28: ;
    r28 = DYMsg(self, @selector(channelPresentation));
    r29 = DYMsg(r28, @selector(hideContents));
    r30 = DYMsg(self, @selector(restoreGlassTop));
    return;

label_0x080b4c: ;
    return;
}

// [0x080c74..0x080cc8]
- (void)scheduleTopUpdate {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v29;
    r1 = DYMsg(self, @selector(updatePending));
    if ((r1 & 1)) goto label_0x080cc0;
    r2 = DYMsg(self, @selector(setUpdatePending:), 1);
    *(v29 - 0x18) = /* weak */ self;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 1);

label_0x080cc0: ;
    return;
}

// [0x080cc8..0x080e4c]
- (id)hitControlAt:(CGPoint)hitControlAt event:(id)event {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v3;
    r1 = DYMsg(self, @selector(channelButton));
    if (!r1) goto label_0x080e38;
    r2 = DYMsg(self, @selector(channelButton));
    r3 = DYMsg(r2, @selector(isHidden));
    if (!r3) goto label_0x080d18;
    goto label_0x080d54;

label_0x080d18: ;
    r4 = DYMsg(self, @selector(channelButton));
    r5 = DYMsg(r4, @selector(frame));
    r6 = DYCallSDK(CGRectContainsPoint, r5);
    if (!r6) goto label_0x080d54;
    r7 = DYMsg(self, @selector(channelButton));
    goto label_0x080e3c;

label_0x080d54: ;
    r8 = DYMsg(r7, @selector(searchPlate));
    r9 = DYMsg(r8, @selector(isHidden));
    if (!r9) goto label_0x080d74;
    goto label_0x080dac;

label_0x080d74: ;
    r10 = DYMsg(r7, @selector(searchPlate));
    r11 = DYMsg(r10, @selector(frame));
    r12 = DYCallSDK(CGRectContainsPoint, r11);
    if (!r12) goto label_0x080dac;
    r13 = DYMsg(r7, @selector(searchControl));
    goto label_0x080e00;

label_0x080dac: ;
    r14 = DYMsg(r7, @selector(menuPlate));
    r15 = DYMsg(r14, @selector(isHidden));
    if (!r15) goto label_0x080dcc;
    goto label_0x080e38;

label_0x080dcc: ;
    r16 = DYMsg(r7, @selector(menuPlate));
    r17 = DYMsg(r16, @selector(frame));
    r18 = DYCallSDK(CGRectContainsPoint, r17);
    if (!r18) goto label_0x080e38;
    r19 = DYMsg(r7, @selector(menuControl));
    r20 = DYMsg(r7, @selector(bar));
    r21 = DYMsg(r20, @selector(convertPoint:toView:), r19, v3);
    r22 = DYMsg(r19, @selector(hitTest:withEvent:), hitControlAt, v3);
    goto label_0x080e3c;

label_0x080e38: ;
    return 0;

label_0x080e00: ;
label_0x080e3c: ;
    return (id)DYVal();
}

// [0x080e4c..0x080e8c]
- (void)openChannels {
    DYVal r1;
    DYVal v0;
    r1 = DYMsg(self, @selector(channelMenu));
    if (!r1) goto label_0x080e80;
    DYMsg(self, @selector(dismissChannelMenu));
    return;

label_0x080e80: ;
    DYMsg(v0, @selector(showChannelMenu));
    return;
}

// [0x080e8c..0x081798]
- (void)showChannelMenu {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127;
    DYVal local_0x70, local_0xa0;
    DYVal v5, v6, v7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(channelMenu));
    if (r1) goto label_0x080ed0;
    r2 = DYMsg(self, @selector(channelButton));
    r3 = DYMsg(r2, @selector(isHidden));
    if (!(r3 & 1)) goto label_0x080ee4;

label_0x080ed0: ;
    return;

label_0x080ee4: ;
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(homeHideChannelTabs));
    if ((r5 & 1)) goto label_0x081790;
    r6 = DYMsg(self, @selector(channelModelView));
    r7 = DYMsg(self, @selector(bar));
    r8 = DYMsg(r7, @selector(window));
    r9 = hook_or_fn_0x083320(r6);
    if (!r8) goto label_0x081784;
    r10 = DYMsg(r9, @selector(count));
    if (!r10) goto label_0x081784;
    r11 = hook_or_fn_0x0833d4(r6);
    r12 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r13 = DYMsg(r12, @selector(hiddenHomeChannels));
    r14 = DYMsg(r11, @selector(indexesOfObjectsPassingTest:), &local_0xa0);
    r15 = DYMsg(r14, @selector(count));
    if (!r15) goto label_0x080fec;
    goto label_0x081010;

label_0x080fec: ;
    r16 = DYMsg(r11, @selector(count));
    r17 = DYMsg(objc_getClass("NSIndexSet"), @selector(indexSetWithIndexesInRange:), 0);
    r18 = DYMsg(r17, @selector(count));
    if (!r18) goto label_0x081778;
    r19 = DYMsg(self, @selector(setMenuSource:), r6);
    r20 = DYMsg(self, @selector(setMenuItems:), r9);
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, @[@"tabIdentiferList"]);
    r22 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22, r6, @[@"tabIdentiferList"]);
    if (!(r23 & 1)) goto label_0x081098;
    r24 = DYMsg(r21, @selector(count));
    r25 = DYMsg(r9, @selector(count));
    if (r24 != r25) goto label_0x081098;
    r26 = DYMsg(self, @selector(setMenuIdentifiers:), r21);

label_0x081098: ;
    r27 = DYMsg(r8, @selector(bounds));
    r28 = DYMsg(DYMsg(objc_getClass("UIControl"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r29 = DYMsg(r28, @selector(setAutoresizingMask:), 18);
    r30 = DYMsg(r28, @selector(setAccessibilityViewIsModal:), 1);
    r31 = DYMsg(r28, @selector(addTarget:action:forControlEvents:), self, @selector(dismissChannelMenu), 64);
    r32 = DYMsg(self, @selector(setChannelMenu:), r28);
    r33 = hook_or_fn_0x083734(r32, r28, @selector(dismissChannelMenu));
    r34 = DYMsg(r33, @selector(setCapsuleShape:), 0);
    r35 = DYMsg(r33, @selector(setUserInteractionEnabled:), 1);
    r36 = DYMsg(r33, @selector(setAccessibilityElementsHidden:), 0);
    r37 = DYMsg(self, @selector(lightChannelChrome));
    r38 = DYMsg(r33, @selector(setOverrideUserInterfaceStyle:), ((r37 != 0) ? 1 : (1 + 1)));
    r39 = DYMsg(self, @selector(setChannelMenuPlate:), r33);
    r40 = DYMsg(r28, @selector(addSubview:), r33);
    r41 = DYMsg(DYMsg(objc_getClass("TKKSHomeChannelWheel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, d1, d2, d3));
    r42 = DYMsg(r41, @selector(setShowsVerticalScrollIndicator:), 0);
    r43 = DYMsg(r41, @selector(setContentInsetAdjustmentBehavior:), 2);
    r44 = DYMsg(r41, @selector(setAlwaysBounceHorizontal:), 0);
    r45 = DYMsg(r41, @selector(setDecelerationRate:), 0);
    r46 = DYMsg(r41, @selector(setDelaysContentTouches:), 1);
    r47 = DYMsg(r41, @selector(setDelegate:), self);
    r48 = DYMsg(self, @selector(setChannelScroll:), r41);
    r49 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(panChannels:));
    r50 = DYMsg(self, @selector(setShortChannelDrag:), r49);
    r51 = DYMsg(self, @selector(shortChannelDrag));
    r52 = DYMsg(r51, @selector(setMaximumNumberOfTouches:), 1);
    r53 = DYMsg(self, @selector(shortChannelDrag));
    r54 = DYMsg(r53, @selector(setDelegate:), self);
    r55 = DYMsg(r33, @selector(contentView));
    r56 = DYMsg(self, @selector(shortChannelDrag));
    r57 = DYMsg(r55, @selector(addGestureRecognizer:), r56);
    r58 = DYMsg(r33, @selector(contentView));
    r59 = DYMsg(r58, @selector(addSubview:), r41);
    r60 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r6, @[@"selectedIndex"], -1);
    r61 = hook_or_fn_0x083734(r60, r6, @[@"selectedIndex"]);
    r62 = DYMsg(self, @selector(setChannelSelection:), r61);
    r63 = DYMsg(r33, @selector(overrideUserInterfaceStyle));
    r64 = DYMsg(self, @selector(channelSelection));
    r65 = DYMsg(r64, @selector(setOverrideUserInterfaceStyle:), r63);
    r66 = DYMsg(self, @selector(lightChannelChrome));
    r67 = DYMsg(self, @selector(lightChannelChrome));
    r68 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r63, @[@"selectedIndex"]);
    r69 = DYMsg(self, @selector(channelSelection));
    r70 = DYMsg(r69, @selector(setGlassTintColor:), r68);
    r71 = DYMsg(r33, @selector(contentView));
    r72 = DYMsg(self, @selector(channelSelection));
    r73 = DYMsg(r71, @selector(insertSubview:belowSubview:), r72, r41);
    r74 = DYMsg(r9, @selector(count));
    r75 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r74);
    r76 = DYMsg(r17, @selector(firstIndex));
    if (r76 == 9223372036854775807) goto label_0x081604;
    r77 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r78 = DYMsg(r77, @selector(setTag:), r76);
    r79 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r76, r41);
    r80 = DYMsg(r77, @selector(titleLabel));
    r81 = DYMsg(r80, @selector(setFont:), r79);
    r82 = DYMsg(r77, @selector(titleLabel));
    r83 = DYMsg(r82, @selector(setLineBreakMode:), 4);
    r84 = DYMsg(r77, @selector(setContentHorizontalAlignment:), 0);
    r85 = DYMsg(r77, @selector(setContentEdgeInsets:), 0);
    r86 = DYMsg(r11, @selector(objectAtIndexedSubscript:), r76);
    r87 = DYMsg(r86, @selector(objectForKeyedSubscript:), @"title");
    r88 = DYMsg(r77, @selector(setTitle:forState:), r87, 0);
    r89 = DYMsg(self, @selector(lightChannelChrome));
    r90 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r87, 0);
    r91 = DYMsg(r77, @selector(setTitleColor:forState:), r90, 0);
    r92 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r93 = DYMsg(r92, @selector(CGColor));
    r94 = DYMsg(r77, @selector(titleLabel));
    r95 = DYMsg(r94, @selector(layer));
    r96 = DYMsg(r95, @selector(setShadowColor:), r93);
    r97 = DYMsg(r77, @selector(titleLabel));
    r98 = DYMsg(r97, @selector(layer));
    r99 = DYMsg(r98, @selector(setShadowOffset:), r93);
    r100 = DYMsg(r77, @selector(titleLabel));
    r101 = DYMsg(r100, @selector(layer));
    r102 = DYMsg(r101, @selector(setShadowRadius:), r93);
    r103 = DYMsg(self, @selector(lightChannelChrome));
    r104 = DYMsg(r77, @selector(titleLabel));
    r105 = DYMsg(r104, @selector(layer));
    r106 = DYMsg(r105, @selector(setShadowOpacity:), r93);
    if (r76 != r60) goto label_0x0815c4;
    r107 = DYMsg(r77, @selector(accessibilityTraits));
    r108 = DYMsg(r77, @selector(setAccessibilityTraits:), r93);
    r109 = DYMsg(r77, @selector(addTarget:action:forControlEvents:), self, 0, 64);
    r110 = DYMsg(r41, @selector(addSubview:), r77);
    r111 = DYMsg(r75, @selector(addObject:), r77);
    r112 = DYMsg(r17, @selector(indexGreaterThanIndex:), r76);
    goto label_0x0813b8;

label_0x081604: ;
    r113 = DYMsg(self, @selector(setChannelRows:), r75);
    r114 = DYMsg(self, @selector(setHighlightedMenuIndex:), 0);
    r115 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r114, 0);
    if ((r115 & 1)) goto label_0x081654;
    r116 = DYCallSDK(CGAffineTransformMakeTranslation, r115, 0);
    r117 = DYMsg(r33, @selector(setTransform:), &local_0xa0);

label_0x081654: ;
    r118 = DYMsg(r8, @selector(addSubview:), r28);
    r119 = DYMsg(self, @selector(syncTop));
    r120 = DYMsg(self, @selector(channelMenu));
    if (r120 != r28) goto label_0x08175c;
    r121 = DYMsg(self, @selector(channelDrag));
    r122 = DYMsg(r121, @selector(state));
    if (r122 == 1) goto label_0x0816dc;
    if (((r60 >> 63) & 1)) goto label_0x0816dc;
    r123 = DYMsg(r17, @selector(containsIndex:), r60);
    if (!r123) goto label_0x0816e0;
    r124 = DYMsg(r17, @selector(countOfIndexesInRange:), 0);
    r125 = DYMsg(self, @selector(setHighlightedChannel:animated:completion:), r124, 0, 0);
    goto label_0x0816e0;
    if (!(r115 & 1)) goto label_0x081718;
    (DYVal(&local_0x70[0x10]))(&local_0x70, r124, 0);
    return;
    goto label_0x081740;
    r126 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x70, 0, v5, v6, v7, 0x5c0000);

label_0x081740: ;
    r127 = DYCallSDK(UIAccessibilityPostNotification, DYVal(UIAccessibilityLayoutChangedNotification), r41);

label_0x081790: ;
    return;

label_0x081010: ;
label_0x0813b8: ;
label_0x0815c4: ;
label_0x0816dc: ;
label_0x0816e0: ;
label_0x081718: ;
label_0x08175c: ;
label_0x081778: ;
label_0x081784: ;
    return;
}

// [0x081798..0x0818d8]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(self, @selector(shortChannelDrag));
    if (gestureRecognizerShouldBegin == r1) goto label_0x0817f0;
    r2 = DYMsg(self, @selector(channelDrag));
    if (gestureRecognizerShouldBegin == r2) goto label_0x0817f0;
    goto label_0x0818a0;

label_0x0817f0: ;
    r3 = DYMsg(1, @selector(bar));
    r4 = DYMsg(r3, @selector(window));
    r5 = DYMsg(gestureRecognizerShouldBegin, @selector(velocityInView:), r4);
    r6 = DYMsg(1, @selector(channelModelView));
    if (!r6) goto label_0x08185c;
    r7 = DYMsg(1, @selector(channelButton));
    r8 = DYMsg(r7, @selector(isHidden));
    if (!(r8 & 1)) goto label_0x081864;
    goto label_0x081898;

label_0x08185c: ;
    goto label_0x08189c;
    r9 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r10 = DYMsg(r9, @selector(homeHideChannelTabs));
    if ((r10 & 1)) goto label_0x081890;
    r11 = DYMsg(0, @selector(menuClosing));
    if ((r11 & 1)) goto label_0x081890;
    r12 = DYMsg(0, @selector(committingChannel));
    if (!(r12 & 1)) goto label_0x0818b0;

label_0x081890: ;
    return 0;
    r13 = DYMsg(0, @selector(channelPullActive));
    goto label_0x081894;

label_0x081864: ;
label_0x081894: ;
label_0x081898: ;
label_0x08189c: ;
label_0x0818a0: ;
label_0x0818b0: ;
    return (BOOL)DYVal();
}

// [0x0818d8..0x081b2c]
- (void)panChannels:(id)panChannels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v2, v3;
    double d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(channelDrag));
    if (panChannels == r1) goto label_0x08192c;
    r2 = DYMsg(self, @selector(shortChannelDrag));
    if (panChannels == r2) goto label_0x081930;
    goto label_0x081a50;
    r3 = DYMsg(panChannels, @selector(state));
    if (r3 != 1) goto label_0x081984;
    r4 = DYMsg(self, @selector(channelDrag));
    if (panChannels != r4) goto label_0x081960;
    r5 = DYMsg(self, @selector(showChannelMenu));

label_0x081960: ;
    r6 = DYMsg(self, @selector(channelMenu));
    r7 = DYMsg(self, @selector(setChannelPullActive:), (r6 != 0));

label_0x081984: ;
    r8 = DYMsg(self, @selector(channelScroll));
    r9 = DYMsg(self, @selector(channelPullActive));
    if (!r9) goto label_0x081a4c;
    if (!r8) goto label_0x081a4c;
    r10 = DYMsg(self, @selector(menuClosing));
    if ((r10 & 1)) goto label_0x081a4c;
    r11 = DYMsg(self, @selector(committingChannel));
    if ((r11 & 1)) goto label_0x081a4c;
    r12 = DYMsg(panChannels, @selector(state));
    if (r12 == 4) goto label_0x081a44;
    r13 = DYMsg(panChannels, @selector(state));
    if (r13 == 5) goto label_0x081a44;
    r14 = DYMsg(self, @selector(channelMenuPlate));
    r15 = DYMsg(panChannels, @selector(locationInView:), r14);
    r16 = DYMsg(r8, @selector(bounds));
    r17 = DYCallSDK(CGRectGetWidth, r16, r14);
    r18 = DYMsg(self, @selector(channelRows));
    r19 = DYMsg(r18, @selector(count));
    if (d9 > -16) goto label_0x081a34;
    if (d10 <= 0.0) goto label_0x081a34;
    if (!r19) goto label_0x081a34;
    if (d8 <= 0.0) goto label_0x081a5c;
    r20 = DYMsg(panChannels, @selector(state));
    if (r20 != 3) goto label_0x081a4c;

label_0x081a44: ;
    r21 = DYMsg(self, @selector(dismissChannelMenu));

label_0x081a50: ;
    return;

label_0x081a5c: ;
    if (((r14 >> 63) & 1)) goto label_0x081a38;
    r22 = DYMsg(r8, @selector(bounds));
    r23 = DYCallSDK(CGRectGetHeight, r22);
    r24 = hook_or_fn_0x083228(r8);
    r25 = DYMsg(r8, @selector(contentOffset));
    if ((d9 - ((d8 + -5) / 38)) <= 0.01) goto label_0x081ae0;
    r26 = DYMsg(r8, @selector(setContentOffset:), v2);

label_0x081ae0: ;
    r27 = DYMsg(self, @selector(drawChannelWheelAtPosition:offset:), v2, v3);
    r28 = DYMsg(panChannels, @selector(state));
    if (r28 != 3) goto label_0x081a4c;
    r29 = DYMsg(self, @selector(channelRows));
    r30 = DYMsg(r29, @selector(objectAtIndexedSubscript:), r14);
    r31 = DYMsg(self, @selector(selectChannel:), r30);
    goto label_0x081a4c;

label_0x08192c: ;
label_0x081930: ;
label_0x081a34: ;
label_0x081a38: ;
label_0x081a4c: ;
    return;
}

// [0x081b2c..0x081d94]
- (void)drawChannelWheelAtPosition:(double)drawChannelWheelAtPosition offset:(double)offset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x10, local_0x40;
    double d0 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(channelScroll));
    r2 = DYMsg(self, @selector(setHighlightedMenuIndex:), drawChannelWheelAtPosition);
    r3 = DYMsg(self, @selector(channelSelection));
    r4 = DYMsg(r3, @selector(frame));
    r5 = DYMsg(r1, @selector(bounds));
    r6 = DYCallSDK(CGRectGetHeight, r5, drawChannelWheelAtPosition, offset);
    r7 = DYCallSDK(CGRectGetHeight, r6, drawChannelWheelAtPosition, offset);
    r8 = DYMsg(self, @selector(channelSelection));
    r9 = DYMsg(r8, @selector(frame));
    r10 = DYCallSDK(CGRectEqualToRect, r9, drawChannelWheelAtPosition, offset);
    if ((r10 & 1)) goto label_0x081c34;
    r11 = DYMsg(self, @selector(channelSelection));
    r12 = DYMsg(r11, @selector(setFrame:), CGRectMake((((38 + -5) + -3) - (38 + -5)), -3, d2, d3));

label_0x081c34: ;
    r13 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled);

label_0x081c6c: ;
    r14 = DYMsg(self, @selector(channelRows));
    r15 = DYMsg(r14, @selector(count));
    if (0 >= r15) goto label_0x081d68;
    r16 = DYMsg(self, @selector(channelRows));
    r17 = DYMsg(r16, @selector(objectAtIndexedSubscript:), 0);
    r18 = DYMsg(r17, @selector(titleLabel));
    r19 = DYMsg(r18, @selector(alpha));
    if (d0 <= d13) goto label_0x081cf0;
    r20 = DYMsg(r18, @selector(setAlpha:), d0);

label_0x081cf0: ;
    r21 = DYCallSDK(CGAffineTransformMakeScale);
    if (!r18) goto label_0x081d1c;
    r22 = DYMsg(r18, @selector(transform));
    goto label_0x081d28;

label_0x081d1c: ;

label_0x081d28: ;
    r23 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x40, &local_0x10);
    if ((r23 & 1)) goto label_0x081d5c;
    r24 = DYMsg(r18, @selector(setTransform:), &local_0x40);
    goto label_0x081c6c;
    return;

label_0x081d5c: ;
label_0x081d68: ;
    return;
}

// [0x081d94..0x081e8c]
- (void)scrollViewDidScroll:(id)scrollViewDidScroll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    double d9 = 0.0;
    r1 = DYMsg(self, @selector(channelScroll));
    if (scrollViewDidScroll == r1) goto label_0x081dd4;

label_0x081dc8: ;
    return;

label_0x081dd4: ;
    r2 = DYMsg(self, @selector(channelRows));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x081e4c;
    r4 = DYMsg(self, @selector(committingChannel));
    if ((r4 & 1)) goto label_0x081dc8;
    r5 = hook_or_fn_0x083228(scrollViewDidScroll);
    r6 = DYMsg(scrollViewDidScroll, @selector(contentOffset));
    r7 = DYMsg(self, @selector(channelPullActive));
    if ((r7 & 1)) goto label_0x081e54;
    if (d9 <= 0.0) goto label_0x081e54;
    r8 = DYMsg(self, @selector(channelRows));
    r9 = DYMsg(r8, @selector(count));
    r10 = hook_or_fn_0x0832d0(r9);
    goto label_0x081e60;
    goto label_0x081dc4;

label_0x081e54: ;
    r11 = DYMsg(self, @selector(highlightedMenuIndex));
    r12 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    goto label_0x081dc8;

label_0x081dc4: ;
label_0x081e4c: ;
label_0x081e60: ;
    return;
}

// [0x081e8c..0x081f08]
- (void)scrollViewWillBeginDragging:(id)scrollViewWillBeginDragging {
    DYVal r1, r2, r3, r4;
    DYVal v2;
    r1 = DYMsg(self, @selector(channelScroll));
    if (scrollViewWillBeginDragging == r1) goto label_0x081ec8;
    return;

label_0x081ec8: ;
    r2 = DYMsg(self, @selector(channelPullActive));
    if ((r2 & 1)) goto label_0x081ee0;
    r3 = DYMsg(self, @selector(menuClosing));
    if (!(r3 & 1)) goto label_0x081ee8;

label_0x081ee0: ;
    goto label_0x081ef4;

label_0x081ee8: ;
    r4 = DYMsg(self, @selector(committingChannel));

label_0x081ef4: ;
    DYMsg(self, @selector(setChannelScrollArmed:), v2);
    return;
}

// [0x081f08..0x081fdc]
- (void)scrollViewWillEndDragging:(id)scrollViewWillEndDragging withVelocity:(CGPoint)withVelocity targetContentOffset:(CGPoint *)targetContentOffset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(channelScroll));
    if (scrollViewWillEndDragging != r1) goto label_0x081fcc;
    r2 = DYMsg(self, @selector(channelRows));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x081fd0;
    r4 = hook_or_fn_0x083228(scrollViewWillEndDragging, v30, scrollViewWillEndDragging, withVelocity);
    r5 = DYMsg(self, @selector(channelRows));
    r6 = DYMsg(r5, @selector(count));
    r7 = DYMsg(self, @selector(channelRows));
    r8 = DYMsg(r7, @selector(count));
    if (r8 < 2) goto label_0x081fc8;
    r9 = hook_or_fn_0x0832d0(r6, v30, scrollViewWillEndDragging, withVelocity);

label_0x081fc8: ;
    *(withVelocity + 0x8) = d0;

label_0x081fd0: ;
    return;

label_0x081fcc: ;
    return;
}

// [0x081fdc..0x082110]
- (void)finishChannelScroll:(id)finishChannelScroll decelerating:(BOOL)decelerating {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v8;
    r1 = DYMsg(self, @selector(channelScroll));
    if (finishChannelScroll != r1) goto label_0x08205c;
    r2 = DYMsg(finishChannelScroll, @selector(panGestureRecognizer));
    r3 = DYMsg(r2, @selector(state));
    if (v8 == 4) goto label_0x082054;
    r4 = DYMsg(self, @selector(menuClosing));
    if ((r4 & 1)) goto label_0x082054;
    r5 = DYMsg(self, @selector(committingChannel));
    if ((r5 & 1)) goto label_0x082054;
    r6 = DYMsg(self, @selector(channelPullActive));
    if (!r6) goto label_0x082068;

label_0x082054: ;

label_0x082058: ;
    *v8 = 0;

label_0x08205c: ;
    return;

label_0x082068: ;
    r7 = DYMsg(self, @selector(channelMenu));
    r8 = DYMsg(r7, @selector(window));
    if (!r8) goto label_0x082058;
    if ((decelerating & 1)) goto label_0x08205c;
    if (!((*(self + 11)) & 1)) goto label_0x08205c;
    *(self + 0xb) = 0;
    r9 = DYMsg(self, @selector(scrollViewDidScroll:), finishChannelScroll);
    r10 = DYMsg(self, @selector(highlightedMenuIndex));
    if (((r10 >> 63) & 1)) goto label_0x08205c;
    r11 = DYMsg(self, @selector(channelRows));
    r12 = DYMsg(r11, @selector(count));
    if (r10 >= r12) goto label_0x08205c;
    r13 = DYMsg(self, @selector(channelRows));
    r14 = DYMsg(r13, @selector(objectAtIndexedSubscript:), r10);
    r15 = DYMsg(self, @selector(selectChannel:), r14);
    goto label_0x08205c;
    return;
}

// [0x082110..0x082114]
- (void)scrollViewDidEndDragging:(id)scrollViewDidEndDragging willDecelerate:(BOOL)willDecelerate {
    DYMsg(self, @selector(finishChannelScroll:decelerating:), scrollViewDidEndDragging, willDecelerate);
    return;
}

// [0x082114..0x082148]
- (void)scrollViewDidEndDecelerating:(id)scrollViewDidEndDecelerating {
    DYVal r1, r2, r3;
    r1 = DYMsg(scrollViewDidEndDecelerating, @selector(isTracking));
    if ((r1 & 1)) goto label_0x08213c;
    r2 = DYMsg(scrollViewDidEndDecelerating, @selector(isDragging));
    if ((r2 & 1)) goto label_0x08213c;
    r3 = DYMsg(self, @selector(finishChannelScroll:decelerating:), scrollViewDidEndDecelerating, 0);

label_0x08213c: ;
    return;
}

// [0x082148..0x0822f8]
- (void)setHighlightedChannel:(NSInteger)highlightedChannel animated:(BOOL)animated completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x28;
    DYVal v30, v5, v6;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(channelScroll));
    if (((highlightedChannel >> 63) & 1)) goto label_0x0822e8;
    r2 = DYMsg(self, @selector(channelRows));
    r3 = DYMsg(r2, @selector(count));
    if (highlightedChannel >= r3) goto label_0x0822e8;
    r4 = DYMsg(self, @selector(channelPullActive));
    if (!r4) goto label_0x0821cc;
    r5 = DYMsg(self, @selector(highlightedMenuIndex));
    if (highlightedChannel != r5) goto label_0x0821cc;
    if (!completion) goto label_0x0822e8;
    (completion[0x10])(completion, v30, highlightedChannel, animated);
    return;
    goto label_0x0822e8;

label_0x0821cc: ;
    r6 = hook_or_fn_0x083228(r1);
    r7 = DYMsg(self, @selector(channelRows));
    r8 = DYMsg(r7, @selector(count));
    if (d8 <= 0.0) goto label_0x082228;
    r9 = DYMsg(r1, @selector(contentOffset));
    goto label_0x082238;

label_0x082228: ;
    r10 = DYMsg(self, @selector(highlightedMenuIndex));
    if (!animated) goto label_0x082288;
    if (!(highlightedChannel != r10)) goto label_0x082288;
    r11 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, &local_0x28);
    if (!(r11 & 1)) goto label_0x082298;
    (DYVal(&local_0x28[0x10]))(&local_0x28);
    return;
    if (!completion) goto label_0x0822e0;
    (completion[0x10])(completion);
    return;
    goto label_0x0822e0;

label_0x082298: ;
    r12 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x20004, &local_0x28, &local_0x0, v5, v6);
    return;

label_0x082238: ;
label_0x082288: ;
label_0x0822e0: ;
label_0x0822e8: ;
    return;
}

// [0x0822f8..0x0828c8]
- (void)layoutChannelMenu {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74;
    DYVal local_0x20, local_0x60, local_0x68, local_0x70;
    DYVal stack_chk_guard, v0, v2, v3, v30, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(channelMenu));
    r2 = DYMsg(self, @selector(channelPlate));
    r3 = DYMsg(self, @selector(channelPlate));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYMsg(r2, @selector(convertRect:toView:), r1, v3);
    r6 = DYMsg(r1, @selector(window));
    r7 = DYMsg(r6, @selector(safeAreaInsets));
    r8 = DYCallSDK(CGRectGetMaxY, r6, v30, r1);
    r9 = DYMsg(r1, @selector(bounds));
    r10 = DYCallSDK(CGRectGetMinX, r9, v30, r1);
    r11 = DYMsg(r1, @selector(bounds));
    r12 = DYCallSDK(CGRectGetMaxX, r11, v30, r1);
    r13 = DYMsg(self, @selector(channelRows));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x70, 16);
    if (!r14) goto label_0x0824ac;

label_0x082404: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x082414;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x082414: ;
    r16 = DYMsg(v8[0], @selector(currentTitle));
    r17 = DYMsg(v8[0], @selector(titleLabel));
    r18 = DYMsg(r17, @selector(font));
    r19 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x60, 1);
    r20 = DYMsg(r16, @selector(sizeWithAttributes:), r19);
    if ((0 + 1) < r14) goto label_0x082408;
    r21 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x70, 16);
    if (r21) goto label_0x082404;
    goto label_0x0824b0;

label_0x0824ac: ;
    r22 = DYCallSDK(CGRectGetMidX, r13);
    r23 = DYMsg(self, @selector(channelRows));
    r24 = DYMsg(r23, @selector(count));
    r25 = DYMsg(r1, @selector(bounds));
    r26 = DYCallSDK(CGRectGetMaxY, r25);
    if (d8 <= 80) goto label_0x082564;
    r27 = DYMsg(self, @selector(closeChannels));
    goto label_0x0828b0;

label_0x082564: ;
    r28 = DYMsg(self, @selector(channelMenuPlate));
    r29 = DYMsg(r28, @selector(bounds));
    r30 = DYCallSDK(CGRectEqualToRect, r29);
    if ((r30 & 1)) goto label_0x0825cc;
    r31 = DYMsg(self, @selector(channelMenuPlate));
    r32 = DYMsg(r31, @selector(setBounds:), v2);

label_0x0825cc: ;
    r33 = DYMsg(self, @selector(channelMenuPlate));
    r34 = DYMsg(r33, @selector(center));
    if (d13 == d11) goto label_0x082610;
    r35 = DYMsg(self, @selector(channelMenuPlate));
    r36 = DYMsg(r35, @selector(setCenter:), v2);

label_0x082610: ;
    r37 = DYMsg(self, @selector(channelScroll));
    r38 = DYMsg(r37, @selector(frame));
    r39 = DYCallSDK(CGRectEqualToRect, r38);
    if ((r39 & 1)) goto label_0x08264c;
    r40 = DYMsg(self, @selector(channelScroll));
    r41 = DYMsg(r40, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));

label_0x08264c: ;
    r42 = DYMsg(self, @selector(channelSelection));
    r43 = DYMsg(r42, @selector(frame));
    r44 = DYCallSDK(CGRectGetMinY, r43);
    r45 = DYMsg(self, @selector(channelSelection));
    r46 = DYMsg(r45, @selector(frame));
    r47 = DYCallSDK(CGRectEqualToRect, r46);
    if ((r47 & 1)) goto label_0x0826ec;
    r48 = DYMsg(self, @selector(channelSelection));
    r49 = DYMsg(r48, @selector(setFrame:), CGRectMake((d8 - d11), 0.5, d2, d3));

label_0x0826ec: ;

label_0x0826f8: ;
    r50 = DYMsg(self, @selector(channelRows));
    r51 = DYMsg(r50, @selector(count));
    if (0 >= r51) goto label_0x082778;
    r52 = DYMsg(self, @selector(channelRows));
    r53 = DYMsg(r52, @selector(objectAtIndexedSubscript:), 0);
    r54 = DYMsg(r53, @selector(frame));
    r55 = DYCallSDK(CGRectEqualToRect, r54, 0);
    if ((r55 & 1)) goto label_0x08276c;
    r56 = DYMsg(r53, @selector(setFrame:), CGRectMake(6, d1, d2, d3));
    goto label_0x0826f8;

label_0x082778: ;
    r57 = DYMsg(v0, @selector(channelScroll));
    r58 = DYMsg(r57, @selector(contentSize));
    if (d10 == d8) goto label_0x0827b8;
    r59 = DYMsg(self, @selector(channelScroll));
    r60 = DYMsg(r59, @selector(setContentSize:), v2);

label_0x0827b8: ;
    r61 = DYMsg(self, @selector(channelScroll));
    r62 = hook_or_fn_0x083228(r61);
    r63 = DYMsg(self, @selector(channelScroll));
    r64 = DYMsg(r63, @selector(isScrollEnabled));
    if ((d0 > 0.5) == r64) goto label_0x082828;
    r65 = DYMsg(self, @selector(channelScroll));
    r66 = DYMsg(r65, @selector(setScrollEnabled:), (d8 > 0.5));

label_0x082828: ;
    if (d8 <= d9) goto label_0x082838;
    goto label_0x082858;

label_0x082838: ;
    r67 = DYMsg(self, @selector(channelRows));
    r68 = DYMsg(r67, @selector(count));

label_0x082858: ;
    r69 = DYMsg(self, @selector(shortChannelDrag));
    r70 = DYMsg(r69, @selector(isEnabled));
    if ((r68 > 1) == r70) goto label_0x082894;
    r71 = DYMsg(self, @selector(shortChannelDrag));
    r72 = DYMsg(r71, @selector(setEnabled:), (r68 > 1));

label_0x082894: ;
    r73 = DYMsg(self, @selector(channelScroll));
    r74 = DYMsg(self, @selector(scrollViewDidScroll:), r73);
    if (stack_chk_guard != v8) goto label_0x0828c4;
    return;

label_0x0828c4: ;

label_0x082408: ;
label_0x0824b0: ;
label_0x08276c: ;
label_0x0828b0: ;
    return;
}

// [0x0828c8..0x082a9c]
- (void)selectChannel:(id)selectChannel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x58, local_0x8;
    r1 = DYMsg(self, @selector(menuClosing));
    if ((r1 & 1)) goto label_0x082980;
    r2 = DYMsg(self, @selector(committingChannel));
    if ((r2 & 1)) goto label_0x082980;
    r3 = DYMsg(self, @selector(channelRows));
    r4 = DYMsg(r3, @selector(indexOfObjectIdenticalTo:), selectChannel);
    if (r4 == 9223372036854775807) goto label_0x082980;
    r5 = DYMsg(self, @selector(menuSource));
    r6 = DYMsg(selectChannel, @selector(tag));
    r7 = DYMsg(self, @selector(menuItems));
    if (!r5) goto label_0x082970;
    r8 = DYMsg(r7, @selector(count));
    if (r6 >= r8) goto label_0x082970;
    r9 = DYMsg(self, @selector(channelModelView));
    if (r5 == r9) goto label_0x08298c;

label_0x082970: ;
    r10 = DYMsg(self, @selector(dismissChannelMenu));
    return;

label_0x08298c: ;
    r11 = DYMsg(self, @selector(menuIdentifiers));
    r12 = DYMsg(r11, @selector(count));
    if (r6 >= r12) goto label_0x0829d0;
    r13 = DYMsg(self, @selector(menuIdentifiers));
    r14 = DYMsg(r13, @selector(objectAtIndexedSubscript:), r6);
    goto label_0x0829d4;

label_0x0829d0: ;
    r15 = DYMsg(self, @selector(channelMenu));
    r16 = DYMsg(self, @selector(setChannelScrollArmed:), 0);
    r17 = DYMsg(self, @selector(setCommittingChannel:), 1);
    r18 = DYMsg(r15, @selector(setUserInteractionEnabled:), 0);
    *&local_0x58 = /* weak */ self;
    r19 = DYMsg(self, @selector(setHighlightedChannel:animated:completion:), r4, 1, &local_0x8);
    goto label_0x082978;
    r20 = __Unwind_Resume(0, &local_0x58, r4, 1);

label_0x082978: ;
label_0x082980: ;
label_0x0829d4: ;
    return;
}

// [0x082a9c..0x082aa4]
- (void)dismissChannelMenu {
    DYMsg(self, @selector(dismissChannelMenuWithCompletion:), 0);
    return;
}

// [0x082aa4..0x082bac]
- (void)dismissChannelMenuWithCompletion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30, local_0x58, local_0x8;
    DYVal v30, v5, v6;
    r1 = DYMsg(self, @selector(channelMenu));
    if (!r1) goto label_0x082b9c;
    r2 = DYMsg(self, @selector(menuClosing));
    if ((r2 & 1)) goto label_0x082b9c;
    r3 = DYMsg(self, @selector(setMenuClosing:), 1);
    r4 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r5 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, &local_0x58, v30, 0);
    if (!r5) goto label_0x082b3c;
    (DYVal(&local_0x58[0x10]))(&local_0x58, v30, 0);
    return;
    goto label_0x082b90;

label_0x082b3c: ;
    r6 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 4, &local_0x30, &local_0x8, v5, v6);
    return;

label_0x082b90: ;
label_0x082b9c: ;
    return;
}

// [0x082bac..0x082c7c]
- (void)closeChannels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0;
    r1 = DYMsg(self, @selector(channelMenu));
    r2 = DYMsg(r1, @selector(removeFromSuperview));
    r3 = DYMsg(self, @selector(setChannelMenu:), 0);
    r4 = DYMsg(self, @selector(setChannelMenuPlate:), 0);
    r5 = DYMsg(self, @selector(channelScroll));
    r6 = DYMsg(r5, @selector(setDelegate:), 0);
    r7 = DYMsg(self, @selector(setChannelScrollArmed:), 0);
    r8 = DYMsg(self, @selector(setChannelPullActive:), 0);
    r9 = DYMsg(self, @selector(setShortChannelDrag:), 0);
    r10 = DYMsg(self, @selector(setChannelScroll:), 0);
    r11 = DYMsg(self, @selector(setChannelSelection:), 0);
    r12 = DYMsg(self, @selector(setChannelRows:), 0);
    r13 = DYMsg(self, @selector(setCommittingChannel:), 0);
    r14 = DYMsg(self, @selector(setMenuClosing:), 0);
    r15 = DYMsg(self, @selector(channelArrow));
    r16 = DYMsg(r15, @selector(setTransform:), &local_0x0);
    r17 = DYMsg(self, @selector(setMenuSource:), 0);
    r18 = DYMsg(self, @selector(setMenuItems:), 0);
    r19 = DYMsg(self, @selector(setMenuIdentifiers:), 0);
    return;
}

// [0x082c7c..0x082c90]
- (id)bar {
    return self->_bar;
}

// [0x082c90..0x082c94]
- (void)setBar:(id)bar {
    self->_bar = bar;
    return;
}

// [0x082c94..0x082ca8]
- (id)owner {
    return self->_owner;
}

// [0x082ca8..0x082cac]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x082cac..0x082cb0]
- (id)channelPresentation {
    return self->_channelPresentation;
}

// [0x082cb0..0x082ccc]
- (void)setChannelPresentation:(id)channelPresentation {
    self->_channelPresentation = channelPresentation;
    return;
}

// [0x082ccc..0x082cd0]
- (id)searchPresentation {
    return self->_searchPresentation;
}

// [0x082cd0..0x082cec]
- (void)setSearchPresentation:(id)searchPresentation {
    self->_searchPresentation = searchPresentation;
    return;
}

// [0x082cec..0x082cf0]
- (id)searchTextPresentation {
    return self->_searchTextPresentation;
}

// [0x082cf0..0x082d0c]
- (void)setSearchTextPresentation:(id)searchTextPresentation {
    self->_searchTextPresentation = searchTextPresentation;
    return;
}

// [0x082d0c..0x082d10]
- (id)searchBackgroundPresentation {
    return self->_searchBackgroundPresentation;
}

// [0x082d10..0x082d2c]
- (void)setSearchBackgroundPresentation:(id)searchBackgroundPresentation {
    self->_searchBackgroundPresentation = searchBackgroundPresentation;
    return;
}

// [0x082d2c..0x082d30]
- (id)menuPresentation {
    return self->_menuPresentation;
}

// [0x082d30..0x082d4c]
- (void)setMenuPresentation:(id)menuPresentation {
    self->_menuPresentation = menuPresentation;
    return;
}

// [0x082d4c..0x082d50]
- (id)hiddenSearch {
    return self->_hiddenSearch;
}

// [0x082d50..0x082d6c]
- (void)setHiddenSearch:(id)hiddenSearch {
    self->_hiddenSearch = hiddenSearch;
    return;
}

// [0x082d6c..0x082d70]
- (id)hiddenMenu {
    return self->_hiddenMenu;
}

// [0x082d70..0x082d8c]
- (void)setHiddenMenu:(id)hiddenMenu {
    self->_hiddenMenu = hiddenMenu;
    return;
}

// [0x082d8c..0x082d90]
- (id)channelPlate {
    return self->_channelPlate;
}

// [0x082d90..0x082dac]
- (void)setChannelPlate:(id)channelPlate {
    self->_channelPlate = channelPlate;
    return;
}

// [0x082dac..0x082db0]
- (id)searchPlate {
    return self->_searchPlate;
}

// [0x082db0..0x082dcc]
- (void)setSearchPlate:(id)searchPlate {
    self->_searchPlate = searchPlate;
    return;
}

// [0x082dcc..0x082dd0]
- (id)menuPlate {
    return self->_menuPlate;
}

// [0x082dd0..0x082dec]
- (void)setMenuPlate:(id)menuPlate {
    self->_menuPlate = menuPlate;
    return;
}

// [0x082dec..0x082df0]
- (id)channelButton {
    return self->_channelButton;
}

// [0x082df0..0x082e0c]
- (void)setChannelButton:(id)channelButton {
    self->_channelButton = channelButton;
    return;
}

// [0x082e0c..0x082e10]
- (id)channelLabel {
    return self->_channelLabel;
}

// [0x082e10..0x082e2c]
- (void)setChannelLabel:(id)channelLabel {
    self->_channelLabel = channelLabel;
    return;
}

// [0x082e2c..0x082e30]
- (id)channelArrow {
    return self->_channelArrow;
}

// [0x082e30..0x082e4c]
- (void)setChannelArrow:(id)channelArrow {
    self->_channelArrow = channelArrow;
    return;
}

// [0x082e4c..0x082e50]
- (id)channelDrag {
    return self->_channelDrag;
}

// [0x082e50..0x082e6c]
- (void)setChannelDrag:(id)channelDrag {
    self->_channelDrag = channelDrag;
    return;
}

// [0x082e6c..0x082e80]
- (id)channelModelView {
    return self->_channelModelView;
}

// [0x082e80..0x082e84]
- (void)setChannelModelView:(id)channelModelView {
    self->_channelModelView = channelModelView;
    return;
}

// [0x082e84..0x082e88]
- (id)lastChannelTitle {
    return self->_lastChannelTitle;
}

// [0x082e88..0x082e8c]
- (void)setLastChannelTitle:(id)lastChannelTitle {
    self->_lastChannelTitle = lastChannelTitle;
    return;
}

// [0x082e8c..0x082ea0]
- (id)searchControl {
    return self->_searchControl;
}

// [0x082ea0..0x082ea4]
- (void)setSearchControl:(id)searchControl {
    self->_searchControl = searchControl;
    return;
}

// [0x082ea4..0x082eb8]
- (id)menuControl {
    return self->_menuControl;
}

// [0x082eb8..0x082ebc]
- (void)setMenuControl:(id)menuControl {
    self->_menuControl = menuControl;
    return;
}

// [0x082ebc..0x082ec0]
- (id)channelMenu {
    return self->_channelMenu;
}

// [0x082ec0..0x082edc]
- (void)setChannelMenu:(id)channelMenu {
    self->_channelMenu = channelMenu;
    return;
}

// [0x082edc..0x082ee0]
- (id)channelMenuPlate {
    return self->_channelMenuPlate;
}

// [0x082ee0..0x082efc]
- (void)setChannelMenuPlate:(id)channelMenuPlate {
    self->_channelMenuPlate = channelMenuPlate;
    return;
}

// [0x082efc..0x082f00]
- (id)channelScroll {
    return self->_channelScroll;
}

// [0x082f00..0x082f1c]
- (void)setChannelScroll:(id)channelScroll {
    self->_channelScroll = channelScroll;
    return;
}

// [0x082f1c..0x082f20]
- (id)channelSelection {
    return self->_channelSelection;
}

// [0x082f20..0x082f3c]
- (void)setChannelSelection:(id)channelSelection {
    self->_channelSelection = channelSelection;
    return;
}

// [0x082f3c..0x082f40]
- (BOOL)lightChannelChrome {
    return self->_lightChannelChrome;
}

// [0x082f40..0x082f44]
- (void)setLightChannelChrome:(BOOL)lightChannelChrome {
    self->_lightChannelChrome = lightChannelChrome;
    return;
}

// [0x082f44..0x082f48]
- (id)channelRows {
    return self->_channelRows;
}

// [0x082f48..0x082f4c]
- (void)setChannelRows:(id)channelRows {
    self->_channelRows = channelRows;
    return;
}

// [0x082f4c..0x082f50]
- (NSInteger)highlightedMenuIndex {
    return self->_highlightedMenuIndex;
}

// [0x082f50..0x082f54]
- (void)setHighlightedMenuIndex:(NSInteger)highlightedMenuIndex {
    self->_highlightedMenuIndex = highlightedMenuIndex;
    return;
}

// [0x082f54..0x082f58]
- (BOOL)menuClosing {
    return self->_menuClosing;
}

// [0x082f58..0x082f5c]
- (void)setMenuClosing:(BOOL)menuClosing {
    self->_menuClosing = menuClosing;
    return;
}

// [0x082f5c..0x082f70]
- (id)menuSource {
    return self->_menuSource;
}

// [0x082f70..0x082f74]
- (void)setMenuSource:(id)menuSource {
    self->_menuSource = menuSource;
    return;
}

// [0x082f74..0x082f78]
- (id)menuItems {
    return self->_menuItems;
}

// [0x082f78..0x082f80]
- (void)setMenuItems:(id)menuItems {
    self->_menuItems = menuItems;
    return;
}

// [0x082f80..0x082f84]
- (id)menuIdentifiers {
    return self->_menuIdentifiers;
}

// [0x082f84..0x082f8c]
- (void)setMenuIdentifiers:(id)menuIdentifiers {
    self->_menuIdentifiers = menuIdentifiers;
    return;
}

// [0x082f8c..0x082f90]
- (id)recordedChannelItems {
    return self->_recordedChannelItems;
}

// [0x082f90..0x082f98]
- (void)setRecordedChannelItems:(id)recordedChannelItems {
    self->_recordedChannelItems = recordedChannelItems;
    return;
}

// [0x082f98..0x082f9c]
- (id)shortChannelDrag {
    return self->_shortChannelDrag;
}

// [0x082f9c..0x082fb8]
- (void)setShortChannelDrag:(id)shortChannelDrag {
    self->_shortChannelDrag = shortChannelDrag;
    return;
}

// [0x082fb8..0x082fbc]
- (BOOL)channelPullActive {
    return self->_channelPullActive;
}

// [0x082fbc..0x082fc0]
- (void)setChannelPullActive:(BOOL)channelPullActive {
    self->_channelPullActive = channelPullActive;
    return;
}

// [0x082fc0..0x082fc4]
- (BOOL)channelScrollArmed {
    return self->_channelScrollArmed;
}

// [0x082fc4..0x082fc8]
- (void)setChannelScrollArmed:(BOOL)channelScrollArmed {
    self->_channelScrollArmed = channelScrollArmed;
    return;
}

// [0x082fc8..0x082fcc]
- (BOOL)committingChannel {
    return self->_committingChannel;
}

// [0x082fcc..0x082fd0]
- (void)setCommittingChannel:(BOOL)committingChannel {
    self->_committingChannel = committingChannel;
    return;
}

// [0x082fd0..0x082fd4]
- (BOOL)updatePending {
    return self->_updatePending;
}

// [0x082fd4..0x082fd8]
- (void)setUpdatePending:(BOOL)updatePending {
    self->_updatePending = updatePending;
    return;
}

// [0x082fd8..0x082fdc]
- (NSUInteger)reportedParts {
    return self->_reportedParts;
}

// [0x082fdc..0x082fe0]
- (void)setReportedParts:(NSUInteger)reportedParts {
    self->_reportedParts = reportedParts;
    return;
}


@end
