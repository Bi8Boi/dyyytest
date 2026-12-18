// ============================================================================
//  DIInsIGCommentRowCell.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsIGCommentRowCell : UITableViewCell
//  Layout    : Binary Class @ 0x887370 | Instance Size: 128 bytes
//  Members   : 15 ivars, 15 properties, 41 methods, 5 helper/hook funcs
//  Class Refs: NSAttributedString, NSData, NSDictionary, NSMutableAttributedString, NSMutableParagraphStyle, NSString, NSURL, NSURLSession (+10 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x39c1f4..0x39c270] // Refs: UIImage
DYVal hook_or_fn_0x39c1f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x39c264;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    if (!r2) goto label_0x39c264;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg1, arg3);
    return arg1;

label_0x39c264: ;
    return (DYVal)DYVal();
}

// [0x39c270..0x39c2ec] // GlobalBlock struct @ 0x7498b8 | Refs: NSData, UIImage
DYVal __global_block_invoke_0x39c270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSData"), @selector(dataWithBytesNoCopy:Asset:length:freeWhenDone:), /* Embedded, Resources/asset_png_00_0x5d3b70.png */ &kAsset_0x5d3b70, 0x417, 0);
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:scale:), r1, 0x417);
    r3 = DYMsg(r2, @selector(imageWithRenderingMode:), 2);
    g_data_0x88f2b8 = r3;
    return r1;
}

// [0x39c2ec..0x39c34c] // GlobalBlock struct @ 0x749878 | Refs: UIGraphicsImageRenderer
DYVal __global_block_invoke_0x39c2ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:), arg2);
    r2 = DYMsg(r1, @selector(imageWithActions:), __global_block_0x39c34c);
    r3 = DYMsg(r2, @selector(imageWithRenderingMode:), 1);
    g_data_0x88f2a8 = r3;
    return r1;
}

