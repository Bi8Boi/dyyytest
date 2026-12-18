// ============================================================================
//  DIInsRepostComposerOverlay.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsRepostComposerOverlay : UIView <UITextFieldDelegate>
//  Layout    : Binary Class @ 0x8888d8 | Instance Size: 120 bytes
//  Members   : 14 ivars, 18 properties, 45 methods, 14 helper/hook funcs
//  Class Refs: DIInsFloatingRepostBubbleView, DIInsThoughtBubbleView, NSAttributedString, NSCharacterSet, NSDictionary, NSNotificationCenter, NSThread, UIApplication (+13 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x446634..0x446690]
DYVal hook_or_fn_0x446634(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x446678;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x446678;
    r2 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x44667c;
    r3 = DYCallSDK(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DYCallSDK(objc_end_catch, r3, arg1, arg1, arg3);

label_0x446678: ;
    return 0;

label_0x44667c: ;
    return (DYVal)DYVal();
}

// [0x446690..0x4466dc]
DYVal hook_or_fn_0x446690(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x890380 != -1) goto label_0x4466c4;

label_0x4466ac: ;
    return g_data_0x890378;

label_0x4466c4: ;
    r1 = DYCallSDK(dispatch_once, 0x890380, __global_block_0x4468f0);
    goto label_0x4466ac;
    return (DYVal)DYVal();
}

// [0x4466dc..0x446780] // Refs: UIImage
DYVal hook_or_fn_0x4466dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (arg3) goto label_0x446728;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x446728;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    goto label_0x44672c;

label_0x446728: ;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0);
    return arg1;

label_0x44672c: ;
    return (DYVal)DYVal();
}

// [0x446780..0x4467f0]
DYVal hook_or_fn_0x446780(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    g_data_0x88bf08 = 0;
    if (!arg0[0x20]) goto label_0x4467bc;
    r1 = hook_or_fn_0x4467f0(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x28]) goto label_0x4467e8;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x20], arg0[0x28][0x10], arg3);

label_0x4467bc: ;
    if (!arg0[0x28]) goto label_0x4467e8;
    r2 = hook_or_fn_0x446690();
    return (arg0[0x28][0x10])(arg0[0x28], r2);
    return r2;

label_0x4467e8: ;
    return v0;
}

// [0x4467f0..0x4468b4] // Refs: NSNotificationCenter, NSThread, UIImage
DYVal hook_or_fn_0x4467f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    double d0 = 0.0, d1 = 0.0;
    r1 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4468a8;
    r3 = DYMsg(arg0, @selector(size));
    if (d0 > 16) goto label_0x4468a8;
    r4 = DYMsg(arg0, @selector(size));
    if (d1 == 16) goto label_0x4468a8;
    g_data_0x890350 = arg0;
    r5 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r5) goto label_0x446880;
    r6 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r7 = DYMsg(r6, @selector(postNotificationName:object:), @"DIInsCurrentUserAvatarUpdated", arg0);
    goto label_0x4468a4;
    r8 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, @"DIInsCurrentUserAvatarUpdated", arg0);

label_0x4468a4: ;
    return arg0;

label_0x446880: ;
label_0x4468a8: ;
    return (DYVal)DYVal();
}

// [0x4468b4..0x4468f0] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x4468b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"DIInsCurrentUserAvatarUpdated", arg0[0x20]);
    return r1;
}

// [0x4468f0..0x446944] // GlobalBlock struct @ 0x74c908 | Refs: UIGraphicsImageRenderer
DYVal __global_block_invoke_0x4468f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:), arg2);
    r2 = DYMsg(r1, @selector(imageWithActions:), __global_block_0x446944);
    g_data_0x890378 = r2;
    return r1;
}

// [0x446944..0x446a08] // GlobalBlock struct @ 0x74c928 | Refs: UIColor
DYVal __global_block_invoke_0x446944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v4, v5;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r3 = DYMsg(r2, @selector(setFill));
    r4 = DYCallSDK(CGContextFillRect, r1, arg1, arg2, arg3);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    r6 = DYMsg(r5, @selector(setFill));
    r7 = DYCallSDK(CGContextFillEllipseInRect, r1, arg1, arg2, arg3);
    return DYCallSDK(CGContextFillEllipseInRect, r1, arg1, arg2, arg3);
}

// [0x446a08..0x446a48]
DYVal hook_or_fn_0x446a08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(floatContainer));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x446a48..0x446aa0] // Refs: UIView
DYVal hook_or_fn_0x446a48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x8, 0, v5, v6, v7, objc_getClass("UIView"));
    return r1;
}

