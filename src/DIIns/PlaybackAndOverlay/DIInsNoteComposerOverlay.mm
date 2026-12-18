// ============================================================================
//  DIInsNoteComposerOverlay.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsNoteComposerOverlay : UIView <UITextViewDelegate>
//  Layout    : Binary Class @ 0x888428 | Instance Size: 168 bytes
//  Members   : 20 ivars, 24 properties, 59 methods, 14 helper/hook funcs
//  Pref Keys : DYInsStyleProfileNoteAud, DYInsStyleProfileNoteLoc, DYInsStyleProfileNoteMusic, DYInsStyleProfileNoteStyle, DYInsStyleProfileNoteText
//  Class Refs: DIInsIconicNoteBubbleView, NSCharacterSet, NSDictionary, NSMutableArray, NSNotificationCenter, NSString, NSUserDefaults, UIAlertAction (+14 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x42a658..0x42a680]
DYVal hook_or_fn_0x42a658(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYCallSDK(CGAffineTransformMakeTranslation, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x42a680..0x42a6c8]
DYVal hook_or_fn_0x42a680(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
    if (g_data_0x88bc98 != arg0[0x20]) goto label_0x42a6ac;
    g_data_0x88bc98 = 0;

label_0x42a6ac: ;
    if (!arg0[0x28]) goto label_0x42a6c0;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10]);

label_0x42a6c0: ;
    return v0;
}

// [0x42a6c8..0x42a6ec]
DYVal hook_or_fn_0x42a6c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x42a6ec..0x42a718]
DYVal hook_or_fn_0x42a6ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(textView));
    r2 = DYMsg(r1, @selector(becomeFirstResponder));
    return r1;
}

// [0x42a718..0x42a730]
DYVal hook_or_fn_0x42a718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x42a72c;
    return (arg0[0x20][0x10])(arg0[0x20], 1, arg0[0x20][0x10], arg3);

label_0x42a72c: ;
    return v0;
}

// [0x42a730..0x42a764]
DYVal hook_or_fn_0x42a730(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!arg0[0x28]) goto label_0x42a74c;
    return (arg0[0x28][0x10])(arg0[0x28], 0, arg2, arg3);

label_0x42a74c: ;
    return hook_or_fn_0x42711c(arg0[0x20], @"便签已分享");
}

// [0x42a764..0x42a7a4]
DYVal hook_or_fn_0x42a764(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setLocationText:), arg1);
    r2 = DYMsg(*(arg0 + 0x20), @selector(applyThemeAndState));
    return *(arg0 + 0x20);
}

// [0x42a7a4..0x42a7e4]
DYVal hook_or_fn_0x42a7a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setMusicText:), arg1);
    r2 = DYMsg(*(arg0 + 0x20), @selector(applyThemeAndState));
    return *(arg0 + 0x20);
}

// [0x42a7e4..0x42a818]
DYVal hook_or_fn_0x42a7e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), arg0[0x20]);
    r2 = DYMsg(arg1, @selector(setText:), arg0[0x28]);
    r3 = DYMsg(arg1, @selector(setClearButtonMode:), 1);
    return arg1;
}

// [0x42a818..0x42a834]
DYVal hook_or_fn_0x42a818(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x42a830;
    return (arg0[0x20][0x10])(arg0[0x20], @"", arg0[0x20][0x10], arg3);

label_0x42a830: ;
    return v0;
}

// [0x42a834..0x42a8d0] // Refs: NSCharacterSet
DYVal hook_or_fn_0x42a834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    if (!arg0[0x28]) goto label_0x42a8c4;
    return (arg0[0x28][0x10])(arg0[0x28], ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), r4, arg3);

label_0x42a8c4: ;
    return r5;
}

// [0x42a8d0..0x42a900]
DYVal hook_or_fn_0x42a8d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(bubbleBg));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x42a900..0x42a9d8] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat, UIScreen
DYVal hook_or_fn_0x42a900(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    DYVal v30;
    r1 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r2 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r3 = DYMsg(r2, @selector(scale));
    r4 = DYMsg(r1, @selector(setScale:), v30);
    r5 = DYMsg(r1, @selector(setOpaque:), 0);
    r6 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r1, arg3);
    r7 = DYMsg(r6, @selector(imageWithActions:), &local_0x8);
    return r7;
}

// [0x42a9d8..0x42ad08] // Refs: UIColor
DYVal hook_or_fn_0x42a9d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0, v2, v3, v30, v4, v5;
    if (!(arg1 & 1)) goto label_0x42aa64;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v30);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    goto label_0x42aad0;

label_0x42aa64: ;
    r4 = DYMsg(v0, @selector(whiteColor));
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x42aad0: ;
    if (arg0 == 3) goto label_0x42ab34;
    if (arg0 == 2) goto label_0x42ab10;
    if (arg0 != 1) goto label_0x42acdc;
    if (!arg1) goto label_0x42ac40;
    goto label_0x42ac58;

label_0x42ab10: ;
    if (!arg1) goto label_0x42ab58;
    goto label_0x42ab6c;

label_0x42ab34: ;
    if (!arg1) goto label_0x42abcc;
    goto label_0x42abe0;

label_0x42ab58: ;

label_0x42ab6c: ;
    r7 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    if (!(arg1 & 1)) goto label_0x42aba8;
    goto label_0x42ac90;

label_0x42aba8: ;
    goto label_0x42acb8;

label_0x42abcc: ;

label_0x42abe0: ;
    r8 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    if (!(arg1 & 1)) goto label_0x42ac20;
    goto label_0x42acb8;

label_0x42ac20: ;
    goto label_0x42acb8;

label_0x42ac40: ;

label_0x42ac58: ;
    r9 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    if (!(arg1 & 1)) goto label_0x42ac98;

label_0x42ac90: ;
    goto label_0x42acb8;

label_0x42ac98: ;

label_0x42acb8: ;
    r10 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    *arg2 = r9;
    *arg3 = r10;
    *v4 = v0;
    return r9;

label_0x42acdc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsNoteComposerOverlay

@implementation DIInsNoteComposerOverlay

// [0x427fa0..0x42880c]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143;
    DYVal local_0x0;
    DYVal v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsNoteComposerOverlay")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x4287f0;
    r2 = DYMsg(r1, @selector(setAutoresizingMask:), 18);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x42b190);
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_closeBtn = r5;
    r6 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_closeBtn, @selector(layer));
    r7 = DYMsg(r6, @selector(setCornerRadius:), 22);
    r8 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_closeBtn, @selector(layer));
    r9 = DYMsg(r8, @selector(setBorderWidth:), 0.6);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r11 = DYMsg(r10, @selector(CGColor));
    r12 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_closeBtn, @selector(layer));
    r13 = DYMsg(r12, @selector(setShadowColor:), r11);
    r14 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_closeBtn, @selector(layer));
    r15 = DYMsg(r14, @selector(setShadowOpacity:), r11);
    r16 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_closeBtn, @selector(layer));
    r17 = DYMsg(r16, @selector(setShadowRadius:), r11);
    r18 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_closeBtn, @selector(layer));
    r19 = DYMsg(r18, @selector(setShadowOffset:), r11);
    r20 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_closeBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleClose), 64);
    r21 = DYMsg(r1, @selector(addSubview:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_closeBtn);
    r22 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_deleteNoteBtn = r22;
    r23 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_deleteNoteBtn, @selector(setTitle:forState:), @"删除便签", 0);
    r24 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r25 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_deleteNoteBtn, @selector(setTitleColor:forState:), r24, 0);
    r26 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r24, 0);
    r27 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_deleteNoteBtn, @selector(titleLabel));
    r28 = DYMsg(r27, @selector(setFont:), r26);
    r29 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_deleteNoteBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleDeleteNote), 64);
    r30 = DYMsg(r1, @selector(addSubview:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_deleteNoteBtn);
    r31 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_centerStage = r31;
    r32 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r33 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_centerStage, @selector(setBackgroundColor:), r32);
    r34 = DYMsg(r1, @selector(addSubview:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_centerStage);
    r35 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_avatarView = r35;
    r36 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_avatarView, @selector(setContentMode:), 2);
    r37 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_avatarView, @selector(setClipsToBounds:), 1);
    r38 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r39 = DYMsg(r38, @selector(setCornerRadius:), 48);
    r40 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r41 = DYMsg(r40, @selector(setBorderWidth:), 0.5);
    r42 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, @selector(handleDeleteNote));
    r43 = DYMsg(r42, @selector(CGColor));
    r44 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r45 = DYMsg(r44, @selector(setBorderColor:), r43);
    r46 = hook_or_fn_0x445f08(r42, @selector(initWithFrame:), r43, @selector(handleDeleteNote));
    r47 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_avatarView, @selector(setImage:), r46);
    r48 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_centerStage, @selector(addSubview:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_avatarView);
    r49 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_styleBadgeBtn = r49;
    r50 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_styleBadgeBtn, @selector(layer));
    r51 = DYMsg(r50, @selector(setCornerRadius:), 13);
    r52 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_styleBadgeBtn, @selector(layer));
    r53 = DYMsg(r52, @selector(setBorderWidth:), 1);
    r54 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r55 = hook_or_fn_0x42a900(@"palette", r54, 0, @selector(handleDeleteNote));
    r56 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_styleBadgeBtn, @selector(setImage:forState:), r55, 0);
    r57 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_styleBadgeBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleCycleStyle), 64);
    r58 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_centerStage, @selector(addSubview:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_styleBadgeBtn);
    r59 = DYMsg(DYMsg(objc_getClass("DIInsIconicNoteBubbleView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, 0.22, d2, d3));
    ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_bubbleBg = r59;
    r60 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_bubbleBg, @selector(setCornerRadiusPt:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_styleBadgeBtn);
    r61 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_centerStage, @selector(addSubview:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_bubbleBg);
    r62 = DYMsg(objc_getClass("UITextView"), @selector(new));
    ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_textView = r62;
    r63 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_textView, @selector(setDelegate:), r1);
    r64 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r65 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_textView, @selector(setBackgroundColor:), r64);
    r66 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r64, @selector(handleCycleStyle));
    r67 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_textView, @selector(setFont:), r66);
    r68 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_textView, @selector(setTextAlignment:), 1);
    r69 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(handleCycleStyle), 64, v5);
    r70 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_textView, @selector(setTintColor:), r69);
    r71 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_textView, @selector(setScrollEnabled:), 0);
    r72 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_textView, @selector(setTextContainerInset:), 0);
    r73 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_textView, @selector(textContainer));
    r74 = DYMsg(r73, @selector(setLineFragmentPadding:), 0);
    r75 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_bubbleBg, @selector(addSubview:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_textView);
    r76 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_placeholderLabel = r76;
    r77 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_textView, @selector(handleCycleStyle));
    r78 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_placeholderLabel, @selector(setFont:), r77);
    r79 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_placeholderLabel, @selector(setTextAlignment:), 1);
    r80 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_placeholderLabel, @selector(setUserInteractionEnabled:), 0);
    r81 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_bubbleBg, @selector(addSubview:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_placeholderLabel);
    r82 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_attachPreviewLabel = r82;
    r83 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_placeholderLabel, @selector(handleCycleStyle));
    r84 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_attachPreviewLabel, @selector(setFont:), r83);
    r85 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_attachPreviewLabel, @selector(setTextAlignment:), 1);
    r86 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_attachPreviewLabel, @selector(setLineBreakMode:), 4);
    r87 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_attachPreviewLabel, @selector(setUserInteractionEnabled:), 0);
    r88 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_bubbleBg, @selector(addSubview:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_attachPreviewLabel);
    r89 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_musicBtn = r89;
    r90 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_musicBtn, @selector(layer));
    r91 = DYMsg(r90, @selector(setCornerRadius:), 12);
    r92 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_musicBtn, @selector(layer));
    r93 = DYMsg(r92, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r94 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_musicBtn, @selector(layer));
    r95 = DYMsg(r94, @selector(setBorderWidth:), 1);
    r96 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), DYVal(kCACornerCurveContinuous), @selector(handleCycleStyle), 64, v5);
    r97 = hook_or_fn_0x42a900(@"music", r96, DYVal(kCACornerCurveContinuous), @selector(handleCycleStyle));
    r98 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_musicBtn, @selector(setImage:forState:), r97, 0);
    r99 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_musicBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleMusicTap), 64);
    r100 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_centerStage, @selector(addSubview:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_musicBtn);
    r101 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_locationBtn = r101;
    r102 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_locationBtn, @selector(layer));
    r103 = DYMsg(r102, @selector(setCornerRadius:), 12);
    r104 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_locationBtn, @selector(layer));
    r105 = DYMsg(r104, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r106 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_locationBtn, @selector(layer));
    r107 = DYMsg(r106, @selector(setBorderWidth:), 1);
    r108 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), DYVal(kCACornerCurveContinuous), @selector(handleMusicTap), 64, v5);
    r109 = hook_or_fn_0x42a900(@"location", r108, DYVal(kCACornerCurveContinuous), @selector(handleMusicTap));
    r110 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_locationBtn, @selector(setImage:forState:), r109, 0);
    r111 = DYCallSDK(CGAffineTransformMakeRotation, r108, r108, r109, 0);
    r112 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_locationBtn, @selector(setTransform:), &local_0x0);
    r113 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_locationBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleLocationTap), 64);
    r114 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_centerStage, @selector(addSubview:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_locationBtn);
    r115 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_bottomBar = r115;
    r116 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r117 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_bottomBar, @selector(setBackgroundColor:), r116);
    r118 = DYMsg(r1, @selector(addSubview:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_bottomBar);
    r119 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_audienceBtn = r119;
    r120 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, @selector(handleLocationTap));
    r121 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_audienceBtn, @selector(titleLabel));
    r122 = DYMsg(r121, @selector(setFont:), r120);
    r123 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_audienceBtn, @selector(setContentHorizontalAlignment:), 1);
    r124 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_audienceBtn, @selector(setImageEdgeInsets:), 1);
    r125 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_audienceBtn, @selector(setTitleEdgeInsets:), 1);
    r126 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_audienceBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleAudienceTap), 64);
    r127 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_bottomBar, @selector(addSubview:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_audienceBtn);
    r128 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_shareBtn = r128;
    r129 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_shareBtn, @selector(setTitle:forState:), @"分享", 0);
    r130 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"分享", 0);
    r131 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_shareBtn, @selector(titleLabel));
    r132 = DYMsg(r131, @selector(setFont:), r130);
    r133 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_shareBtn, @selector(layer));
    r134 = DYMsg(r133, @selector(setCornerRadius:), 20);
    r135 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_shareBtn, @selector(layer));
    r136 = DYMsg(r135, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r137 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_shareBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleShareTap), 64);
    r138 = DYMsg(((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_bottomBar, @selector(addSubview:), ((DIInsNoteComposerOverlay *)(id)DYVal(r1))->_shareBtn);
    r139 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleBackgroundTap));
    r140 = DYMsg(r139, @selector(setCancelsTouchesInView:), 0);
    r141 = DYMsg(r1, @selector(addGestureRecognizer:), r139);
    r142 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r143 = DYMsg(r142, @selector(addObserver:selector:name:object:), r1, @selector(handleKeyboard:), DYVal(UIKeyboardWillChangeFrameNotification), 0);