// [0x39c34c..0x39c4c4] // GlobalBlock struct @ 0x749898 | Refs: UIBezierPath, UIColor
DYVal __global_block_invoke_0x39c34c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v4, v5;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r3 = DYMsg(r2, @selector(CGColor));
    r4 = DYCallSDK(CGContextSetFillColorWithColor, r1, r3, arg2, arg3);
    r5 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r6 = DYMsg(r5, @selector(moveToPoint:), arg2);
    r7 = DYMsg(r5, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r8 = DYMsg(r5, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r9 = DYMsg(r5, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r10 = DYMsg(r5, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r11 = DYMsg(r5, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r12 = DYMsg(r5, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r13 = DYMsg(r5, @selector(closePath));
    r14 = DYMsg(r5, @selector(fill));
    return r5;
}

// [0x39c4c4..0x39c534]
DYVal hook_or_fn_0x39c4c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!*(arg0 + 0x30)) goto label_0x39c52c;
    r1 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x30), 0x88bec5, arg2, arg3);
    r2 = DYMsg(r1, @selector(isEqualToString:), arg0[0x20]);
    if (!r2) goto label_0x39c52c;
    r3 = DYMsg(*(arg0 + 0x30), @selector(setImage:), arg0[0x28]);
    return *(arg0 + 0x30);

label_0x39c52c: ;
    return v0;
}

#pragma mark - @implementation DIInsIGCommentRowCell

@implementation DIInsIGCommentRowCell

// [0x39a990..0x39ad70]
- (id)initWithStyle:(NSInteger)style reuseIdentifier:(id)reuseIdentifier {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsIGCommentRowCell")), @selector(initWithStyle:reuseIdentifier:), style, reuseIdentifier);
    if (!r1) goto label_0x39ad64;
    r2 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r6 = DYMsg(r1, @selector(contentView));
    r7 = DYMsg(r6, @selector(setBackgroundColor:), r5);
    r8 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_avatarIV = r8;
    r9 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_avatarIV, @selector(setContentMode:), 2);
    r10 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_avatarIV, @selector(setClipsToBounds:), 1);
    r11 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_avatarIV, @selector(layer));
    r12 = DYMsg(r11, @selector(setBorderWidth:), 0.5);
    r13 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_avatarIV, @selector(setUserInteractionEnabled:), 1);
    r14 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleAuthor));
    r15 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_avatarIV, @selector(addGestureRecognizer:), r14);
    r16 = DYMsg(r1, @selector(contentView));
    r17 = DYMsg(r16, @selector(addSubview:), ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_avatarIV);
    r18 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_headerLbl = r18;
    r19 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_headerLbl, @selector(setNumberOfLines:), 1);
    r20 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_headerLbl, @selector(setLineBreakMode:), 4);
    r21 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_headerLbl, @selector(setUserInteractionEnabled:), 1);
    r22 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleAuthor));
    r23 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_headerLbl, @selector(addGestureRecognizer:), r22);
    r24 = DYMsg(r1, @selector(contentView));
    r25 = DYMsg(r24, @selector(addSubview:), ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_headerLbl);
    r26 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_bodyLbl = r26;
    r27 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_bodyLbl, @selector(setNumberOfLines:), 0);
    r28 = DYMsg(r1, @selector(contentView));
    r29 = DYMsg(r28, @selector(addSubview:), ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_bodyLbl);
    r30 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_attachIV = r30;
    r31 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_attachIV, @selector(setContentMode:), 2);
    r32 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_attachIV, @selector(setClipsToBounds:), 1);
    r33 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_attachIV, @selector(layer));
    r34 = DYMsg(r33, @selector(setCornerRadius:), 10);
    r35 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_attachIV, @selector(setHidden:), 1);
    r36 = DYMsg(r1, @selector(contentView));
    r37 = DYMsg(r36, @selector(addSubview:), ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_attachIV);
    r38 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_replyBtn = r38;
    r39 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, @selector(handleAuthor));
    r40 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_replyBtn, @selector(titleLabel));
    r41 = DYMsg(r40, @selector(setFont:), r39);
    r42 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_replyBtn, @selector(setContentHorizontalAlignment:), 1);
    r43 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_replyBtn, @selector(setTitle:forState:), @"回复", 0);
    r44 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_replyBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleReply), 64);
    r45 = DYMsg(r1, @selector(contentView));
    r46 = DYMsg(r45, @selector(addSubview:), ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_replyBtn);
    r47 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_expandWrap = r47;
    r48 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_expandWrap, @selector(setHidden:), 1);
    r49 = DYMsg(r1, @selector(contentView));
    r50 = DYMsg(r49, @selector(addSubview:), ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_expandWrap);
    r51 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_expandDash = r51;
    r52 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_expandWrap, @selector(addSubview:), ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_expandDash);
    r53 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_expandBtn = r53;
    r54 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, @selector(handleReply));
    r55 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_expandBtn, @selector(titleLabel));
    r56 = DYMsg(r55, @selector(setFont:), r54);
    r57 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_expandBtn, @selector(setContentHorizontalAlignment:), 1);
    r58 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_expandBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleExpand), 64);
    r59 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_expandWrap, @selector(addSubview:), ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_expandBtn);
    r60 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_likeBtn = r60;
    r61 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_likeBtn, @selector(imageView));
    r62 = DYMsg(r61, @selector(setContentMode:), 1);
    r63 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_likeBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleLike), 64);
    r64 = DYMsg(r1, @selector(contentView));
    r65 = DYMsg(r64, @selector(addSubview:), ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_likeBtn);
    r66 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_likeCntLbl = r66;
    r67 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_likeBtn, @selector(handleLike));
    r68 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_likeCntLbl, @selector(setFont:), r67);
    r69 = DYMsg(((DIInsIGCommentRowCell *)(id)DYVal(r1))->_likeCntLbl, @selector(setTextAlignment:), 1);
    r70 = DYMsg(r1, @selector(contentView));
    r71 = DYMsg(r70, @selector(addSubview:), ((DIInsIGCommentRowCell *)(id)DYVal(r1))->_likeCntLbl);

