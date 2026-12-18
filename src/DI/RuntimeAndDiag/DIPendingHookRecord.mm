// ============================================================================
//  DIPendingHookRecord.mm
//  Subsystem : DI / RuntimeAndDiag
//  Hierarchy : DIPendingHookRecord : NSObject
//  Layout    : Binary Class @ 0x8872a8 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 13 methods, 56 helper/hook funcs
//  Pref Keys : DYInsCustomChatOtherTextColor, DYInsCustomChatSelfTextColor, DYInsCustomCommentAuthorColor, DYInsCustomCommentTextColor, DYInsCustomCommentTimeColor, DYInsCustomFeedAuthorColor, DYInsCustomFeedDescColor, DYInsCustomFeedMetaColor (+6 more)
//  Class Refs: DAIInsDialogAction, DAITheme, DICustomColorPickerRelay, NSArray, NSCharacterSet, NSMutableArray, NSNotificationCenter, NSNumber (+14 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x391b60..0x391e7c]
DYVal hook_or_fn_0x391b60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v0, v30;
    if (!arg0) goto label_0x391bcc;
    if (g_data_0x88beaf != 1) goto label_0x391bcc;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, v30, arg2, arg3);
    r3 = DYMsg(r2, @selector(containsString:), @"BaseCellCommentLabel");
    if ((r3 & 1)) goto label_0x391bb8;
    r4 = DYMsg(r2, @selector(containsString:), @"CommentContentLabel");
    if (!r4) goto label_0x391bd4;

label_0x391bb8: ;
    if (!g_data_0x88f0d0) goto label_0x391c08;
    goto label_0x391c18;

label_0x391bcc: ;
    goto label_0x391c1c;

label_0x391bd4: ;
    r5 = DYMsg(r2, @selector(isEqualToString:), @"AWEPlayInteractionDescriptionLabel");
    if ((r5 & 1)) goto label_0x391bf4;
    r6 = DYMsg(r2, @selector(containsString:), @"DescriptionLabel");
    if (!r6) goto label_0x391c2c;

label_0x391bf4: ;
    if (!g_data_0x88f0f0) goto label_0x391c08;
    goto label_0x391c18;
    return ((g_data_0x88beaf != 1) ? DYVal(5 ) : DYVal(0));

label_0x391c2c: ;
    r7 = DYMsg(arg0, @selector(superview));
    if (!r7) goto label_0x391d14;

label_0x391c6c: ;
    if (0 > 9) goto label_0x391d14;
    r8 = DYMsg(r7, @selector(class));
    r9 = DYCallSDK(NSStringFromClass, r8);
    r10 = DYMsg(r9, @selector(containsString:), @"CommentLoadMore");
    if ((r10 & 1)) goto label_0x391d64;
    r11 = DYMsg(r9, @selector(containsString:), @"CommentFooter");
    if ((r11 & 1)) goto label_0x391d64;
    r12 = DYMsg(r9, @selector(containsString:), @"ActionView");
    if ((r12 & 1)) goto label_0x391d64;
    r13 = DYMsg(r9, @selector(containsString:), @"CommentPanelHeader");
    if ((r13 & 1)) goto label_0x391e6c;
    r14 = DYMsg(r9, @selector(containsString:), @"CommentNewCell");
    if ((r14 & 1)) goto label_0x391d50;
    r15 = DYMsg(r9, @selector(containsString:), @"Comment");
    if (!r15) goto label_0x391cd8;
    r16 = DYMsg(r9, @selector(containsString:), @"Cell");
    if (r16) goto label_0x391d50;

label_0x391cd8: ;
    r17 = DYMsg(r9, @selector(containsString:), @"DescriptionElement");
    if ((r17 & 1)) goto label_0x391d3c;
    r18 = DYMsg(r9, @selector(containsString:), @"DescriptionView");
    if (r18) goto label_0x391d3c;
    r19 = DYMsg(r7, @selector(superview));
    if (r19) goto label_0x391c6c;
    if (!0x88f0f8) goto label_0x391d94;
    r20 = hook_or_fn_0x38f6cc(arg0, @"DescriptionView");
    if (r20 != 1) goto label_0x391d78;
    if (!g_data_0x88f0f8) goto label_0x391d78;
    goto label_0x391e74;

label_0x391d3c: ;
    if (!g_data_0x88f0f0) goto label_0x391d64;
    goto label_0x391e70;

label_0x391d50: ;
    if (!g_data_0x88f0d0) goto label_0x391d64;
    goto label_0x391e70;
    goto label_0x391e70;

label_0x391d78: ;
    if (v0 != 2) goto label_0x391d94;
    if (!g_data_0x88f100) goto label_0x391d94;
    goto label_0x391e74;
    if (!(g_data_0x88beae & 1)) goto label_0x391e60;
    if (!arg0) goto label_0x391e70;

label_0x391dc0: ;
    if (0 > 23) goto label_0x391e70;
    r21 = DYMsg(arg0, @selector(class));
    r22 = DYCallSDK(NSStringFromClass, r21);
    r23 = DYMsg(r22, @selector(containsString:), @"Danmaku");
    if ((r23 & 1)) goto label_0x391e68;
    r24 = DYMsg(r22, @selector(containsString:), @"Barrage");
    if ((r24 & 1)) goto label_0x391e68;
    r25 = DYMsg(r22, @selector(hasPrefix:), @"DI");
    if ((r25 & 1)) goto label_0x391e68;
    r26 = DYMsg(r22, @selector(hasPrefix:), @"TK");
    if ((r26 & 1)) goto label_0x391e68;
    r27 = DYMsg(r22, @selector(hasPrefix:), @"DK");
    if ((r27 & 1)) goto label_0x391e68;
    r28 = DYMsg(r22, @selector(hasPrefix:), @"DAI");
    if ((r28 & 1)) goto label_0x391e68;
    r29 = DYMsg(r22, @selector(hasPrefix:), @"_UIAlert");
    if (r29) goto label_0x391e68;
    r30 = DYMsg(r22, @selector(hasPrefix:), @"UIKeyboard");
    if ((r30 & 1)) goto label_0x391e6c;
    r31 = DYMsg(arg0, @selector(superview));
    if (!r31) goto label_0x391e70;
    goto label_0x391dc0;

label_0x391e60: ;
    goto label_0x391e74;

label_0x391e6c: ;
    goto label_0x391c18;

label_0x391c08: ;
label_0x391c18: ;
label_0x391c1c: ;
label_0x391d14: ;
label_0x391d64: ;
label_0x391d94: ;
label_0x391e68: ;
label_0x391e70: ;
label_0x391e74: ;
    return (DYVal)DYVal();
}

// [0x391e7c..0x391f24]
DYVal hook_or_fn_0x391e7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    if ((arg0 - 1) > 4) goto label_0x391f1c;
    return ((0x391ebc + (DYVal(0x5c238c)[(arg0 - 1)] << 2)))(arg1, arg1, arg2, arg3);
    goto label_0x391f04;
    r1 = DYMsg(arg1, @selector(textColor));
    r2 = hook_or_fn_0x3900d8(arg1, r1, arg2, arg3);
    goto label_0x391f0c;
    goto label_0x391f04;

label_0x391f04: ;
    return (*DYVal(v8));

label_0x391f1c: ;
    goto label_0x391f0c;

label_0x391f0c: ;
    return (DYVal)DYVal();
}

// [0x391f24..0x392b94] // Refs: NSCharacterSet, UIButton, UILabel, UIStackView
DYVal hook_or_fn_0x391f24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134;
    DYVal local_0x50, local_0x90;
    DYVal stack_chk_guard, v0, v3, v8, w8;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x391f6c;
    if (g_data_0x88beaf != 1) goto label_0x391f6c;
    r1 = DYMsg(arg0, @selector(text));
    if (!r1) goto label_0x391f74;
    goto label_0x391f98;

label_0x391f6c: ;
    goto label_0x39244c;

label_0x391f74: ;
    r2 = DYMsg(arg0, @selector(attributedText));
    r3 = DYMsg(r2, @selector(string));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x391ff8;
    r5 = DYMsg(arg0, @selector(subviews));
    r6 = DYMsg(r5, @selector(count));
    if (!r6) goto label_0x39208c;
    r7 = DYMsg(arg0, @selector(class));
    r8 = DYCallSDK(NSStringFromClass, r7);
    r9 = DYMsg(r8, @selector(containsString:), @"ScrollableLabel");
    if ((r9 & 1)) goto label_0x391ff4;
    r10 = DYMsg(r8, @selector(containsString:), @"CarouselLabel");
    if (!(r10 & 1)) goto label_0x392000;

label_0x391ff8: ;
    goto label_0x392448;

label_0x392000: ;
    r11 = DYMsg(arg0, @selector(subviews));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r12) goto label_0x392080;

label_0x392034: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x392044;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r14);
    if ((r15 & 1)) goto label_0x392464;
    r16 = DYMsg(objc_getClass("UIStackView"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r16);
    if ((r17 & 1)) goto label_0x392464;
    if ((0 + 1) < r12) goto label_0x392038;
    r18 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r18) goto label_0x392034;