// [0x446aa0..0x446bfc] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x446aa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (!r3) goto label_0x446bcc;

label_0x446b04: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x446b14;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x446ba0;
    r7 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r8) goto label_0x446b98;

label_0x446b48: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x446b58;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r10 & 1)) goto label_0x446b84;
    r11 = DYMsg((*DYVal(v8))[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x446b84;
    r12 = DYMsg((*DYVal(v8))[0], @selector(isKeyWindow));
    if ((r12 & 1)) goto label_0x446bbc;
    if (0) goto label_0x446b84;
    if ((0 + 1) < r8) goto label_0x446b4c;
    r13 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r13) goto label_0x446b48;
    if ((0 + 1) < r3) goto label_0x446b08;
    r14 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (r14) goto label_0x446b04;
    goto label_0x446bd0;
    goto label_0x446bdc;

label_0x446bcc: ;
    if (stack_chk_guard != v8) goto label_0x446bf8;
    return 0;

label_0x446bf8: ;

label_0x446b08: ;
label_0x446b14: ;
label_0x446b4c: ;
label_0x446b58: ;
label_0x446b84: ;
label_0x446b98: ;
label_0x446ba0: ;
label_0x446bbc: ;
label_0x446bd0: ;
label_0x446bdc: ;
    return (DYVal)DYVal();
}

// [0x4486c0..0x448730]
DYVal hook_or_fn_0x4486c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(backdropView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(contentContainer));
    r4 = DYMsg(r3, @selector(setAlpha:), 0.0);
    r5 = DYCallSDK(CGAffineTransformMakeTranslation, r3, arg1, arg2, arg3);
    r6 = DYMsg(arg0[0x20], @selector(contentContainer));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x0);
    return r6;
}

// [0x448730..0x448768]
DYVal hook_or_fn_0x448730(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v8;
    r1 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
    if (g_data_0x88bcb0 == arg0[0x20]) goto label_0x44875c;
    return g_data_0x88bcb0;

label_0x44875c: ;
    *(v8 + 0xcb0) = 0;
    return v0;
}

// [0x448768..0x4487cc]
DYVal hook_or_fn_0x448768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(backdropView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(contentContainer));
    r4 = DYMsg(r3, @selector(setAlpha:), 1);
    r5 = DYMsg(arg0[0x20], @selector(contentContainer));
    r6 = DYMsg(r5, @selector(setTransform:), &local_0x0);
    return r5;
}

#pragma mark - @implementation DIInsRepostComposerOverlay

@implementation DIInsRepostComposerOverlay