label_0x39ad64: ;
    return r1;
}

// [0x39ad70..0x39ae04]
- (void)prepareForReuse {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsIGCommentRowCell")), @selector(prepareForReuse));
    r2 = DYMsg(self, @selector(avatarIV));
    r3 = DYCallSDK(objc_setAssociatedObject, r2, 0x88bec5, 0, 3);
    r4 = DYMsg(self, @selector(avatarIV));
    r5 = DYMsg(r4, @selector(setImage:), 0);
    r6 = DYMsg(self, @selector(attachIV));
    r7 = DYMsg(r6, @selector(setImage:), 0);
    r8 = DYMsg(self, @selector(attachIV));
    r9 = DYMsg(r8, @selector(setHidden:), 1);
    return;
}

// [0x39ae04..0x39b920]
- (void)configureWithItem:(id)item dark:(BOOL)dark {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113;
    DYVal local_0x58, local_0x88, local_0x90, local_0xa0, local_0xb0;
    DYVal stack_chk_guard, v0, v2, v29, v3, v4, v5, v8, w1;
    r1 = DYMsg(self, @selector(setCommentItem:), item);
    if (!(dark & 1)) goto label_0x39af00;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), item, dark, v4, v5);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), item, dark, v4, v5);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), item, dark);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), item, dark, v4, v5);
    goto label_0x39afc8;

label_0x39af00: ;
    r6 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x39afc8: ;
    r10 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r11 = DYMsg(self, @selector(avatarIV));
    r12 = DYMsg(r11, @selector(setBackgroundColor:), r10);
    r13 = DYMsg(r8, @selector(CGColor));
    r14 = DYMsg(self, @selector(avatarIV));
    r15 = DYMsg(r14, @selector(layer));
    r16 = DYMsg(r15, @selector(setBorderColor:), r13);
    r17 = DYMsg(self, @selector(avatarIV));
    r18 = DYMsg(item, @selector(avatarURLs));
    if (!r17) goto label_0x39b214;
    r19 = DYMsg(r18, @selector(firstObject));
    r20 = DYCallSDK(objc_getAssociatedObject, r17, 0x88bec5, r13);
    r21 = DYMsg(((r19 == 0) ? DYVal(@"" ) : DYVal(r19)), @selector(length));
    if (!r21) goto label_0x39b0d0;
    r22 = DYMsg(r20, @selector(isEqualToString:), ((r19 == 0) ? DYVal(@"" ) : DYVal(r19)));
    if (!r22) goto label_0x39b0d0;
    r23 = DYMsg(r17, @selector(image));
    if (r23) goto label_0x39b20c;
    r24 = DYCallSDK(objc_setAssociatedObject, r17, 0x88bec5, ((r19 == 0) ? DYVal(@"" ) : DYVal(r19)), 3);
    r25 = DYCallSDK(NSSelectorFromString, @"bd_cancelImageLoad", 0x88bec5, ((r19 == 0) ? DYVal(@"" ) : DYVal(r19)), 3);
    r26 = DYCallSDK(objc_opt_respondsToSelector, r17, r25, ((r19 == 0) ? DYVal(@"" ) : DYVal(r19)), 3);
    if (!(r26 & 1)) goto label_0x39b0fc;
    r27 = DYMsg(r17, r25, ((r19 == 0) ? DYVal(@"" ) : DYVal(r19)));
    r28 = DYMsg(r17, @selector(setImage:), 0);
    r29 = DYMsg(r18, @selector(count));
    if (!r29) goto label_0x39b20c;
    r30 = DYCallSDK(NSSelectorFromString, @"setImageWithURLArray:placeholder:", r25, 0, 3);
    r31 = DYCallSDK(NSSelectorFromString, @"bd_setImageWithURL:placeholder:", r25, 0, 3);
    r32 = DYCallSDK(objc_opt_respondsToSelector, r17, r30, 0, 3);
    if (!(r32 & 1)) goto label_0x39b144;
    r33 = DYMsg(r17, r30, r18);
    goto label_0x39b20c;

