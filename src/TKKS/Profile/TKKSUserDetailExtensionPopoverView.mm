// ============================================================================
//  TKKSUserDetailExtensionPopoverView.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSUserDetailExtensionPopoverView : UIView
//  Layout    : Binary Class @ 0x882ed8 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 20 methods, 27 helper/hook funcs
//  Pref Keys : DYInsCommentReplyBottomBarMode, DYInsHideChatVideoBottomBar
//  Class Refs: AWEAwemeDetailTableViewController, AWECommentContainerViewController, AWEListKitMagicCollectionView, NSDictionary, NSNumber, NSString, TKKSGlassCardView, UIColor (+9 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x18a8f0..0x18a97c] // Refs: UIColor
DYVal hook_or_fn_0x18a8f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3, v4, v5;
    if (!(arg0 & 1)) goto label_0x18a930;
    goto label_0x18a948;

label_0x18a930: ;

label_0x18a948: ;
    r1 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r2 = hook_or_fn_0x13eb58(r1, 5);
    return r2;
}

// [0x18a97c..0x18aa14] // Refs: NSDictionary
DYVal hook_or_fn_0x18a97c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v23;
    r1 = [(id)arg1 rangeValue];
    r2 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    r3 = [(id)v23 addAttributes:r2 range:r1];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x18aa10;
    return r2;

label_0x18aa10: ;
    return (DYVal)DYVal();
}

// [0x18aa14..0x18aa64]
DYVal hook_or_fn_0x18aa14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) delegate];
    r2 = [(id)r1 userDetailHeaderDidTapMentionURL:arg1 releasedAt:arg3];
    return *(arg0 + 0x20);
}

// [0x18b9a0..0x18b9e0]
DYVal hook_or_fn_0x18b9a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20]->_cardView setAlpha:0.0];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20]->_cardView setTransform:&local_0x0];
    return r3;
}

// [0x18b9e0..0x18ba0c]
DYVal hook_or_fn_0x18b9e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [arg0[0x20] removeFromSuperview];
    if (!arg0[0x28]) goto label_0x18ba04;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg2, arg3);

label_0x18ba04: ;
    return v0;
}

// [0x18ba0c..0x18ba10]
DYVal hook_or_fn_0x18ba0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] setAlpha:1];
}

// [0x18ba10..0x18ba20]
DYVal hook_or_fn_0x18ba10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] setAlpha:0.65];
}

// [0x18ba20..0x18ba54]
DYVal hook_or_fn_0x18ba20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20]->_cardView setAlpha:1];
    r2 = [arg0[0x20]->_cardView setTransform:&local_0x0];
    return r2;
}

// [0x18bbd4..0x18bbe0] // Keys: DYInsCommentReplyBottomBarMode
DYVal hook_or_fn_0x18bbd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x02c5e4(@"DYInsCommentReplyBottomBarMode", arg1, arg2, arg3);
}

// [0x18bbe0..0x18bc08]
DYVal hook_or_fn_0x18bbe0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88b9f8 != -1) goto label_0x18bbf4;
    return arg0;

label_0x18bbf4: ;
    return DY_SDK_CALL(dispatch_once, 0x88b9f8, __global_block_0x18d3ac);
}

// [0x18bc08..0x18bc98] // GlobalBlock struct @ 0x73f320
DYVal __global_block_invoke_0x18bc08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal v0;
    r1 = [(id)arg1 object];
    if (r1 != *0x88d388) goto label_0x18bc90;
    *0x88d388 = /* weak */ 0;
    *0x88d390 = /* weak */ 0;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);

label_0x18bc90: ;
    return v0;
}

// [0x18bc98..0x18bcdc]
DYVal hook_or_fn_0x18bc98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!*0x88d388) goto label_0x18bcc4;
    return *0x88d388;
    r1 = hook_or_fn_0x18bcdc(*(arg0 + 0x20), 0, arg2, arg3);
    return *(arg0 + 0x20);

label_0x18bcc4: ;
    return (DYVal)DYVal();
}

// [0x18bcdc..0x18bd40] // Refs: NSNumber
DYVal hook_or_fn_0x18bcdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x18bd34;
    r1 = hook_or_fn_0x18bbd4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x18bd34;
    r2 = hook_or_fn_0x18bd40(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x18bd34;
    r3 = [NSNumber numberWithBool:arg1];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdf7, r3, 1);
    r5 = hook_or_fn_0x18bdb4(arg0, 0x88bdf7, r3, 1);

label_0x18bd34: ;
    return arg0;
}

// [0x18bd40..0x18bdb4]
DYVal hook_or_fn_0x18bd40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x18bd84;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"isLandscape", arg1, arg2, arg3);
    r2 = hook_or_fn_0x18d12c(arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x18bd84;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"isEmbeddedVC", r1, arg2, arg3);
    r4 = hook_or_fn_0x18d12c(arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x18bd98;

label_0x18bd84: ;
    return 0;

label_0x18bd98: ;
    r5 = DY_SDK_CALL(NSSelectorFromString, @"isEmbeddedLandscape");
    r6 = hook_or_fn_0x18d12c(arg0, r5);
    goto label_0x18bd88;

label_0x18bd88: ;
    return (DYVal)DYVal();
}