// [0x446bfc..0x447238]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsRepostComposerOverlay")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x447214;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setAutoresizingMask:), 18);
    r5 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_backdropView = r5;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 18, v3, v4, v5);
    r7 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_backdropView, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleBackdropTap));
    r9 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_backdropView, @selector(addGestureRecognizer:), r8);
    r10 = DYMsg(r1, @selector(addSubview:), ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_backdropView);
    r11 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_contentContainer = r11;
    r12 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r13 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_contentContainer, @selector(setBackgroundColor:), r12);
    r14 = DYMsg(r1, @selector(addSubview:), ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_contentContainer);
    r15 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_avatarView = r15;
    r16 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_avatarView, @selector(setContentMode:), 2);
    r17 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_avatarView, @selector(setClipsToBounds:), 1);
    r18 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), 50);
    r20 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r21 = DYMsg(r20, @selector(setBorderWidth:), 2);
    r22 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, @selector(handleBackdropTap));
    r23 = DYMsg(r22, @selector(CGColor));
    r24 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r25 = DYMsg(r24, @selector(setBorderColor:), r23);
    r26 = hook_or_fn_0x445f08(r22, @selector(initWithFrame:), r23, @selector(handleBackdropTap));
    r27 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_avatarView, @selector(setImage:), r26);
    r28 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_contentContainer, @selector(addSubview:), ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_avatarView);
    r29 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_badgeCircle = r29;
    r30 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_avatarView, @selector(handleBackdropTap), v4, v5);
    r31 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_badgeCircle, @selector(setBackgroundColor:), r30);
    r32 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_badgeCircle, @selector(layer));
    r33 = DYMsg(r32, @selector(setCornerRadius:), 15);
    r34 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_badgeCircle, @selector(layer));
    r35 = DYMsg(r34, @selector(setBorderWidth:), 2.2);
    r36 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r30, @selector(handleBackdropTap), v4, v5);
    r37 = DYMsg(r36, @selector(CGColor));
    r38 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_badgeCircle, @selector(layer));
    r39 = DYMsg(r38, @selector(setBorderColor:), r37);
    r40 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_contentContainer, @selector(addSubview:), ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_badgeCircle);
    r41 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r42 = hook_or_fn_0x41e798(r41, @selector(initWithFrame:), ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_badgeCircle, @selector(handleBackdropTap));
    r43 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r42);
    ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_badgeIcon = r43;
    r44 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_badgeIcon, @selector(setContentMode:), 1);
    r45 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_badgeCircle, @selector(addSubview:), ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_badgeIcon);
    r46 = DYMsg(DYMsg(objc_getClass("DIInsThoughtBubbleView"), @selector(alloc)), @selector(initWithLargeMode:), 1);
    ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_bubbleView = r46;
    r47 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_contentContainer, @selector(addSubview:), ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_bubbleView);
    r48 = DYMsg(objc_getClass("UITextField"), @selector(new));
    ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_textField = r48;
    r49 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_textField, @selector(setDelegate:), r1);
    r50 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r1, @selector(handleBackdropTap));
    r51 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_textField, @selector(setFont:), r50);
    r52 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r50, @selector(handleBackdropTap));
    r53 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_textField, @selector(setTextColor:), r52);
    r54 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r52, @selector(handleBackdropTap), v4, v5);
    r55 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_textField, @selector(setTintColor:), r54);
    r56 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_textField, @selector(setTextAlignment:), 1);
    r57 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_textField, @selector(setReturnKeyType:), 9);
    r58 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_textField, @selector(addTarget:action:forControlEvents:), r1, @selector(handleTextChanged), 0x20000);
    r59 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_bubbleView, @selector(pillView));
    r60 = DYMsg(r59, @selector(addSubview:), ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_textField);
    r61 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_disclaimerRow = r61;
    r62 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_contentContainer, @selector(addSubview:), ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_disclaimerRow);
    r63 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_disclaimerLabel = r63;
    r64 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_disclaimerLabel, @selector(setText:), @"你转发了这条 Reels。");
    r65 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"你转发了这条 Reels。", @selector(handleTextChanged));
    r66 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_disclaimerLabel, @selector(setFont:), r65);
    r67 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r65, @selector(handleTextChanged), 0x20000, v5);
    r68 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_disclaimerLabel, @selector(setTextColor:), r67);
    r69 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_disclaimerRow, @selector(addSubview:), ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_disclaimerLabel);
    r70 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_deleteButton = r70;
    r71 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_deleteButton, @selector(setTitle:forState:), @"删除", 0);
    r72 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r73 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_deleteButton, @selector(setTitleColor:forState:), r72, 0);
    r74 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r72, 0);
    r75 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_deleteButton, @selector(titleLabel));
    r76 = DYMsg(r75, @selector(setFont:), r74);
    r77 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_deleteButton, @selector(addTarget:action:forControlEvents:), r1, @selector(handleDeleteRepost), 64);
    r78 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_disclaimerRow, @selector(addSubview:), ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_deleteButton);
    r79 = DYMsg(objc_getClass("UIScrollView"), @selector(new));
    ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_emojiScrollView = r79;
    r80 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_emojiScrollView, @selector(setShowsHorizontalScrollIndicator:), 0);
    r81 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_emojiScrollView, @selector(setAlwaysBounceHorizontal:), 1);
    r82 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_contentContainer, @selector(addSubview:), ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_emojiScrollView);
    r83 = DYMsg(r1, @selector(buildEmojiButtons));
    r84 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_saveButton = r84;
    r85 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r86 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_saveButton, @selector(setBackgroundColor:), r85);
    r87 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_saveButton, @selector(setTitle:forState:), @"保存", 0);
    r88 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r89 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_saveButton, @selector(setTitleColor:forState:), r88, 0);
    r90 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r88, 0);
    r91 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_saveButton, @selector(titleLabel));
    r92 = DYMsg(r91, @selector(setFont:), r90);
    r93 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_saveButton, @selector(layer));
    r94 = DYMsg(r93, @selector(setCornerRadius:), 19);
    r95 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_saveButton, @selector(layer));
    r96 = DYMsg(r95, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r97 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_saveButton, @selector(addTarget:action:forControlEvents:), r1, @selector(handleSaveTap), 64);
    r98 = DYMsg(((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_contentContainer, @selector(addSubview:), ((DIInsRepostComposerOverlay *)(id)DYVal(r1))->_saveButton);
    r99 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r100 = DYMsg(r99, @selector(addObserver:selector:name:object:), r1, @selector(handleKeyboardFrame:), DYVal(UIKeyboardWillChangeFrameNotification), 0);
    r101 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r102 = DYMsg(r101, @selector(addObserver:selector:name:object:), r1, @selector(handleAvatarUpdated:), @"DIInsCurrentUserAvatarUpdated", 0);

label_0x447214: ;
    return r1;
}

// [0x447238..0x447284]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsRepostComposerOverlay")), @selector(dealloc));
    return;
}

