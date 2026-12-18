// ============================================================================
//  TKKSPostcardDeskHeaderView.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSPostcardDeskHeaderView : UIView
//  Layout    : Binary Class @ 0x882a50 | Instance Size: 112 bytes
//  Members   : 13 ivars, 13 properties, 34 methods, 1 helper/hook funcs
//  Class Refs: NSDate, NSDateFormatter, NSLocale, NSString, TKKSConfig, TKKSGlassCardView, TKKSImageLoader, UIAction (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x14a4d8..0x14a540]
DYVal hook_or_fn_0x14a4d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x1458d4(arg0, arg1, arg2, arg3);
    r2 = DYMsg(*(arg0 + 0x28), @selector(onSelectChatItem));
    if (!r2) goto label_0x14a538;
    r3 = DYMsg(*(arg0 + 0x28), @selector(onSelectChatItem));
    return (r3[0x10])(r3, arg0[0x20], arg2, arg3);
    return *(arg0 + 0x28);

label_0x14a538: ;
    return v0;
}

#pragma mark - @implementation TKKSPostcardDeskHeaderView

@implementation TKKSPostcardDeskHeaderView

// [0x14906c..0x1490a4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSPostcardDeskHeaderView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x149098;
    r2 = DYMsg(r1, @selector(setupUI));
    r3 = DYMsg(r1, @selector(reloadFromConfig));

label_0x149098: ;
    return r1;
}