label_0x4287f0: ;
    return r1;
}

// [0x42880c..0x428858]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsNoteComposerOverlay")), @selector(dealloc));
    return;
}

// [0x428858..0x428884]
- (void)handleBackgroundTap {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(textView));
    r2 = DYMsg(r1, @selector(resignFirstResponder));
    return;
}

// [0x428884..0x42896c]
- (void)handleKeyboard:(id)handleKeyboard {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    DYVal v3, v30;
    r1 = DYMsg(handleKeyboard, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardFrameEndUserInfoKey));
    r3 = DYMsg(r2, @selector(CGRectValue));
    r4 = DYMsg(handleKeyboard, @selector(userInfo));
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardAnimationDurationUserInfoKey));
    r6 = DYMsg(r5, @selector(doubleValue));
    r7 = DYMsg(self, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7, v30, DYVal(UIKeyboardAnimationDurationUserInfoKey));
    r9 = DYCallSDK(CGRectGetMinY, r8, v30, DYVal(UIKeyboardAnimationDurationUserInfoKey));
    r10 = DYMsg(self, @selector(setKeyboardHeight:), DYVal(UIKeyboardAnimationDurationUserInfoKey));
    r11 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
    return;
}

// [0x42896c..0x42920c]
- (void)applyThemeAndState {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111;
    DYVal local_0x30, local_0x38;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(self, @selector(traitCollection));
    r2 = DYMsg(r1, @selector(userInterfaceStyle));
    if (r2 != 2) goto label_0x428a2c;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x428aa0;

label_0x428a2c: ;
    r7 = DYMsg(v0, @selector(whiteColor));
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));

label_0x428aa0: ;
    r11 = DYMsg(self, @selector(setBackgroundColor:), r7);
    r12 = DYMsg(self, @selector(closeBtn));
    r13 = DYMsg(r12, @selector(setBackgroundColor:), v0);
    r14 = DYMsg(r9, @selector(CGColor));
    r15 = DYMsg(self, @selector(closeBtn));
    r16 = DYMsg(r15, @selector(layer));
    r17 = DYMsg(r16, @selector(setBorderColor:), r14);
    r18 = DYMsg(self, @selector(closeBtn));
    r19 = hook_or_fn_0x42a900(@"close", r8, r14);
    r20 = DYMsg(r18, @selector(setImage:forState:), r19, 0);
    r21 = DYMsg(self, @selector(styleBadgeBtn));
    r22 = DYMsg(r21, @selector(setBackgroundColor:), v0);
    r23 = DYMsg(r9, @selector(CGColor));
    r24 = DYMsg(self, @selector(styleBadgeBtn));
    r25 = DYMsg(r24, @selector(layer));
    r26 = DYMsg(r25, @selector(setBorderColor:), r23);
    r27 = DYMsg(self, @selector(musicText));
    r28 = DYMsg(r27, @selector(length));
    if (!r28) goto label_0x428bdc;
    r29 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r23, 0, v4, v5);
    goto label_0x428be0;