// [0x447284..0x44739c]
- (void)buildEmojiButtons {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard;
    r1 = DYMsg(@[@"😍", @"😭", @"😂", @"❤️", @"😔", @"🥺", @"💔", @"🙏", @"🔥", @"🤣", @"✨", @"👍"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x447388;

label_0x4472bc: ;
    if (@selector(searchChanged) == (*stack_chk_guard)) goto label_0x4472dc;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"😍", @"😭", @"😂", @"❤️", @"😔", @"🥺", @"💔", @"🙏", @"🔥", @"🤣", @"✨", @"👍"]);
    r3 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r4 = DYMsg(r3, @selector(setTag:), (0 + 0x1f4));
    r5 = DYMsg(r3, @selector(setTitle:forState:), @selector(searchChanged)[0], 0);
    r6 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 28);
    r7 = DYMsg(r3, @selector(titleLabel));
    r8 = DYMsg(r7, @selector(setFont:), r6);
    r9 = DYMsg(r3, @selector(addTarget:action:forControlEvents:), self, @selector(handleEmojiTap:), 64);
    r10 = DYMsg(self, @selector(emojiScrollView));
    r11 = DYMsg(r10, @selector(addSubview:), r3);
    if ((0 + 1) < r1) goto label_0x4472c8;
    r12 = DYMsg(@[@"😍", @"😭", @"😂", @"❤️", @"😔", @"🥺", @"💔", @"🙏", @"🔥", @"🤣", @"✨", @"👍"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r12) goto label_0x4472bc;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x447398;
    return;

label_0x447398: ;

label_0x4472c8: ;
label_0x4472dc: ;
label_0x447388: ;
    return;
}

// [0x44739c..0x447410]
- (void)handleAvatarUpdated:(id)handleAvatarUpdated {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(handleAvatarUpdated, @selector(object));
    r2 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, handleAvatarUpdated);
    if (!(r3 & 1)) goto label_0x447404;
    r4 = DYMsg(handleAvatarUpdated, @selector(object));
    r5 = DYMsg(self, @selector(avatarView));
    r6 = DYMsg(r5, @selector(setImage:), r4);

label_0x447404: ;
    return;
}

// [0x447410..0x4474f8]
- (void)handleKeyboardFrame:(id)handleKeyboardFrame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    DYVal v30, v5, v6;
    r1 = DYMsg(handleKeyboardFrame, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardFrameEndUserInfoKey));
    r3 = DYMsg(r2, @selector(CGRectValue));
    r4 = DYMsg(handleKeyboardFrame, @selector(userInfo));
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardAnimationDurationUserInfoKey));
    r6 = DYMsg(r5, @selector(doubleValue));
    r7 = DYMsg(self, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7, v30, DYVal(UIKeyboardAnimationDurationUserInfoKey));
    r9 = DYCallSDK(CGRectGetMinY, r8, v30, DYVal(UIKeyboardAnimationDurationUserInfoKey));
    r10 = DYMsg(self, @selector(setKeyboardHeight:), DYVal(UIKeyboardAnimationDurationUserInfoKey));
    r11 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 4, &local_0x8, 0, v5, v6);
    return;
}

// [0x4474f8..0x4475b0]
- (void)handleTextChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(textField));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(r2, @selector(length));
    if (r3 < 61) goto label_0x447598;
    r4 = DYMsg(self, @selector(textField));
    r5 = DYMsg(r4, @selector(text));
    r6 = DYMsg(r5, @selector(substringToIndex:), 60);
    r7 = DYMsg(self, @selector(textField));
    r8 = DYMsg(r7, @selector(setText:), r6);
    DYMsg(self, @selector(layoutBubbleSizeAnimated:), 1);
    return;

label_0x447598: ;
    return;
}

// [0x4475b0..0x44771c]
- (void)handleEmojiTap:(id)handleEmojiTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x30, local_0x8;
    DYVal v30, v5, v6, v7;
    r1 = DYMsg(handleEmojiTap, @selector(titleForState:), 0);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x4476cc;
    r3 = hook_or_fn_0x45c5d0(r2, v30, 0);
    if (!r3) goto label_0x4475f8;
    r4 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r5 = DYMsg(r4, @selector(impactOccurred));