label_0x39208c: ;
    if (!arg0) goto label_0x39240c;

label_0x3920cc: ;
    if (0 > 23) goto label_0x39240c;
    r19 = DYMsg(arg0, @selector(class));
    r20 = DYCallSDK(NSStringFromClass, r19);
    r21 = DYMsg(r20, @selector(hasPrefix:), @"DI");
    if ((r21 & 1)) goto label_0x39242c;
    r22 = DYMsg(r20, @selector(hasPrefix:), @"TK");
    if ((r22 & 1)) goto label_0x39242c;
    r23 = DYMsg(r20, @selector(hasPrefix:), @"DK");
    if ((r23 & 1)) goto label_0x39242c;
    r24 = DYMsg(r20, @selector(hasPrefix:), @"DAI");
    if ((r24 & 1)) goto label_0x39242c;
    r25 = DYMsg(r20, @selector(hasPrefix:), @"_UIAlert");
    if ((r25 & 1)) goto label_0x39242c;
    r26 = DYMsg(r20, @selector(hasPrefix:), @"UIKeyboard");
    if ((r26 & 1)) goto label_0x39242c;
    r27 = DYMsg(r20, @selector(containsString:), @"ActionView");
    if ((r27 & 1)) goto label_0x392188;
    r28 = DYMsg(r20, @selector(containsString:), @"CommentFooter");
    if ((r28 & 1)) goto label_0x392188;
    r29 = DYMsg(r20, @selector(containsString:), @"CommentLoadMore");
    if ((r29 & 1)) goto label_0x392188;
    r30 = DYMsg(r20, @selector(containsString:), @"CommentPanelHeader");
    if ((r30 & 1)) goto label_0x392188;
    r31 = DYMsg(r20, @selector(containsString:), @"CommentInput");
    if ((r31 & 1)) goto label_0x392188;
    r32 = DYMsg(r20, @selector(containsString:), @"IESSegmented");
    if (!r32) goto label_0x39218c;

label_0x39218c: ;
    r33 = DYMsg(r20, @selector(containsString:), @"ActionView");
    r34 = DYMsg(r20, @selector(containsString:), @"CommentFooter");
    if ((r34 & 1)) goto label_0x3921b4;
    r35 = DYMsg(r20, @selector(containsString:), @"CommentBaseFooter");
    if (!r35) goto label_0x3921b8;

label_0x3921b8: ;
    r36 = DYMsg(r20, @selector(containsString:), @"CommentSurvey");
    r37 = DYMsg(r20, @selector(containsString:), @"CommentDownButton");
    r38 = DYMsg(r20, @selector(containsString:), @"CommentPanelHeader");
    if ((r38 & 1)) goto label_0x392200;
    r39 = DYMsg(r20, @selector(containsString:), @"CommentVCHeader");
    if (!r39) goto label_0x392204;

label_0x392204: ;
    r40 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, arg0, r40);
    r42 = DYMsg(r20, @selector(containsString:), @"Danmaku");
    if ((r42 & 1)) goto label_0x392240;
    r43 = DYMsg(r20, @selector(containsString:), @"Barrage");
    if (!r43) goto label_0x392244;

label_0x392244: ;
    r44 = DYMsg(r20, @selector(containsString:), @"TabBar");
    if (0) goto label_0x392290;
    r45 = DYMsg(r20, @selector(containsString:), @"CommentNewCell");
    if (!(r45 & 1)) goto label_0x392274;
    goto label_0x392290;

label_0x392274: ;
    r46 = DYMsg(r20, @selector(containsString:), @"Comment");
    if (!r46) goto label_0x39228c;
    r47 = DYMsg(r20, @selector(containsString:), @"Cell");
    if (r47) goto label_0x392268;

label_0x39228c: ;

label_0x392290: ;
    r48 = DYMsg(r20, @selector(isEqualToString:), @"AWEUserNameLabel");
    if ((r48 & 1)) goto label_0x3922d0;
    r49 = DYMsg(r20, @selector(containsString:), @"AuthorName");
    if ((r49 & 1)) goto label_0x3922d0;
    r50 = DYMsg(r20, @selector(containsString:), @"AuthorElement");
    if (!r50) goto label_0x3922d8;

label_0x3922d0: ;

label_0x3922d8: ;
    r51 = DYMsg(r20, @selector(isEqualToString:), @"AWEElementStackView");
    if ((r51 & 1)) goto label_0x392300;
    r52 = DYMsg(r20, @selector(isEqualToString:), @"AWEBaseElementView");
    if (!r52) goto label_0x392374;

label_0x392300: ;
    r53 = hook_or_fn_0x39020c(arg0, @"element");
    if (!r53) goto label_0x392364;
    r54 = DYMsg(r53, @selector(class));
    r55 = DYCallSDK(NSStringFromClass, r54, @"element");
    r56 = DYMsg(r55, @selector(containsString:), @"Author");

label_0x392374: ;
    r57 = DYMsg(r20, @selector(containsString:), @"DescriptionElement");
    if ((r57 & 1)) goto label_0x392390;
    r58 = DYMsg(r20, @selector(containsString:), @"DescriptionView");
    if (!r58) goto label_0x392398;

label_0x392390: ;

label_0x392398: ;
    r59 = DYMsg(r20, @selector(containsString:), @"PlayInteraction");
    r60 = DYMsg(arg0, @selector(superview));
    if (r60) goto label_0x3920cc;

label_0x39240c: ;
    if (!(r37 & 1)) goto label_0x392478;
    goto label_0x39254c;

label_0x39242c: ;

label_0x392434: ;

label_0x392438: ;
    if (stack_chk_guard != v8) goto label_0x392b40;
    return 0;
    goto label_0x392448;

label_0x392478: ;
    if ((0 & 1)) goto label_0x392484;
    r61 = DYMsg(r3, @selector(hasPrefix:), @"@");
    if (!r61) goto label_0x392540;

label_0x392484: ;
    r62 = DYMsg(arg0, @selector(nextResponder));

label_0x3924a0: ;
    if (!r62) goto label_0x392530;
    if (0 > 13) goto label_0x392530;
    r63 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r64 = DYCallSDK(objc_opt_isKindOfClass, r62, r63);
    if ((r64 & 1)) goto label_0x3924e8;
    r65 = DYMsg(r62, @selector(nextResponder));
    goto label_0x3924a0;
    r66 = DYMsg(r65, @selector(class));
    r67 = DYCallSDK(NSStringFromClass, r66, r63);
    r68 = DYMsg(r67, @selector(containsString:), @"PlayInteraction");
    if ((r68 & 1)) goto label_0x392524;
    r69 = DYMsg(r67, @selector(containsString:), @"FeedCell");
    if ((r69 & 1)) goto label_0x392524;
    r70 = DYMsg(r67, @selector(containsString:), @"FeedTable");
    if (!r70) goto label_0x392744;

label_0x392524: ;

label_0x392530: ;
    goto label_0x39254c;

label_0x392540: ;
    if (!0x88f0f8) goto label_0x392580;
    r71 = hook_or_fn_0x38f6cc(arg0);
    if (r71 != 1) goto label_0x39256c;
    if (g_data_0x88f0f8) goto label_0x3928b8;

label_0x39256c: ;
    if (v0 != 2) goto label_0x392580;
    if (g_data_0x88f100) goto label_0x3928b8;
    r72 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb3);
    if (!r72) goto label_0x3925a8;
    goto label_0x3925bc;

label_0x3925a8: ;
    r73 = DYMsg(arg0, @selector(textColor));

label_0x3925bc: ;
    if (!(1 & 1)) goto label_0x392600;
    r74 = DYMsg(r3, @selector(hasSuffix:), @"条评论");
    if (!r74) goto label_0x392600;
    if (!(g_data_0x88beae & 1)) goto label_0x392734;
    r75 = hook_or_fn_0x3900d8(arg0, r73, @"条评论");
    goto label_0x392738;

label_0x392600: ;
    if (!(g_data_0x88beae & 1)) goto label_0x39267c;
    r76 = hook_or_fn_0x3900d8(arg0, r73);
    if (!r76) goto label_0x392680;
    r77 = hook_or_fn_0x392b94(arg0, r73);
    if ((r77 & 1)) goto label_0x392680;
    if ((0 != 0) == 1) goto label_0x39266c;
    if (!(1 & 1)) goto label_0x392650;
    r78 = hook_or_fn_0x392cb4(r3, r73);
    if (r78) goto label_0x39266c;

label_0x392650: ;
    if (!0) goto label_0x392660;
    r79 = hook_or_fn_0x392cb4(r3);
    if (r79) goto label_0x39266c;

label_0x392660: ;
    if ((w8 & 1)) goto label_0x39266c;
    if (!(0 & 1)) goto label_0x392680;
    goto label_0x392688;

label_0x39267c: ;

label_0x392680: ;
    if (!1) goto label_0x39243c;
    if (((0 == 0) & 1)) goto label_0x392828;
    if (!0x88f0d8) goto label_0x392828;
    r80 = hook_or_fn_0x392b94(arg0);
    if ((r80 & 1)) goto label_0x392438;
    r81 = DYMsg(r3, @selector(length));
    if (!r81) goto label_0x39272c;
    if (g_data_0x88f208 != -1) goto label_0x392b7c;