label_0x428bdc: ;

label_0x428be0: ;
    r30 = DYMsg(self, @selector(musicBtn));
    r31 = DYMsg(r30, @selector(setBackgroundColor:), v0);
    if (!r28) goto label_0x428c08;
    r32 = DYMsg(self, @selector(musicText));
    r33 = DYMsg(r32, @selector(length));
    if (!r33) goto label_0x428c50;
    r34 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v0, v3, v4, v5);
    goto label_0x428c54;

label_0x428c50: ;
    r35 = DYMsg(r9, @selector(CGColor));
    r36 = DYMsg(self, @selector(musicBtn));
    r37 = DYMsg(r36, @selector(layer));
    r38 = DYMsg(r37, @selector(setBorderColor:), r35);
    if (!r33) goto label_0x428c94;
    r39 = DYMsg(self, @selector(locationText));
    r40 = DYMsg(r39, @selector(length));
    if (!r40) goto label_0x428ce4;
    r41 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r35, v3, v4, v5);
    goto label_0x428ce8;

label_0x428ce4: ;

label_0x428ce8: ;
    r42 = DYMsg(self, @selector(locationBtn));
    r43 = DYMsg(r42, @selector(setBackgroundColor:), v0);
    if (!r40) goto label_0x428d0c;
    r44 = DYMsg(self, @selector(locationText));
    r45 = DYMsg(r44, @selector(length));
    if (!r45) goto label_0x428d54;
    r46 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v0, v3, v4, v5);
    goto label_0x428d58;

label_0x428d54: ;
    r47 = DYMsg(r9, @selector(CGColor));
    r48 = DYMsg(self, @selector(locationBtn));
    r49 = DYMsg(r48, @selector(layer));
    r50 = DYMsg(r49, @selector(setBorderColor:), r47);
    if (!r45) goto label_0x428d98;

label_0x428d98: ;
    r51 = DYMsg(self, @selector(selectedStyle));
    r52 = hook_or_fn_0x42a9d8(r51, (r2 == 2), &local_0x38, &local_0x30);
    r53 = DYMsg(self, @selector(bubbleBg));
    r54 = DYMsg(r53, @selector(applyFillColor:dark:), 0x5c0000, (r2 == 2));
    r55 = DYMsg(self, @selector(textView));
    r56 = DYMsg(r55, @selector(setTextColor:), r45);
    r57 = DYMsg(self, @selector(placeholderLabel));
    r58 = DYMsg(r57, @selector(setTextColor:), r44);
    r59 = DYMsg(self, @selector(attachPreviewLabel));
    r60 = DYMsg(r59, @selector(setTextColor:), r44);
    r61 = DYMsg(self, @selector(audienceIndex));
    r62 = DYMsg(@[@"与好友分享  ›", @"与挚友分享  ›", @"仅自己可见  ›"], @selector(count));
    r63 = DYMsg(@[@"与好友分享  ›", @"与挚友分享  ›", @"仅自己可见  ›"], @selector(objectAtIndexedSubscript:), r44);
    r64 = DYMsg(self, @selector(audienceBtn));
    r65 = hook_or_fn_0x42a900(@"friends_small", r8, r44, (r2 == 2));
    r66 = DYMsg(r64, @selector(setImage:forState:), r65, 0);
    r67 = DYMsg(self, @selector(audienceBtn));
    r68 = DYMsg(r67, @selector(setTitle:forState:), r63, 0);
    r69 = DYMsg(self, @selector(audienceBtn));
    r70 = DYMsg(r69, @selector(setTitleColor:forState:), r8, 0);
    r71 = DYMsg(self, @selector(textView));
    r72 = DYMsg(r71, @selector(text));
    r73 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r74 = DYMsg(r72, @selector(stringByTrimmingCharactersInSet:), r73);
    r75 = DYMsg(r74, @selector(length));
    if (!r75) goto label_0x428f4c;
    goto label_0x428f8c;

label_0x428f4c: ;
    r76 = DYMsg(self, @selector(musicText));
    r77 = DYMsg(r76, @selector(length));
    if (!r77) goto label_0x428f6c;
    goto label_0x428f88;

label_0x428f6c: ;
    r78 = DYMsg(self, @selector(locationText));
    r79 = DYMsg(r78, @selector(length));

label_0x428f8c: ;
    r80 = DYMsg(self, @selector(textView));
    r81 = DYMsg(r80, @selector(text));
    r82 = DYMsg(r81, @selector(length));
    r83 = DYMsg(self, @selector(placeholderLabel));
    r84 = DYMsg(r83, @selector(setHidden:), (r82 != 0));
    r85 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r86 = DYMsg(self, @selector(musicText));
    r87 = DYMsg(r86, @selector(length));
    if (!r87) goto label_0x429044;
    r88 = DYMsg(self, @selector(musicText));
    r89 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"🎵 %@");
    r90 = DYMsg(r85, @selector(addObject:), r89);

label_0x429044: ;
    r91 = DYMsg(self, @selector(locationText));
    r92 = DYMsg(r91, @selector(length));
    if (!r92) goto label_0x42909c;
    r93 = DYMsg(self, @selector(locationText));
    r94 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"📍 %@");
    r95 = DYMsg(r85, @selector(addObject:), r94);

label_0x42909c: ;
    r96 = DYMsg(r85, @selector(componentsJoinedByString:), @" · ");
    r97 = DYMsg(self, @selector(attachPreviewLabel));
    r98 = DYMsg(r97, @selector(setText:), r96);
    r99 = DYMsg(r85, @selector(count));
    r100 = DYMsg(self, @selector(attachPreviewLabel));
    r101 = DYMsg(r100, @selector(setHidden:), (r99 == 0));
    r102 = DYMsg(self, @selector(shareBtn));
    r103 = DYMsg(r102, @selector(setEnabled:), (r79 != 0));
    if (!(r79 != 0)) goto label_0x429130;
    goto label_0x429144;