label_0x4475f8: ;
    r6 = DYMsg(self, @selector(textField));
    r7 = DYMsg(r6, @selector(text));
    r8 = DYMsg(((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), @selector(length));
    if (!r8) goto label_0x447644;
    r9 = hook_or_fn_0x445c98(((r7 == 0) ? DYVal(@"" ) : DYVal(r7)));
    if (!r9) goto label_0x4476dc;

label_0x447644: ;
    r10 = DYMsg(self, @selector(textField));
    r11 = DYMsg(r10, @selector(setText:), r1);
    r12 = DYMsg(self, @selector(layoutBubbleSizeAnimated:), 1);
    r13 = DYCallSDK(CGAffineTransformMakeScale, r12, 1);
    r14 = DYMsg(handleEmojiTap, @selector(setTransform:), &local_0x30);
    r15 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;
    r16 = DYMsg(((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), @selector(length));
    r17 = DYMsg(r1, @selector(length));
    if ((r17 + r16) > 60) goto label_0x44765c;
    r18 = DYMsg(((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), @selector(stringByAppendingString:), r1);
    r19 = DYMsg(objc_getClass("UIView"), @selector(textField));
    r20 = DYMsg(r19, @selector(setText:), r18);
    goto label_0x447658;

label_0x447658: ;
label_0x44765c: ;
label_0x4476cc: ;
label_0x4476dc: ;
    return;
}

// [0x44771c..0x4478d4]
- (void)handleSaveTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x45c5d0(self, v30);
    if (!r1) goto label_0x44774c;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r3 = DYMsg(r2, @selector(impactOccurred));

label_0x44774c: ;
    r4 = DYMsg(self, @selector(textField));
    r5 = DYMsg(r4, @selector(text));
    r6 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r7 = DYMsg(r5, @selector(stringByTrimmingCharactersInSet:), r6);
    r8 = DYMsg(self, @selector(itemID));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x4478b8;
    r10 = DYMsg(r7, @selector(length));
    r11 = hook_or_fn_0x444d60(r10, r6);
    r12 = DYMsg(self, @selector(itemID));
    if (!r10) goto label_0x4477fc;
    r13 = DYMsg(r11, @selector(setObject:forKeyedSubscript:), r7, r12);
    goto label_0x447800;
    r14 = DYMsg(r13, @selector(removeObjectForKey:), r12);
    r15 = DYMsg(g_data_0x890360, @selector(allObjects));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r16) goto label_0x4478b0;

label_0x447834: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x447844;
    r17 = DYCallSDK(objc_enumerationMutation, r15);
    r18 = DYMsg(objc_getClass("DIInsFloatingRepostBubbleView"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r18);
    if (!(r19 & 1)) goto label_0x44789c;
    r20 = DYMsg((*DYVal(v8))[0], @selector(itemID));
    r21 = DYMsg(self, @selector(itemID));
    r22 = DYMsg(r20, @selector(isEqualToString:), r21);
    if (!r22) goto label_0x447898;
    r23 = DYMsg((*DYVal(v8))[0], @selector(refreshContentAnimated:), 1);
    if ((0 + 1) < r16) goto label_0x447838;
    r24 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r24) goto label_0x447834;
    r25 = DYMsg(self, @selector(dismissAnimated));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4478d0;
    return;

label_0x4478d0: ;

label_0x4477fc: ;
label_0x447800: ;
label_0x447838: ;
label_0x447844: ;
label_0x447898: ;
label_0x44789c: ;
label_0x4478b0: ;
label_0x4478b8: ;
    return;
}

// [0x4478d4..0x447928]
- (void)handleDeleteRepost {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x45c5d0(self);
    if (!r1) goto label_0x4478f8;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r3 = DYMsg(r2, @selector(impactOccurred));

label_0x4478f8: ;
    r4 = DYMsg(self, @selector(itemID));
    r5 = DYMsg(self, @selector(dismissAnimated));
    r6 = DYMsg(r4, @selector(length));
    if (!r6) goto label_0x44791c;
    r7 = hook_or_fn_0x444b5c(r4);

label_0x44791c: ;
    return;
}

// [0x447928..0x44798c]
- (void)handleBackdropTap {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(self, @selector(textField));
    r2 = DYMsg(r1, @selector(isFirstResponder));
    if (!r2) goto label_0x44797c;
    r3 = DYMsg(self, @selector(textField));
    r4 = DYMsg(r3, @selector(resignFirstResponder));
    return;

label_0x44797c: ;
    DYMsg(v0, @selector(dismissAnimated));
    return;
}

// [0x44798c..0x4479a4]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = DYMsg(textFieldShouldReturn, @selector(resignFirstResponder));
    return 1;
}