label_0x39b144: ;
    r34 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), ((r19 == 0) ? DYVal(@"" ) : DYVal(r19)));
    if (!r34) goto label_0x39b208;
    r35 = DYCallSDK(objc_opt_respondsToSelector, r17, r31, ((r19 == 0) ? DYVal(@"" ) : DYVal(r19)));
    if (!(r35 & 1)) goto label_0x39b180;
    r36 = DYMsg(r17, r31, r34);
    goto label_0x39b208;

label_0x39b180: ;
    *&local_0x88 = /* weak */ r17;
    r37 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r38 = DYMsg(r37, @selector(dataTaskWithURL:completionHandler:), r34, &local_0x58);
    r39 = DYMsg(r38, @selector(resume));
    r40 = DYMsg(item, @selector(nickname));
    r41 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r34, &local_0x58);
    r42 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x90), (v29 - 0xa0), 2);
    r43 = DYMsg(DYMsg(objc_getClass("NSMutableAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), ((r40 == 0) ? DYVal(@"" ) : DYVal(r40)), r42);
    r44 = DYMsg(item, @selector(labelText));
    r45 = DYMsg(r44, @selector(length));
    if (((r45 == 0) & 1)) goto label_0x39b3d8;
    r46 = DYMsg(item, @selector(labelText));
    r47 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @" · %@");
    r48 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @" · %@", r42);
    r49 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb0), &local_0xb0, 2);
    r50 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r47, r49);
    r51 = DYMsg(r43, @selector(appendAttributedString:), r50);

label_0x39b3d8: ;
    r52 = DYMsg(item, @selector(timeText));
    r53 = DYMsg(r52, @selector(length));
    if (((r53 == 0) & 1)) goto label_0x39b4ac;
    r54 = DYMsg(item, @selector(timeText));
    r55 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"  %@");
    r56 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"  %@", v3);
    r57 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa0, &local_0x90, 2);
    r58 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r55, r57);
    r59 = DYMsg(r43, @selector(appendAttributedString:), r58);

label_0x39b4ac: ;
    r60 = DYMsg(self, @selector(headerLbl));
    r61 = DYMsg(r60, @selector(setAttributedText:), r43);
    r62 = DYMsg(item, @selector(text));
    r63 = DYMsg(objc_getClass("DIInsIGCommentRowCell"), @selector(bodyAttributedText:dark:), r62, dark);
    r64 = DYMsg(self, @selector(bodyLbl));
    r65 = DYMsg(r64, @selector(setAttributedText:), r63);
    r66 = DYMsg(item, @selector(localAttachImage));
    r67 = DYMsg(self, @selector(attachIV));
    r68 = DYMsg(r67, @selector(setHidden:), (r66 == 0));
    r69 = DYMsg(item, @selector(localAttachImage));
    r70 = DYMsg(self, @selector(attachIV));
    r71 = DYMsg(r70, @selector(setImage:), r69);
    r72 = DYMsg(self, @selector(replyBtn));
    r73 = DYMsg(r72, @selector(setTitleColor:forState:), r7, 0);
    r74 = DYMsg(item, @selector(isSubReply));
    if (!(r74 & 1)) goto label_0x39b5c0;
    r75 = DYMsg(self, @selector(expandWrap));
    r76 = DYMsg(r75, @selector(setHidden:), 1);
    goto label_0x39b6a4;
    r77 = DYMsg(item, @selector(replyTotal));
    r78 = DYMsg(self, @selector(expandWrap));
    r79 = DYMsg(r78, @selector(setHidden:), (r77 < 1));
    if (((r77 < 1) & 1)) goto label_0x39b6a8;
    r80 = DYMsg(self, @selector(expandDash));
    r81 = DYMsg(r80, @selector(setBackgroundColor:), r9);
    r82 = DYMsg(item, @selector(loadingReplies));
    if (!(r82 & 1)) goto label_0x39b624;
    goto label_0x39b668;