// [0x18bdb4..0x18bf10]
DYVal hook_or_fn_0x18bdb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v30, v8;
    double d1 = 0.0;
    if (!arg0) goto label_0x18bf04;
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x18bf04;
    r2 = hook_or_fn_0x18bd40(arg0, v30, arg2, arg3);
    r3 = hook_or_fn_0x18bbd4(r2, v30, arg2, arg3);
    r4 = hook_or_fn_0x18bf10(arg0, v30, arg2, arg3);
    r5 = hook_or_fn_0x18bf18(arg0, v30, arg2, arg3);
    if (!r3) goto label_0x18be04;
    if ((r2 & 1)) goto label_0x18be10;

label_0x18be04: ;
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdf7, 0, 1);

label_0x18be10: ;
    r7 = hook_or_fn_0x18bf20(arg0);
    if (!r7) goto label_0x18be58;
    r8 = DY_SDK_CALL(objc_getAssociatedObject, r7, 0x88bdf8);
    r9 = [(id)r8 boolValue];
    if (!r4) goto label_0x18be6c;
    r10 = hook_or_fn_0x18bfe8(r7, 0);
    goto label_0x18be7c;

label_0x18be58: ;
    if (!r4) goto label_0x18be64;
    r11 = hook_or_fn_0x18bfe8(0, 0);

label_0x18be64: ;
    goto label_0x18be7c;

label_0x18be6c: ;
    if (!0) goto label_0x18be7c;
    r12 = hook_or_fn_0x18c180(r7);

label_0x18be7c: ;
    if ((r5 & 1)) goto label_0x18bea0;
    r13 = hook_or_fn_0x02d268(r7);
    if (d1 <= 0.999) goto label_0x18bea8;
    r14 = hook_or_fn_0x02d0ac(r7);

label_0x18bea8: ;
    r15 = hook_or_fn_0x211754(r7);
    if (!(v8 & 1)) goto label_0x18befc;
    r16 = [(id)arg0 view];
    r17 = hook_or_fn_0x18c2bc(r16);
    r18 = hook_or_fn_0x18c374(arg0);
    r19 = hook_or_fn_0x18c3b4(arg0, r18);

label_0x18befc: ;
    r20 = hook_or_fn_0x18c424();

label_0x18bf04: ;
    return arg0;

label_0x18bea0: ;
    return (DYVal)DYVal();
}

// [0x18bf10..0x18bf18]
DYVal hook_or_fn_0x18bf10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x18cf88(arg0, 2, arg2, arg3);
}

// [0x18bf18..0x18bf20]
DYVal hook_or_fn_0x18bf18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x18cf88(arg0, 1, arg2, arg3);
}

// [0x18bf20..0x18bfe8]
DYVal hook_or_fn_0x18bf20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x18cf18(arg0, v30, arg2, arg3);
    if (!arg0) goto label_0x18bfcc;
    if (!r1) goto label_0x18bfcc;
    r2 = [(id)arg0 isViewLoaded];
    if (!r2) goto label_0x18bfbc;
    r3 = [(id)arg0 view];
    r4 = [(id)r3 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x18bfb4;

label_0x18bf84: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x18bf94;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r1);
    if ((r7 & 1)) goto label_0x18bfc4;
    if ((0 + 1) < r5) goto label_0x18bf88;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x18bf84;

label_0x18bfb4: ;
    goto label_0x18bfc8;

label_0x18bfbc: ;
    goto label_0x18bfcc;
    if ((*stack_chk_guard) != v8) goto label_0x18bfe4;
    return 0;

label_0x18bfe4: ;

label_0x18bf88: ;
label_0x18bf94: ;
label_0x18bfc4: ;
label_0x18bfc8: ;
label_0x18bfcc: ;
    return (DYVal)DYVal();
}

// [0x18bfe8..0x18c180] // Refs: NSNumber
DYVal hook_or_fn_0x18bfe8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v30;
    double d0 = 0.0;
    if (!arg0) goto label_0x18c174;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdf8, v30, arg3);
    r2 = [(id)r1 boolValue];
    if ((r2 & 1)) goto label_0x18c130;
    r3 = hook_or_fn_0x18cf18(r1, 0x88bdf8, v30, arg3);
    if (!r3) goto label_0x18c05c;
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x18c05c;
    r5 = [(id)arg0 alpha];
    if (d0 <= 0.05) goto label_0x18c060;
    goto label_0x18c090;

label_0x18c05c: ;
    r6 = [(id)arg0 alpha];
    if (!(0 & 1)) goto label_0x18c078;
    goto label_0x18c090;
    r7 = [(id)arg0 isHidden];
    r8 = [(id)arg0 isUserInteractionEnabled];
    r9 = [(id)arg0 accessibilityElementsHidden];