// [0x4479a4..0x447ca8]
- (void)layoutBubbleSizeAnimated:(BOOL)layoutBubbleSizeAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x58, local_0x60, local_0x8;
    DYVal stack_chk_guard, v0, v2, v3, v30, v5, v6, v7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30, layoutBubbleSizeAnimated);
    r3 = DYMsg(self, @selector(textField));
    r4 = DYMsg(r3, @selector(text));
    r5 = DYMsg(r4, @selector(length));
    r6 = DYMsg(self, @selector(textField));
    if (!r5) goto label_0x447a24;
    r7 = DYMsg(r6, @selector(text));
    goto label_0x447a44;

label_0x447a24: ;
    r8 = DYMsg(v0, @selector(placeholder));
    r9 = DYMsg(self, @selector(textField));
    r10 = DYMsg(r9, @selector(text));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x447aac;
    r12 = DYMsg(self, @selector(textField));
    r13 = DYMsg(r12, @selector(text));
    r14 = hook_or_fn_0x445c98(r13);
    goto label_0x447ab0;

label_0x447aac: ;
    if (!0) goto label_0x447ad8;
    r15 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 22);
    goto label_0x447aec;
    r16 = DYMsg(r15, @selector(systemFontOfSize:weight:), v2, v3);
    r17 = DYMsg(self, @selector(textField));
    r18 = DYMsg(r17, @selector(setFont:), r16);
    r19 = DYMsg(self, @selector(textField));
    r20 = DYMsg(r19, @selector(font));
    r21 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x60, &local_0x58, 1);
    r22 = DYMsg(((r8 == 0) ? DYVal(@"分享表情..." ) : DYVal(r8)), @selector(sizeWithAttributes:), r21);
    r23 = DYMsg(self, @selector(avatarView));
    r24 = DYMsg(r23, @selector(frame));
    r25 = DYCallSDK(CGRectGetMinY, r24, r21, &local_0x58);
    if (!layoutBubbleSizeAnimated) goto label_0x447c18;
    r26 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    goto label_0x447c7c;

label_0x447c18: ;
    r27 = DYMsg(self, @selector(bubbleView));
    r28 = DYMsg(r27, @selector(setFrame:), CGRectMake(d0, d1, d2, 56));
    r29 = DYMsg(self, @selector(bubbleView));
    r30 = DYMsg(r29, @selector(layoutIfNeeded));
    r31 = DYMsg(self, @selector(textField));
    r32 = DYMsg(r31, @selector(setFrame:), CGRectMake(14, 0.0, d2, 42));
    if (stack_chk_guard != stack_chk_guard) goto label_0x447ca4;
    return;

label_0x447ca4: ;

label_0x447a44: ;
label_0x447ab0: ;
label_0x447ad8: ;
label_0x447aec: ;
label_0x447c7c: ;
    return;
}

// [0x447ca8..0x44807c]
- (void)layoutComposerWidgets {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v30, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYMsg(self, @selector(backdropView));
    r3 = DYMsg(r2, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r4 = DYMsg(self, @selector(contentContainer));
    r5 = DYMsg(r4, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r6 = DYCallSDK(CGRectGetWidth, r4, v30);
    r7 = DYCallSDK(CGRectGetHeight, r6, v30);
    r8 = DYMsg(self, @selector(safeAreaInsets));
    r9 = DYMsg(self, @selector(keyboardHeight));
    if (d0 <= 0.0) goto label_0x447d38;
    r10 = DYMsg(self, @selector(keyboardHeight));
    goto label_0x447d50;

label_0x447d38: ;

label_0x447d50: ;
    r11 = DYMsg(self, @selector(saveButton));
    r12 = DYMsg(r11, @selector(setFrame:), CGRectMake(16, -38, d2, 38));
    r13 = DYMsg(self, @selector(saveButton));
    r14 = DYMsg(r13, @selector(layer));
    r15 = DYMsg(r14, @selector(setCornerRadius:), 19);
    r16 = DYMsg(self, @selector(emojiScrollView));
    r17 = DYMsg(r16, @selector(setFrame:), CGRectMake(4, -4, d2, 48));
    r18 = DYMsg(self, @selector(emojiScrollView));
    r19 = DYMsg(r18, @selector(subviews));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r20) goto label_0x447ea4;

label_0x447e48: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4048000000000000)))) goto label_0x447e58;
    r21 = DYCallSDK(objc_enumerationMutation, r19);
    r22 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r22);
    if (!(r23 & 1)) goto label_0x447e88;
    r24 = DYMsg((*DYVal(v8))[0], @selector(setFrame:), CGRectMake((d10 * d0), 0.0, d2, 48));
    if ((0 + 1) < r20) goto label_0x447e4c;
    r25 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r25) goto label_0x447e48;
    goto label_0x447ea8;