// [0x1490a4..0x149520]
- (void)setupUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72;
    DYVal v3, v4, v5;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r2 = DYMsg(self, @selector(setBackgroundColor:), r1);
    r3 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r1, v3);
    self->_postcardView = r3;
    r4 = DYMsg(self->_postcardView, @selector(setCardMaterialKey:), @"card_postcard_l");
    r5 = DYMsg(self->_postcardView, @selector(setInteractiveGlass:), 1);
    r6 = DYMsg(self, @selector(addSubview:), self->_postcardView);
    r7 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleCyclePostcard));
    r8 = DYMsg(self->_postcardView, @selector(contentView));
    r9 = DYMsg(r8, @selector(addGestureRecognizer:), r7);
    r10 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    self->_postcardImageView = r10;
    r11 = DYMsg(self->_postcardImageView, @selector(setUserInteractionEnabled:), 1);
    r12 = DYMsg(self->_postcardImageView, @selector(setContentMode:), 2);
    r13 = DYMsg(self->_postcardImageView, @selector(setClipsToBounds:), 1);
    r14 = DYMsg(self->_postcardImageView, @selector(layer));
    r15 = DYMsg(r14, @selector(setCornerRadius:), 13);
    r16 = DYMsg(self->_postcardImageView, @selector(layer));
    r17 = DYMsg(r16, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r18 = DYMsg(self->_postcardView, @selector(contentView));
    r19 = DYMsg(r18, @selector(addSubview:), self->_postcardImageView);
    r20 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleLongPressPostcard:));
    r21 = DYMsg(self->_postcardImageView, @selector(addGestureRecognizer:), r20);
    r22 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_stampLabel = r22;
    r23 = DYMsg(objc_getClass("UIFont"), @selector(monospacedSystemFontOfSize:weight:), r20, @selector(handleLongPressPostcard:));
    r24 = DYMsg(self->_stampLabel, @selector(setFont:), r23);
    r25 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r23, @selector(handleLongPressPostcard:), v4, v5);
    r26 = DYMsg(self->_stampLabel, @selector(setTextColor:), r25);
    r27 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r25, @selector(handleLongPressPostcard:));
    r28 = DYMsg(self->_stampLabel, @selector(setBackgroundColor:), r27);
    r29 = DYMsg(self->_stampLabel, @selector(setTextAlignment:), 1);
    r30 = DYMsg(self->_stampLabel, @selector(layer));
    r31 = DYMsg(r30, @selector(setCornerRadius:), 5);
    r32 = DYMsg(self->_stampLabel, @selector(layer));
    r33 = DYMsg(r32, @selector(setBorderWidth:), 0.8);
    r34 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(handleLongPressPostcard:), v4, v5);
    r35 = DYMsg(r34, @selector(CGColor));
    r36 = DYMsg(self->_stampLabel, @selector(layer));
    r37 = DYMsg(r36, @selector(setBorderColor:), r35);
    r38 = DYMsg(self->_stampLabel, @selector(setClipsToBounds:), 1);
    r39 = DYMsg(self->_postcardImageView, @selector(addSubview:), self->_stampLabel);
    r40 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_postcardCaptionLabel = r40;
    r41 = DYMsg(objc_getClass("UIFont"), @selector(italicSystemFontOfSize:), self->_stampLabel);
    r42 = DYMsg(self->_postcardCaptionLabel, @selector(setFont:), r41);
    r43 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r44 = DYMsg(self->_postcardCaptionLabel, @selector(setTextColor:), r43);
    r45 = DYMsg(self->_postcardView, @selector(contentView));
    r46 = DYMsg(r45, @selector(addSubview:), self->_postcardCaptionLabel);
    r47 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_postcardHintLabel = r47;
    r48 = DYMsg(self->_postcardHintLabel, @selector(setText:), @"轻点切图 · 长按传图");
    r49 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"轻点切图 · 长按传图", @selector(handleLongPressPostcard:));
    r50 = DYMsg(self->_postcardHintLabel, @selector(setFont:), r49);
    r51 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e67c);
    r52 = DYMsg(self->_postcardHintLabel, @selector(setTextColor:), r51);
    r53 = DYMsg(self->_postcardHintLabel, @selector(setTextAlignment:), 2);
    r54 = DYMsg(self->_postcardView, @selector(contentView));
    r55 = DYMsg(r54, @selector(addSubview:), self->_postcardHintLabel);
    r56 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_postcardHintLabel, @selector(handleLongPressPostcard:));
    self->_noteCardView = r56;
    r57 = DYMsg(self->_noteCardView, @selector(setCardMaterialKey:), @"card_postcard_r");
    r58 = DYMsg(self->_noteCardView, @selector(setInteractiveGlass:), 0);
    r59 = DYMsg(self, @selector(addSubview:), self->_noteCardView);
    r60 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_noteTitleLabel = r60;
    r61 = DYMsg(self->_noteTitleLabel, @selector(setText:), @"✦ 在线与未读");
    r62 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"✦ 在线与未读", @selector(handleLongPressPostcard:));
    r63 = DYMsg(self->_noteTitleLabel, @selector(setFont:), r62);
    r64 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r65 = DYMsg(self->_noteTitleLabel, @selector(setTextColor:), r64);
    r66 = DYMsg(self->_noteCardView, @selector(contentView));
    r67 = DYMsg(r66, @selector(addSubview:), self->_noteTitleLabel);
    r68 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_noteRowsHost = r68;
    r69 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r70 = DYMsg(self->_noteRowsHost, @selector(setBackgroundColor:), r69);
    r71 = DYMsg(self->_noteCardView, @selector(contentView));
    r72 = DYMsg(r71, @selector(addSubview:), self->_noteRowsHost);
    return;
}

// [0x149520..0x14962c]
- (void)handleCyclePostcard {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    DYVal v6;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(piecesImagesForScope:), @"postcard");
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x1495e8;

label_0x14956c: ;
    r4 = DYMsg(self->_photoDeck, @selector(count));
    if (!r4) goto label_0x1495e0;
    r5 = hook_or_fn_0x1458d4(r4);
    r6 = DYMsg(self->_photoDeck, @selector(count));
    self->_photoIdx = self->_photoIdx;
    r7 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), self->_postcardImageView, 0x500000, &local_0x8, 0, v6);

label_0x1495e0: ;
    return;

label_0x1495e8: ;
    r8 = DYMsg(self, @selector(onTapPickPhoto));
    if (!r8) goto label_0x14956c;
    r9 = hook_or_fn_0x1458d4(0);
    r10 = DYMsg(self, @selector(onTapPickPhoto));
    (r10[0x10])(r10);
    return;
    return;
}