label_0x39b624: ;
    r83 = DYMsg(item, @selector(repliesExpanded));
    if (!(r83 & 1)) goto label_0x39b63c;
    goto label_0x39b668;

label_0x39b63c: ;
    r84 = DYMsg(item, @selector(replyTotal));
    r85 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"查看其他 %lld 条回复");

label_0x39b668: ;
    r86 = DYMsg(self, @selector(expandBtn));
    r87 = DYMsg(r86, @selector(setTitle:forState:), r85, 0);
    r88 = DYMsg(self, @selector(expandBtn));
    r89 = DYMsg(r88, @selector(setTitleColor:forState:), r7, 0);

label_0x39b6a8: ;
    r90 = DYMsg(item, @selector(userDigged));
    r91 = DYMsg(self, @selector(likeBtn));
    if (!r90) goto label_0x39b6ec;
    if (g_data_0x88f2b0 != -1) goto label_0x39b8b8;

label_0x39b6d8: ;
    r92 = DYMsg(r91, @selector(setImage:forState:), g_data_0x88f2a8, 0);
    goto label_0x39b728;

label_0x39b6ec: ;
    if (g_data_0x88f2c0 != -1) goto label_0x39b8d0;

label_0x39b6fc: ;
    r93 = DYMsg(r91, @selector(setImage:forState:), g_data_0x88f2b8, 0);
    r94 = DYMsg(self, @selector(likeBtn));
    r95 = DYMsg(r94, @selector(setTintColor:), r7);
    r96 = DYMsg(item, @selector(diggCount));
    if (r96 < 1) goto label_0x39b778;
    if (r96 < 0x5f5e100) goto label_0x39b784;
    r97 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.1f亿");
    goto label_0x39b820;

label_0x39b778: ;
    goto label_0x39b824;
    if (v8 < 0x271) goto label_0x39b7d0;
    r98 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.1f万");
    goto label_0x39b820;

label_0x39b7d0: ;
    if (v0 < 0x3e8) goto label_0x39b804;
    r99 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld,%03lld");
    goto label_0x39b820;

label_0x39b804: ;
    r100 = DYMsg(v8, @selector(stringWithFormat:), @"%lld");

label_0x39b820: ;
    r101 = DYMsg(v0, @selector(length));
    r102 = DYMsg(self, @selector(likeCntLbl));
    r103 = DYMsg(r102, @selector(setHidden:), (r101 == 0));
    r104 = DYMsg(self, @selector(likeCntLbl));
    r105 = DYMsg(r104, @selector(setText:), v0);
    r106 = DYMsg(self, @selector(likeCntLbl));
    r107 = DYMsg(r106, @selector(setTextColor:), r7);
    r108 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != v8) goto label_0x39b8e8;
    return;

label_0x39b8b8: ;
    r109 = DYCallSDK(dispatch_once, 0x88f2b0, __global_block_0x39c2ec);
    goto label_0x39b6d8;

label_0x39b8d0: ;
    r110 = DYCallSDK(dispatch_once, 0x88f2c0, __global_block_0x39c270);
    goto label_0x39b6fc;

label_0x39b8e8: ;
    goto label_0x39b8fc;
    goto label_0x39b91c;
    if (w1 != 1) goto label_0x39b91c;
    r111 = DYCallSDK(objc_begin_catch, &local_0x88);
    r112 = DYCallSDK(objc_end_catch, r111);
    goto label_0x39b0fc;
    r113 = __Unwind_Resume(r112);

label_0x39b0d0: ;
label_0x39b0fc: ;
label_0x39b208: ;
label_0x39b20c: ;
label_0x39b214: ;
label_0x39b5c0: ;
label_0x39b6a4: ;
label_0x39b728: ;
label_0x39b784: ;
label_0x39b824: ;
label_0x39b8fc: ;
label_0x39b91c: ;
    return;
}