label_0x447ea4: ;
    r26 = DYMsg(self, @selector(emojiScrollView));
    r27 = DYMsg(r26, @selector(setContentSize:), v2);
    r28 = DYMsg(self, @selector(disclaimerLabel));
    r29 = DYMsg(r28, @selector(sizeToFit));
    r30 = DYMsg(self, @selector(disclaimerLabel));
    r31 = DYMsg(r30, @selector(bounds));
    r32 = DYCallSDK(CGRectGetWidth, r31);
    r33 = DYMsg(self, @selector(disclaimerRow));
    r34 = DYMsg(r33, @selector(setFrame:), CGRectMake((d8 - (((d10 * 0.0) + d11) + 44)), 0.5, d2, d3));
    r35 = DYMsg(self, @selector(disclaimerLabel));
    r36 = DYMsg(r35, @selector(setFrame:), CGRectMake(0.0, 10, d2, 18));
    r37 = DYMsg(self, @selector(deleteButton));
    r38 = DYMsg(r37, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 18));
    r39 = DYMsg(self, @selector(avatarView));
    r40 = DYMsg(r39, @selector(setFrame:), CGRectMake((d8 + -100), 0.5, 100, 18));
    r41 = DYMsg(self, @selector(avatarView));
    r42 = DYMsg(r41, @selector(frame));
    r43 = DYCallSDK(CGRectGetMaxX, r42);
    r44 = DYMsg(self, @selector(avatarView));
    r45 = DYMsg(r44, @selector(frame));
    r46 = DYCallSDK(CGRectGetMaxY, r45);
    r47 = DYMsg(self, @selector(badgeCircle));
    r48 = DYMsg(r47, @selector(setFrame:), CGRectMake((d8 + -100), 0.5, 30, 30));
    r49 = DYMsg(self, @selector(badgeIcon));
    r50 = DYMsg(r49, @selector(setFrame:), CGRectMake(6, 6, 18, 18));
    r51 = DYMsg(self, @selector(layoutBubbleSizeAnimated:), 0);
    if (stack_chk_guard != 0xc040000000000000) goto label_0x448078;
    return;

label_0x448078: ;

label_0x447e4c: ;
label_0x447e58: ;
label_0x447e88: ;
label_0x447ea8: ;
    return;
}

// [0x44807c..0x4480b8]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsRepostComposerOverlay")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(layoutComposerWidgets));
    return;
}

// [0x4480b8..0x448328]
- (void)presentInWindow:(id)presentInWindow itemID:(id)itemID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x30, local_0x8;
    DYVal stack_chk_guard, v29, v30, v5, v6, v7;
    double d2 = 0.0, d3 = 0.0;
    if (!presentInWindow) goto label_0x44830c;
    r1 = DYMsg(itemID, @selector(length));
    if (!r1) goto label_0x44830c;
    r2 = DYMsg(self, @selector(setItemID:), itemID);
    r3 = DYMsg(self, @selector(setKeyboardHeight:), itemID);
    r4 = hook_or_fn_0x445f08(r3, v30, itemID, itemID);
    r5 = DYMsg(self, @selector(avatarView));
    r6 = DYMsg(r5, @selector(setImage:), r4);
    r7 = hook_or_fn_0x445f44(0, v30, r4, itemID);
    r8 = hook_or_fn_0x445dd0(itemID, v30, r4, itemID);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r4, itemID);
    r10 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r4, itemID);
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x68), (v29 - 0x78), 2);
    r12 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r8, r11);
    r13 = DYMsg(self, @selector(textField));
    r14 = DYMsg(r13, @selector(setAttributedPlaceholder:), r12);
    r15 = hook_or_fn_0x445c44(itemID, v30, r12, r11);
    r16 = DYMsg(self, @selector(textField));
    r17 = DYMsg(r16, @selector(setText:), ((r15 == 0) ? DYVal(@"" ) : DYVal(r15)));
    r18 = DYMsg(presentInWindow, @selector(bounds));
    r19 = DYMsg(self, @selector(setFrame:), CGRectMake(16, DYVal(UIFontWeightMedium), d2, d3));
    r20 = DYMsg(self, @selector(superview));
    if (r20 == presentInWindow) goto label_0x448254;
    r21 = DYMsg(presentInWindow, @selector(addSubview:), self);
    r22 = DYMsg(presentInWindow, @selector(bringSubviewToFront:), self);
    r23 = DYMsg(self, @selector(setNeedsLayout));
    r24 = DYMsg(self, @selector(layoutIfNeeded));
    r25 = DYMsg(self, @selector(backdropView));
    r26 = DYMsg(r25, @selector(setAlpha:), 0.0);
    r27 = DYMsg(self, @selector(contentContainer));
    r28 = DYMsg(r27, @selector(setAlpha:), 0.0);
    r29 = DYCallSDK(CGAffineTransformMakeTranslation, r27, v30, self, r11);
    r30 = DYMsg(self, @selector(contentContainer));
    r31 = DYMsg(r30, @selector(setTransform:), &local_0x30);
    r32 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    if (stack_chk_guard != 0x5c0000) goto label_0x448324;
    return;