// [0x14962c..0x1496f8]
- (void)handleLongPressPostcard:(id)handleLongPressPostcard {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = DYMsg(handleLongPressPostcard, @selector(state));
    if (r1 != 1) goto label_0x1496d8;
    r2 = hook_or_fn_0x1458d4(r1, v30, handleLongPressPostcard);
    *&local_0x28 = /* weak */ self;
    r3 = DYMsg(self, @selector(postcardImageView));
    r4 = DYMsg(self, @selector(postcardView));
    r5 = DYMsg(self, @selector(photoIdx));
    r6 = DYMsg(self, @selector(onTapPickPhoto));
    r7 = hook_or_fn_0x1459d4(((r3 == 0) ? DYVal(self ) : DYVal(r3)), r4, @"postcard", r5);
    return;
    goto label_0x1496f0;
    r8 = __Unwind_Resume((&local_0x0 + 0x20), r4, @"postcard", r5);

label_0x1496d8: ;
label_0x1496f0: ;
    return;
}

// [0x1496f8..0x149868]
- (void)reloadFromConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v2, v30;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = hook_or_fn_0x1458fc(@"postcard", v30);
    self->_photoDeck = r2;
    r3 = DYMsg(self->_photoDeck, @selector(count));
    self->_photoIdx = v2;
    r4 = DYMsg(self->_photoDeck, @selector(objectAtIndexedSubscript:), v2);
    r5 = DYMsg(self->_postcardImageView, @selector(setImage:), r4);
    r6 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    r7 = DYMsg(objc_getClass("NSLocale"), @selector(localeWithLocaleIdentifier:), @"en_US_POSIX");
    r8 = DYMsg(r6, @selector(setLocale:), r7);
    r9 = DYMsg(r6, @selector(setDateFormat:), @"MMM dd");
    r10 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r11 = DYMsg(r6, @selector(stringFromDate:), r10);
    r12 = DYMsg(r11, @selector(uppercaseString));
    r13 = DYMsg(self->_stampLabel, @selector(setText:), r12);
    r14 = DYMsg(r1, @selector(piecesTitle));
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x149834;
    r16 = DYMsg(r1, @selector(piecesTitle));
    goto label_0x14983c;

label_0x149834: ;

label_0x14983c: ;
    r17 = DYMsg(self->_postcardCaptionLabel, @selector(setText:), @"Pieces");
    if (!r15) goto label_0x149850;
    r18 = DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x149850: ;
    return;
}

// [0x149868..0x149e38]
- (void)updateWithChats:(id)chats {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87;
    DYVal local_0x28, local_0x58, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v0, v1, v3, v4, v5, v8, v9;
    r1 = hook_or_fn_0x145598(chats, 3, chats);
    r2 = DYMsg(self->_noteRowsHost, @selector(subviews));
    r3 = DYMsg(r2, @selector(copy));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r4) goto label_0x149910;

label_0x1498dc: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x1498ec;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x1498ec: ;
    r6 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r4) goto label_0x1498e0;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r7) goto label_0x1498dc;
    *&local_0x58 = /* weak */ v1;
    r8 = DYMsg(r1, @selector(count));
    if (0 >= r8) goto label_0x149dc8;
    r9 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(DYMsg(objc_getClass("UIControl"), @selector(alloc)), @selector(init));
    r11 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x28);
    r12 = DYMsg(r10, @selector(addAction:forControlEvents:), r11, 64);
    r13 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    r14 = DYMsg(r13, @selector(setTag:), 501);
    r15 = DYMsg(r13, @selector(setContentMode:), 2);
    r16 = DYMsg(r13, @selector(setClipsToBounds:), 1);
    r17 = DYMsg(r13, @selector(layer));
    r18 = DYMsg(r17, @selector(setCornerRadius:), 13);
    r19 = DYMsg(r13, @selector(layer));
    r20 = DYMsg(r19, @selector(setBorderWidth:), 1);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, 64);
    r22 = DYMsg(r21, @selector(CGColor));
    r23 = DYMsg(r13, @selector(layer));
    r24 = DYMsg(r23, @selector(setBorderColor:), r22);
    r25 = DYMsg(r13, @selector(setUserInteractionEnabled:), 0);
    r26 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r27 = DYMsg(r9, @selector(avatarURL));
    r28 = DYMsg(r9, @selector(placeholderAvatar));
    r29 = DYMsg(r9, @selector(title));
    r30 = DYMsg(r26, @selector(loadURL:placeholder:title:intoImageView:), r27, r28, r29, r13);
    r31 = DYMsg(r10, @selector(addSubview:), r13);
    r32 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r33 = DYMsg(r32, @selector(setTag:), 502);
    r34 = DYMsg(r9, @selector(title));
    r35 = DYMsg(r32, @selector(setText:), r34);
    r36 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r34, r28);
    r37 = DYMsg(r32, @selector(setFont:), r36);
    r38 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r39 = DYMsg(r32, @selector(setTextColor:), r38);
    r40 = DYMsg(r32, @selector(setUserInteractionEnabled:), 0);
    r41 = DYMsg(r10, @selector(addSubview:), r32);
    r42 = DYMsg(r9, @selector(unreadCount));
    if (r42 < 1) goto label_0x149b6c;
    r43 = DYMsg(r9, @selector(isMuted));
    if (!(r43 & 1)) goto label_0x149c38;