// [0x39b920..0x39bcc4]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal v2;
    double d1 = 0.0, d10 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsIGCommentRowCell")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(commentItem));
    if (!r2) goto label_0x39bcbc;
    r3 = DYMsg(self, @selector(contentView));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(commentItem));
    r7 = DYMsg(r6, @selector(isSubReply));
    r8 = DYMsg(self, @selector(avatarIV));
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake(12, 52, 84, 8));
    r10 = DYMsg(self, @selector(avatarIV));
    r11 = DYMsg(r10, @selector(layer));
    r12 = DYMsg(r11, @selector(setCornerRadius:), 0.5);
    r13 = DYMsg(self, @selector(headerLbl));
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(((d8 - d10) + -52), 120, 84, 17));
    r15 = DYMsg(self, @selector(bodyLbl));
    r16 = DYMsg(r15, @selector(sizeThatFits:), v2);
    r17 = DYMsg(self, @selector(bodyLbl));
    r18 = DYMsg(r17, @selector(setFrame:), CGRectMake(20, 420, 84, 17));
    r19 = DYMsg(self, @selector(bodyLbl));
    r20 = DYMsg(r19, @selector(frame));
    r21 = DYCallSDK(CGRectGetMaxY, r20, @selector(layoutSubviews));
    r22 = DYMsg(self, @selector(attachIV));
    r23 = DYMsg(r22, @selector(isHidden));
    if ((r23 & 1)) goto label_0x39bb38;
    r24 = DYMsg(self, @selector(attachIV));
    r25 = DYMsg(r24, @selector(setFrame:), CGRectMake(6, 420, 96, 86));
    r26 = DYMsg(self, @selector(attachIV));
    r27 = DYMsg(r26, @selector(frame));
    r28 = DYCallSDK(CGRectGetMaxY, r27, @selector(layoutSubviews));

label_0x39bb38: ;
    r29 = DYMsg(self, @selector(replyBtn));
    r30 = DYMsg(r29, @selector(setFrame:), CGRectMake(5, d1, 56, 20));
    r31 = DYMsg(self, @selector(expandWrap));
    r32 = DYMsg(r31, @selector(isHidden));
    if ((r32 & 1)) goto label_0x39bc28;
    r33 = DYMsg(self, @selector(replyBtn));
    r34 = DYMsg(r33, @selector(frame));
    r35 = DYCallSDK(CGRectGetMaxY, r34);
    r36 = DYMsg(self, @selector(expandWrap));
    r37 = DYMsg(r36, @selector(setFrame:), CGRectMake(5, 4, 56, 24));
    r38 = DYMsg(self, @selector(expandDash));
    r39 = DYMsg(r38, @selector(setFrame:), CGRectMake(0.0, 11.5, 22, 1));
    r40 = DYMsg(self, @selector(expandBtn));
    r41 = DYMsg(r40, @selector(setFrame:), CGRectMake(30, 0.0, 22, 24));

label_0x39bc28: ;
    r42 = DYMsg(self, @selector(likeBtn));
    r43 = DYMsg(r42, @selector(setFrame:), CGRectMake(-10, d1, 36, d3));
    r44 = DYMsg(self, @selector(likeBtn));
    r45 = DYMsg(r44, @selector(setImageEdgeInsets:), v2);
    r46 = DYMsg(self, @selector(likeCntLbl));
    r47 = DYMsg(r46, @selector(setFrame:), CGRectMake(-24, 10, 48, 15));

label_0x39bcbc: ;
    return;
}

// [0x39bcc4..0x39bd40]
- (void)handleAuthor {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(onAuthorTap));
    if (!r1) goto label_0x39bd38;
    r2 = DYMsg(self, @selector(commentItem));
    if (!r2) goto label_0x39bd38;
    r3 = DYMsg(self, @selector(onAuthorTap));
    r4 = DYMsg(self, @selector(commentItem));
    (r3[0x10])(r3, r4);
    return;
    return;

label_0x39bd38: ;
    return;
}

// [0x39bd40..0x39bdbc]
- (void)handleReply {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(onReplyTap));
    if (!r1) goto label_0x39bdb4;
    r2 = DYMsg(self, @selector(commentItem));
    if (!r2) goto label_0x39bdb4;
    r3 = DYMsg(self, @selector(onReplyTap));
    r4 = DYMsg(self, @selector(commentItem));
    (r3[0x10])(r3, r4);
    return;
    return;