label_0x3926e8: ;
    r82 = DYMsg(g_data_0x88f200, @selector(containsObject:), r3);
    if ((r82 & 1)) goto label_0x39272c;
    r83 = DYMsg(r3, @selector(hasPrefix:), @"展开");
    if ((r83 & 1)) goto label_0x39272c;
    r84 = DYMsg(r3, @selector(hasPrefix:), @"查看");
    if ((r84 & 1)) goto label_0x39272c;
    r85 = DYMsg(r3, @selector(hasPrefix:), @"共");
    if (!r85) goto label_0x39274c;

label_0x39272c: ;
    goto label_0x392434;

label_0x392734: ;

label_0x392738: ;

label_0x39273c: ;
    goto label_0x39243c;

label_0x392744: ;
    goto label_0x392528;

label_0x39274c: ;
    r86 = DYMsg(0, @selector(hasSuffix:), @"条回复");
    if (!(r86 & 1)) goto label_0x392768;
    goto label_0x392b38;

label_0x392768: ;
    r87 = DYMsg(arg0, @selector(bounds));
    r88 = DYMsg(arg0, @selector(convertRect:toView:), 0, v3);
    if (((d3 > 28) ? 0 : (d3 >= 6)) != 1) goto label_0x3927b8;
    r89 = DYMsg(r3, @selector(length));
    if (!r89) goto label_0x3927b4;
    r90 = DYMsg(r3, @selector(length));
    if (r90 <= 40) goto label_0x392a50;

label_0x3927b8: ;
    if (((d9 < 34) ? 0 : ((d3 > 28) ? 0 : (d3 >= 6))) != 1) goto label_0x3927e8;
    if (d8 <= 140) goto label_0x3927e8;
    r91 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    if (!(r91 & 1)) goto label_0x392b2c;

label_0x3927e8: ;
    if (((d9 > 26) ? 0 : ((d3 > 28) ? 0 : (d3 >= 6))) < 1) goto label_0x392828;
    if (d8 > 130) goto label_0x392828;
    goto label_0x3928b8;

label_0x392828: ;
    if (!g_data_0x88f0e8) goto label_0x39289c;
    if (!(1 & 1)) goto label_0x392884;

label_0x39283c: ;
    r92 = DYMsg(r3, @selector(isEqualToString:), @"关注");
    if ((r92 & 1)) goto label_0x39289c;
    r93 = DYMsg(r3, @selector(isEqualToString:), @"已关注");
    if ((r93 & 1)) goto label_0x39289c;
    r94 = DYMsg(r3, @selector(isEqualToString:), @"互相关注");
    if ((r94 & 1)) goto label_0x39289c;
    r95 = DYMsg(r3, @selector(isEqualToString:), @"全屏观看");
    if ((r95 & 1)) goto label_0x39289c;
    goto label_0x3928b8;

label_0x392884: ;
    if (!0) goto label_0x39289c;
    r96 = DYMsg(r3, @selector(hasPrefix:), @"@");
    if (!r96) goto label_0x39289c;
    r97 = DYMsg(r3, @selector(length));
    if (r97 >= 2) goto label_0x39283c;

label_0x39289c: ;
    if ((g_data_0x88f0f0 != 0) != 1) goto label_0x3928c0;
    goto label_0x39243c;

label_0x3928c0: ;
    r98 = DYMsg(r3, @selector(containsString:), @"年");
    if (!r98) goto label_0x3928f4;
    r99 = DYMsg(r3, @selector(containsString:), @"月");
    if (!r99) goto label_0x3928f4;
    r100 = DYMsg(r3, @selector(containsString:), @"日");
    if ((r100 & 1)) goto label_0x392920;

label_0x3928f4: ;
    r101 = DYMsg(r3, @selector(hasPrefix:), @"@");
    if (!r101) goto label_0x392974;
    r102 = DYMsg(r3, @selector(containsString:), @"·");
    if (!r102) goto label_0x392974;
    r103 = DYMsg(r3, @selector(length));
    if (r103 < 9) goto label_0x392974;

label_0x392920: ;
    if (!(v8 & 1)) goto label_0x392974;
    if (g_data_0x88f108) goto label_0x3928b8;
    if ((g_data_0x88beae & 1)) goto label_0x392438;
    r104 = DYMsg(arg0, @selector(textColor));
    r105 = hook_or_fn_0x3900d8(arg0, r104);
    goto label_0x392a48;

label_0x392974: ;
    if ((g_data_0x88beae & 1)) goto label_0x392438;
    r106 = hook_or_fn_0x392b94(arg0);
    if (r106) goto label_0x39243c;
    if (!(0 & 1)) goto label_0x39243c;
    r107 = DYMsg(arg0, @selector(class));
    r108 = DYCallSDK(NSStringFromClass, r107);
    r109 = DYMsg(r108, @selector(containsString:), @"Placeholder");
    if ((r109 & 1)) goto label_0x3929d8;
    r110 = DYMsg(r108, @selector(containsString:), @"Badge");
    if (!(r110 & 1)) goto label_0x3929e0;

label_0x3929d8: ;
    goto label_0x392a48;
    r111 = DYMsg(arg0, @selector(bounds));
    if (d2 <= 0.0) goto label_0x392a24;
    r112 = DYMsg(arg0, @selector(bounds));
    if (d2 > 20) goto label_0x392a24;
    r113 = DYMsg(arg0, @selector(bounds));
    if (d3 <= 0.0) goto label_0x392a24;
    r114 = DYMsg(arg0, @selector(bounds));
    if (d3 > 20) goto label_0x392a24;
    r115 = DYMsg(r3, @selector(length));
    if (r115 < 4) goto label_0x3929d8;

label_0x392a24: ;
    r116 = DYMsg(arg0, @selector(textColor));
    r117 = hook_or_fn_0x3900d8(arg0, r116);

label_0x392a48: ;
    goto label_0x39273c;

label_0x392a50: ;
    r118 = DYMsg(r3, @selector(containsString:), @"刚刚");
    if ((r118 & 1)) goto label_0x392ae0;
    r119 = DYMsg(r3, @selector(containsString:), @"分钟前");
    if ((r119 & 1)) goto label_0x392ae0;
    r120 = DYMsg(r3, @selector(containsString:), @"小时前");
    if ((r120 & 1)) goto label_0x392ae0;
    r121 = DYMsg(r3, @selector(containsString:), @"天前");
    if ((r121 & 1)) goto label_0x392ae0;
    r122 = DYMsg(r3, @selector(containsString:), @"月前");
    if ((r122 & 1)) goto label_0x392ae0;
    r123 = DYMsg(r3, @selector(containsString:), @"年前");
    if ((r123 & 1)) goto label_0x392ae0;
    r124 = DYMsg(r3, @selector(containsString:), @"昨天");
    if ((r124 & 1)) goto label_0x392ae0;
    r125 = DYMsg(r3, @selector(containsString:), @"前天");
    if ((r125 & 1)) goto label_0x392ae0;
    r126 = DYMsg(r3, @selector(containsString:), @"·");
    if (!r126) goto label_0x392b58;

label_0x392ae0: ;
    r127 = DYMsg(objc_getClass("NSCharacterSet"), @selector(decimalDigitCharacterSet));
    r128 = DYMsg(r3, @selector(rangeOfCharacterFromSet:), r127);
    if (r128 != 9223372036854775807) goto label_0x392b24;
    r129 = DYMsg(r3, @selector(containsString:), @"刚刚");
    if ((r129 & 1)) goto label_0x392b24;
    r130 = DYMsg(r3, @selector(containsString:), @"昨天");
    if (!(r130 & 1)) goto label_0x392b44;

label_0x392b2c: ;

label_0x392b38: ;
    goto label_0x39243c;

label_0x392b40: ;

label_0x392b44: ;
    r131 = DYMsg(r3, @selector(containsString:), @"前天");
    if ((r131 & 1)) goto label_0x392b28;

label_0x392b58: ;
    r132 = DYMsg(r3, @selector(containsString:), @"-");
    if (!r132) goto label_0x3927b4;
    r133 = DYMsg(r3, @selector(containsString:), @":");
    if (!(r133 & 1)) goto label_0x3927b4;
    goto label_0x392b28;

label_0x392b7c: ;
    r134 = DYCallSDK(dispatch_once, 0x88f208, __global_block_0x392d68);
    goto label_0x3926e8;

label_0x391f98: ;
label_0x391ff4: ;
label_0x392038: ;
label_0x392044: ;
label_0x392080: ;
label_0x392188: ;
label_0x3921b4: ;
label_0x392200: ;
label_0x392240: ;
label_0x392268: ;
label_0x392364: ;
label_0x39243c: ;
label_0x392448: ;
label_0x39244c: ;
label_0x392464: ;
label_0x3924e8: ;
label_0x392528: ;
label_0x39254c: ;
label_0x392580: ;
label_0x39266c: ;
label_0x392688: ;
label_0x3927b4: ;
label_0x3928b8: ;
label_0x3929e0: ;
label_0x392b24: ;
label_0x392b28: ;
    return (DYVal)DYVal();
}