label_0x429130: ;

label_0x429144: ;
    r104 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r105 = DYMsg(self, @selector(shareBtn));
    r106 = DYMsg(r105, @selector(setBackgroundColor:), r104);
    r107 = DYMsg(self, @selector(shareBtn));
    if (!(r79 != 0)) goto label_0x4291a8;
    r108 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x4291c0;

label_0x4291a8: ;
    r109 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x4291c0: ;
    r110 = DYMsg(r107, @selector(setTitleColor:forState:), v0, 0);
    r111 = DYMsg(self, @selector(layoutComposer));
    return;

label_0x428c08: ;
label_0x428c54: ;
label_0x428c94: ;
label_0x428d0c: ;
label_0x428d58: ;
label_0x428f88: ;
    return;
}

// [0x42920c..0x429818]
- (void)layoutComposer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard, v2, v30;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30);
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, v30);
    r5 = DYMsg(self, @selector(safeAreaInsets));
    r6 = DYMsg(self, @selector(safeAreaInsets));
    r7 = DYMsg(self, @selector(closeBtn));
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake(16, 52, 44, d3));
    r9 = DYMsg(self, @selector(deleteNoteBtn));
    r10 = DYMsg(r9, @selector(setFrame:), CGRectMake(6, 52, 76, 36));
    r11 = DYMsg(self, @selector(keyboardHeight));
    if (6 <= 0.0) goto label_0x4292c4;
    r12 = DYMsg(self, @selector(keyboardHeight));
    goto label_0x4292cc;

label_0x4292c4: ;

label_0x4292cc: ;
    r13 = DYMsg(self, @selector(bottomBar));
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(0.0, -52, d2, 44));
    r15 = DYMsg(self, @selector(audienceBtn));
    r16 = DYMsg(r15, @selector(setFrame:), CGRectMake(16, 2, d2, 44));
    r17 = DYMsg(self, @selector(shareBtn));
    r18 = DYMsg(r17, @selector(setFrame:), CGRectMake((d8 + -16), 2, 64, 44));
    r19 = DYMsg(self, @selector(centerStage));
    r20 = DYMsg(r19, @selector(setFrame:), CGRectMake(0.0, 2, 64, 44));
    r21 = DYMsg(self, @selector(avatarView));
    r22 = DYMsg(r21, @selector(setFrame:), CGRectMake((d8 + -96), 0.5, 96, 44));
    r23 = DYMsg(self, @selector(avatarView));
    r24 = DYMsg(r23, @selector(frame));
    r25 = DYCallSDK(CGRectGetMaxX, r24);
    r26 = DYMsg(self, @selector(avatarView));
    r27 = DYMsg(r26, @selector(frame));
    r28 = DYCallSDK(CGRectGetMaxY, r27);
    r29 = DYMsg(self, @selector(styleBadgeBtn));
    r30 = DYMsg(r29, @selector(setFrame:), CGRectMake((d8 + -96), 0.5, 26, 26));
    r31 = DYMsg(self, @selector(textView));
    r32 = DYMsg(r31, @selector(text));
    r33 = DYMsg(r32, @selector(length));
    if (!r33) goto label_0x4294a4;
    r34 = DYMsg(self, @selector(textView));
    r35 = DYMsg(r34, @selector(text));
    goto label_0x4294d8;

label_0x4294a4: ;
    r36 = DYMsg(self, @selector(placeholderLabel));
    r37 = DYMsg(r36, @selector(text));
    r38 = DYMsg(self, @selector(textView));
    r39 = DYMsg(r38, @selector(sizeThatFits:), v2);
    r40 = DYMsg(self, @selector(textView));
    r41 = DYMsg(r40, @selector(text));
    r42 = DYMsg(r41, @selector(length));
    if (r42) goto label_0x4295a8;
    r43 = DYMsg(self, @selector(placeholderLabel));
    r44 = DYMsg(r43, @selector(font));
    r45 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r46 = DYMsg(((r37 == 0) ? DYVal(@"无法决定..." ) : DYVal(r37)), @selector(sizeWithAttributes:), r45);

label_0x4295a8: ;
    r47 = DYMsg(self, @selector(attachPreviewLabel));
    r48 = DYMsg(r47, @selector(isHidden));
    r49 = DYMsg(self, @selector(attachPreviewLabel));
    r50 = DYMsg(r49, @selector(isHidden));
    if ((r50 & 1)) goto label_0x429634;
    r51 = DYMsg(self, @selector(attachPreviewLabel));
    r52 = DYMsg(r51, @selector(sizeThatFits:), v2);

label_0x429634: ;
    r53 = DYMsg(self, @selector(bubbleBg));
    r54 = DYMsg(r53, @selector(setBodyHeight:), v2);
    r55 = DYMsg(self, @selector(bubbleBg));
    r56 = DYMsg(r55, @selector(setFrame:), CGRectMake(16, 1, d2, d3));
    r57 = DYMsg(self, @selector(bubbleBg));
    r58 = DYMsg(r57, @selector(setNeedsLayout));
    r59 = DYMsg(self, @selector(textView));
    r60 = DYMsg(r59, @selector(setFrame:), CGRectMake(4, 0.0, d2, d3));
    r61 = DYMsg(self, @selector(placeholderLabel));
    r62 = DYMsg(r61, @selector(setFrame:), CGRectMake(12, 0.0, d2, 22));
    r63 = DYMsg(self, @selector(attachPreviewLabel));
    r64 = DYMsg(r63, @selector(setFrame:), CGRectMake(12, 0.0, d2, 16));
    r65 = DYMsg(self, @selector(avatarView));
    r66 = DYMsg(r65, @selector(frame));
    r67 = DYCallSDK(CGRectGetMaxY, r66);
    r68 = DYMsg(self, @selector(musicBtn));
    r69 = DYMsg(r68, @selector(setFrame:), CGRectMake((d8 + -88), 0.0, d2, 28));
    r70 = DYMsg(self, @selector(locationBtn));
    r71 = DYMsg(r70, @selector(setCenter:), v2);
    r72 = DYMsg(self, @selector(locationBtn));
    r73 = DYMsg(r72, @selector(setBounds:), v2);
    if (stack_chk_guard != stack_chk_guard) goto label_0x429814;
    return;