label_0x39bdb4: ;
    return;
}

// [0x39bdbc..0x39be38]
- (void)handleExpand {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(onExpandTap));
    if (!r1) goto label_0x39be30;
    r2 = DYMsg(self, @selector(commentItem));
    if (!r2) goto label_0x39be30;
    r3 = DYMsg(self, @selector(onExpandTap));
    r4 = DYMsg(self, @selector(commentItem));
    (r3[0x10])(r3, r4);
    return;
    return;

label_0x39be30: ;
    return;
}

// [0x39be38..0x39becc]
- (void)handleLike {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(onLikeTap));
    if (!r1) goto label_0x39bec4;
    r2 = DYMsg(self, @selector(commentItem));
    if (!r2) goto label_0x39bec4;
    r3 = DYMsg(self, @selector(onLikeTap));
    r4 = DYMsg(self, @selector(commentItem));
    r5 = DYMsg(self, @selector(likeBtn));
    (r3[0x10])(r3, r4, r5);
    return;
    return;

label_0x39bec4: ;
    return;
}

// [0x39becc..0x39bed8]
- (id)commentItem {
    return self->_commentItem;
}

// [0x39bed8..0x39bf04]
- (void)setCommentItem:(id)commentItem {
    self->_commentItem = commentItem;
    return;
}

// [0x39bf04..0x39bf10]
- (id)avatarIV {
    return self->_avatarIV;
}

// [0x39bf10..0x39bf3c]
- (void)setAvatarIV:(id)avatarIV {
    self->_avatarIV = avatarIV;
    return;
}

// [0x39bf3c..0x39bf48]
- (id)headerLbl {
    return self->_headerLbl;
}

// [0x39bf48..0x39bf74]
- (void)setHeaderLbl:(id)headerLbl {
    self->_headerLbl = headerLbl;
    return;
}

// [0x39bf74..0x39bf80]
- (id)bodyLbl {
    return self->_bodyLbl;
}

// [0x39bf80..0x39bfac]
- (void)setBodyLbl:(id)bodyLbl {
    self->_bodyLbl = bodyLbl;
    return;
}

// [0x39bfac..0x39bfb8]
- (id)attachIV {
    return self->_attachIV;
}

// [0x39bfb8..0x39bfe4]
- (void)setAttachIV:(id)attachIV {
    self->_attachIV = attachIV;
    return;
}

// [0x39bfe4..0x39bff0]
- (id)replyBtn {
    return self->_replyBtn;
}

// [0x39bff0..0x39c01c]
- (void)setReplyBtn:(id)replyBtn {
    self->_replyBtn = replyBtn;
    return;
}

// [0x39c01c..0x39c028]
- (id)expandWrap {
    return self->_expandWrap;
}

// [0x39c028..0x39c054]
- (void)setExpandWrap:(id)expandWrap {
    self->_expandWrap = expandWrap;
    return;
}

// [0x39c054..0x39c060]
- (id)expandDash {
    return self->_expandDash;
}

// [0x39c060..0x39c08c]
- (void)setExpandDash:(id)expandDash {
    self->_expandDash = expandDash;
    return;
}

// [0x39c08c..0x39c098]
- (id)expandBtn {
    return self->_expandBtn;
}

// [0x39c098..0x39c0c4]
- (void)setExpandBtn:(id)expandBtn {
    self->_expandBtn = expandBtn;
    return;
}

// [0x39c0c4..0x39c0d0]
- (id)likeBtn {
    return self->_likeBtn;
}

// [0x39c0d0..0x39c0fc]
- (void)setLikeBtn:(id)likeBtn {
    self->_likeBtn = likeBtn;
    return;
}

// [0x39c0fc..0x39c108]
- (id)likeCntLbl {
    return self->_likeCntLbl;
}