label_0x18c090: ;
    r10 = [NSNumber numberWithDouble:d0];
    r11 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdfb, r10, 1);
    r12 = [NSNumber numberWithBool:r7];
    r13 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdfc, r12, 1);
    r14 = [NSNumber numberWithBool:r8];
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdfd, r14, 1);
    r16 = [NSNumber numberWithBool:r9];
    r17 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdfe, r16, 1);
    r18 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdf8, kCFBooleanTrue, 1);
    r19 = [(id)arg0 alpha];
    if (d0 == 0.0) goto label_0x18c140;
    r20 = [(id)arg0 setAlpha:0.0];

label_0x18c140: ;
    if (!arg1) goto label_0x18c150;
    r21 = [(id)arg0 isHidden];
    if ((r21 & 1)) goto label_0x18c150;
    r22 = [(id)arg0 setHidden:1];
    r23 = [(id)arg0 isUserInteractionEnabled];
    if (!r23) goto label_0x18c15c;
    r24 = [(id)arg0 setUserInteractionEnabled:0];
    r25 = [(id)arg0 accessibilityElementsHidden];
    if ((r25 & 1)) goto label_0x18c168;
    r26 = [(id)arg0 setAccessibilityElementsHidden:1];

label_0x18c168: ;
    r27 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdfa, kCFBooleanTrue, 1);

label_0x18c174: ;
    return arg0;

label_0x18c060: ;
label_0x18c078: ;
label_0x18c130: ;
label_0x18c150: ;
label_0x18c15c: ;
    return (DYVal)DYVal();
}

// [0x18c180..0x18c2bc]
DYVal hook_or_fn_0x18c180(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    double d0 = 0.0;
    if (!arg0) goto label_0x18c2b0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdf8, arg2, arg3);
    r2 = [(id)r1 boolValue];
    if (!r2) goto label_0x18c2b0;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdfa, arg2, arg3);
    r4 = [(id)r3 boolValue];
    if (!r4) goto label_0x18c284;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdfb, arg2, arg3);
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdfc, arg2, arg3);
    r7 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdfd, arg2, arg3);
    r8 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdfe, arg2, arg3);
    if (!r5) goto label_0x18c24c;
    r9 = [(id)r5 doubleValue];
    r10 = [(id)arg0 setAlpha:d0];

label_0x18c24c: ;
    if (!r6) goto label_0x18c258;
    r11 = [(id)r6 boolValue];
    r12 = [(id)arg0 setHidden:r11];

label_0x18c258: ;
    if (!r7) goto label_0x18c264;
    r13 = [(id)r7 boolValue];
    r14 = [(id)arg0 setUserInteractionEnabled:r13];

label_0x18c264: ;
    if (!r8) goto label_0x18c274;
    r15 = [(id)r8 boolValue];
    r16 = [(id)arg0 setAccessibilityElementsHidden:r15];

label_0x18c284: ;
    r17 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdfb, 0, 1);
    r18 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdfc, 0, 1);
    r19 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdfd, 0, 1);
    r20 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdfe, 0, 1);
    r21 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdfa, 0, 1);
    r22 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdf8, 0, 1);

label_0x18c2b0: ;
    return arg0;

label_0x18c274: ;
    return (DYVal)DYVal();
}

// [0x18c2bc..0x18c374] // Refs: AWEListKitMagicCollectionView
DYVal hook_or_fn_0x18c2bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x18c35c;
    if (g_data_0x88b9f0) goto label_0x18c2f4;
    g_data_0x88b9f0 = DY_SDK_CALL(objc_getClass, "AWEListKitMagicCollectionView");
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWEListKitMagicCollectionView"), v30, arg3);
    if (!(r1 & 1)) goto label_0x18c30c;
    r2 = hook_or_fn_0x18ca48(arg0, arg1, v30, arg3);
    r3 = [(id)arg0 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x18c358;

label_0x18c328: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x18c338;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x18c2bc((*v8)[0], arg1);
    if ((0 + 1) < r4) goto label_0x18c32c;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x18c328;
    if ((*stack_chk_guard) != (*v8)) goto label_0x18c370;
    return arg0;

label_0x18c370: ;

label_0x18c2f4: ;
label_0x18c30c: ;
label_0x18c32c: ;
label_0x18c338: ;
label_0x18c358: ;
label_0x18c35c: ;
    return (DYVal)DYVal();
}

