// ============================================================================
//  DKNoteSegmentedOverflow.mm
//  Subsystem : DK / Features
//  Hierarchy : DKNoteSegmentedOverflow : NSObject
//  Layout    : Binary Class @ 0x889f30 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 17 methods, 38 helper/hook funcs
//  Pref Keys : DYInsInnerNotiGlass, DYInsInnerNotiGlassClear
//  Class Refs: AWEInnerNotificationContainerView, AWEInnerNotificationWindow, AWEInnerPushCommonView, DITopDropCustomizeVC, DKNoteNativeGlassItem, NSCharacterSet, NSNumber, UIButtonConfiguration (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4f2a10..0x4f2cdc]
DYVal hook_or_fn_0x4f2a10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x0;
    DYVal v30;
    r1 = [(id)arg0 parts];
    r2 = [(id)r1 back];
    r3 = [(id)arg1 back];
    if (r2 == r3) goto label_0x4f2a88;
    r4 = [(id)r1 back];
    r5 = hook_or_fn_0x02cf4c(r4, &local_0x0, v30, arg3);

label_0x4f2a88: ;
    r6 = [(id)r1 search];
    r7 = [(id)arg1 search];
    if (r6 == r7) goto label_0x4f2ad0;
    r8 = [(id)r1 search];
    r9 = hook_or_fn_0x02cf4c(r8, &local_0x0);

label_0x4f2ad0: ;
    r10 = [(id)r1 avatar];
    r11 = [(id)arg1 avatar];
    if (r10 == r11) goto label_0x4f2b18;
    r12 = [(id)r1 avatar];
    r13 = hook_or_fn_0x02cf4c(r12, &local_0x0);

label_0x4f2b18: ;
    r14 = [(id)r1 name];
    r15 = [(id)arg1 name];
    if (r14 == r15) goto label_0x4f2b60;
    r16 = [(id)r1 name];
    r17 = hook_or_fn_0x02cf4c(r16, &local_0x0);

label_0x4f2b60: ;
    r18 = [(id)r1 title];
    r19 = [(id)arg1 title];
    if (r18 == r19) goto label_0x4f2ba8;
    r20 = [(id)r1 title];
    r21 = hook_or_fn_0x02cf4c(r20, &local_0x0);

label_0x4f2ba8: ;
    r22 = [(id)r1 follow];
    r23 = [(id)arg1 follow];
    if (r22 == r23) goto label_0x4f2c20;
    r24 = [(id)r1 follow];
    r25 = hook_or_fn_0x02cf4c(r24, &local_0x0);
    r26 = [(id)arg0 followBorderCleared];
    if (!r26) goto label_0x4f2c1c;
    r27 = [(id)arg0 setFollowBorderCleared:0];
    r28 = [(id)r24 relationItem];
    r29 = [(id)r24 setRelationItem:r28];

label_0x4f2c20: ;
    r30 = [(id)r1 separator];
    r31 = [(id)arg1 separator];
    if (r30 == r31) goto label_0x4f2c78;
    r32 = [(id)r1 separator];
    r33 = hook_or_fn_0x02d0ac(r32);

label_0x4f2c78: ;
    r34 = [(id)r1 indicator];
    r35 = [(id)arg1 indicator];
    if (r34 == r35) goto label_0x4f2cc8;
    r36 = [(id)r1 indicator];
    r37 = hook_or_fn_0x02d0ac(r36);
    return arg0;

label_0x4f2c1c: ;
label_0x4f2cc8: ;
    return (DYVal)DYVal();
}

// [0x4f2cdc..0x4f2d48]
DYVal hook_or_fn_0x4f2cdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v30;
    if (!arg0) goto label_0x4f2d38;
    r1 = [(id)arg0 superview];
    r2 = hook_or_fn_0x02cef0(arg0, arg1, v30, arg3);
    r3 = [(id)r1 convertRect:arg1 toView:arg3];
    goto label_0x4f2d3c;
    return r1;

label_0x4f2d38: ;
label_0x4f2d3c: ;
    return (DYVal)DYVal();
}

// [0x4f2d48..0x4f2ef8]
DYVal hook_or_fn_0x4f2d48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x40;
    DYVal v3;
    double d1 = 0.0;
    if (!arg0) goto label_0x4f2ed0;
    r1 = [(id)arg0 superview];
    if (!r1) goto label_0x4f2ed0;
    r2 = DY_SDK_CALL(CGRectIsEmpty, r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x4f2ed0;
    r3 = hook_or_fn_0x02b334(arg0, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGRectIsNull, r3, arg1, arg2, arg3);
    if (!r4) goto label_0x4f2ddc;
    r5 = [(id)arg0 bounds];
    goto label_0x4f2de4;

label_0x4f2ddc: ;

label_0x4f2de4: ;
    r6 = [(id)arg0 superview];
    r7 = DY_SDK_CALL(CGRectGetMidX, r6);
    r8 = DY_SDK_CALL(CGRectGetMidY, r7);
    r9 = [(id)r6 convertPoint:arg1 fromView:v3];
    r10 = hook_or_fn_0x02cef0(arg0, arg1);
    r11 = DY_SDK_CALL(CGRectGetMinX, r10, arg1);
    r12 = DY_SDK_CALL(CGRectGetMidX, r11, arg1);
    r13 = DY_SDK_CALL(CGRectGetMinY, r12, arg1);
    r14 = DY_SDK_CALL(CGRectGetMidY, r13, arg1);
    if (d1 <= 96) goto label_0x4f2eb8;
    goto label_0x4f2ec8;

label_0x4f2eb8: ;
    r15 = DY_SDK_CALL(CGAffineTransformMakeTranslation);

label_0x4f2ec8: ;
    r16 = hook_or_fn_0x02cf4c(arg0, &local_0x40);
    return arg0;

label_0x4f2ed0: ;
    return (DYVal)DYVal();
}

// [0x4f2ef8..0x4f2f44] // Refs: DKNoteNativeGlassItem
DYVal hook_or_fn_0x4f2ef8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [DKNoteNativeGlassItem new];
    r2 = [(id)r1 setSource:arg0];
    r3 = [(id)r1 setFrame:CGRectMake(d0, d1, d2, d3)];
    return r1;
}