label_0x429814: ;

label_0x4294d8: ;
    return;
}

// [0x429818..0x429848]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsNoteComposerOverlay")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(layoutComposer));
    return;
}

// [0x429848..0x4298c4]
- (void)textViewDidChange:(id)textViewDidChange {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(textViewDidChange, @selector(text));
    r2 = DYMsg(r1, @selector(length));
    if (r2 < 61) goto label_0x4298b0;
    r3 = DYMsg(textViewDidChange, @selector(text));
    r4 = DYMsg(r3, @selector(substringToIndex:), 60);
    r5 = DYMsg(textViewDidChange, @selector(setText:), r4);

label_0x4298b0: ;
    r6 = DYMsg(self, @selector(applyThemeAndState));
    return;
}

// [0x4298c4..0x429984]
- (void)handleCycleStyle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    r1 = hook_or_fn_0x45c5d0(self);
    if (!r1) goto label_0x4298ec;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(self, @selector(selectedStyle));
    r5 = DYMsg(self, @selector(setSelectedStyle:), ((r4 + 1) - (4 << 2)));
    r6 = DYMsg(self, @selector(applyThemeAndState));
    r7 = DYCallSDK(CGAffineTransformMakeScale, r6, ((r4 + 1) - (4 << 2)));
    r8 = DYMsg(self, @selector(bubbleBg));
    r9 = DYMsg(r8, @selector(setTransform:), &local_0x30);
    r10 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;

label_0x4298ec: ;
    return;
}

// [0x429984..0x4299dc]
- (void)handleAudienceTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x45c5d0(self);
    if (!r1) goto label_0x4299ac;
    r2 = DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(new));
    r3 = DYMsg(r2, @selector(selectionChanged));
    r4 = DYMsg(self, @selector(audienceIndex));
    r5 = DYMsg(self, @selector(setAudienceIndex:), ((r4 + 1) - (3 + (3 << 1))));
    DYMsg(self, @selector(applyThemeAndState));
    return;

label_0x4299ac: ;
    return;
}

// [0x4299dc..0x429b70]
- (void)presentPromptWithTitle:(id)title placeholder:(id)placeholder current:(id)current completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x38, local_0x60, local_0x8;
    r1 = DYMsg(g_data_0x88fef8, @selector(ownerVC));
    if (!r1) goto label_0x429b54;
    r2 = DYMsg(self, @selector(textView));
    r3 = DYMsg(r2, @selector(resignFirstResponder));
    r4 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), title, 0, 1);
    r5 = DYMsg(r4, @selector(addTextFieldWithConfigurationHandler:), &local_0x60);
    r6 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"清除", 2, &local_0x38);
    r7 = DYMsg(r4, @selector(addAction:), r6);
    r8 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"确定", 0, &local_0x8);
    r9 = DYMsg(r4, @selector(addAction:), r8);
    r10 = DYMsg(r1, @selector(presentViewController:animated:completion:), r4, 1, 0);
    return;

label_0x429b54: ;
    return;
}

// [0x429b70..0x429bf8]
- (void)handleMusicTap {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    *&local_0x28 = /* weak */ self;
    r1 = DYMsg(self, @selector(musicText));
    r2 = DYMsg(self, @selector(presentPromptWithTitle:placeholder:current:completion:), @"添加音乐到便签", @"输入歌名与歌手（如 晴天 - 周杰伦）", r1, &local_0x0);
    return;
    goto label_0x429bf0;
    r3 = __Unwind_Resume((&local_0x0 + 0x20), &local_0x28, @"添加音乐到便签", @"输入歌名与歌手（如 晴天 - 周杰伦）");

label_0x429bf0: ;
    return;
}

// [0x429bf8..0x429c80]
- (void)handleLocationTap {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    *&local_0x28 = /* weak */ self;
    r1 = DYMsg(self, @selector(locationText));
    r2 = DYMsg(self, @selector(presentPromptWithTitle:placeholder:current:completion:), @"添加地点到便签", @"输入当下地点（如 上海 · 咖啡馆）", r1, &local_0x0);
    return;
    goto label_0x429c78;
    r3 = __Unwind_Resume((&local_0x0 + 0x20), &local_0x28, @"添加地点到便签", @"输入当下地点（如 上海 · 咖啡馆）");

label_0x429c78: ;
    return;
}

// [0x429c80..0x429e74] // Keys: DYInsStyleProfileNoteAud, DYInsStyleProfileNoteLoc, DYInsStyleProfileNoteMusic, DYInsStyleProfileNoteStyle
- (void)handleShareTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0;
    DYVal v30;
    r1 = hook_or_fn_0x45c5d0(self, v30);
    if (!r1) goto label_0x429cac;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(self, @selector(textView));
    r6 = DYMsg(r5, @selector(text));
    r7 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r8 = DYMsg(r6, @selector(stringByTrimmingCharactersInSet:), r7);
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x429d28;
    r10 = DYMsg(r4, @selector(setObject:forKey:), r8, @"DYInsStyleProfileNoteText");
    goto label_0x429d30;
    r11 = DYMsg(r4, @selector(removeObjectForKey:), @"DYInsStyleProfileNoteText");

label_0x429d30: ;
    r12 = DYMsg(self, @selector(musicText));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x429d78;
    r14 = DYMsg(self, @selector(musicText));
    r15 = DYMsg(r4, @selector(setObject:forKey:), r14, @"DYInsStyleProfileNoteMusic");
    goto label_0x429d80;
    r16 = DYMsg(r4, @selector(removeObjectForKey:), @"DYInsStyleProfileNoteMusic");