// [0x18c374..0x18c3b4]
DYVal hook_or_fn_0x18c374(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x18bf10(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x18c398;
    goto label_0x18c3a4;

label_0x18c398: ;
    r2 = hook_or_fn_0x18bf18(arg0);
    return r2;

label_0x18c3a4: ;
    return (DYVal)DYVal();
}

// [0x18c3b4..0x18c424]
DYVal hook_or_fn_0x18c3b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x02c784(arg0, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController", arg2, arg3);
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x18c418;
    r3 = [(id)r1 view];
    r4 = [(id)r1 view];
    r5 = hook_or_fn_0x18c7f4(r3, r4, arg1, arg3);

label_0x18c418: ;
    return r1;
}

// [0x18c424..0x18c4a0]
DYVal hook_or_fn_0x18c424(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x88d378 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x18c488;

label_0x18c45c: ;
    if ((*v8) == g_data_0x88d000) goto label_0x18c46c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x18c4a0((*v8)[0]);
    if ((0 + 1) < r2) goto label_0x18c460;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x18c45c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x18c49c;
    return r1;

label_0x18c49c: ;

label_0x18c460: ;
label_0x18c46c: ;
label_0x18c488: ;
    return (DYVal)DYVal();
}

// [0x18c4a0..0x18c66c] // Keys: DYInsHideChatVideoBottomBar | Refs: AWEAwemeDetailTableViewController
DYVal hook_or_fn_0x18c4a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x18c660;
    r1 = DKPrefBool(@"DYInsHideChatVideoBottomBar", v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x18c520;
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x18c50c;
    r3 = [(id)r2 rootViewController];
    r4 = hook_or_fn_0x18c66c(r3, r2, arg2, arg3);
    goto label_0x18c510;

label_0x18c50c: ;
    r5 = hook_or_fn_0x18c374(0);
    if (!r5) goto label_0x18c5ac;
    r6 = hook_or_fn_0x18bfe8(arg0, 0);
    if (!(g_data_0x88bdf6 & 1)) goto label_0x18c65c;
    r7 = [(id)arg0 nextResponder];
    if (!r7) goto label_0x18c658;

label_0x18c55c: ;
    if (0 hi 3) goto label_0x18c658;
    if (g_data_0x88d3b0) goto label_0x18c578;
    g_data_0x88d3b0 = DY_SDK_CALL(objc_getClass, "AWEAwemeDetailTableViewController");
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, DY_SDK_CALL(objc_getClass, "AWEAwemeDetailTableViewController"));
    if ((r8 & 1)) goto label_0x18c5dc;
    r9 = [(id)r7 nextResponder];
    if (!r9) goto label_0x18c658;
    goto label_0x18c55c;

label_0x18c5ac: ;
    r10 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdf8);
    r11 = [(id)r10 boolValue];
    if (!r11) goto label_0x18c660;
    r12 = hook_or_fn_0x18c180(arg0, 0x88bdf8);
    goto label_0x18c528;

label_0x18c5dc: ;
    r13 = [(id)r10 bottomBarCoordinator];
    r14 = [(id)r13 activeBottomBarController];
    r15 = [(id)r14 bottomBarView];
    if (r15 != arg0) goto label_0x18c654;
    r16 = [(id)r13 awe_basicFrameFillBackgroundView];
    if (!r16) goto label_0x18c650;
    r17 = [(id)r16 alpha];
    r18 = [(id)arg0 alpha];
    if (d8 == d0) goto label_0x18c650;
    r19 = [(id)arg0 alpha];
    r20 = [(id)r16 setAlpha:d0];

label_0x18c660: ;
    return arg0;

label_0x18c510: ;
label_0x18c520: ;
label_0x18c528: ;
label_0x18c578: ;
label_0x18c650: ;
label_0x18c654: ;
label_0x18c658: ;
label_0x18c65c: ;
    return (DYVal)DYVal();
}

// [0x18c66c..0x18c7f4] // Refs: AWECommentContainerViewController
DYVal hook_or_fn_0x18c66c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x18c744;
    if (g_data_0x88d3a8) goto label_0x18c6a4;
    g_data_0x88d3a8 = DY_SDK_CALL(objc_getClass, "AWECommentContainerViewController");
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWECommentContainerViewController"), v30, arg3);
    if (!(r1 & 1)) goto label_0x18c710;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdf9, v30, arg3);
    r3 = [(id)r2 boolValue];
    if (!r3) goto label_0x18c70c;
    r4 = [(id)arg0 isViewLoaded];
    if (!r4) goto label_0x18c70c;
    r5 = [(id)arg0 view];
    r6 = [(id)r5 window];
    if (r6 == arg1) goto label_0x18c7d0;

label_0x18c710: ;
    r7 = [(id)arg0 presentedViewController];
    r8 = hook_or_fn_0x18c66c(r7, arg1);
    if (!r8) goto label_0x18c74c;
    goto label_0x18c7b0;

label_0x18c744: ;
    goto label_0x18c7b4;
    r9 = [(id)arg0 childViewControllers];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r10) goto label_0x18c7a0;

label_0x18c768: ;
    if ((*v8) == (*v8)) goto label_0x18c778;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x18c66c((*v8)[0], arg1);
    if (r12) goto label_0x18c7ac;
    if ((0 + 1) < r10) goto label_0x18c76c;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x18c768;
    goto label_0x18c7b0;
    if ((*stack_chk_guard) != (*v8)) goto label_0x18c7f0;
    return r9;
    r14 = hook_or_fn_0x18bd40(arg0, arg1, &local_0x0, &local_0x48);
    if (!r14) goto label_0x18c710;
    goto label_0x18c7b4;