// [0x4f2f44..0x4f3040]
DYVal hook_or_fn_0x4f2f44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0;
    DYVal v30;
    double d1 = 0.0;
    if (!arg0) goto label_0x4f3020;
    r1 = [(id)arg0 superview];
    if (!r1) goto label_0x4f3020;
    r2 = DY_SDK_CALL(CGRectIsEmpty, r1, arg1, v30, arg3);
    if ((r2 & 1)) goto label_0x4f3020;
    r3 = DY_SDK_CALL(CGRectGetMidX, r1, arg1, v30, arg3);
    r4 = DY_SDK_CALL(CGRectGetMidY, r3, arg1, v30, arg3);
    r5 = [(id)arg0 superview];
    r6 = [(id)r5 convertPoint:arg1 fromView:arg3];
    r7 = hook_or_fn_0x02cef0(arg0, arg1, arg1, arg3);
    r8 = DY_SDK_CALL(CGRectGetMidX, r7, arg1, arg1, arg3);
    r9 = DY_SDK_CALL(CGRectGetMidY, r8, arg1, arg1, arg3);
    if (d1 <= 96) goto label_0x4f3008;
    goto label_0x4f3018;

label_0x4f3008: ;
    r10 = DY_SDK_CALL(CGAffineTransformMakeTranslation);
    r11 = hook_or_fn_0x02cf4c(arg0, &local_0x0);
    return v30;

label_0x4f3018: ;
label_0x4f3020: ;
    return (DYVal)DYVal();
}

// [0x4f3040..0x4f3084]
DYVal hook_or_fn_0x4f3040(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x4f3080;
    r1 = [(id)arg0 bounds];
    r2 = [(id)arg0 sizeThatFits:arg2];
    return arg0;
    return arg0;

label_0x4f3080: ;
    return (DYVal)DYVal();
}

// [0x4f3084..0x4f313c] // Refs: UILabel
DYVal hook_or_fn_0x4f3084(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x4f310c;

label_0x4f30b8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4f30c8;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] isHidden];
    if ((r4 & 1)) goto label_0x4f30f8;
    r5 = [UILabel class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r5);
    if ((r6 & 1)) goto label_0x4f3114;
    r7 = hook_or_fn_0x4f3084((*v8)[0], r5);
    if (r7) goto label_0x4f311c;
    if ((0 + 1) < r2) goto label_0x4f30bc;
    r8 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x4f30b8;

label_0x4f310c: ;
    goto label_0x4f3120;
    goto label_0x4f3120;

label_0x4f311c: ;
    if ((*stack_chk_guard) != v8) goto label_0x4f3138;
    return v0;

label_0x4f3138: ;

label_0x4f30bc: ;
label_0x4f30c8: ;
label_0x4f30f8: ;
label_0x4f3114: ;
label_0x4f3120: ;
    return (DYVal)DYVal();
}

// [0x4f313c..0x4f3184] // Refs: UIVisualEffectView
DYVal hook_or_fn_0x4f313c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] bounds];
    r2 = [[UIVisualEffectView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r3 = [(id)r2 setUserInteractionEnabled:0];
    r4 = [arg0[0x20] insertSubview:r2 atIndex:0];
    r5 = [arg0[0x28] setGlassContainer:r2];
    return r2;
}

// [0x4f3184..0x4f3188]
DYVal hook_or_fn_0x4f3184(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [(id)arg0 setEffect:arg2];
}

// [0x4f3188..0x4f3278]
DYVal hook_or_fn_0x4f3188(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d8 = 0.0, d9 = 0.0;
    r1 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x4f3244;

label_0x4f31c0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4f31d0;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    if ((*v8)[0] == arg0) goto label_0x4f322c;
    r3 = [(*v8)[0] frame];
    r4 = DY_SDK_CALL(CGRectGetMidX, r3);
    r5 = [(id)arg0 frame];
    r6 = DY_SDK_CALL(CGRectGetMidX, r5);
    r7 = [(*v8)[0] frame];
    r8 = DY_SDK_CALL(CGRectGetMidY, r7);
    r9 = [(id)arg0 frame];
    r10 = DY_SDK_CALL(CGRectGetMidY, r9);
    if (d8 >= d9) goto label_0x4f322c;
    if ((0 + 1) < r1) goto label_0x4f31c4;
    r11 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x4f31c0;
    goto label_0x4f3248;

label_0x4f3244: ;
    if ((*stack_chk_guard) != v8) goto label_0x4f3274;
    return 0;

label_0x4f3274: ;

label_0x4f31c4: ;
label_0x4f31d0: ;
label_0x4f322c: ;
label_0x4f3248: ;
    return (DYVal)DYVal();
}

// [0x4f3278..0x4f3390]
DYVal hook_or_fn_0x4f3278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg2) goto label_0x4f330c;
    r1 = hook_or_fn_0x4efe54(arg0, arg1, arg2, v30);
    r2 = [(id)r1 subviews];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x4f3304;

label_0x4f32d0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4f32e0;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], g_data_0x891928);
    if ((r5 & 1)) goto label_0x4f3314;
    if ((0 + 1) < r3) goto label_0x4f32d4;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4f32d0;

label_0x4f3304: ;
    goto label_0x4f3318;

label_0x4f330c: ;
    goto label_0x4f331c;

label_0x4f331c: ;
    r7 = [(id)arg1 listHeader];
    if (0 == r7) goto label_0x4f3364;
    r8 = [(id)arg1 listHeader];
    r9 = hook_or_fn_0x02d0ac(r8);
    r10 = [(id)arg1 setListHeader:0];

label_0x4f3364: ;
    r11 = hook_or_fn_0x02d0ac(0);
    if ((*stack_chk_guard) != v8) goto label_0x4f338c;
    return arg0;

label_0x4f338c: ;

label_0x4f32d4: ;
label_0x4f32e0: ;
label_0x4f3314: ;
label_0x4f3318: ;
    return (DYVal)DYVal();
}