label_0x429d80: ;
    r17 = DYMsg(self, @selector(locationText));
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x429dc8;
    r19 = DYMsg(self, @selector(locationText));
    r20 = DYMsg(r4, @selector(setObject:forKey:), r19, @"DYInsStyleProfileNoteLoc");
    goto label_0x429dd0;
    r21 = DYMsg(r4, @selector(removeObjectForKey:), @"DYInsStyleProfileNoteLoc");
    r22 = DYMsg(self, @selector(selectedStyle));
    r23 = DYMsg(r4, @selector(setInteger:forKey:), r22, @"DYInsStyleProfileNoteStyle");
    r24 = DYMsg(self, @selector(audienceIndex));
    r25 = DYMsg(r4, @selector(setInteger:forKey:), r24, @"DYInsStyleProfileNoteAud");
    r26 = DYMsg(self, @selector(window));
    r27 = DYMsg(self, @selector(onSaved));
    r28 = DYMsg(self, @selector(setOnSaved:), 0);
    r29 = DYMsg(self, @selector(dismissWithCompletion:), &local_0x0);
    return;

label_0x429cac: ;
label_0x429d28: ;
label_0x429d78: ;
label_0x429dc8: ;
label_0x429dd0: ;
    return;
}

// [0x429e74..0x429f1c] // Keys: DYInsStyleProfileNoteLoc, DYInsStyleProfileNoteMusic, DYInsStyleProfileNoteStyle, DYInsStyleProfileNoteText
- (void)handleDeleteNote {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(removeObjectForKey:), @"DYInsStyleProfileNoteText");
    r3 = DYMsg(r1, @selector(removeObjectForKey:), @"DYInsStyleProfileNoteMusic");
    r4 = DYMsg(r1, @selector(removeObjectForKey:), @"DYInsStyleProfileNoteLoc");
    r5 = DYMsg(r1, @selector(setInteger:forKey:), 0, @"DYInsStyleProfileNoteStyle");
    r6 = DYMsg(self, @selector(onSaved));
    r7 = DYMsg(self, @selector(setOnSaved:), 0);
    r8 = DYMsg(self, @selector(dismissWithCompletion:), &local_0x8);
    return;
}

// [0x429f1c..0x429f24]
- (void)handleClose {
    DYMsg(self, @selector(dismissWithCompletion:), 0);
    return;
}

// [0x429f24..0x42a1c0] // Keys: DYInsStyleProfileNoteAud, DYInsStyleProfileNoteLoc, DYInsStyleProfileNoteMusic, DYInsStyleProfileNoteStyle
- (void)presentInWindow:(id)presentInWindow onSaved:(id /* block */)onSaved {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x0, local_0x28, local_0x50;
    DYVal v30, v5, v6, v7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!presentInWindow) goto label_0x42a1bc;
    r1 = DYMsg(self, @selector(setOnSaved:), onSaved);
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(stringForKey:), @"DYInsStyleProfileNoteText");
    r4 = DYMsg(r2, @selector(stringForKey:), @"DYInsStyleProfileNoteMusic");
    r5 = DYMsg(self, @selector(setMusicText:), ((r4 == 0) ? DYVal(@"" ) : DYVal(r4)));
    r6 = DYMsg(r2, @selector(stringForKey:), @"DYInsStyleProfileNoteLoc");
    r7 = DYMsg(self, @selector(setLocationText:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    r8 = DYMsg(r2, @selector(integerForKey:), @"DYInsStyleProfileNoteStyle");
    r9 = DYMsg(self, @selector(setSelectedStyle:), r8);
    r10 = DYMsg(r2, @selector(integerForKey:), @"DYInsStyleProfileNoteAud");
    r11 = DYMsg(self, @selector(setAudienceIndex:), r10);
    r12 = DYMsg(self, @selector(textView));
    r13 = DYMsg(r12, @selector(setText:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)));
    r14 = hook_or_fn_0x445f08(r12, v30, ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), onSaved);
    r15 = DYMsg(self, @selector(avatarView));
    r16 = DYMsg(r15, @selector(setImage:), r14);
    r17 = DYMsg(@[@"无法决定...", @"分享想法...", @"最近在听什么...", @"此刻心情..."], @selector(count));
    r18 = DYCallSDK(arc4random_uniform, r17, v30, r14, onSaved);
    r19 = DYMsg(@[@"无法决定...", @"分享想法...", @"最近在听什么...", @"此刻心情..."], @selector(objectAtIndexedSubscript:), r18);
    r20 = DYMsg(self, @selector(placeholderLabel));
    r21 = DYMsg(r20, @selector(setText:), r19);
    r22 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    if (!r22) goto label_0x42a090;
    goto label_0x42a0d0;

label_0x42a090: ;
    r23 = DYMsg(self, @selector(musicText));
    r24 = DYMsg(r23, @selector(length));
    if (!r24) goto label_0x42a0b0;
    goto label_0x42a0d0;

label_0x42a0b0: ;
    r25 = DYMsg(self, @selector(locationText));
    r26 = DYMsg(r25, @selector(length));

label_0x42a0d0: ;
    r27 = DYMsg(self, @selector(deleteNoteBtn));
    r28 = DYMsg(r27, @selector(setHidden:), (r26 == 0));
    if (!1) goto label_0x42a0f4;

label_0x42a0f4: ;
    if (r22) goto label_0x42a0fc;
    r29 = DYMsg(presentInWindow, @selector(bounds));
    r30 = DYMsg(self, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r31 = DYMsg(presentInWindow, @selector(addSubview:), self);
    r32 = DYMsg(presentInWindow, @selector(bringSubviewToFront:), self);
    r33 = DYMsg(self, @selector(applyThemeAndState));
    r34 = DYMsg(self, @selector(setAlpha:), 0.0);
    r35 = DYCallSDK(CGAffineTransformMakeTranslation, r34, self);
    r36 = DYMsg(self, @selector(setTransform:), &local_0x50);
    r37 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x28, &local_0x0, v5, v6, v7, 0x5c0000);