label_0x18c7f0: ;

label_0x18c6a4: ;
label_0x18c70c: ;
label_0x18c74c: ;
label_0x18c76c: ;
label_0x18c778: ;
label_0x18c7a0: ;
label_0x18c7ac: ;
label_0x18c7b0: ;
label_0x18c7b4: ;
label_0x18c7d0: ;
    return (DYVal)DYVal();
}

// [0x18c7f4..0x18ca48] // Refs: UIScreen
DYVal hook_or_fn_0x18c7f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x40, local_0x88;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d10 = 0.0;
    if (!arg0) goto label_0x18ca00;
    if (!arg1) goto label_0x18c994;
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = [(id)r2 isEqualToString:@"UIKit.ScrollEdgeEffectView"];
    if (!r3) goto label_0x18c8fc;
    r4 = [(id)arg0 bounds];
    r5 = [(id)arg0 convertRect:arg1 toView:arg3];
    r6 = [(id)arg1 bounds];
    r7 = UIScreen.mainScreen;
    r8 = [(id)r7 scale];
    r9 = DY_SDK_CALL(CGRectGetMinX, r7, arg1, arg1, arg3);
    r10 = DY_SDK_CALL(CGRectGetMinX, r9, arg1, arg1, arg3);
    if (0.5 ls d10) goto label_0x18c924;
    goto label_0x18c948;

label_0x18c8fc: ;
    r11 = [0 containsString:@"ScrollEdgeEffectView"];
    if (!(r11 & 1)) goto label_0x18c990;
    r12 = [0 containsString:@"BackdropView"];
    if (r12) goto label_0x18c868;
    goto label_0x18c994;

label_0x18c924: ;
    r13 = DY_SDK_CALL(CGRectGetWidth);
    r14 = DY_SDK_CALL(CGRectGetWidth, r13);

label_0x18c948: ;
    r15 = DY_SDK_CALL(CGRectGetMaxY);
    r16 = DY_SDK_CALL(CGRectGetMaxY, r15);
    if (!(d0 ls d10)) goto label_0x18c99c;
    if (d0 hi d10) goto label_0x18c99c;
    if (!arg2) goto label_0x18ca3c;
    r17 = hook_or_fn_0x18bfe8(arg0, 1);
    goto label_0x18c99c;
    r18 = [(id)arg0 subviews];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x40 objects:&local_0x88 count:16];
    if (!r19) goto label_0x18c9fc;

label_0x18c9c0: ;
    if ((*v8) == (*v8)) goto label_0x18c9d0;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);
    r21 = hook_or_fn_0x18c7f4((*v8)[0], arg1, arg2);
    if ((0 + 1) < r19) goto label_0x18c9c4;
    r22 = [(id)r18 countByEnumeratingWithState:&local_0x40 objects:&local_0x88 count:16];
    if (r22) goto label_0x18c9c0;
    if ((*stack_chk_guard) != (*v8)) goto label_0x18ca44;
    return arg0;

label_0x18ca3c: ;
    r23 = hook_or_fn_0x18c180();
    goto label_0x18c99c;

label_0x18ca44: ;

label_0x18c868: ;
label_0x18c990: ;
label_0x18c994: ;
label_0x18c99c: ;
label_0x18c9c4: ;
label_0x18c9d0: ;
label_0x18c9fc: ;
label_0x18ca00: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSUserDetailExtensionPopoverView

@implementation TKKSUserDetailExtensionPopoverView

// [0x18aa64..0x18ab30]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x18ab24;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setAutoresizingMask:18];
    r5 = [(id)r1 bounds];
    r6 = [[UIControl alloc] initWithFrame:CGRectMake(frame, d1, d2, d3)];
    r1->_dimDismissControl = r6;
    r7 = [r1->_dimDismissControl setAutoresizingMask:18];
    r8 = [UIColor clearColor];
    r9 = [r1->_dimDismissControl setBackgroundColor:r8];
    r10 = [r1->_dimDismissControl addTarget:r1 action:@selector(handleOutsideTap) forControlEvents:64];
    r11 = [(id)r1 addSubview:r1->_dimDismissControl];
    r12 = [[TKKSGlassCardView alloc] initWithCornerRadius:r1->_dimDismissControl tintAlpha:@selector(handleOutsideTap)];
    r1->_cardView = r12;
    r13 = [r1->_cardView setInteractiveGlass:0];
    r14 = [(id)r1 addSubview:r1->_cardView];

label_0x18ab24: ;
    return r1;
}