label_0x448324: ;

label_0x448254: ;
label_0x44830c: ;
    return;
}

// [0x448328..0x448394]
- (void)dismissAnimated {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    DYVal v5, v6;
    r1 = DYMsg(self, @selector(textField));
    r2 = DYMsg(r1, @selector(resignFirstResponder));
    r3 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10000, &local_0x28, &local_0x0, v5, v6);
    return;
}

// [0x448394..0x4483a0]
- (id)itemID {
    return self->_itemID;
}

// [0x4483a0..0x4483ac]
- (void)setItemID:(id)itemID {
    self->_itemID = itemID;
    return;
}

// [0x4483ac..0x4483b8]
- (id)backdropView {
    return self->_backdropView;
}

// [0x4483b8..0x4483e4]
- (void)setBackdropView:(id)backdropView {
    self->_backdropView = backdropView;
    return;
}

// [0x4483e4..0x4483f0]
- (id)contentContainer {
    return self->_contentContainer;
}

// [0x4483f0..0x44841c]
- (void)setContentContainer:(id)contentContainer {
    self->_contentContainer = contentContainer;
    return;
}

// [0x44841c..0x448428]
- (id)avatarView {
    return self->_avatarView;
}

// [0x448428..0x448454]
- (void)setAvatarView:(id)avatarView {
    self->_avatarView = avatarView;
    return;
}

// [0x448454..0x448460]
- (id)badgeCircle {
    return self->_badgeCircle;
}

// [0x448460..0x44848c]
- (void)setBadgeCircle:(id)badgeCircle {
    self->_badgeCircle = badgeCircle;
    return;
}

// [0x44848c..0x448498]
- (id)badgeIcon {
    return self->_badgeIcon;
}

// [0x448498..0x4484c4]
- (void)setBadgeIcon:(id)badgeIcon {
    self->_badgeIcon = badgeIcon;
    return;
}

// [0x4484c4..0x4484d0]
- (id)bubbleView {
    return self->_bubbleView;
}

// [0x4484d0..0x4484fc]
- (void)setBubbleView:(id)bubbleView {
    self->_bubbleView = bubbleView;
    return;
}

// [0x4484fc..0x448508]
- (id)textField {
    return self->_textField;
}

// [0x448508..0x448534]
- (void)setTextField:(id)textField {
    self->_textField = textField;
    return;
}

// [0x448534..0x448540]
- (id)disclaimerRow {
    return self->_disclaimerRow;
}

// [0x448540..0x44856c]
- (void)setDisclaimerRow:(id)disclaimerRow {
    self->_disclaimerRow = disclaimerRow;
    return;
}

// [0x44856c..0x448578]
- (id)disclaimerLabel {
    return self->_disclaimerLabel;
}

// [0x448578..0x4485a4]
- (void)setDisclaimerLabel:(id)disclaimerLabel {
    self->_disclaimerLabel = disclaimerLabel;
    return;
}

// [0x4485a4..0x4485b0]
- (id)deleteButton {
    return self->_deleteButton;
}

// [0x4485b0..0x4485dc]
- (void)setDeleteButton:(id)deleteButton {
    self->_deleteButton = deleteButton;
    return;
}

// [0x4485dc..0x4485e8]
- (id)emojiScrollView {
    return self->_emojiScrollView;
}

// [0x4485e8..0x448614]
- (void)setEmojiScrollView:(id)emojiScrollView {
    self->_emojiScrollView = emojiScrollView;
    return;
}

// [0x448614..0x448620]
- (id)saveButton {
    return self->_saveButton;
}

// [0x448620..0x44864c]
- (void)setSaveButton:(id)saveButton {
    self->_saveButton = saveButton;
    return;
}

// [0x44864c..0x448658]
- (double)keyboardHeight {
    return self->_keyboardHeight;
}

// [0x448658..0x448664]
- (void)setKeyboardHeight:(double)keyboardHeight {
    self->_keyboardHeight = keyboardHeight;
    return;
}


@end