// [0x392b94..0x392cb4] // Refs: UIColor
DYVal hook_or_fn_0x392b94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(layer));
    r2 = DYMsg(r1, @selector(cornerRadius));
    if (d0 < 2) goto label_0x392c9c;
    r3 = DYMsg(arg0, @selector(backgroundColor));
    if (!r3) goto label_0x392c9c;
    r4 = DYMsg(arg0, @selector(backgroundColor));
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r4 == r5) goto label_0x392ca0;
    r6 = DYMsg(arg0, @selector(backgroundColor));
    r7 = DYMsg(r6, @selector(getRed:green:blue:alpha:), 0, 0, 0, &local_0x8);
    if (!r7) goto label_0x392c5c;
    if (d8 > 0.08) goto label_0x392c94;

label_0x392c5c: ;
    r8 = DYMsg(arg0, @selector(backgroundColor));
    r9 = DYMsg(r8, @selector(getWhite:alpha:), 0, &local_0x8);
    if (!r9) goto label_0x392ca0;
    if (d8 <= 0.08) goto label_0x392ca0;

label_0x392c94: ;
    goto label_0x392ca4;

label_0x392ca0: ;
    return 0;

label_0x392c9c: ;
label_0x392ca4: ;
    return (DYVal)DYVal();
}

// [0x392cb4..0x392d68]
DYVal hook_or_fn_0x392cb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x392d24;
    if (g_data_0x88f1f8 != -1) goto label_0x392d50;

label_0x392cdc: ;
    r2 = DYMsg(g_data_0x88f1f0, @selector(containsObject:), arg0);
    if ((r2 & 1)) goto label_0x392d1c;
    r3 = DYMsg(arg0, @selector(hasPrefix:), @"展开");
    if ((r3 & 1)) goto label_0x392d1c;
    r4 = DYMsg(arg0, @selector(hasPrefix:), @"收起");
    if ((r4 & 1)) goto label_0x392d1c;
    r5 = DYMsg(arg0, @selector(hasPrefix:), @"查看");
    if (!(r5 & 1)) goto label_0x392d38;

label_0x392d1c: ;
    goto label_0x392d28;

label_0x392d24: ;
    return 0;

label_0x392d38: ;
    r6 = DYMsg(arg0, @selector(hasSuffix:), @"条回复");
    goto label_0x392d28;

label_0x392d50: ;
    r7 = DYCallSDK(dispatch_once, 0x88f1f8, __global_block_0x392e2c);
    goto label_0x392cdc;

label_0x392d28: ;
    return (DYVal)DYVal();
}

// [0x392d68..0x392e2c] // GlobalBlock struct @ 0x749528 | Refs: NSSet
DYVal __global_block_invoke_0x392d68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSSet"), @selector(setWithObjects:), @"回复");
    g_data_0x88f200 = r1;
    return g_data_0x88f200;
}

// [0x392e2c..0x392eb4] // GlobalBlock struct @ 0x749508 | Refs: NSSet
DYVal __global_block_invoke_0x392e2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSSet"), @selector(setWithObjects:), @"作者赞过");
    g_data_0x88f1f0 = r1;
    return g_data_0x88f1f0;
}

// [0x392eb4..0x392f1c]
DYVal hook_or_fn_0x392eb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x392ef0;
    r1 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(class_getName, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x392f0c;
    r3 = DYCallSDK(strstr, r2, "PGHostedWindow", arg2, arg3);
    if (!r3) goto label_0x392ef8;
    goto label_0x392f0c;

label_0x392ef0: ;
    goto label_0x392f0c;

label_0x392ef8: ;
    r4 = DYCallSDK(strstr, 0, "PictureInPicture");
    return (r4 != 0);

label_0x392f0c: ;
    return (DYVal)DYVal();
}

// [0x392f1c..0x393448]
DYVal hook_or_fn_0x392f1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal w1, w8;
    if (!arg0) goto label_0x393410;
    if ((g_data_0x88beb0 & 1)) goto label_0x393410;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x393410;
    if (!(g_data_0x88beae & 1)) goto label_0x393068;
    r2 = DYMsg(arg0, @selector(superview));

label_0x392f94: ;
    if (r2 > 0) goto label_0x393078;
    r3 = DYMsg(r2, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3);
    r5 = DYMsg(r4, @selector(hasPrefix:), @"DI");
    if ((r5 & 1)) goto label_0x393074;
    r6 = DYMsg(r4, @selector(hasPrefix:), @"TK");
    if ((r6 & 1)) goto label_0x393074;
    r7 = DYMsg(r4, @selector(hasPrefix:), @"DK");
    if ((r7 & 1)) goto label_0x393074;
    r8 = DYMsg(r4, @selector(hasPrefix:), @"DAI");
    if ((r8 & 1)) goto label_0x393074;
    r9 = DYMsg(r4, @selector(containsString:), @"ActionView");
    r10 = DYMsg(r4, @selector(containsString:), @"CommentFooter");
    if ((r10 & 1)) goto label_0x393010;
    r11 = DYMsg(r4, @selector(containsString:), @"CommentBaseFooter");
    if (!r11) goto label_0x393014;

label_0x393010: ;

label_0x393014: ;
    r12 = DYMsg(r4, @selector(containsString:), @"CommentNewCell");
    if (!(r12 & 1)) goto label_0x393028;

label_0x393020: ;
    goto label_0x393040;

label_0x393028: ;
    r13 = DYMsg(r4, @selector(containsString:), @"Comment");
    if (!r13) goto label_0x393040;
    r14 = DYMsg(r4, @selector(containsString:), @"Cell");
    if (r14) goto label_0x393020;

label_0x393040: ;
    r15 = DYMsg(r2, @selector(superview));
    goto label_0x392f94;

label_0x393068: ;
    r16 = hook_or_fn_0x393448(arg0);
    goto label_0x393410;

label_0x393078: ;
    if (w8 != 1) goto label_0x393410;
    r17 = DYMsg(arg0, @selector(image));
    if (!r17) goto label_0x39340c;
    r18 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb5);
    r19 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb6);
    r20 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb7);
    r21 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb8);
    r22 = DYMsg(r21, @selector(integerValue));
    if (r17 != r18) goto label_0x393180;
    if (r22 == 1) goto label_0x393274;
    if (r22 != 2) goto label_0x3931d8;
    r23 = hook_or_fn_0x3935cc(r18, 0x88beb8);
    if ((r23 & 1)) goto label_0x393400;
    r24 = DYMsg(arg0, @selector(tintColor));
    r25 = hook_or_fn_0x39352c(r24, 0x88beb8);
    if ((r25 & 1)) goto label_0x393400;
    r26 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb8, 0, 1);
    goto label_0x3931d8;
    r27 = DYCallSDK(objc_setAssociatedObject, arg0, r25, r17, 1);
    r28 = DYCallSDK(objc_setAssociatedObject, arg0, (r25 + 1), 0, 1);
    r29 = DYMsg(arg0, @selector(tintColor));
    r30 = DYCallSDK(objc_setAssociatedObject, arg0, (r25 + 4), r29, 1);
    r31 = DYCallSDK(objc_setAssociatedObject, arg0, (r25 + 2), 0, 1);

label_0x3931d8: ;
    r32 = hook_or_fn_0x3935cc(r17);
    if (!(r32 & 1)) goto label_0x393200;

label_0x3931e4: ;
    r33 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb8, 0x8022c0, 1);
    goto label_0x393400;

label_0x393200: ;
    if (0) goto label_0x393310;
    r34 = DYMsg(arg0, @selector(tintColor));
    r35 = hook_or_fn_0x39352c(r34);
    if (!(r35 & 1)) goto label_0x39330c;
    r36 = DYMsg(arg0, @selector(tintColor));
    r37 = hook_or_fn_0x393768(arg0);
    r38 = hook_or_fn_0x393904(arg0, r37);
    if (r36 != r38) goto label_0x3931e4;
    goto label_0x393310;

label_0x393274: ;
    r39 = DYMsg(arg0, @selector(tintColor));
    if (r39 == 0) goto label_0x3932f4;
    r40 = DYMsg(arg0, @selector(tintColor));
    r41 = hook_or_fn_0x39352c(r40);
    if (!r41) goto label_0x393304;
    *(r36 + 0xeb0) = 1;
    if (!r17) goto label_0x3932c0;
    r42 = DYMsg(arg0, @selector(setImage:), r17);

label_0x3932c0: ;
    r43 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb8, 0x8022c0, 1);
    r44 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb6, 0, 1);
    goto label_0x3931f8;
    goto label_0x3931d8;

label_0x393304: ;
    goto label_0x3931d8;

label_0x393310: ;
    r45 = hook_or_fn_0x393768(arg0);
    r46 = hook_or_fn_0x393904(arg0, r45);
    if (!r46) goto label_0x39336c;
    if ((1 == 1) != 1) goto label_0x393378;
    r47 = DYMsg(arg0, @selector(tintColor));
    if (r47 != r46) goto label_0x3933a0;
    goto label_0x3933fc;