// [0x18ab30..0x18b6b8]
- (void)presentInView:(id)presentInView anchorRect:(CGRect)anchorRect items:(id)items lightBackdrop:(BOOL)lightBackdrop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal local_0x140, local_0x188, local_0xb8, local_0xe0;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v6, v7, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!presentInView) goto label_0x18b698;
    r1 = anchorRect.count;
    if (!r1) goto label_0x18b698;
    r2 = [self setIsDismissing:0];
    r3 = presentInView.bounds;
    r4 = [self setFrame:CGRectMake(presentInView, anchorRect, items, lightBackdrop)];
    r5 = [self superview];
    if (r5 == presentInView) goto label_0x18abb8;
    r6 = [presentInView addSubview:self];
    goto label_0x18abbc;

label_0x18abb8: ;
    r7 = [(id)v0 bringSubviewToFront:v2];

label_0x18abbc: ;
    r8 = [self->_cardView contentView];
    r9 = [(id)r8 subviews];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x140 objects:&local_0x188 count:16];
    if (!r10) goto label_0x18ac4c;

label_0x18ac14: ;

label_0x18ac18: ;
    if ((*v8) == (*0)) goto label_0x18ac28;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x18ac28: ;
    r12 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r10) goto label_0x18ac18;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0x140 objects:&local_0x188 count:16];
    if (r13) goto label_0x18ac14;
    r14 = [self->_cardView setOverrideUserInterfaceStyle:((items != 0) ? 1 : (1 + 1))];
    if (!items) goto label_0x18ac9c;
    r15 = [UIColor colorWithWhite:((items != 0) ? 1 : (1 + 1)) alpha:&local_0x188];
    goto label_0x18acc0;

label_0x18ac9c: ;
    r16 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x18acc0: ;
    r17 = [self->_cardView setReadabilityFillColor:v0];
    if (!(items & 1)) goto label_0x18acec;
    goto label_0x18acfc;

label_0x18acec: ;

label_0x18acfc: ;
    r18 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r19 = [self->_cardView setReadabilityBorderColor:r18];
    if (!(items & 1)) goto label_0x18ad4c;
    r20 = [UIColor colorWithWhite:r18 alpha:v3];
    goto label_0x18ad54;

label_0x18ad4c: ;

label_0x18ad54: ;
    r21 = [self->_cardView setGlassTintColor:0];
    if (!items) goto label_0x18ad74;
    goto label_0x18ad7c;

label_0x18ad74: ;

label_0x18ad7c: ;
    r22 = [UIColor blackColor];
    r23 = [(id)r22 CGColor];
    r24 = [self->_cardView layer];
    r25 = [(id)r24 setShadowColor:r23];
    r26 = [self->_cardView layer];
    r27 = [(id)r26 setShadowOpacity:r23];
    r28 = [self->_cardView layer];
    r29 = [(id)r28 setShadowRadius:r23];
    r30 = [self->_cardView layer];
    r31 = [(id)r30 setShadowOffset:r23];
    r32 = [self->_cardView refreshGlassAppearance];
    r33 = hook_or_fn_0x182320(items, r23);
    r34 = hook_or_fn_0x18a860(items, r23);
    r35 = hook_or_fn_0x18a8f0(items, r23);
    if (!(items & 1)) goto label_0x18aec8;
    r36 = [UIColor colorWithRed:r23 green:v3 blue:v4 alpha:v5];
    r37 = [UIColor colorWithRed:r23 green:v3 blue:v4 alpha:v5];
    r38 = [UIColor colorWithRed:r23 green:v3 blue:v4 alpha:v5];
    goto label_0x18af1c;

label_0x18aec8: ;
    r39 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r40 = [UIColor colorWithWhite:v2 alpha:v3];
    r41 = [UIColor colorWithWhite:v2 alpha:v3];

label_0x18af1c: ;
    r42 = presentInView.bounds;
    r43 = DY_SDK_CALL(CGRectGetWidth, r42);
    r44 = presentInView.bounds;
    r45 = DY_SDK_CALL(CGRectGetHeight, r44);
    r46 = anchorRect.count;
    r47 = anchorRect.count;
    if (r47 < 2) goto label_0x18af74;
    r48 = anchorRect.count;
    r49 = DY_SDK_CALL(CGRectGetMaxX, r48);
    r50 = [presentInView safeAreaInsets];
    if (d2 <= 10) goto label_0x18afe8;
    r51 = [presentInView safeAreaInsets];

label_0x18afe8: ;
    r52 = DY_SDK_CALL(CGRectGetMaxY);
    if ((d8 + (14 + 8)) <= (d2 - d11)) goto label_0x18b048;
    r53 = DY_SDK_CALL(CGRectGetMinY, r52);