// [0x4f3390..0x4f33ec] // GlobalBlock struct @ 0x751690
DYVal __global_block_invoke_0x4f3390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d8 = 0.0;
    r1 = [(id)arg1 frame];
    r2 = DY_SDK_CALL(CGRectGetMidX, r1, arg1, arg2, arg3);
    r3 = [(id)arg2 frame];
    r4 = DY_SDK_CALL(CGRectGetMidX, arg2, arg1, arg2, arg3);
    return ((d8 <= d0) ? (d8 > d0) : 0);
}

// [0x4f33ec..0x4f34ec] // Refs: NSNumber
DYVal hook_or_fn_0x4f33ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x38, local_0x8;
    DYVal v30;
    if (!arg0) goto label_0x4f34e0;
    r1 = hook_or_fn_0x4efcdc(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x4f34e0;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd4b, arg2, arg3);
    r3 = [(id)r2 unsignedLongLongValue];
    r4 = [NSNumber numberWithUnsignedLongLong:(r3 + 1)];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd4b, r4, 1);
    *&local_0x38 = /* weak */ arg0;

label_0x4f3490: ;
    if (0 == 24) goto label_0x4f34d8;
    r6 = DY_SDK_CALL(dispatch_time, 0);
    r7 = DY_SDK_CALL(dispatch_after, r6, dispatch_main_q, &local_0x8);
    goto label_0x4f3490;
    return arg0;

label_0x4f34d8: ;
label_0x4f34e0: ;
    return (DYVal)DYVal();
}

// [0x4f34ec..0x4f355c]
DYVal hook_or_fn_0x4f34ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!*(arg0 + 0x20)) goto label_0x4f3550;
    r1 = [(id)*(arg0 + 0x20) window];
    if (!r1) goto label_0x4f3550;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x20), 0x88bd4b, arg2, arg3);
    r3 = [(id)r2 unsignedLongLongValue];
    if (r3 != arg0[0x28]) goto label_0x4f354c;
    r4 = hook_or_fn_0x4f0c80(*(arg0 + 0x20), 0x88bd4b, arg2, arg3);

label_0x4f3550: ;
    return *(arg0 + 0x20);

label_0x4f354c: ;
    return (DYVal)DYVal();
}

// [0x4f3770..0x4f3ac4] // Refs: DITopDropCustomizeVC, DKNoteSegmentedOverflow
DYVal hook_or_fn_0x4f3770(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v2, v29, v30, v8;
    if (!arg1) goto label_0x4f37ac;
    r1 = hook_or_fn_0x4efe54(arg0, arg1, v30, arg3);
    goto label_0x4f37b0;

label_0x4f37ac: ;

label_0x4f37b0: ;
    r2 = [0 delegate];
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, @selector(tabSelectedScrollView));
    if (!(r3 & 1)) goto label_0x4f3840;
    r4 = [0 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (!r5) goto label_0x4f3838;

label_0x4f3800: ;
    if ((*v8) == @selector(showingFollowedFeedback)) goto label_0x4f3810;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], g_data_0x8919b0);
    if ((r7 & 1)) goto label_0x4f3848;
    if ((0 + 1) < r5) goto label_0x4f3804;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (r8) goto label_0x4f3800;

label_0x4f3838: ;
    goto label_0x4f384c;

label_0x4f3840: ;
    goto label_0x4f3850;

label_0x4f3850: ;
    r9 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf71);
    if (!r9) goto label_0x4f38d0;
    if (!0) goto label_0x4f38b4;
    r10 = [(id)r9 pager];
    if (r10 == 0) goto label_0x4f3894;
    goto label_0x4f38b4;

label_0x4f3894: ;
    r11 = [(id)r9 holder];
    if (r11 == r2) goto label_0x4f3a7c;

label_0x4f38b4: ;
    *0x8919a0 = /* weak */ 0;
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf71, 0, 1);

label_0x4f38d0: ;
    if (!0) goto label_0x4f3a9c;
    if (!*0x8919a0) goto label_0x4f38e8;
    r13 = hook_or_fn_0x4f3770(*0x8919a0, 0);

label_0x4f38e8: ;
    r14 = [DKNoteSegmentedOverflow new];
    r15 = [(id)r14 setHolder:r2];
    r16 = [(id)r14 setPager:0];
    r17 = [0 clipsToBounds];
    r18 = [(id)r14 setClipsToBounds:r17];
    r19 = [0 layer];
    r20 = [(id)r19 zPosition];
    r21 = [(id)r14 setOriginalZ:r17];
    r22 = [0 subviews];
    r23 = [(id)r22 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r23) goto label_0x4f39c4;

label_0x4f3960: ;
    if ((*v8) == DITopDropCustomizeVC) goto label_0x4f3970;
    r24 = DY_SDK_CALL(objc_enumerationMutation, r22);
    if ((*v8)[0] == 0) goto label_0x4f399c;
    r25 = [(*v8)[0] layer];
    r26 = [(id)r25 zPosition];
    if ((0 + 1) < r23) goto label_0x4f3964;
    r27 = [(id)r22 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r27) goto label_0x4f3960;
    goto label_0x4f39c8;

label_0x4f39c4: ;
    r28 = [(id)r14 originalZ];
    r29 = [(id)r14 setAppliedZ:v2];
    r30 = [0 setClipsToBounds:0];
    r31 = [(id)r14 appliedZ];
    r32 = [0 layer];
    r33 = [(id)r32 setZPosition:0];
    r34 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, @selector(headerView), 0);
    if (!(r34 & 1)) goto label_0x4f3a60;
    r35 = [(id)r2 headerView];
    r36 = [(id)r14 setHeader:r35];
    r37 = [(id)r14 header];
    r38 = hook_or_fn_0x02d0ac(r37, @selector(headerView), r35);

label_0x4f3a60: ;
    r39 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf71, r14, 1);
    *0x8919a0 = /* weak */ arg0;

label_0x4f3a7c: ;
    r40 = [(id)r2 tabSelectedScrollView];
    r41 = [(id)r14 selectList:r40];
    if ((*stack_chk_guard) != v8) goto label_0x4f3ac0;
    return arg0;

label_0x4f3ac0: ;