label_0x39336c: ;
    r48 = hook_or_fn_0x393448(arg0);
    goto label_0x3933fc;

label_0x393378: ;
    if (r47) goto label_0x3933a0;
    r49 = DYMsg(arg0, @selector(tintColor));
    r50 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb9, r49, 1);
    r51 = DYMsg(r17, @selector(imageWithRenderingMode:), 2);
    r52 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb6, r51, 1);
    r53 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb7, r46, 1);
    r54 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb8, @(9007199261256542), 1);
    g_data_0x88beb0 = 1;
    r55 = DYMsg(arg0, @selector(setImage:), r51);
    r56 = DYMsg(arg0, @selector(setTintColor:), r46);
    g_data_0x88beb0 = 0;

label_0x393410: ;
    return arg0;
    if (w1 != 1) goto label_0x393444;
    r57 = DYCallSDK(objc_begin_catch, arg0);
    r58 = DYCallSDK(objc_end_catch, r57);
    goto label_0x3932c0;
    if (w1 != 1) goto label_0x393444;
    r59 = DYCallSDK(objc_begin_catch, r58);
    r60 = DYCallSDK(objc_end_catch, r59);
    goto label_0x3933f4;

label_0x393444: ;
    r61 = __Unwind_Resume();

label_0x393074: ;
label_0x393180: ;
label_0x3931f8: ;
label_0x3932f4: ;
label_0x39330c: ;
label_0x3933a0: ;
label_0x3933f4: ;
label_0x3933fc: ;
label_0x393400: ;
label_0x39340c: ;
    return (DYVal)DYVal();
}

// [0x393448..0x39352c]
DYVal hook_or_fn_0x393448(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal w1;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb8, arg2, arg3);
    if (!r1) goto label_0x393508;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb5, arg2, arg3);
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb9, arg2, arg3);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb8, 0, 1);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb5, 0, 1);
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb6, 0, 1);
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb9, 0, 1);
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb7, 0, 1);
    g_data_0x88beb0 = 1;
    if (!r2) goto label_0x3934f4;
    r9 = DYMsg(arg0, @selector(setImage:), r2);

label_0x3934f4: ;
    if (!r3) goto label_0x3934fc;
    r10 = DYMsg(arg0, @selector(setTintColor:), r3);
    g_data_0x88beb0 = 0;

label_0x393508: ;
    return arg0;
    if (w1 != 1) goto label_0x393528;
    r11 = DYCallSDK(objc_begin_catch, arg0);
    r12 = DYCallSDK(objc_end_catch, r11);
    goto label_0x3934fc;

label_0x393528: ;
    r13 = __Unwind_Resume();

label_0x3934fc: ;
    return (DYVal)DYVal();
}

// [0x39352c..0x3935cc]
DYVal hook_or_fn_0x39352c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0, local_0x10, local_0x18, local_0x8;
    double d0 = 0.0;
    if (!arg0) goto label_0x393550;
    r1 = hook_or_fn_0x3908b4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x39356c;

label_0x393550: ;
    return 0;

label_0x39356c: ;
    r2 = DYMsg(arg0, @selector(getRed:green:blue:alpha:), &local_0x18, &local_0x10, &local_0x8, &local_0x0);
    if (!r2) goto label_0x393554;
    if (d0 > 0.3) goto label_0x393554;
    goto label_0x393554;

label_0x393554: ;
    return (DYVal)DYVal();
}

// [0x3935cc..0x393768] // Refs: NSNumber
DYVal hook_or_fn_0x3935cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    DYVal stack_chk_guard, v8, v9;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d5 = 0.0, d6 = 0.0;
    if (!arg0) goto label_0x393624;
    r1 = DYMsg(arg0, @selector(CGImage));
    if (!r1) goto label_0x393624;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bc11, arg2, arg3);
    if (!r2) goto label_0x39362c;
    r3 = DYMsg(r2, @selector(boolValue));
    goto label_0x393744;

label_0x393624: ;
    goto label_0x393748;

label_0x39362c: ;
    r4 = DYCallSDK(bzero, &local_0x8, 1024);
    r5 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r4, 1024);
    r6 = DYCallSDK(CGBitmapContextCreate, &local_0x8, 16, 16, 8);
    if (!r6) goto label_0x393718;
    r7 = DYMsg(arg0, @selector(CGImage));
    r8 = DYCallSDK(CGContextDrawImage, r6, r7, 16, 8);
    r9 = DYCallSDK(CGContextRelease, r6, r7, 16, 8);
    if (!256) goto label_0x39370c;

label_0x393694: ;
    if (((*DYVal(v8)) / d0) > d1) goto label_0x393700;
    if ((((d5 / d0) / ((*DYVal(v8)) / d0)) - ((d6 / d0) / ((*DYVal(v8)) / d0))) > d2) goto label_0x393714;

label_0x393700: ;
    if ((v9 - 1)) goto label_0x393694;

label_0x39370c: ;
    goto label_0x393718;

label_0x393714: ;
    r10 = DYCallSDK(CGColorSpaceRelease, r5);
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 1);
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bc11, r11, 1);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x393764;
    return 1;

label_0x393764: ;

label_0x393718: ;
label_0x393744: ;
label_0x393748: ;
    return (DYVal)DYVal();
}

// [0x393768..0x393904] // Refs: UILabel
DYVal hook_or_fn_0x393768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(superview));

label_0x3937a0: ;
    if (!r1) goto label_0x3938e4;
    if (0 > 2) goto label_0x3938e4;
    r2 = DYMsg(v8[0xbe0], @selector(arrayWithObject:), r1);
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x393870;
    if (0 > 39) goto label_0x393870;
    r4 = DYMsg(r2, @selector(firstObject));
    r5 = DYMsg(r2, @selector(removeObjectAtIndex:), 0);
    r6 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r4, r6, 0);
    if (!(r7 & 1)) goto label_0x39380c;
    if (r4 != arg0) goto label_0x39389c;
    r8 = DYMsg(r4, @selector(subviews));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r9) goto label_0x393860;

label_0x393830: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x393840;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x393840: ;
    r11 = DYMsg(r2, @selector(addObject:), v8[0]);
    if ((0 + 1) < r9) goto label_0x393834;
    r12 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r12) goto label_0x393830;

label_0x393860: ;
    goto label_0x3937cc;
    r13 = DYMsg(r1, @selector(superview));
    goto label_0x3937a0;
    r14 = DYCallSDK(objc_getAssociatedObject, (0 + 1), 0x88beb3);
    if (!r14) goto label_0x3938c4;
    goto label_0x3938d8;

label_0x3938c4: ;
    r15 = DYMsg((0 + 1), @selector(textColor));
    if (stack_chk_guard != v8) goto label_0x393900;
    return r15;

label_0x393900: ;

label_0x3937cc: ;
label_0x39380c: ;
label_0x393834: ;
label_0x393870: ;
label_0x39389c: ;
label_0x3938d8: ;
label_0x3938e4: ;
    return (DYVal)DYVal();
}

// [0x393904..0x393a5c]
DYVal hook_or_fn_0x393904(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x10, local_0x18, local_0x20, local_0x28, local_0x8;
    DYVal stack_chk_guard, v30;
    double d0 = 0.0, d8 = 0.0;
    if (!(g_data_0x88beae & 1)) goto label_0x3939b8;
    if (!arg1) goto label_0x3939f8;
    r1 = hook_or_fn_0x3908b4(arg1, arg1, v30, arg3);
    if ((r1 & 1)) goto label_0x3939f8;
    r2 = DYMsg(arg0, @selector(traitCollection));
    r3 = DYMsg(arg1, @selector(resolvedColorWithTraitCollection:), r2);
    r4 = DYMsg(r3, @selector(getRed:green:blue:alpha:), &local_0x28, &local_0x20, &local_0x18, &local_0x10);
    if (!r4) goto label_0x3939c0;
    if (d0 <= 0.25) goto label_0x3939c0;
    goto label_0x3939d4;

label_0x3939b8: ;
    goto label_0x393a3c;
    r5 = DYMsg(0, @selector(getWhite:alpha:), &local_0x8, &local_0x10);

label_0x3939d4: ;
    if (d8 >= 0.0) goto label_0x393a14;

label_0x3939f8: ;
    r6 = DYMsg(arg0, @selector(traitCollection));
    r7 = DYMsg(r6, @selector(userInterfaceStyle));

label_0x393a14: ;
    r8 = hook_or_fn_0x390b24(g_data_0x88f118, (r7 == 2), &local_0x28);
    r9 = hook_or_fn_0x390cf8(r8, (r7 == 2), &local_0x28);
    if (stack_chk_guard != stack_chk_guard) goto label_0x393a58;
    return r9;

label_0x393a58: ;

label_0x3939c0: ;
label_0x393a3c: ;
    return (DYVal)DYVal();
}