label_0x18b048: ;
    r54 = [self->_cardView setFrame:CGRectMake(d0, d1, d2, d3)];
    r55 = [[UILabel alloc] initWithFrame:CGRectMake(14, 8, ((d14 + -16) + -12), 22)];
    r56 = anchorRect.count;
    r57 = [NSString stringWithFormat:@"TA 的服务 · %lu"];
    r58 = [(id)r55 setText:r57];
    r59 = [UIFont systemFontOfSize:r57 weight:v3];
    r60 = [(id)r55 setFont:r59];
    r61 = [(id)r55 setTextColor:r35];
    r62 = [self->_cardView contentView];
    r63 = [(id)r62 addSubview:r55];
    r64 = [[UIScrollView alloc] initWithFrame:CGRectMake(8, 34, ((d14 + -16) + -12), 22)];
    r65 = [(id)r64 setShowsVerticalScrollIndicator:(d10 > d11)];
    r66 = [(id)r64 setAlwaysBounceVertical:(d10 > d11)];
    r67 = [(id)r64 setContentSize:(d10 > d11)];
    r68 = [self->_cardView contentView];
    r69 = [(id)r68 addSubview:r64];
    self->_listScrollView = r64;
    r70 = [UIImageSymbolConfiguration configurationWithPointSize:0 weight:v3];
    r71 = [UIImageSymbolConfiguration configurationWithPointSize:0 weight:v3];
    r72 = [UIImage systemImageNamed:@"chevron.right" withConfiguration:r71];
    r73 = anchorRect.count;
    if (0 >= r73) goto label_0x18b5e8;
    r74 = [anchorRect objectAtIndexedSubscript:0];
    r75 = [[UIControl alloc] initWithFrame:CGRectMake(0.0, 52, ((d14 + -16) + -12), 48)];
    r76 = [(id)r75 setTag:0];
    r77 = [(id)r75 setBackgroundColor:r39];
    r78 = [(id)r75 layer];
    r79 = [(id)r78 setCornerRadius:13];
    r80 = [(id)r75 layer];
    r81 = [(id)r80 setCornerCurve:r39];
    r82 = [(id)r75 addTarget:self action:r71 forControlEvents:1];
    r83 = [(id)r75 addTarget:self action:r71 forControlEvents:288];
    r84 = [(id)r75 addTarget:self action:r71 forControlEvents:64];
    r85 = [(id)r64 addSubview:r75];
    r86 = [[UIView alloc] initWithFrame:CGRectMake(8, 9, 30, 30)];
    r87 = [(id)r86 setBackgroundColor:r40];
    r88 = [(id)r86 layer];
    r89 = [(id)r88 setCornerRadius:9];
    r90 = [(id)r86 layer];
    r91 = [(id)r90 setBorderWidth:9];
    r92 = [(id)v0 CGColor];
    r93 = [(id)r86 layer];
    r94 = [(id)r93 setBorderColor:r92];
    r95 = [(id)r86 setUserInteractionEnabled:0];
    r96 = [(id)r75 addSubview:r86];
    r97 = [(id)r86 bounds];
    r98 = DY_SDK_CALL(CGRectInset, r97, r86, r71);
    r99 = [[UIImageView alloc] initWithFrame:CGRectMake(9, 9, 30, 30)];
    r100 = [(id)r99 setContentMode:1];
    r101 = [(id)r99 setTintColor:r33];
    r102 = [(id)r99 setUserInteractionEnabled:0];
    r103 = [(id)r74 iconSymbol];
    r104 = [(id)r103 length];
    if (!r104) goto label_0x18b3dc;
    r105 = [(id)r74 iconSymbol];
    goto label_0x18b3e4;

label_0x18b3dc: ;

label_0x18b3e4: ;
    r106 = [UIImage systemImageNamed:@"sparkles" withConfiguration:r70];
    r107 = [(id)r99 setImage:r106];
    r108 = [(id)r86 addSubview:r99];
    r109 = [[UIImageView alloc] initWithFrame:CGRectMake(d0, 18, 10, 12)];
    r110 = [(id)r109 setContentMode:1];
    r111 = [(id)r109 setImage:r72];
    r112 = [(id)r109 setTintColor:r35];
    r113 = [(id)r109 setUserInteractionEnabled:0];
    r114 = [(id)r75 addSubview:r109];
    r115 = [(id)r86 frame];
    r116 = DY_SDK_CALL(CGRectGetMaxX, r115, r109, r70);
    r117 = [(id)r109 frame];
    r118 = DY_SDK_CALL(CGRectGetMinX, r117, r109, r70);
    r119 = [(id)r74 subtitle];
    r120 = [(id)r119 length];
    r121 = [[UILabel alloc] initWithFrame:CGRectMake(8, -6, 10, 17)];
    r122 = [(id)r74 title];
    r123 = [(id)r121 setText:((r122 == 0) ? @"服务" : r122)];
    r124 = [UIFont systemFontOfSize:((r122 == 0) ? @"服务" : r122) weight:r70];
    r125 = [(id)r121 setFont:r124];
    r126 = [(id)r121 setTextColor:r33];
    r127 = [(id)r121 setLineBreakMode:4];
    r128 = [(id)r121 setUserInteractionEnabled:0];
    r129 = [(id)r75 addSubview:r121];
    if (!r120) goto label_0x18b5b4;
    r130 = [(id)r121 frame];
    r131 = DY_SDK_CALL(CGRectGetMaxY, r130, r121, r70);
    r132 = [[UILabel alloc] initWithFrame:CGRectMake(13, (13 + 2), 10, 14)];
    r133 = [(id)r74 subtitle];
    r134 = [(id)r132 setText:r133];
    r135 = [UIFont systemFontOfSize:r133 weight:r70];
    r136 = [(id)r132 setFont:r135];
    r137 = [(id)r132 setTextColor:r34];
    r138 = [(id)r132 setLineBreakMode:4];
    r139 = [(id)r132 setUserInteractionEnabled:0];
    r140 = [(id)r75 addSubview:r132];
    goto label_0x18b238;