label_0x4f3804: ;
label_0x4f3810: ;
label_0x4f3848: ;
label_0x4f384c: ;
label_0x4f3964: ;
label_0x4f3970: ;
label_0x4f399c: ;
label_0x4f39c8: ;
label_0x4f3a9c: ;
    return (DYVal)DYVal();
}

// [0x4f3ac4..0x4f3b70]
DYVal hook_or_fn_0x4f3ac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    r1 = (g_data_0x8919c0)(arg0, arg1, v30, arg3);
    if (arg0 != g_data_0x8919a8) goto label_0x4f3b60;
    if (arg0 != *0x891998) goto label_0x4f3b60;
    if (!*0x8919a0) goto label_0x4f3b5c;
    r2 = [*0x8919a0 bounds];
    r3 = [(id)arg0 convertRect:*0x8919a0 fromView:arg3];
    r4 = [(id)arg0 bounds];
    r5 = DY_SDK_CALL(CGRectGetMinY, r4, arg1, *0x8919a0, arg3);
    r6 = DY_SDK_CALL(CGRectGetMinY, r5, arg1, *0x8919a0, arg3);
    return *0x8919a0;

label_0x4f3b5c: ;
label_0x4f3b60: ;
    return (DYVal)DYVal();
}

// [0x4f3b70..0x4f3c14]
DYVal hook_or_fn_0x4f3b70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x8919d0)(arg0, arg1, arg2, arg3);
    if (!*0x8919a0) goto label_0x4f3c08;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, *0x8919a0, 0x88bf71, arg2, arg3);
    r3 = [(id)r2 holder];
    if (r3 != arg0) goto label_0x4f3c04;
    r4 = [(id)r2 holder];
    r5 = [(id)r4 tabSelectedScrollView];
    r6 = [(id)r2 selectList:r5];

label_0x4f3c08: ;
    return *0x8919a0;

label_0x4f3c04: ;
    return (DYVal)DYVal();
}

// [0x4f3db8..0x4f3df4]
DYVal hook_or_fn_0x4f3db8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x891a08)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4f3dec;
    return hook_or_fn_0x4f55f4(arg0, 26, 0, 0);

label_0x4f3dec: ;
    return v0;
}

// [0x4f3df4..0x4f3e30]
DYVal hook_or_fn_0x4f3df4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x891a10)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4f3e28;
    return hook_or_fn_0x4f55f4(arg0, 26, 0, 0);

label_0x4f3e28: ;
    return v0;
}

// [0x4f3e30..0x4f3e7c]
DYVal hook_or_fn_0x4f3e30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x891a18)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x4f3e6c;
    return r2;

label_0x4f3e6c: ;
    return hook_or_fn_0x4f58f4(arg0);
}

// [0x4f3e7c..0x4f3f48] // Refs: AWEInnerNotificationContainerView
DYVal hook_or_fn_0x4f3e7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x891a28)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4f3f34;
    r3 = hook_or_fn_0x4f45bc(arg0, 26, 0, 0);
    if (!arg0) goto label_0x4f3f30;

label_0x4f3edc: ;
    if (g_data_0x891a70) goto label_0x4f3ef4;
    g_data_0x891a70 = DY_SDK_CALL(objc_getClass, "AWEInnerNotificationContainerView");
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWEInnerNotificationContainerView"));
    if ((r4 & 1)) goto label_0x4f3f28;
    r5 = [(id)arg0 superview];
    if (!r5) goto label_0x4f3f30;
    goto label_0x4f3edc;

label_0x4f3f28: ;
    r6 = hook_or_fn_0x4f55f4(r5);
    return arg2;

label_0x4f3ef4: ;
label_0x4f3f30: ;
label_0x4f3f34: ;
    return (DYVal)DYVal();
}

// [0x4f3f48..0x4f3f84]
DYVal hook_or_fn_0x4f3f48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x891a30)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4f3f7c;
    return hook_or_fn_0x4f45bc(arg0, 26, 0, 0);

label_0x4f3f7c: ;
    return v0;
}

// [0x4f3f84..0x4f3fec]
DYVal hook_or_fn_0x4f3f84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    return (g_data_0x891a40)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x4f4178(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f3fd8;
    r2 = hook_or_fn_0x4f41a0(arg2, arg1, arg2, arg3);
    if (!r2) goto label_0x4f3fd8;
    r3 = hook_or_fn_0x4f44c4(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x4f3fd8;
    r4 = hook_or_fn_0x4f4540(arg0, arg1, arg2, arg3);

label_0x4f3fd8: ;
    r5 = hook_or_fn_0x4f42cc(arg0);
    return arg2;
}

// [0x4f3fec..0x4f4070]
DYVal hook_or_fn_0x4f3fec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    return (g_data_0x891a48)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x4f4178(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f405c;
    r2 = [(id)arg2 string];
    r3 = hook_or_fn_0x4f41a0(r2, arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4f4058;
    r4 = hook_or_fn_0x4f44c4(arg0, arg1, arg2, arg3);
    if (!r4) goto label_0x4f405c;
    r5 = hook_or_fn_0x4f4540(arg0, arg1, arg2, arg3);
    goto label_0x4f405c;

label_0x4f405c: ;
    r6 = hook_or_fn_0x4f42cc(arg0);
    return arg2;

label_0x4f4058: ;
    return (DYVal)DYVal();
}

// [0x4f4070..0x4f409c]
DYVal hook_or_fn_0x4f4070(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891a50)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4f42cc(arg0, arg1, arg2, arg3);
}

// [0x4f409c..0x4f4178]
DYVal hook_or_fn_0x4f409c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if ((arg2 & 1)) goto label_0x4f4160;
    r1 = hook_or_fn_0x4f4178(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f4160;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf80, arg2, arg3);
    if (!r2) goto label_0x4f4160;
    r3 = [(id)arg0 text];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x4f410c;
    r5 = [(id)arg0 text];
    goto label_0x4f4130;

label_0x4f410c: ;
    r6 = [(id)arg0 attributedText];
    r7 = [(id)r6 string];
    r8 = hook_or_fn_0x4f41a0(r7);
    if (!(r8 & 1)) goto label_0x4f415c;
    return (g_data_0x891a58)(arg0, arg1, 1);
    return r7;

label_0x4f4160: ;
    return (g_data_0x891a58)(arg0, arg1, arg2, g_data_0x891a58);

label_0x4f4130: ;
label_0x4f415c: ;
    return (DYVal)DYVal();
}