// [0x393a5c..0x393d34] // Keys: DYInsCustomChatOtherTextColor, DYInsCustomChatSelfTextColor, DYInsCustomCommentAuthorColor, DYInsCustomCommentTextColor | Refs: NSUserDefaults
DYVal hook_or_fn_0x393a5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal w8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsCustomCommentTextColor");
    r3 = hook_or_fn_0x394be0(r2, arg1, @"DYInsCustomCommentTextColor", arg3);
    g_data_0x88f0d0 = r3;
    r4 = DYMsg(r1, @selector(stringForKey:), @"DYInsCustomCommentTimeColor");
    r5 = hook_or_fn_0x394be0(r4, arg1, @"DYInsCustomCommentTimeColor", arg3);
    g_data_0x88f0d8 = r5;
    r6 = DYMsg(r1, @selector(stringForKey:), @"DYInsCustomCommentAuthorColor");
    r7 = hook_or_fn_0x394be0(r6, arg1, @"DYInsCustomCommentAuthorColor", arg3);
    g_data_0x88f0e0 = r7;
    r8 = DYMsg(r1, @selector(stringForKey:), @"DYInsCustomFeedAuthorColor");
    r9 = hook_or_fn_0x394be0(r8, arg1, @"DYInsCustomFeedAuthorColor", arg3);
    g_data_0x88f0e8 = r9;
    r10 = DYMsg(r1, @selector(stringForKey:), @"DYInsCustomFeedDescColor");
    r11 = hook_or_fn_0x394be0(r10, arg1, @"DYInsCustomFeedDescColor", arg3);
    g_data_0x88f0f0 = r11;
    r12 = DYMsg(r1, @selector(stringForKey:), @"DYInsCustomChatOtherTextColor");
    r13 = hook_or_fn_0x394be0(r12, arg1, @"DYInsCustomChatOtherTextColor", arg3);
    g_data_0x88f0f8 = r13;
    r14 = DYMsg(r1, @selector(stringForKey:), @"DYInsCustomChatSelfTextColor");
    r15 = hook_or_fn_0x394be0(r14, arg1, @"DYInsCustomChatSelfTextColor", arg3);
    g_data_0x88f100 = r15;
    r16 = DYMsg(r1, @selector(stringForKey:), @"DYInsCustomFeedMetaColor");
    r17 = hook_or_fn_0x394be0(r16, arg1, @"DYInsCustomFeedMetaColor", arg3);
    g_data_0x88f108 = r17;
    r18 = DYMsg(r1, @selector(boolForKey:), @"DYInsGentleTextEnable");
    g_data_0x88beae = r18;
    r19 = DYMsg(r1, @selector(integerForKey:), @"DYInsGentleTextPalette");
    g_data_0x88f118 = ((r19 < 15) ? DYVal(r19 ) : DYVal(0));
    r20 = DYMsg(r1, @selector(stringForKey:), @"DYInsGentleTextCustomColors");
    r21 = DYMsg(((r20 == 0) ? DYVal(@"" ) : DYVal(r20)), @selector(isEqualToString:), g_data_0x88f110);
    if ((r21 & 1)) goto label_0x393cd0;
    r22 = DYMsg(((r20 == 0) ? DYVal(@"" ) : DYVal(r20)), @selector(copy));
    g_data_0x88f110 = r22;
    g_data_0x892230 = 0;
    g_data_0x8922a8 = 0;

label_0x393cd0: ;
    if (g_data_0x88f0d0) goto label_0x393d18;
    if (g_data_0x88f0d8) goto label_0x393d18;
    if (g_data_0x88f0e0) goto label_0x393d18;
    if (g_data_0x88f0e8) goto label_0x393d18;
    if (g_data_0x88f0f0) goto label_0x393d18;
    if (g_data_0x88f0f8) goto label_0x393d18;
    if (g_data_0x88f100) goto label_0x393d18;
    if (g_data_0x88f108) goto label_0x393d18;

label_0x393d18: ;
    g_data_0x88beaf = w8;
    return r1;
}

// [0x393d34..0x393d58] // GlobalBlock struct @ 0x749488 | Keys: DYInsCustomTextColorReset
DYVal __global_block_invoke_0x393d34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsCustomTextColorReset", @"恢复默认文字颜色", @"一键重置全部", __global_block_0x393d58);
}

// [0x393d58..0x393db4] // GlobalBlock struct @ 0x7494a8 | Refs: DAITheme
DYVal __global_block_invoke_0x393d58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v9;
    if (!arg2) goto label_0x393db0;
    r1 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), arg2, @"arrow.counterclockwise", @"恢复全部默认文字颜色？", @"将立即清空以上自定义文字颜色并关闭全局炫彩，恢复抖音原生配色。", @"确认恢复", @"取消", __global_block_0x393f30, v9);
    return r1;

label_0x393db0: ;
    return hook_or_fn_0x393db4();
}

// [0x393db4..0x393f30] // Keys: DYInsGentleTextCustomColors | Refs: NSArray, NSNotificationCenter, NSUserDefaults
DYVal hook_or_fn_0x393db4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40, local_0xa8;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 13);
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xa8, 16);
    if (!r3) goto label_0x393ec8;

label_0x393e94: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x393ea4;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(r1, @selector(removeObjectForKey:), (*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x393e98;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xa8, 16);
    if (r6) goto label_0x393e94;
    r7 = DYMsg(r1, @selector(synchronize));
    r8 = hook_or_fn_0x393a5c(r7, &local_0x0, &local_0xa8);
    r9 = hook_or_fn_0x45686c(r8, &local_0x0, &local_0xa8);
    r10 = hook_or_fn_0x487404(r9, &local_0x0, &local_0xa8);
    r11 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r12 = DYMsg(r11, @selector(postNotificationName:object:), @"TKKSConfigDidChangeNotification", 0);
    r13 = hook_or_fn_0x393f34(r11, @"TKKSConfigDidChangeNotification", 0);
    r14 = hook_or_fn_0x4b5278(r13, @"TKKSConfigDidChangeNotification", 0);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x393f2c;
    return r1;

label_0x393f2c: ;

label_0x393e98: ;
label_0x393ea4: ;
label_0x393ec8: ;
    return (DYVal)DYVal();
}

// [0x393f30..0x393f34] // GlobalBlock struct @ 0x7494c8
DYVal __global_block_invoke_0x393f30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x393db4(arg0, arg1, arg2, arg3);
}

// [0x393f34..0x393f4c]
DYVal hook_or_fn_0x393f34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x393f4c, arg2, arg3);
}

// [0x393f4c..0x394060] // GlobalBlock struct @ 0x7494e8 | Refs: UIApplication, UIWindowScene
DYVal __global_block_invoke_0x393f4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r3) goto label_0x394048;

label_0x393fa8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x393fb8;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x393fb8: ;
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x394030;
    r7 = DYMsg(v8[0], @selector(windows));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r8) goto label_0x39402c;

label_0x393ff0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x394000;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r10 & 1)) goto label_0x394014;
    r11 = hook_or_fn_0x394060((*DYVal(v8))[0], 0);
    if ((0 + 1) < r8) goto label_0x393ff4;
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r12) goto label_0x393ff0;
    if ((0 + 1) < r3) goto label_0x393fac;
    r13 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r13) goto label_0x393fa8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x39405c;
    return r2;

label_0x39405c: ;

label_0x393fac: ;
label_0x393ff4: ;
label_0x394000: ;
label_0x394014: ;
label_0x39402c: ;
label_0x394030: ;
label_0x394048: ;
    return (DYVal)DYVal();
}

// [0x394060..0x394170] // Refs: UIImageView, UILabel, YYLabel
DYVal hook_or_fn_0x394060(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x394158;
    if (arg1 > 28) goto label_0x394158;
    r1 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x3940a0;
    r3 = hook_or_fn_0x390e00(arg0, r1, v30, arg3);
    goto label_0x394158;

label_0x3940a0: ;
    r4 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x3940bc;
    r6 = hook_or_fn_0x392f1c(arg0, r4);
    r7 = DYMsg(arg0, @selector(class));
    r8 = DYCallSDK(NSStringFromClass, r7, r4);
    r9 = DYMsg(r8, @selector(isEqualToString:), @"IESIMTextKitLabel");
    if (!r9) goto label_0x3940e0;
    r10 = hook_or_fn_0x38e864(arg0, r4, @"IESIMTextKitLabel");
    goto label_0x394154;

label_0x3940e0: ;
    if (!DYCallSDK(NSClassFromString, @"YYLabel")) goto label_0x394104;
    r11 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"YYLabel"));
    if (!(r11 & 1)) goto label_0x394104;
    r12 = hook_or_fn_0x39121c(arg0, DYCallSDK(NSClassFromString, @"YYLabel"));
    goto label_0x394154;
    r13 = DYMsg(arg0, @selector(subviews));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r14) goto label_0x394150;

label_0x394120: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x394130;
    r15 = DYCallSDK(objc_enumerationMutation, r13);
    r16 = hook_or_fn_0x394060((*DYVal(v8))[0], (arg1 + 1));
    if ((0 + 1) < r14) goto label_0x394124;
    r17 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r17) goto label_0x394120;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x39416c;
    return arg0;

label_0x39416c: ;

label_0x3940bc: ;
label_0x394104: ;
label_0x394124: ;
label_0x394130: ;
label_0x394150: ;
label_0x394154: ;
label_0x394158: ;
    return (DYVal)DYVal();
}