label_0x149b6c: ;
    r44 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r45 = DYMsg(r44, @selector(setTag:), 504);
    r46 = DYMsg(r9, @selector(isPinned));
    r47 = DYMsg(r44, @selector(setText:), ((r46 != 0) ? DYVal(@"置顶" ) : DYVal(@"活跃")));
    r48 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r46 != 0) ? DYVal(@"置顶" ) : DYVal(@"活跃")), v3);
    r49 = DYMsg(r44, @selector(setFont:), r48);
    r50 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r51 = DYMsg(r44, @selector(setTextColor:), r50);
    r52 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x146344);
    r53 = DYMsg(r44, @selector(setBackgroundColor:), r52);
    r54 = DYMsg(r44, @selector(setTextAlignment:), 1);
    r55 = DYMsg(r44, @selector(layer));
    r56 = DYMsg(r55, @selector(setCornerRadius:), 8);
    r57 = DYMsg(r44, @selector(setClipsToBounds:), 1);
    r58 = DYMsg(r44, @selector(setUserInteractionEnabled:), 0);
    r59 = DYMsg(r10, @selector(addSubview:), r44);
    goto label_0x149d3c;

label_0x149c38: ;
    r60 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r61 = DYMsg(r60, @selector(setTag:), 503);
    r62 = DYMsg(r9, @selector(unreadCount));
    if (r62 > 0x63) goto label_0x149c98;
    r63 = DYMsg(r9, @selector(unreadCount));
    r64 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r65 = DYMsg(r60, @selector(setText:), r64);
    if (r62 > 0x63) goto label_0x149ca8;
    r66 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r64, v3);
    r67 = DYMsg(r60, @selector(setFont:), r66);
    r68 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r69 = DYMsg(r60, @selector(setTextColor:), r68);
    r70 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r68, v3, v4, v5);
    r71 = DYMsg(r60, @selector(setBackgroundColor:), r70);
    r72 = DYMsg(r60, @selector(setTextAlignment:), 1);
    r73 = DYMsg(r60, @selector(layer));
    r74 = DYMsg(r73, @selector(setCornerRadius:), 8.5);
    r75 = DYMsg(r60, @selector(setClipsToBounds:), 1);
    r76 = DYMsg(r60, @selector(setUserInteractionEnabled:), 0);
    r77 = DYMsg(r10, @selector(addSubview:), r60);
    r78 = DYMsg(r1, @selector(count));
    if (0 >= (r78 - 1)) goto label_0x149d98;
    r79 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r80 = DYMsg(r79, @selector(setTag:), 505);
    r81 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x146344);
    r82 = DYMsg(r79, @selector(setBackgroundColor:), r81);
    r83 = DYMsg(r79, @selector(setUserInteractionEnabled:), 0);
    r84 = DYMsg(r10, @selector(addSubview:), r79);

label_0x149d98: ;
    r85 = DYMsg(v8[v9], @selector(addSubview:), r10);
    goto label_0x149954;

label_0x149dc8: ;
    r86 = DYMsg(v0, @selector(setNeedsLayout));
    if (stack_chk_guard != v8) goto label_0x149dec;
    return;

label_0x149dec: ;
    goto label_0x149dfc;
    goto label_0x149dfc;
    goto label_0x149dfc;

label_0x149dfc: ;
    goto label_0x149e28;
    goto label_0x149e28;
    goto label_0x149e20;
    goto label_0x149e20;
    goto label_0x149e20;
    goto label_0x149e20;

label_0x149e20: ;
    goto label_0x149e34;
    r87 = __Unwind_Resume(&local_0x58);