// [0x4f4178..0x4f41a0] // Keys: DYInsInnerNotiGlass
DYVal hook_or_fn_0x4f4178(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f4198;
    return DKPrefBool(@"DYInsInnerNotiGlass", arg1, arg2, arg3);

label_0x4f4198: ;
    return v0;
}

// [0x4f41a0..0x4f4290] // Refs: NSCharacterSet
DYVal hook_or_fn_0x4f41a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [(id)arg0 length];
    r2 = [@"私信了你" length];
    if (r1 >= r2) goto label_0x4f41d4;
    goto label_0x4f4268;

label_0x4f41d4: ;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)arg0 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 hasPrefix:@"私信了你"];
    if (!r5) goto label_0x4f4260;
    r6 = [@"私信了你" length];
    r7 = [(id)r4 substringFromIndex:r6];
    if (g_data_0x891a68 != -1) goto label_0x4f4278;

label_0x4f4234: ;
    r8 = [(id)r7 stringByTrimmingCharactersInSet:g_data_0x891a60];
    r9 = [(id)r8 length];
    goto label_0x4f4264;

label_0x4f4260: ;
    return 0;

label_0x4f4278: ;
    r10 = DY_SDK_CALL(dispatch_once, 0x891a68, __global_block_0x4f4290);
    goto label_0x4f4234;

label_0x4f4264: ;
label_0x4f4268: ;
    return (DYVal)DYVal();
}

// [0x4f4290..0x4f42cc] // GlobalBlock struct @ 0x751870 | Refs: NSCharacterSet
DYVal __global_block_invoke_0x4f4290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSCharacterSet characterSetWithCharactersInString:@":： "];
    g_data_0x891a60 = r1;
    return g_data_0x891a60;
}

// [0x4f42cc..0x4f4404] // Refs: AWEInnerNotificationContainerView, AWEInnerNotificationWindow, UIControl
DYVal hook_or_fn_0x4f42cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if ((g_data_0x88bf84 & 1)) goto label_0x4f43f8;
    r1 = [(id)arg0 window];
    if (g_data_0x891a78) goto label_0x4f4324;
    g_data_0x891a78 = DY_SDK_CALL(objc_getClass, "AWEInnerNotificationWindow");
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, DY_SDK_CALL(objc_getClass, "AWEInnerNotificationWindow"), arg2, arg3);
    if ((r2 & 1)) goto label_0x4f4340;
    r3 = [(id)g_data_0x8919e0 count];
    if (!r3) goto label_0x4f43bc;

label_0x4f4344: ;
    r4 = hook_or_fn_0x4f4178();
    if (!r4) goto label_0x4f43f8;
    if (!arg0) goto label_0x4f43f4;

label_0x4f4368: ;
    r5 = [UIControl class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r5);
    if ((r6 & 1)) goto label_0x4f43f4;
    if (g_data_0x891a70) goto label_0x4f438c;
    g_data_0x891a70 = DY_SDK_CALL(objc_getClass, "AWEInnerNotificationContainerView");
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWEInnerNotificationContainerView"));
    if ((r7 & 1)) goto label_0x4f43d0;
    r8 = [(id)arg0 superview];
    if (!r8) goto label_0x4f43f4;
    goto label_0x4f4368;
    r9 = [(id)g_data_0x8919e8 count];
    if (r9) goto label_0x4f4344;
    goto label_0x4f43f8;

label_0x4f43d0: ;
    g_data_0x88bf84 = 1;
    r10 = hook_or_fn_0x4f4404();
    r11 = hook_or_fn_0x4f442c(arg0);
    r12 = hook_or_fn_0x02c8b0(arg0, r10, r11);
    g_data_0x88bf84 = 0;

label_0x4f43f8: ;
    return arg0;

label_0x4f4324: ;
label_0x4f4340: ;
label_0x4f438c: ;
label_0x4f43bc: ;
label_0x4f43f4: ;
    return (DYVal)DYVal();
}

// [0x4f4404..0x4f442c] // Keys: DYInsInnerNotiGlassClear
DYVal hook_or_fn_0x4f4404(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f4424;
    return DKPrefBool(@"DYInsInnerNotiGlassClear", arg1, arg2, arg3);

label_0x4f4424: ;
    return v0;
}

// [0x4f442c..0x4f44c4]
DYVal hook_or_fn_0x4f442c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg0 window];
    r2 = [(id)r1 windowScene];
    r3 = [(id)r2 traitCollection];
    r4 = [(id)r3 userInterfaceStyle];
    if (((r4 == 0) ? g_data_0x8919f8 : r4)) goto label_0x4f44ac;
    r5 = [(id)arg0 traitCollection];
    r6 = [(id)r5 userInterfaceStyle];

label_0x4f44ac: ;
    return ((r6 hi 1) ? r6 : (0 + 1));
}

// [0x4f44c4..0x4f4540] // Refs: AWEInnerPushCommonView
DYVal hook_or_fn_0x4f44c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x4f4530;

label_0x4f44e8: ;
    if (g_data_0x88bd50) goto label_0x4f44fc;
    g_data_0x88bd50 = DY_SDK_CALL(objc_getClass, "AWEInnerPushCommonView");
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWEInnerPushCommonView"));
    if ((r1 & 1)) goto label_0x4f452c;
    r2 = [(id)arg0 superview];
    if (!r2) goto label_0x4f4530;
    goto label_0x4f44e8;
    return r2;

label_0x4f44fc: ;
label_0x4f452c: ;
label_0x4f4530: ;
    return (DYVal)DYVal();
}

// [0x4f4540..0x4f45bc] // Refs: NSNumber
DYVal hook_or_fn_0x4f4540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x4f45b0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf80, arg2, arg3);
    if (r1) goto label_0x4f4598;
    r2 = [(id)arg0 isHidden];
    r3 = [NSNumber numberWithBool:r2];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf80, r3, 1);
    r5 = [(id)arg0 isHidden];
    if ((r5 & 1)) goto label_0x4f45a4;
    r6 = [(id)arg0 setHidden:1];