label_0x42a1bc: ;
    return;

label_0x42a0fc: ;
    return;
}

// [0x42a1c0..0x42a250]
- (void)dismissWithCompletion:(id /* block */)completion {
    DYVal r1, r2, r3;
    DYVal local_0x38, local_0x8;
    DYVal v5, v6;
    r1 = DYMsg(self, @selector(textView));
    r2 = DYMsg(r1, @selector(resignFirstResponder));
    r3 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10000, &local_0x38, &local_0x8, v5, v6);
    return;
}

// [0x42a250..0x42a25c]
- (id)closeBtn {
    return self->_closeBtn;
}

// [0x42a25c..0x42a288]
- (void)setCloseBtn:(id)closeBtn {
    self->_closeBtn = closeBtn;
    return;
}

// [0x42a288..0x42a294]
- (id)deleteNoteBtn {
    return self->_deleteNoteBtn;
}

// [0x42a294..0x42a2c0]
- (void)setDeleteNoteBtn:(id)deleteNoteBtn {
    self->_deleteNoteBtn = deleteNoteBtn;
    return;
}

// [0x42a2c0..0x42a2cc]
- (id)centerStage {
    return self->_centerStage;
}

// [0x42a2cc..0x42a2f8]
- (void)setCenterStage:(id)centerStage {
    self->_centerStage = centerStage;
    return;
}

// [0x42a2f8..0x42a304]
- (id)avatarView {
    return self->_avatarView;
}

// [0x42a304..0x42a330]
- (void)setAvatarView:(id)avatarView {
    self->_avatarView = avatarView;
    return;
}

// [0x42a330..0x42a33c]
- (id)styleBadgeBtn {
    return self->_styleBadgeBtn;
}

// [0x42a33c..0x42a368]
- (void)setStyleBadgeBtn:(id)styleBadgeBtn {
    self->_styleBadgeBtn = styleBadgeBtn;
    return;
}

// [0x42a368..0x42a374]
- (id)bubbleBg {
    return self->_bubbleBg;
}

// [0x42a374..0x42a3a0]
- (void)setBubbleBg:(id)bubbleBg {
    self->_bubbleBg = bubbleBg;
    return;
}

// [0x42a3a0..0x42a3ac]
- (id)textView {
    return self->_textView;
}

// [0x42a3ac..0x42a3d8]
- (void)setTextView:(id)textView {
    self->_textView = textView;
    return;
}

// [0x42a3d8..0x42a3e4]
- (id)placeholderLabel {
    return self->_placeholderLabel;
}

// [0x42a3e4..0x42a410]
- (void)setPlaceholderLabel:(id)placeholderLabel {
    self->_placeholderLabel = placeholderLabel;
    return;
}

// [0x42a410..0x42a41c]
- (id)attachPreviewLabel {
    return self->_attachPreviewLabel;
}

// [0x42a41c..0x42a448]
- (void)setAttachPreviewLabel:(id)attachPreviewLabel {
    self->_attachPreviewLabel = attachPreviewLabel;
    return;
}

// [0x42a448..0x42a454]
- (id)musicBtn {
    return self->_musicBtn;
}

// [0x42a454..0x42a480]
- (void)setMusicBtn:(id)musicBtn {
    self->_musicBtn = musicBtn;
    return;
}

// [0x42a480..0x42a48c]
- (id)locationBtn {
    return self->_locationBtn;
}

// [0x42a48c..0x42a4b8]
- (void)setLocationBtn:(id)locationBtn {
    self->_locationBtn = locationBtn;
    return;
}

// [0x42a4b8..0x42a4c4]
- (id)bottomBar {
    return self->_bottomBar;
}

// [0x42a4c4..0x42a4f0]
- (void)setBottomBar:(id)bottomBar {
    self->_bottomBar = bottomBar;
    return;
}

// [0x42a4f0..0x42a4fc]
- (id)audienceBtn {
    return self->_audienceBtn;
}

// [0x42a4fc..0x42a528]
- (void)setAudienceBtn:(id)audienceBtn {
    self->_audienceBtn = audienceBtn;
    return;
}

// [0x42a528..0x42a534]
- (id)shareBtn {
    return self->_shareBtn;
}

// [0x42a534..0x42a560]
- (void)setShareBtn:(id)shareBtn {
    self->_shareBtn = shareBtn;
    return;
}

// [0x42a560..0x42a56c]
- (NSInteger)selectedStyle {
    return self->_selectedStyle;
}

// [0x42a56c..0x42a578]
- (void)setSelectedStyle:(NSInteger)selectedStyle {
    self->_selectedStyle = selectedStyle;
    return;
}

// [0x42a578..0x42a584]
- (NSInteger)audienceIndex {
    return self->_audienceIndex;
}

// [0x42a584..0x42a590]
- (void)setAudienceIndex:(NSInteger)audienceIndex {
    self->_audienceIndex = audienceIndex;
    return;
}

// [0x42a590..0x42a59c]
- (id)musicText {
    return self->_musicText;
}

// [0x42a59c..0x42a5a8]
- (void)setMusicText:(id)musicText {
    self->_musicText = musicText;
    return;
}

// [0x42a5a8..0x42a5b4]
- (id)locationText {
    return self->_locationText;
}

// [0x42a5b4..0x42a5c0]
- (void)setLocationText:(id)locationText {
    self->_locationText = locationText;
    return;
}

// [0x42a5c0..0x42a5cc]
- (double)keyboardHeight {
    return self->_keyboardHeight;
}

// [0x42a5cc..0x42a5d8]
- (void)setKeyboardHeight:(double)keyboardHeight {
    self->_keyboardHeight = keyboardHeight;
    return;
}

// [0x42a5d8..0x42a5e4]
- (id /* block */)onSaved {
    return self->_onSaved;
}

// [0x42a5e4..0x42a5f0]
- (void)setOnSaved:(id /* block */)onSaved {
    self->_onSaved = onSaved;
    return;
}


@end