label_0x1498e0: ;
label_0x149910: ;
label_0x149954: ;
label_0x149c98: ;
label_0x149ca8: ;
label_0x149d3c: ;
label_0x149e28: ;
label_0x149e34: ;
    return;
}

// [0x149e38..0x14a22c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x80;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSPostcardDeskHeaderView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(bounds));
    if ((d2 + -32) > 60) goto label_0x14a210;
    r4 = DYMsg(self->_postcardView, @selector(setTransform:), &local_0x80);
    r5 = DYMsg(self->_postcardView, @selector(setFrame:), CGRectMake(16, 10, d2, d3));
    r6 = DYMsg(self->_postcardImageView, @selector(setFrame:), CGRectMake(8, 8, (d10 + -16), ((d3 + -20) + -40)));
    r7 = DYMsg(self->_postcardImageView, @selector(bounds));
    r8 = DYMsg(self->_stampLabel, @selector(setFrame:), CGRectMake(((d10 + -16) + -54), 7, 47, 18));
    r9 = DYMsg(self->_postcardCaptionLabel, @selector(setFrame:), CGRectMake(10, ((d3 + -20) + -27), (d10 + -64), 18));
    r10 = DYMsg(self->_postcardHintLabel, @selector(setFrame:), CGRectMake((d10 + -54), ((d3 + -20) + -26), 44, 16));
    r11 = DYCallSDK(CGAffineTransformMakeRotation, r10, @selector(layoutSubviews), &local_0x80);
    r12 = DYMsg(self->_postcardView, @selector(setTransform:), &local_0x80);
    r13 = DYMsg(self->_noteCardView, @selector(setTransform:), &local_0x80);
    r14 = DYMsg(self->_noteCardView, @selector(setFrame:), CGRectMake(((d10 + 16) + 12), 12, 44, ((d3 + -20) + -4)));
    r15 = DYMsg(self->_noteTitleLabel, @selector(setFrame:), CGRectMake(12, 12, ((((d2 + -32) + -12) - d10) + -24), 16));
    r16 = DYMsg(self->_noteRowsHost, @selector(setFrame:), CGRectMake(10, 32, ((((d2 + -32) + -12) - d10) + -20), ((d3 + -20) + -44)));
    r17 = DYMsg(self->_noteRowsHost, @selector(subviews));
    r18 = DYMsg(r17, @selector(count));
    if (!r18) goto label_0x14a02c;
    r19 = DYMsg(self->_noteRowsHost, @selector(bounds));
    r20 = DYMsg(r17, @selector(count));
    goto label_0x14a030;
    r21 = DYMsg(self->_noteRowsHost, @selector(bounds));
    r22 = DYMsg(r17, @selector(count));
    if (0 >= r22) goto label_0x14a1e8;
    r23 = DYMsg(r17, @selector(objectAtIndexedSubscript:), 0);
    r24 = DYMsg(r23, @selector(setFrame:), CGRectMake(0.0, (36 * -36), ((((d2 + -32) + -12) - d10) + -20), ((d3 + -20) + -44)));
    r25 = DYMsg(r23, @selector(viewWithTag:), 501);
    r26 = DYMsg(r25, @selector(setFrame:), CGRectMake(2, (36 * -36), 26, 26));
    r27 = DYMsg(r23, @selector(viewWithTag:), 503);
    r28 = DYMsg(r23, @selector(viewWithTag:), 504);
    if (!r27) goto label_0x14a150;
    r29 = DYMsg(r27, @selector(sizeThatFits:), 504);
    r30 = DYMsg(r27, @selector(setFrame:), CGRectMake((((((d2 + -32) + -12) - d10) - -16) + -2), -2, 26, 17));
    goto label_0x14a178;

label_0x14a150: ;
    if (!r28) goto label_0x14a170;
    r31 = DYMsg(r28, @selector(setFrame:), CGRectMake(d0, d1, d2, 16));
    goto label_0x14a174;

label_0x14a170: ;

label_0x14a174: ;

label_0x14a178: ;
    r32 = DYMsg(r23, @selector(viewWithTag:), 502);
    r33 = DYMsg(r32, @selector(setFrame:), CGRectMake((d12 - d0), 0.0, d2, d3));
    r34 = DYMsg(r23, @selector(viewWithTag:), 505);
    r35 = DYMsg(r34, @selector(setFrame:), CGRectMake((d12 - d0), 0.0, d2, 0.5));
    goto label_0x14a088;