label_0x4f45a4: ;
    g_data_0x88bf82 = 1;

label_0x4f45b0: ;
    return arg0;

label_0x4f4598: ;
    return (DYVal)DYVal();
}

// [0x4f45bc..0x4f4be8] // Refs: NSNumber, UIButtonConfiguration, UIColor, UICornerConfiguration
DYVal hook_or_fn_0x4f45bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87;
    DYVal v0, v30;
    double d0 = 0.0;
    if (!arg0) goto label_0x4f4bdc;
    r1 = hook_or_fn_0x4f4178(arg0, v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x4f45ec;
    if (!g_data_0x88bf82) goto label_0x4f4bdc;

label_0x4f45ec: ;
    if (!(v0 & 1)) goto label_0x4f463c;
    r2 = [(id)g_data_0x8919e8 addObject:arg0];
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(middleContentTextStackView), arg0);
    if (!(r3 & 1)) goto label_0x4f4648;
    r4 = [(id)arg0 middleContentTextStackView];
    if (!r4) goto label_0x4f4654;
    r5 = [(id)arg0 middleContentTextStackView];
    goto label_0x4f465c;

label_0x4f463c: ;
    r6 = hook_or_fn_0x4f4be8(arg0);
    goto label_0x4f4bdc;
    goto label_0x4f4660;

label_0x4f4660: ;
    r7 = hook_or_fn_0x4f4ce4(arg0, 0, __global_block_0x4f54e8);
    r8 = hook_or_fn_0x4f4404(arg0, 0, __global_block_0x4f54e8);
    r9 = hook_or_fn_0x4f442c(arg0, 0, __global_block_0x4f54e8);
    r10 = hook_or_fn_0x02c8b0(arg0, r8, r9);
    r11 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(rightActionButton), r9);
    if (!(r11 & 1)) goto label_0x4f4a2c;
    r12 = [(id)arg0 rightActionButton];
    if (!r12) goto label_0x4f4a24;
    r13 = [(id)r12 isHidden];
    if ((r13 & 1)) goto label_0x4f46d8;
    r14 = [(id)r12 alpha];
    if (d0 <= 0.01) goto label_0x4f46e4;

label_0x4f46d8: ;
    r15 = hook_or_fn_0x4f4d9c(r12);
    goto label_0x4f4a24;
    r16 = hook_or_fn_0x4f4ed0(r12);
    if ((r16 & 1)) goto label_0x4f4868;
    r17 = [(id)r12 configuration];
    if (!r17) goto label_0x4f4754;
    r18 = DY_SDK_CALL(objc_getAssociatedObject, r12, 0x88bf77);
    if (r18) goto label_0x4f4754;
    r19 = [(id)r12 configuration];
    r20 = DY_SDK_CALL(objc_setAssociatedObject, r12, 0x88bf77, r19, 1);

label_0x4f4754: ;
    r21 = [(id)r12 backgroundColor];
    if (!r21) goto label_0x4f4790;
    r22 = [(id)r12 backgroundColor];
    r23 = DY_SDK_CALL(objc_setAssociatedObject, r12, 0x88bf78, r22, 1);

label_0x4f4790: ;
    r24 = [(id)r12 currentAttributedTitle];
    r25 = [(id)r24 length];
    if (!r25) goto label_0x4f47b8;
    r26 = DY_SDK_CALL(objc_setAssociatedObject, r12, 0x88bf79, r24, 3);

label_0x4f47b8: ;
    r27 = [(id)r12 currentTitle];
    r28 = [(id)r27 length];
    if (!r28) goto label_0x4f47e4;
    r29 = [(id)r12 currentTitle];
    goto label_0x4f47f4;

label_0x4f47e4: ;
    r30 = [(id)r24 string];
    r31 = [(id)r30 length];
    if (!r31) goto label_0x4f4810;
    r32 = DY_SDK_CALL(objc_setAssociatedObject, r12, 0x88bf7a, r30, 3);
    r33 = [(id)r24 length];
    if (!r33) goto label_0x4f4834;
    r34 = [(id)r24 attribute:(*NSForegroundColorAttributeName) atIndex:0 effectiveRange:0];
    if (r34) goto label_0x4f4848;
    r35 = [(id)r12 titleColorForState:0];
    if (!r35) goto label_0x4f4860;

label_0x4f4848: ;
    r36 = DY_SDK_CALL(objc_setAssociatedObject, r12, 0x88bf76, v0, 1);
    r37 = DY_SDK_CALL(objc_getAssociatedObject, r12, 0x88bf78, v0, 1);
    if (!r37) goto label_0x4f48a4;
    r38 = [UIColor clearColor];
    r39 = [(id)r12 setBackgroundColor:r38];

label_0x4f48a4: ;
    r40 = hook_or_fn_0x4f4404();
    r41 = DY_SDK_CALL(objc_getAssociatedObject, r12, 0x88bf7b);
    r42 = hook_or_fn_0x4f4ed0(r12, 0x88bf7b);
    if (!r42) goto label_0x4f48dc;
    r43 = [(id)r41 boolValue];
    if (r40 == r43) goto label_0x4f4a20;

label_0x4f48dc: ;
    if (!r40) goto label_0x4f490c;
    r44 = DY_SDK_CALL(objc_opt_respondsToSelector, UIButtonConfiguration, @selector(clearGlassButtonConfiguration));
    if (!(r44 & 1)) goto label_0x4f490c;
    r45 = [UIButtonConfiguration clearGlassButtonConfiguration];
    goto label_0x4f4930;

label_0x4f490c: ;
    r46 = DY_SDK_CALL(objc_opt_respondsToSelector, UIButtonConfiguration, @selector(glassButtonConfiguration));
    if (!(r46 & 1)) goto label_0x4f4a20;
    r47 = [UIButtonConfiguration glassButtonConfiguration];