// [0x394170..0x3941f4] // GlobalBlock struct @ 0x7493e8 | Keys: DYInsGentleTextCustomColors | Refs: NSUserDefaults
DYVal __global_block_invoke_0x394170(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsGentleTextCustomColors");
    r3 = DYMsg(r2, @selector(length));
    r4 = hook_or_fn_0x4c2740(@"DYInsGentleTextCustomColors", @"自定义炫彩三色", ((r3 == 0) ? DYVal(@"默认粉紫蓝" ) : DYVal(r2)), __global_block_0x3941f4);
    return r4;
}

// [0x3941f4..0x3942cc] // GlobalBlock struct @ 0x749408 | Refs: NSMutableArray
DYVal __global_block_invoke_0x3941f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x40, local_0x8;
    if (!arg2) goto label_0x3942b4;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x750b70 = &local_0x8;
    return (DYVal(&local_0x8[0x10]))(&local_0x8, arg1, arg2, arg3);
    r2 = __Block_object_dispose(&local_0x40, 8, arg2, arg3);
    return arg1;
    r3 = __Block_object_dispose(&local_0x40, 8, arg2, arg3);
    r4 = __Unwind_Resume(arg1, 8, arg2, arg3);

label_0x3942b4: ;
    return (DYVal)DYVal();
}

// [0x3942cc..0x3942e8]
DYVal hook_or_fn_0x3942cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    return arg1[0x28];
}

// [0x3942e8..0x3942ec]
DYVal hook_or_fn_0x3942e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x3942ec..0x3943f0] // Refs: DICustomColorPickerRelay, NSString, UIColorPickerViewController
DYVal hook_or_fn_0x3942ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10;
    r1 = DYMsg(objc_getClass("UIColorPickerViewController"), @selector(new));
    r2 = DYMsg(arg0[0x20], @selector(count));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"自定义炫彩三色 %lu/3");
    r4 = DYMsg(r1, @selector(setTitle:), r3);
    r5 = DYMsg(r1, @selector(setSupportsAlpha:), 0);
    r6 = DYMsg(objc_getClass("DICustomColorPickerRelay"), @selector(new));
    r7 = DYMsg(r6, @selector(setOnceOnly:), 1);
    r8 = DYMsg(r6, @selector(setOnPick:), &local_0x10);
    r9 = DYCallSDK(objc_setAssociatedObject, r1, "di_gentle_relay", r6, 1);
    r10 = DYMsg(r1, @selector(setDelegate:), r6);
    r11 = DYMsg(arg0[0x28], @selector(presentedViewController));
    if (r11) goto label_0x3943c8;
    r12 = DYMsg(arg0[0x28], @selector(presentViewController:animated:completion:), r1, 1, 0);
    return r1;

label_0x3943c8: ;
    return (DYVal)DYVal();
}

// [0x3943f0..0x394504] // Keys: DYInsGentleTextCustomColors, DYInsGentleTextPalette | Refs: NSUserDefaults
DYVal hook_or_fn_0x3943f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    r1 = hook_or_fn_0x394504(arg1, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(addObject:), r1);
    r3 = DYMsg(arg0[0x20], @selector(count));
    if (r3 < 3) goto label_0x3944cc;
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(arg0[0x20], @selector(componentsJoinedByString:), @",");
    r6 = DYMsg(r4, @selector(setObject:forKey:), r5, @"DYInsGentleTextCustomColors");
    r7 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r8 = DYMsg(r7, @selector(setInteger:forKey:), 14, @"DYInsGentleTextPalette");
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(r9, @selector(synchronize));
    r11 = hook_or_fn_0x3945c4(r9, arg1, 14, @"DYInsGentleTextPalette");
    return hook_or_fn_0x4b5278(r11, arg1, 14, @"DYInsGentleTextPalette");
    r12 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, 14, @"DYInsGentleTextPalette");
    return r12;

label_0x3944cc: ;
    return (DYVal)DYVal();
}

// [0x394504..0x3945c4] // Refs: NSString
DYVal hook_or_fn_0x394504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x18, local_0x20, local_0x28;
    DYVal v29;
    if (!arg0) goto label_0x3945a8;
    r1 = DYMsg(arg0, @selector(getRed:green:blue:alpha:), (v29 - 0x18), (v29 - 0x20), &local_0x28, &local_0x20);
    if ((r1 & 1)) goto label_0x394550;
    r2 = DYMsg(arg0, @selector(getWhite:alpha:), &local_0x18, &local_0x20);
    if (!r2) goto label_0x394550;

label_0x394550: ;
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"#%02X%02X%02X");
    goto label_0x3945b0;

label_0x3945a8: ;
    return @"#FFFFFF";

label_0x3945b0: ;
    return (DYVal)DYVal();
}

// [0x3945c4..0x394610] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x3945c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x393a5c(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45686c(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x487404(r2, arg1, arg2, arg3);
    r4 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r5 = DYMsg(r4, @selector(postNotificationName:object:), @"TKKSConfigDidChangeNotification", 0);
    r6 = hook_or_fn_0x393f34(r4, arg1, @"TKKSConfigDidChangeNotification", 0);
    return hook_or_fn_0x4b5278(r6, arg1, @"TKKSConfigDidChangeNotification", 0);
}

// [0x394610..0x394624]
DYVal hook_or_fn_0x394610(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x8][0x28][0x10])(arg0[0x20][0x8][0x28], arg0[0x20][0x8][0x28][0x10], arg2, arg3);
}

// [0x394624..0x39467c] // GlobalBlock struct @ 0x7493a8 | Keys: DYInsGentleTextPalette
DYVal __global_block_invoke_0x394624(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsGentleTextPalette", @"炫彩配色方案", @[@"C1 · 晨雾极光", @"C2 · 蜜桃奶霜", @"C3 · 晴空薄荷", @"C4 · 暮色星海", @"C5 · 莫兰迪虹彩", @"C6 · 珍珠母贝", @"C7 · 樱花绯红", @"C8 · 鎏金琥珀", @"C9 · 冰川银蓝", @"C10 · 薰衣草雾", @"C11 · 落日橘红", @"C12 · 翡翠森林", /* +3 more */], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x39467c, @[@"C1 · 晨雾极光", @"C2 · 蜜桃奶霜", @"C3 · 晴空薄荷", @"C4 · 暮色星海", @"C5 · 莫兰迪虹彩", @"C6 · 珍珠母贝", @"C7 · 樱花绯红", @"C8 · 鎏金琥珀", @"C9 · 冰川银蓝", @"C10 · 薰衣草雾", @"C11 · 落日橘红", @"C12 · 翡翠森林", /* +3 more */], arg3);
    return r1;
}

// [0x39467c..0x394680] // GlobalBlock struct @ 0x7493c8
DYVal __global_block_invoke_0x39467c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3945c4(arg0, arg1, arg2, arg3);
}

// [0x394680..0x3946d8] // GlobalBlock struct @ 0x749368 | Keys: DYInsGentleTextEnable
DYVal __global_block_invoke_0x394680(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsGentleTextEnable", @"全局炫彩改色", @"打开后未单独设色的文字统一走三色渐变；单项颜色优先，弹幕不改", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3946d8, @"打开后未单独设色的文字统一走三色渐变；单项颜色优先，弹幕不改", arg3);
    return r1;
}

// [0x3946d8..0x3946dc] // GlobalBlock struct @ 0x749388
DYVal __global_block_invoke_0x3946d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3945c4(arg0, arg1, arg2, arg3);
}

// [0x3946dc..0x3946f0] // GlobalBlock struct @ 0x749348 | Keys: DYInsCustomFeedMetaColor
DYVal __global_block_invoke_0x3946dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3946f0(@"DYInsCustomFeedMetaColor", @"抖音号/时间/IP颜色", arg2, arg3);
}

// [0x3946f0..0x3947a8] // Refs: NSUserDefaults
DYVal hook_or_fn_0x3946f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), arg0);
    r3 = DYMsg(r2, @selector(length));
    r4 = hook_or_fn_0x4c2740(arg0, arg1, ((r3 == 0) ? DYVal(@"默认" ) : DYVal(r2)), &local_0x0);
    return r4;
}

// [0x3947a8..0x394a20] // Refs: DAIInsDialogAction, DAITheme, NSArray, NSString
DYVal hook_or_fn_0x3947a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x18, local_0x40, local_0x70, local_0x78;
    DYVal stack_chk_guard, v29;
    if (!arg2) goto label_0x3949e4;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), (*DYVal(arg0)));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x3949b4;
    *&local_0x70 = /* weak */ arg1;
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"当前已设为 %@，是否恢复为默认颜色？");
    r5 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"恢复默认颜色", 2, &local_0x40);
    r6 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"重新选择颜色", 0, &local_0x18);
    r7 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x88), 3);
    r9 = DYMsg(r8, @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), arg2, @"eyedropper", 0, r4, r8);
    goto label_0x3949bc;

label_0x3949b4: ;
    return (DYVal(&local_0x78[0x10]))(&local_0x78);
    if (stack_chk_guard != &local_0x78[0x10]) goto label_0x3949fc;
    return arg1;