label_0x14a1e8: ;
    r36 = DYCallSDK(CGAffineTransformMakeRotation);
    r37 = DYMsg(self->_noteCardView, @selector(setTransform:), &local_0x80);

label_0x14a210: ;
    return;

label_0x14a02c: ;
label_0x14a030: ;
label_0x14a088: ;
    return;
}

// [0x14a22c..0x14a238]
- (id /* block */)onSelectChatItem {
    return self->_onSelectChatItem;
}

// [0x14a238..0x14a244]
- (void)setOnSelectChatItem:(id /* block */)onSelectChatItem {
    self->_onSelectChatItem = onSelectChatItem;
    return;
}

// [0x14a244..0x14a250]
- (id /* block */)onTapPickPhoto {
    return self->_onTapPickPhoto;
}

// [0x14a250..0x14a25c]
- (void)setOnTapPickPhoto:(id /* block */)onTapPickPhoto {
    self->_onTapPickPhoto = onTapPickPhoto;
    return;
}

// [0x14a25c..0x14a268]
- (id /* block */)onTapOpenSettings {
    return self->_onTapOpenSettings;
}

// [0x14a268..0x14a274]
- (void)setOnTapOpenSettings:(id /* block */)onTapOpenSettings {
    self->_onTapOpenSettings = onTapOpenSettings;
    return;
}

// [0x14a274..0x14a280]
- (id)postcardView {
    return self->_postcardView;
}

// [0x14a280..0x14a2ac]
- (void)setPostcardView:(id)postcardView {
    self->_postcardView = postcardView;
    return;
}

// [0x14a2ac..0x14a2b8]
- (id)postcardImageView {
    return self->_postcardImageView;
}

// [0x14a2b8..0x14a2e4]
- (void)setPostcardImageView:(id)postcardImageView {
    self->_postcardImageView = postcardImageView;
    return;
}

// [0x14a2e4..0x14a2f0]
- (id)stampLabel {
    return self->_stampLabel;
}

// [0x14a2f0..0x14a31c]
- (void)setStampLabel:(id)stampLabel {
    self->_stampLabel = stampLabel;
    return;
}

// [0x14a31c..0x14a328]
- (id)postcardCaptionLabel {
    return self->_postcardCaptionLabel;
}

// [0x14a328..0x14a354]
- (void)setPostcardCaptionLabel:(id)postcardCaptionLabel {
    self->_postcardCaptionLabel = postcardCaptionLabel;
    return;
}

// [0x14a354..0x14a360]
- (id)postcardHintLabel {
    return self->_postcardHintLabel;
}

// [0x14a360..0x14a38c]
- (void)setPostcardHintLabel:(id)postcardHintLabel {
    self->_postcardHintLabel = postcardHintLabel;
    return;
}

// [0x14a38c..0x14a398]
- (id)photoDeck {
    return self->_photoDeck;
}

// [0x14a398..0x14a3c4]
- (void)setPhotoDeck:(id)photoDeck {
    self->_photoDeck = photoDeck;
    return;
}

// [0x14a3c4..0x14a3d0]
- (NSUInteger)photoIdx {
    return self->_photoIdx;
}

// [0x14a3d0..0x14a3dc]
- (void)setPhotoIdx:(NSUInteger)photoIdx {
    self->_photoIdx = photoIdx;
    return;
}

// [0x14a3dc..0x14a3e8]
- (id)noteCardView {
    return self->_noteCardView;
}

// [0x14a3e8..0x14a414]
- (void)setNoteCardView:(id)noteCardView {
    self->_noteCardView = noteCardView;
    return;
}

// [0x14a414..0x14a420]
- (id)noteTitleLabel {
    return self->_noteTitleLabel;
}

// [0x14a420..0x14a44c]
- (void)setNoteTitleLabel:(id)noteTitleLabel {
    self->_noteTitleLabel = noteTitleLabel;
    return;
}

// [0x14a44c..0x14a458]
- (id)noteRowsHost {
    return self->_noteRowsHost;
}

// [0x14a458..0x14a484]
- (void)setNoteRowsHost:(id)noteRowsHost {
    self->_noteRowsHost = noteRowsHost;
    return;
}


@end