label_0x4f4930: ;
    if (!v0) goto label_0x4f4a20;
    r48 = [(id)v0 setCornerStyle:4];
    r49 = DY_SDK_CALL(objc_getAssociatedObject, r12, 0x88bf79, 4);
    r50 = DY_SDK_CALL(objc_getAssociatedObject, r12, 0x88bf7a, 4);
    r51 = DY_SDK_CALL(objc_getAssociatedObject, r12, 0x88bf76, 4);
    r52 = [(id)r49 length];
    if (!r52) goto label_0x4f49ac;
    r53 = [(id)v0 setAttributedTitle:r49];
    goto label_0x4f49bc;
    r54 = [(id)r50 length];
    if (!r54) goto label_0x4f49bc;
    r55 = [(id)v0 setTitle:r50];

label_0x4f49bc: ;
    if (!r51) goto label_0x4f49c8;
    r56 = [(id)v0 setBaseForegroundColor:r51];
    r57 = [(id)r12 setConfiguration:v0];
    r58 = [NSNumber numberWithBool:r40];
    r59 = DY_SDK_CALL(objc_setAssociatedObject, r12, 0x88bf7b, r58, 1);
    g_data_0x88bf82 = 1;

label_0x4f4a2c: ;
    r60 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(leftExtraIconBackgroundView));
    if (!(r60 & 1)) goto label_0x4f4bdc;
    r61 = [(id)arg0 leftExtraIconBackgroundView];
    if (!r61) goto label_0x4f4bd4;
    r62 = [(id)r61 isHidden];
    if ((r62 & 1)) goto label_0x4f4a6c;
    r63 = [(id)r61 alpha];
    if (d0 <= 0.01) goto label_0x4f4a78;

label_0x4f4a6c: ;
    r64 = hook_or_fn_0x4f4f34(r61);
    goto label_0x4f4bd4;

label_0x4f4a78: ;
    r65 = [(id)r61 backgroundColor];
    r66 = hook_or_fn_0x4f4fb8(r65);
    r67 = DY_SDK_CALL(objc_getAssociatedObject, r61, 0x88bf7d);
    if (!r66) goto label_0x4f4ae0;
    if (r67) goto label_0x4f4ac4;
    r68 = DY_SDK_CALL(objc_setAssociatedObject, r61, 0x88bf7d, r65, 1);

label_0x4f4ac4: ;
    r69 = [UIColor clearColor];
    r70 = [(id)r61 setBackgroundColor:r69];
    goto label_0x4f4ae4;

label_0x4f4ae0: ;
    if (!r69) goto label_0x4f4bd0;

label_0x4f4ae4: ;
    r71 = DY_SDK_CALL(objc_getAssociatedObject, r61, 0x88bf7c);
    if (r71) goto label_0x4f4b54;
    r72 = hook_or_fn_0x4f4fe8(r71, 0x88bf7c);
    r73 = [UICornerConfiguration capsuleConfiguration];
    r74 = [(id)r72 setCornerConfiguration:r73];
    r75 = [(id)r72 setFlexSourceView:r61];
    r76 = DY_SDK_CALL(objc_setAssociatedObject, r61, 0x88bf7c, r72, 1);
    r77 = [(id)g_data_0x8919d8 addObject:r72];
    g_data_0x88bf82 = 1;
    r78 = hook_or_fn_0x4f501c(r61, 0x88bf7c, r72, 1);
    r79 = DY_SDK_CALL(objc_opt_respondsToSelector, r61, @selector(setCornerConfiguration:), r72, 1);
    if (!(r79 & 1)) goto label_0x4f4b8c;
    r80 = [UICornerConfiguration capsuleConfiguration];
    r81 = [(id)r61 setCornerConfiguration:r80];
    r82 = [(id)r61 bounds];
    r83 = DY_SDK_CALL(CGRectGetHeight, r82, @selector(setCornerConfiguration:), r80, 1);
    if (d0 < 1) goto label_0x4f4bb8;
    r84 = [(id)r61 layer];
    r85 = [(id)r84 setCornerRadius:d0];
    r86 = hook_or_fn_0x4f50d4(r72, r61, r80, 1);
    r87 = hook_or_fn_0x4f51a8(r72, r61, r80, 1);

label_0x4f4bdc: ;
    return arg0;

label_0x4f4648: ;
label_0x4f4654: ;
label_0x4f465c: ;
label_0x4f46e4: ;
label_0x4f47f4: ;
label_0x4f4810: ;
label_0x4f4834: ;
label_0x4f4860: ;
label_0x4f4868: ;
label_0x4f49ac: ;
label_0x4f49c8: ;
label_0x4f4a20: ;
label_0x4f4a24: ;
label_0x4f4b54: ;
label_0x4f4b8c: ;
label_0x4f4bb8: ;
label_0x4f4bd0: ;
label_0x4f4bd4: ;
    return (DYVal)DYVal();
}

// [0x4f4be8..0x4f4ce4]
DYVal hook_or_fn_0x4f4be8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(rightActionButton), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4f4c28;
    r2 = [(id)arg0 rightActionButton];
    r3 = hook_or_fn_0x4f4d9c(r2, @selector(rightActionButton), arg2, arg3);

label_0x4f4c28: ;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(leftExtraIconBackgroundView));
    if (!(r4 & 1)) goto label_0x4f4c54;
    r5 = [(id)arg0 leftExtraIconBackgroundView];
    r6 = hook_or_fn_0x4f4f34(r5, @selector(leftExtraIconBackgroundView));
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(middleContentTextStackView));
    if (!(r7 & 1)) goto label_0x4f4c98;
    r8 = [(id)arg0 middleContentTextStackView];
    if (!r8) goto label_0x4f4ca4;
    r9 = [(id)arg0 middleContentTextStackView];
    goto label_0x4f4cac;
    goto label_0x4f4cb0;

label_0x4f4cb0: ;
    r10 = hook_or_fn_0x4f4ce4(arg0, 0, __global_block_0x4f55ac);
    r11 = hook_or_fn_0x02cba4(arg0, 0, __global_block_0x4f55ac);
    r12 = [(id)g_data_0x8919e8 removeObject:arg0];
    return arg0;

label_0x4f4c54: ;
label_0x4f4c98: ;
label_0x4f4ca4: ;
label_0x4f4cac: ;
    return (DYVal)DYVal();
}