label_0x18b5e8: ;
    r141 = [self->_cardView setAlpha:0.0];
    r142 = DY_SDK_CALL(CGAffineTransformMakeScale, r141);
    r143 = [self->_cardView setTransform:&local_0xe0];
    r144 = [UIView animateWithDuration:&local_0xe0 delay:&local_0xb8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x18b6b4;
    return;

label_0x18b6b4: ;

label_0x18ac4c: ;
label_0x18af74: ;
label_0x18b238: ;
label_0x18b5b4: ;
label_0x18b698: ;
    return;
}

// [0x18b6b8..0x18b710]
- (void)handleRowTouchDown:(id)handleRowTouchDown {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = [UIView animateWithDuration:&local_0x8 animations:v3];
    return;
}

// [0x18b710..0x18b768]
- (void)handleRowTouchReset:(id)handleRowTouchReset {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = [UIView animateWithDuration:&local_0x8 animations:v3];
    return;
}

// [0x18b768..0x18b7bc]
- (void)handleRowTap:(id)handleRowTap {
    DYVal r1, r2, r3, r4;
    r1 = [handleRowTap setAlpha:1];
    r2 = [handleRowTap tag];
    r3 = [self onSelectIndex];
    r4 = [self dismissAnimated:1];
    if (!r3) goto label_0x18b7b0;
    (r3[0x10])(r3, _cmd, 1);
    return;

label_0x18b7b0: ;
    return;
}

// [0x18b7bc..0x18b7c4]
- (void)handleOutsideTap {
    [self dismissAnimated:1];
    return;
}

// [0x18b7c4..0x18b87c]
- (void)dismissAnimated:(BOOL)dismissAnimated {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x38, local_0x8;
    DYVal v5, v6;
    r1 = [self isDismissing];
    if ((r1 & 1)) goto label_0x18b874;
    r2 = [self setIsDismissing:1];
    r3 = [self onDismiss];
    r4 = [self setOnDismiss:0];
    if (!(dismissAnimated & 1)) goto label_0x18b864;
    r5 = [UIView animateWithDuration:0x10000 delay:&local_0x38 options:&local_0x8 animations:v5 completion:v6];
    goto label_0x18b870;
    r6 = [self removeFromSuperview];
    if (!r3) goto label_0x18b870;
    (r3[0x10])(r3, _cmd, 0x10000, &local_0x38);
    return;

label_0x18b874: ;
    return;

label_0x18b864: ;
label_0x18b870: ;
    return;
}

// [0x18b87c..0x18b888]
- (id /* block */)onSelectIndex {
    return self->_onSelectIndex;
}

// [0x18b888..0x18b894]
- (void)setOnSelectIndex:(id /* block */)onSelectIndex {
    self->_onSelectIndex = onSelectIndex;
    return;
}

// [0x18b894..0x18b8a0]
- (id /* block */)onDismiss {
    return self->_onDismiss;
}

// [0x18b8a0..0x18b8ac]
- (void)setOnDismiss:(id /* block */)onDismiss {
    self->_onDismiss = onDismiss;
    return;
}

// [0x18b8ac..0x18b8b8]
- (id)dimDismissControl {
    return self->_dimDismissControl;
}

// [0x18b8b8..0x18b8e4]
- (void)setDimDismissControl:(id)dimDismissControl {
    self->_dimDismissControl = dimDismissControl;
    return;
}

// [0x18b8e4..0x18b8f0]
- (id)cardView {
    return self->_cardView;
}

// [0x18b8f0..0x18b91c]
- (void)setCardView:(id)cardView {
    self->_cardView = cardView;
    return;
}

// [0x18b91c..0x18b928]
- (id)listScrollView {
    return self->_listScrollView;
}

// [0x18b928..0x18b954]
- (void)setListScrollView:(id)listScrollView {
    self->_listScrollView = listScrollView;
    return;
}

// [0x18b954..0x18b960]
- (BOOL)isDismissing {
    return self->_isDismissing;
}

// [0x18b960..0x18b96c]
- (void)setIsDismissing:(BOOL)isDismissing {
    self->_isDismissing = isDismissing;
    return;
}

// [0x18b96c..0x18b9a0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