// [0x39c108..0x39c134]
- (void)setLikeCntLbl:(id)likeCntLbl {
    self->_likeCntLbl = likeCntLbl;
    return;
}

// [0x39c134..0x39c140]
- (id /* block */)onAuthorTap {
    return self->_onAuthorTap;
}

// [0x39c140..0x39c14c]
- (void)setOnAuthorTap:(id /* block */)onAuthorTap {
    self->_onAuthorTap = onAuthorTap;
    return;
}

// [0x39c14c..0x39c158]
- (id /* block */)onReplyTap {
    return self->_onReplyTap;
}

// [0x39c158..0x39c164]
- (void)setOnReplyTap:(id /* block */)onReplyTap {
    self->_onReplyTap = onReplyTap;
    return;
}

// [0x39c164..0x39c170]
- (id /* block */)onExpandTap {
    return self->_onExpandTap;
}

// [0x39c170..0x39c17c]
- (void)setOnExpandTap:(id /* block */)onExpandTap {
    self->_onExpandTap = onExpandTap;
    return;
}

// [0x39c17c..0x39c188]
- (id /* block */)onLikeTap {
    return self->_onLikeTap;
}

// [0x39c188..0x39c194]
- (void)setOnLikeTap:(id /* block */)onLikeTap {
    self->_onLikeTap = onLikeTap;
    return;
}


// [0x39c534..0x39c66c]
+ (id)bodyAttributedText:(id)bodyAttributedText dark:(BOOL)dark {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5;
    r1 = DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(new));
    r2 = DYMsg(r1, @selector(setLineSpacing:), bodyAttributedText);
    if (!g_data_0x88f0d0) goto label_0x39c588;
    goto label_0x39c5d4;
    if (!(g_data_0x88f0d0 & 1)) goto label_0x39c5a8;
    goto label_0x39c5c4;

label_0x39c5a8: ;

label_0x39c5c4: ;
    r3 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r4 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    r6 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), ((bodyAttributedText == 0) ? DYVal(@"" ) : DYVal(bodyAttributedText)), r5);
    if (stack_chk_guard != stack_chk_guard) goto label_0x39c668;
    return r6;

label_0x39c668: ;

label_0x39c588: ;
label_0x39c5d4: ;
    return (id)DYVal();
}

// [0x39c66c..0x39c7f4]
+ (double)heightForItem:(id)heightForItem width:(double)width {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v4;
    double d8 = 0.0;
    if (!heightForItem) goto label_0x39c7e4;
    if (d8 > 100) goto label_0x39c7e4;
    r1 = DYMsg(heightForItem, @selector(cachedRowWidth));
    if (100 <= 0.5) goto label_0x39c6d0;
    r2 = DYMsg(heightForItem, @selector(cachedRowHeight));
    if (100 <= 0.0) goto label_0x39c6d0;
    r3 = DYMsg(heightForItem, @selector(cachedRowHeight));
    goto label_0x39c7e4;
    r4 = DYMsg(heightForItem, @selector(isSubReply));
    r5 = DYMsg(heightForItem, @selector(text));
    r6 = DYMsg(self, @selector(bodyAttributedText:dark:), r5, 0);
    r7 = DYMsg(r6, @selector(boundingRectWithSize:options:context:), 3, 0, v4);
    r8 = DYMsg(heightForItem, @selector(isSubReply));
    r9 = DYMsg(heightForItem, @selector(localAttachImage));
    r10 = DYMsg(heightForItem, @selector(isSubReply));
    if ((r10 & 1)) goto label_0x39c7ac;
    r11 = DYMsg(heightForItem, @selector(replyTotal));
    r12 = DYMsg(heightForItem, @selector(isSubReply));
    r13 = DYMsg(heightForItem, @selector(setCachedRowWidth:), 3);
    r14 = DYMsg(heightForItem, @selector(setCachedRowHeight:), 3);
    return 68;

label_0x39c6d0: ;
label_0x39c7ac: ;
label_0x39c7e4: ;
    return (double)DYVal();
}

@end