// [0x4f4ce4..0x4f4d9c] // Refs: UILabel
DYVal hook_or_fn_0x4f4ce4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x4f4d80;
    if (arg1 hi 8) goto label_0x4f4d80;
    if (!arg2) goto label_0x4f4d80;
    r1 = [UILabel class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x4f4d2c;
    return (arg2[0x10])(arg2, arg0, arg2, v30);
    r3 = [(id)arg0 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x4f4d7c;

label_0x4f4d48: ;
    if ((*v8) == (*arg2[0x10])) goto label_0x4f4d58;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x4f4ce4((*v8)[0], (arg1 + 1), arg2);
    if ((0 + 1) < r4) goto label_0x4f4d4c;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x4f4d48;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4f4d98;
    return arg0;

label_0x4f4d98: ;

label_0x4f4d2c: ;
label_0x4f4d4c: ;
label_0x4f4d58: ;
label_0x4f4d7c: ;
label_0x4f4d80: ;
    return (DYVal)DYVal();
}

// [0x4f4d9c..0x4f4ed0]
DYVal hook_or_fn_0x4f4d9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    if (!arg0) goto label_0x4f4ec4;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf76, arg2, arg3);
    if (!r1) goto label_0x4f4ec4;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf77, arg2, arg3);
    r3 = [(id)arg0 setConfiguration:r2];
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf78, r2, arg3);
    if (!r4) goto label_0x4f4e14;
    r5 = [(id)arg0 setBackgroundColor:r4];

label_0x4f4e14: ;
    if (r2) goto label_0x4f4e90;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf79);
    r7 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf7a);
    r8 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf76);
    if (!r6) goto label_0x4f4e6c;
    r9 = [(id)arg0 setAttributedTitle:r6 forState:0];
    goto label_0x4f4e78;

label_0x4f4e6c: ;
    if (!r7) goto label_0x4f4e78;
    r10 = [(id)arg0 setTitle:r7 forState:0];

label_0x4f4e78: ;
    if (!r8) goto label_0x4f4e84;
    r11 = [(id)arg0 setTitleColor:r8 forState:0];

label_0x4f4e90: ;
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf77, 0, 1);
    r13 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf78, 0, 1);
    r14 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf7a, 0, 1);
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf79, 0, 1);
    r16 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf76, 0, 1);
    r17 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf7b, 0, 1);

label_0x4f4ec4: ;
    return arg0;

label_0x4f4e84: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKNoteSegmentedOverflow

@implementation DKNoteSegmentedOverflow

// [0x4f355c..0x4f35e0]
- (void)selectList:(id)selectList {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal cond;
    r1 = [UICollectionView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, selectList, r1, selectList);
    r3 = [self list];
    if (((cond != 0) ? selectList : 0) == r3) goto label_0x4f35d0;
    r4 = [self list];
    r5 = [self setList:((cond != 0) ? selectList : 0)];
    *0x891998 = /* weak */ ((cond != 0) ? selectList : 0);
    g_data_0x8919a8 = ((cond != 0) ? selectList : 0);
    r6 = [(id)r4 setNeedsLayout];
    r7 = [((cond != 0) ? selectList : 0) setNeedsLayout];
    return;

label_0x4f35d0: ;
    return;
}

// [0x4f35e0..0x4f36d4]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v2;
    double d0 = 0.0, d1 = 0.0, d8 = 0.0;
    if (*0x891998 != *(self + 0x38)) goto label_0x4f3624;
    *0x891998 = /* weak */ 0;
    g_data_0x8919a8 = 0;
    r1 = [(id)*(self + 0x38) setNeedsLayout];
    r2 = [(id)*(self + 0x18) clipsToBounds];
    if ((r2 & 1)) goto label_0x4f3644;
    if (self[0x8] != 1) goto label_0x4f3644;
    r3 = [(id)*(self + 0x18) setClipsToBounds:1];

label_0x4f3644: ;
    if (d0 == d1) goto label_0x4f3698;
    r4 = [(id)*(self + 0x18) layer];
    r5 = [(id)r4 zPosition];
    if (d8 != self[0x30]) goto label_0x4f3698;
    r6 = [(id)*(self + 0x18) layer];
    r7 = [(id)r6 setZPosition:v2];
    r8 = hook_or_fn_0x02d0ac(*(self + 0x20));
    r9 = [super dealloc];
    return;

label_0x4f3624: ;
label_0x4f3698: ;
    return;
}

// [0x4f36d4..0x4f36e8]
- (id)holder {
    return self->_holder;
}

// [0x4f36e8..0x4f36ec]
- (void)setHolder:(id)holder {
    self->_holder = holder;
    return;
}

// [0x4f36ec..0x4f3700]
- (id)pager {
    return self->_pager;
}

// [0x4f3700..0x4f3704]
- (void)setPager:(id)pager {
    self->_pager = pager;
    return;
}

// [0x4f3704..0x4f3718]
- (id)header {
    return self->_header;
}

// [0x4f3718..0x4f371c]
- (void)setHeader:(id)header {
    self->_header = header;
    return;
}

// [0x4f371c..0x4f3720]
- (BOOL)clipsToBounds {
    return self->_clipsToBounds;
}

// [0x4f3720..0x4f3724]
- (void)setClipsToBounds:(BOOL)clipsToBounds {
    self->_clipsToBounds = clipsToBounds;
    return;
}

// [0x4f3724..0x4f3728]
- (double)originalZ {
    return self->_originalZ;
}

// [0x4f3728..0x4f372c]
- (void)setOriginalZ:(double)originalZ {
    self->_originalZ = originalZ;
    return;
}

// [0x4f372c..0x4f3730]
- (double)appliedZ {
    return self->_appliedZ;
}

// [0x4f3730..0x4f3734]
- (void)setAppliedZ:(double)appliedZ {
    self->_appliedZ = appliedZ;
    return;
}

// [0x4f3734..0x4f3748]
- (id)list {
    return self->_list;
}

// [0x4f3748..0x4f374c]
- (void)setList:(id)list {
    self->_list = list;
    return;
}

// [0x4f374c..0x4f3770]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