label_0x3949fc: ;
    goto label_0x394a10;
    goto label_0x394a1c;
    r10 = __Unwind_Resume(&local_0x70);

label_0x3949bc: ;
label_0x3949e4: ;
label_0x394a10: ;
label_0x394a1c: ;
    return (DYVal)DYVal();
}

// [0x394a20..0x394b34] // Refs: DICustomColorPickerRelay, NSUserDefaults, UIColorPickerViewController
DYVal hook_or_fn_0x394a20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x38, local_0x8;
    DYVal v30;
    r1 = DYMsg(objc_getClass("UIColorPickerViewController"), @selector(new));
    r2 = DYMsg(r1, @selector(setTitle:), arg0[0x20]);
    r3 = DYMsg(r1, @selector(setSupportsAlpha:), 0);
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(stringForKey:), arg0[0x28]);
    r6 = hook_or_fn_0x394be0(r5, v30, arg0[0x28], arg3);
    if (!r6) goto label_0x394a98;
    r7 = DYMsg(r1, @selector(setSelectedColor:), r6);
    r8 = DYMsg(objc_getClass("DICustomColorPickerRelay"), @selector(new));
    *&local_0x38 = /* weak */ arg0[0x30];
    r9 = DYMsg(r8, @selector(setOnPick:), &local_0x8);
    r10 = DYCallSDK(objc_setAssociatedObject, r1, "di_txt_col_relay", r8, 1);
    r11 = DYMsg(r1, @selector(setDelegate:), r8);
    r12 = DYMsg(arg0[0x38], @selector(presentViewController:animated:completion:), r1, 1, 0);
    return r1;
    goto label_0x394b28;
    r13 = __Unwind_Resume(r1, "di_txt_col_relay", r1, 1);

label_0x394a98: ;
label_0x394b28: ;
    return (DYVal)DYVal();
}

// [0x394b34..0x394bdc] // Keys: DYInsStyleHomeTagColor, DYInsStyleHomeTagColorHex | Refs: NSUserDefaults
DYVal hook_or_fn_0x394b34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(removeObjectForKey:), arg0[0x20]);
    r3 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"DYInsStyleHomeTagColorHex");
    if (!r3) goto label_0x394ba0;
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(removeObjectForKey:), @"DYInsStyleHomeTagColor");

label_0x394ba0: ;
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(synchronize));
    r8 = DYMsg(*(arg0 + 0x28), @selector(setDetail:), @"默认");
    r9 = hook_or_fn_0x3945c4(*(arg0 + 0x28), @"默认");
    return hook_or_fn_0x4b5278(r9, @"默认");
}

// [0x394bdc..0x394be0]
DYVal hook_or_fn_0x394bdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);
}

// [0x394be0..0x394d7c] // Refs: NSCharacterSet, NSScanner, NSString, UIColor
DYVal hook_or_fn_0x394be0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x8;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x394cf4;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x394cf4;
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = DYMsg(r5, @selector(uppercaseString));
    r7 = DYMsg(r6, @selector(hasPrefix:), @"#");
    if (!r7) goto label_0x394c78;
    r8 = DYMsg(r6, @selector(substringFromIndex:), 1);

label_0x394c78: ;
    r9 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r8);
    r10 = DYMsg(r9, @selector(scanHexLongLong:), &local_0x8);
    if (!r10) goto label_0x394d60;
    r11 = DYMsg(r9, @selector(isAtEnd));
    if (!r11) goto label_0x394d60;
    r12 = DYMsg(r8, @selector(length));
    if (r12 != 6) goto label_0x394cfc;
    goto label_0x394d4c;

label_0x394cf4: ;
    goto label_0x394d6c;
    r13 = DYMsg(r8, @selector(length));
    if (r13 != 8) goto label_0x394d60;

label_0x394d4c: ;
    r14 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x394d64;

label_0x394d60: ;
    return 0;

label_0x394cfc: ;
label_0x394d64: ;
label_0x394d6c: ;
    return (DYVal)DYVal();
}

// [0x394d7c..0x394e00] // Refs: NSUserDefaults
DYVal hook_or_fn_0x394d7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x394504(arg1, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(setObject:forKey:), r1, arg0[0x20]);
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(synchronize));
    r6 = DYMsg(*(arg0 + 0x28), @selector(setDetail:), r1);
    r7 = hook_or_fn_0x3945c4(*(arg0 + 0x28), arg1, r1, arg0[0x20]);
    r8 = hook_or_fn_0x4b5278(r7, arg1, r1, arg0[0x20]);
    return r1;
}

// [0x394e00..0x394e14] // GlobalBlock struct @ 0x749328 | Keys: DYInsCustomChatSelfTextColor
DYVal __global_block_invoke_0x394e00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3946f0(@"DYInsCustomChatSelfTextColor", @"聊天自己字体颜色", arg2, arg3);
}

// [0x394e14..0x394e28] // GlobalBlock struct @ 0x749308 | Keys: DYInsCustomChatOtherTextColor
DYVal __global_block_invoke_0x394e14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3946f0(@"DYInsCustomChatOtherTextColor", @"聊天对方字体颜色", arg2, arg3);
}

// [0x394e28..0x394e3c] // GlobalBlock struct @ 0x7492e8 | Keys: DYInsCustomFeedDescColor
DYVal __global_block_invoke_0x394e28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3946f0(@"DYInsCustomFeedDescColor", @"视频简介颜色", arg2, arg3);
}

// [0x394e3c..0x394e50] // GlobalBlock struct @ 0x7492c8 | Keys: DYInsCustomFeedAuthorColor
DYVal __global_block_invoke_0x394e3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3946f0(@"DYInsCustomFeedAuthorColor", @"作者昵称颜色", arg2, arg3);
}

// [0x394e50..0x394e64] // GlobalBlock struct @ 0x7492a8 | Keys: DYInsCustomCommentAuthorColor
DYVal __global_block_invoke_0x394e50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3946f0(@"DYInsCustomCommentAuthorColor", @"评论用户昵称颜色", arg2, arg3);
}

// [0x394e64..0x394e78] // GlobalBlock struct @ 0x749288 | Keys: DYInsCustomCommentTimeColor
DYVal __global_block_invoke_0x394e64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3946f0(@"DYInsCustomCommentTimeColor", @"评论时间颜色", arg2, arg3);
}

// [0x394e78..0x394e8c] // GlobalBlock struct @ 0x749268 | Keys: DYInsCustomCommentTextColor
DYVal __global_block_invoke_0x394e78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3946f0(@"DYInsCustomCommentTextColor", @"评论正文颜色", arg2, arg3);
}

// [0x394e8c..0x394ea0] // GlobalBlock struct @ 0x749248 | Keys: DYInsStyleHomeTagColorHex
DYVal __global_block_invoke_0x394e8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3946f0(@"DYInsStyleHomeTagColorHex", @"文案 @ / # 标签颜色", arg2, arg3);
}

// [0x394ea0..0x394ed4]
DYVal hook_or_fn_0x394ea0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!(g_data_0x88beae & 1)) goto label_0x394ed0;
    r1 = hook_or_fn_0x390924(1, arg1, arg2, arg3);
    return r1;
    return 0;

label_0x394ed0: ;
    return (DYVal)DYVal();
}

// [0x394ed4..0x394ef8]
DYVal hook_or_fn_0x394ed4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return g_data_0x88f0e8;
}

// [0x394ef8..0x394f1c]
DYVal hook_or_fn_0x394ef8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return g_data_0x88f0f0;
}

// [0x394f1c..0x394f40]
DYVal hook_or_fn_0x394f1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return g_data_0x88f0f8;
}

// [0x394f40..0x394f64]
DYVal hook_or_fn_0x394f40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return g_data_0x88f100;
}

#pragma mark - @implementation DIPendingHookRecord

@implementation DIPendingHookRecord

// [0x395218..0x39521c]
- (BOOL)isAddMethod {
    return self->_isAddMethod;
}

// [0x39521c..0x395220]
- (void)setIsAddMethod:(BOOL)isAddMethod {
    self->_isAddMethod = isAddMethod;
    return;
}

// [0x395220..0x395224]
- (Class)cls {
    return self->_cls;
}

// [0x395224..0x395228]
- (void)setCls:(Class)cls {
    self->_cls = cls;
    return;
}

// [0x395228..0x39522c]
- (SEL)sel {
    return self->_sel;
}

// [0x39522c..0x395230]
- (void)setSel:(SEL)sel {
    self->_sel = sel;
    return;
}

// [0x395230..0x395234]
- (void * *)newIMP {
    return self->_newIMP;
}

// [0x395234..0x395238]
- (void)setNewIMP:(void * *)newIMP {
    self->_newIMP = newIMP;
    return;
}

// [0x395238..0x39523c]
- (void * **)origIMP {
    return self->_origIMP;
}

// [0x39523c..0x395240]
- (void)setOrigIMP:(void * **)origIMP {
    self->_origIMP = origIMP;
    return;
}

// [0x395240..0x395244]
- (id)types {
    return self->_types;
}

// [0x395244..0x395248]
- (void)setTypes:(id)types {
    self->_types = types;
    return;
}


@end
