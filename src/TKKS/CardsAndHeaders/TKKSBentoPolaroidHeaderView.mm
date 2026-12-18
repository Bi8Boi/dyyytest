// ============================================================================
//  TKKSBentoPolaroidHeaderView.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSBentoPolaroidHeaderView : UIView
//  Layout    : Binary Class @ 0x882a00 | Instance Size: 192 bytes
//  Members   : 23 ivars, 23 properties, 60 methods, 9 helper/hook funcs
//  Pref Keys : DYInsBentoFlipTipShownV1
//  Class Refs: CAGradientLayer, CATransaction, DAIInsDialogAction, DAITheme, NSArray, NSDate, NSDateFormatter, NSMutableArray (+19 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1433b4..0x143414]
DYVal hook_or_fn_0x1433b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    if (!r1) goto label_0x143408;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x143408: ;
    return arg1;
}

// [0x143414..0x143484]
DYVal hook_or_fn_0x143414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v30;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onLongPressChatItem));
    if (!r1) goto label_0x143474;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onLongPressChatItem));
    return (r2[0x10])(r2, arg1, arg2, v30);
    return arg1;

label_0x143474: ;
    return (DYVal)DYVal();
}

// [0x1454f0..0x145598]
DYVal hook_or_fn_0x1454f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x145564;

label_0x14551c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x14552c;
    r2 = DYCallSDK(objc_enumerationMutation, arg0);
    r3 = DYMsg((*DYVal(v8))[0], @selector(isMuted));
    if ((r3 & 1)) goto label_0x14554c;
    r4 = DYMsg((*DYVal(v8))[0], @selector(unreadCount));
    if (r4 < 1) goto label_0x14554c;
    r5 = DYMsg((*DYVal(v8))[0], @selector(unreadCount));
    if ((0 + 1) < r1) goto label_0x145520;
    r6 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x14551c;
    goto label_0x145568;

label_0x145564: ;
    if (stack_chk_guard != v8) goto label_0x145594;
    return 0;

label_0x145594: ;

label_0x145520: ;
label_0x14552c: ;
label_0x14554c: ;
label_0x145568: ;
    return (DYVal)DYVal();
}

// [0x145598..0x14586c] // Refs: NSArray, NSMutableArray, NSMutableSet
DYVal hook_or_fn_0x145598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x118, local_0x198, local_0x1b0, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (!r4) goto label_0x1456a0;

label_0x145618: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x145628;
    r5 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x145628: ;
    r6 = DYMsg(v8[0], @selector(category));
    if (r6 == 2) goto label_0x145688;
    r7 = DYMsg(v8[0], @selector(unreadCount));
    if (r7 < 1) goto label_0x14565c;
    r8 = DYMsg(v8[0], @selector(isMuted));
    if (!r8) goto label_0x145684;

label_0x14565c: ;
    r9 = DYMsg(v8[0], @selector(isPinned));
    if ((r9 & 1)) goto label_0x145684;
    r10 = DYMsg(v8[0], @selector(category));
    if (r10) goto label_0x145688;
    r11 = DYMsg(r3, @selector(addObject:), v8[0]);
    if ((0 + 1) < r4) goto label_0x14561c;
    r12 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (r12) goto label_0x145618;

label_0x1456a0: ;
    r13 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), arg1);
    r14 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x198, 3);
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1b0, 16);
    if (!r16) goto label_0x145838;

label_0x14571c: ;

label_0x145720: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x145730;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x145730: ;
    r18 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x118, 16);
    if (!r18) goto label_0x145818;

label_0x145758: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x145768;
    r19 = DYCallSDK(objc_enumerationMutation, v8[0]);

label_0x145768: ;
    r20 = DYMsg(r13, @selector(count));
    if (r20 >= arg1) goto label_0x145818;
    r21 = DYMsg(v8[0], @selector(identifier));
    r22 = DYMsg(r21, @selector(length));
    if (!r22) goto label_0x1457c0;
    r23 = DYMsg(v8[0], @selector(identifier));
    r24 = DYMsg(r14, @selector(containsObject:), r23);
    if (!(r24 & 1)) goto label_0x1457c4;
    goto label_0x145800;
    r25 = DYMsg(r13, @selector(addObject:), v8[0]);
    r26 = DYMsg(v8[0], @selector(identifier));
    r27 = DYMsg(r26, @selector(length));
    if (!r27) goto label_0x145800;
    r28 = DYMsg(v8[0], @selector(identifier));
    r29 = DYMsg(r14, @selector(addObject:), r28);
    if ((0 + 1) < r18) goto label_0x14575c;
    r30 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x118, 16);
    if (r30) goto label_0x145758;
    if ((r28 + 1) < arg1) goto label_0x145720;
    r31 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1b0, 16);
    if (r31) goto label_0x14571c;
    if (stack_chk_guard != arg1) goto label_0x145868;
    return r13;

label_0x145868: ;

label_0x14561c: ;
label_0x145684: ;
label_0x145688: ;
label_0x14575c: ;
label_0x1457c0: ;
label_0x1457c4: ;
label_0x145800: ;
label_0x145818: ;
label_0x145838: ;
    return (DYVal)DYVal();
}

// [0x14586c..0x1458d4]
DYVal hook_or_fn_0x14586c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x1458d4(arg0, arg1, arg2, arg3);
    r2 = DYMsg(*(arg0 + 0x28), @selector(onSelectChatItem));
    if (!r2) goto label_0x1458cc;
    r3 = DYMsg(*(arg0 + 0x28), @selector(onSelectChatItem));
    return (r3[0x10])(r3, arg0[0x20], arg2, arg3);
    return *(arg0 + 0x28);

label_0x1458cc: ;
    return v0;
}

// [0x1458d4..0x1458fc] // Refs: UISelectionFeedbackGenerator
DYVal hook_or_fn_0x1458d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(selectionChanged));
    return r1;
}

// [0x1458fc..0x1459b4] // Refs: NSMutableArray, TKKSConfig, TKKSImageLoader
DYVal hook_or_fn_0x1458fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(piecesImagesForScope:), arg0);
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(r2, @selector(count));
    if (!r4) goto label_0x145958;
    r5 = DYMsg(r3, @selector(addObjectsFromArray:), r2);

label_0x145958: ;
    r6 = DYMsg(r3, @selector(count));
    if (r6 > 2) goto label_0x1459a0;
    r7 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(pastelArtworkForIndex:size:), 0, v3);
    r8 = DYMsg(r3, @selector(addObject:), r7);
    goto label_0x145964;
    return r3;

label_0x145964: ;
label_0x1459a0: ;
    return (DYVal)DYVal();
}

// [0x1459b4..0x1459d4]
DYVal hook_or_fn_0x1459b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(reloadFromConfig));
    return *(arg0 + 0x20);
}

// [0x1459d4..0x145dd8] // Refs: DAIInsDialogAction, DAITheme, NSMutableArray, TKKSConfig
DYVal hook_or_fn_0x1459d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x18, local_0x48, local_0x80;
    DYVal v29, v4;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(piecesImagesForScope:), arg2);
    r3 = DYMsg(arg0, @selector(nextResponder));
    if (!r3) goto label_0x145a78;

label_0x145a4c: ;
    r4 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if ((r5 & 1)) goto label_0x145aec;
    r6 = DYMsg(r3, @selector(nextResponder));
    if (r6) goto label_0x145a4c;

label_0x145a78: ;
    r7 = DYMsg(arg0, @selector(window));
    r8 = DYMsg(r7, @selector(rootViewController));

label_0x145a9c: ;
    r9 = DYMsg(r8, @selector(presentedViewController));
    if (!r9) goto label_0x145b48;
    r10 = DYMsg(r8, @selector(presentedViewController));
    r11 = DYMsg(r10, @selector(isBeingDismissed));
    if ((r11 & 1)) goto label_0x145b48;
    r12 = DYMsg(r8, @selector(presentedViewController));
    goto label_0x145a9c;

label_0x145af4: ;
    r13 = DYMsg(r7, @selector(presentedViewController));
    if (!r13) goto label_0x145b48;
    r14 = DYMsg(r7, @selector(presentedViewController));
    r15 = DYMsg(r14, @selector(isBeingDismissed));
    if ((r15 & 1)) goto label_0x145b48;
    r16 = DYMsg(r7, @selector(presentedViewController));
    goto label_0x145af4;
    if (!r16) goto label_0x145b64;
    r17 = DYMsg(r2, @selector(count));
    if (arg1) goto label_0x145b70;
    if (r17) goto label_0x145b70;

label_0x145b64: ;
    if (!v4) goto label_0x145da8;
    return (v4[0x10])(v4);
    goto label_0x145da8;
    r18 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r19 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"上传 / 添加新照片", 0, (v29 - 0x90));
    r20 = DYMsg(r18, @selector(addObject:), r19);
    if (!arg1) goto label_0x145c68;
    r21 = DYMsg(arg1, @selector(cardMaterialKey));
    r22 = DYMsg(r21, @selector(length));
    if (!r22) goto label_0x145c68;
    *(v29 - 0x98) = /* weak */ arg1;
    r23 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"卡片容器材质", 1, &local_0x80);
    r24 = DYMsg(r18, @selector(addObject:), r23);
    r25 = DYMsg(r2, @selector(count));
    if (!r25) goto label_0x145cec;
    r26 = DYMsg(r2, @selector(count));
    r27 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"清除当前照片", 2, &local_0x48);
    r28 = DYMsg(r18, @selector(addObject:), r27);
    r29 = DYMsg(r2, @selector(count));
    if (r29 < 2) goto label_0x145d54;
    r30 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"清空全部照片", 2, &local_0x18);
    r31 = DYMsg(r18, @selector(addObject:), r30);

label_0x145d54: ;
    r32 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r33 = DYMsg(r18, @selector(addObject:), r32);
    r34 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r16, @"photo.on.rectangle", @"卡片设置", 0, r18);
    return arg0;
    r35 = __Unwind_Resume(arg0, r16, @"photo.on.rectangle");

label_0x145aec: ;
label_0x145b48: ;
label_0x145b70: ;
label_0x145c68: ;
label_0x145cec: ;
label_0x145da8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSBentoPolaroidHeaderView

@implementation TKKSBentoPolaroidHeaderView

// [0x143484..0x1434e4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSBentoPolaroidHeaderView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x1434d8;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSBentoPolaroidHeaderView *)(id)DYVal(r1))->_polaroidCards = r2;
    ((TKKSBentoPolaroidHeaderView *)(id)DYVal(r1))->_quickChats = NSArray0__struct;
    r3 = DYMsg(r1, @selector(setupUI));
    r4 = DYMsg(r1, @selector(reloadFromConfig));

label_0x1434d8: ;
    return r1;
}

// [0x1434e4..0x143ca0] // Keys: DYInsBentoFlipTipShownV1
- (void)setupUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120;
    DYVal local_0x28;
    DYVal stack_chk_guard, v3, v4, v5;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r2 = DYMsg(self, @selector(setBackgroundColor:), r1);
    r3 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r1, v3);
    self->_leftCard = r3;
    r4 = DYMsg(self->_leftCard, @selector(setCardMaterialKey:), @"card_bento_l");
    r5 = DYMsg(self->_leftCard, @selector(setInteractiveGlass:), 1);
    r6 = DYMsg(self, @selector(addSubview:), self->_leftCard);
    r7 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_stackContainer = r7;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(self->_stackContainer, @selector(setBackgroundColor:), r8);
    r10 = DYMsg(self->_leftCard, @selector(contentView));
    r11 = DYMsg(r10, @selector(addSubview:), self->_stackContainer);
    r12 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleFlipPolaroid));
    r13 = DYMsg(self->_leftCard, @selector(contentView));
    r14 = DYMsg(r13, @selector(addGestureRecognizer:), r12);
    r15 = DYMsg(DYMsg(objc_getClass("UISwipeGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleFlipPolaroid));
    r16 = DYMsg(r15, @selector(setDirection:), 2);
    r17 = DYMsg(self->_leftCard, @selector(contentView));
    r18 = DYMsg(r17, @selector(addGestureRecognizer:), r15);
    r19 = DYMsg(DYMsg(objc_getClass("UISwipeGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleFlipPolaroid));
    r20 = DYMsg(r19, @selector(setDirection:), 1);
    r21 = DYMsg(self->_leftCard, @selector(contentView));
    r22 = DYMsg(r21, @selector(addGestureRecognizer:), r19);
    r23 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleLongPressStack:));
    r24 = DYMsg(self->_stackContainer, @selector(addGestureRecognizer:), r23);
    if (!3) goto label_0x1436a0;

label_0x143670: ;
    r25 = DYMsg(self, @selector(makePolaroidPaperCard));
    r26 = DYMsg(self->_stackContainer, @selector(addSubview:), r25);
    r27 = DYMsg(self->_polaroidCards, @selector(addObject:), r25);
    if ((3 - 1)) goto label_0x143670;

label_0x1436a0: ;
    r28 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_stackTipLabel = r28;
    r29 = DYMsg(self->_stackTipLabel, @selector(setText:), @"轻点翻切 · 长按传图");
    r30 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"轻点翻切 · 长按传图", v3);
    r31 = DYMsg(self->_stackTipLabel, @selector(setFont:), r30);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e67c);
    r33 = DYMsg(self->_stackTipLabel, @selector(setTextColor:), r32);
    r34 = DYMsg(self->_stackTipLabel, @selector(setTextAlignment:), 1);
    r35 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r36 = DYMsg(r35, @selector(boolForKey:), @"DYInsBentoFlipTipShownV1");
    r37 = DYMsg(self->_stackTipLabel, @selector(setHidden:), r36);
    r38 = DYMsg(self->_leftCard, @selector(contentView));
    r39 = DYMsg(r38, @selector(addSubview:), self->_stackTipLabel);
    r40 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_stackTipLabel, v3);
    self->_rightTopCard = r40;
    r41 = DYMsg(self->_rightTopCard, @selector(setCardMaterialKey:), @"card_bento_rt");
    r42 = DYMsg(self->_rightTopCard, @selector(setInteractiveGlass:), 1);
    r43 = DYMsg(self, @selector(addSubview:), self->_rightTopCard);
    r44 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_unreadTitleLabel = r44;
    r45 = DYMsg(self->_unreadTitleLabel, @selector(setText:), @"未读快达");
    r46 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"未读快达", v3);
    r47 = DYMsg(self->_unreadTitleLabel, @selector(setFont:), r46);
    r48 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r49 = DYMsg(self->_unreadTitleLabel, @selector(setTextColor:), r48);
    r50 = DYMsg(self->_rightTopCard, @selector(contentView));
    r51 = DYMsg(r50, @selector(addSubview:), self->_unreadTitleLabel);
    r52 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_unreadCountLabel = r52;
    r53 = DYMsg(self->_unreadCountLabel, @selector(setText:), @"0");
    r54 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), @"0", v3);
    r55 = DYMsg(self->_unreadCountLabel, @selector(setFont:), r54);
    r56 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r57 = DYMsg(self->_unreadCountLabel, @selector(setTextColor:), r56);
    r58 = DYMsg(self->_unreadCountLabel, @selector(setTextAlignment:), 2);
    r59 = DYMsg(self->_rightTopCard, @selector(contentView));
    r60 = DYMsg(r59, @selector(addSubview:), self->_unreadCountLabel);
    r61 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_quickAvatarsHost = r61;
    r62 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r63 = DYMsg(self->_quickAvatarsHost, @selector(setBackgroundColor:), r62);
    r64 = DYMsg(self->_rightTopCard, @selector(contentView));
    r65 = DYMsg(r64, @selector(addSubview:), self->_quickAvatarsHost);
    r66 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_quickAvatarsHost, v3);
    self->_rightBottomCard = r66;
    r67 = DYMsg(self->_rightBottomCard, @selector(setCardMaterialKey:), @"card_bento_rb");
    r68 = DYMsg(self->_rightBottomCard, @selector(setInteractiveGlass:), 1);
    r69 = DYMsg(self, @selector(addSubview:), self->_rightBottomCard);
    r70 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleTapCoupleCard));
    r71 = DYMsg(self->_rightBottomCard, @selector(contentView));
    r72 = DYMsg(r71, @selector(addGestureRecognizer:), r70);
    r73 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_coupleDaysLabel = r73;
    r74 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r70, @selector(handleTapCoupleCard));
    r75 = DYMsg(self->_coupleDaysLabel, @selector(setFont:), r74);
    r76 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r74, @selector(handleTapCoupleCard), v4, v5);
    r77 = DYMsg(self->_coupleDaysLabel, @selector(setTextColor:), r76);
    r78 = DYMsg(self->_rightBottomCard, @selector(contentView));
    r79 = DYMsg(r78, @selector(addSubview:), self->_coupleDaysLabel);
    r80 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_moodButton = r80;
    r81 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, @selector(handleTapCoupleCard));
    r82 = DYMsg(self->_moodButton, @selector(titleLabel));
    r83 = DYMsg(r82, @selector(setFont:), r81);
    r84 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r85 = DYMsg(self->_moodButton, @selector(setTitleColor:forState:), r84, 0);
    r86 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x146344);
    r87 = DYMsg(self->_moodButton, @selector(setBackgroundColor:), r86);
    r88 = DYMsg(self->_moodButton, @selector(layer));
    r89 = DYMsg(r88, @selector(setCornerRadius:), 10);
    r90 = DYMsg(self->_moodButton, @selector(setContentEdgeInsets:), r86);
    r91 = DYMsg(self->_moodButton, @selector(addTarget:action:forControlEvents:), self, @selector(handleCycleMood), 64);
    r92 = DYMsg(self->_rightBottomCard, @selector(contentView));
    r93 = DYMsg(r92, @selector(addSubview:), self->_moodButton);
    r94 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_countdownSubLabel = r94;
    r95 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_moodButton, @selector(handleCycleMood));
    r96 = DYMsg(self->_countdownSubLabel, @selector(setFont:), r95);
    r97 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r98 = DYMsg(self->_countdownSubLabel, @selector(setTextColor:), r97);
    r99 = DYMsg(self->_rightBottomCard, @selector(contentView));
    r100 = DYMsg(r99, @selector(addSubview:), self->_countdownSubLabel);
    r101 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_progressTrack = r101;
    r102 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x146344);
    r103 = DYMsg(self->_progressTrack, @selector(setBackgroundColor:), r102);
    r104 = DYMsg(self->_progressTrack, @selector(layer));
    r105 = DYMsg(r104, @selector(setCornerRadius:), 2.5);
    r106 = DYMsg(self->_progressTrack, @selector(setClipsToBounds:), 1);
    r107 = DYMsg(self->_rightBottomCard, @selector(contentView));
    r108 = DYMsg(r107, @selector(addSubview:), self->_progressTrack);
    r109 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_progressFillLayer = r109;
    r110 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), self->_progressTrack, @selector(handleCycleMood), 64, v5);
    r111 = DYMsg(r110, @selector(CGColor));
    r112 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), self->_progressTrack, @selector(handleCycleMood), 64, v5);
    r113 = DYMsg(r112, @selector(CGColor));
    r114 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 2);
    r115 = DYMsg(self->_progressFillLayer, @selector(setColors:), r114);
    r116 = DYMsg(self->_progressFillLayer, @selector(setStartPoint:), r114);
    r117 = DYMsg(self->_progressFillLayer, @selector(setEndPoint:), r114);
    r118 = DYMsg(self->_progressFillLayer, @selector(setCornerRadius:), 2.5);
    r119 = DYMsg(self->_progressTrack, @selector(layer));
    r120 = DYMsg(r119, @selector(addSublayer:), self->_progressFillLayer);
    if (stack_chk_guard != stack_chk_guard) goto label_0x143c9c;
    return;

label_0x143c9c: ;
    return;
}

// [0x143ca0..0x143ec4]
- (id)makePolaroidPaperCard {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal v3;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x1462e0);
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), 13);
    r6 = DYMsg(r1, @selector(layer));
    r7 = DYMsg(r6, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r8 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r9 = DYMsg(r8, @selector(CGColor));
    r10 = DYMsg(r1, @selector(layer));
    r11 = DYMsg(r10, @selector(setShadowColor:), r9);
    r12 = DYMsg(r1, @selector(layer));
    r13 = DYMsg(r12, @selector(setShadowOpacity:), r9);
    r14 = DYMsg(r1, @selector(layer));
    r15 = DYMsg(r14, @selector(setShadowRadius:), r9);
    r16 = DYMsg(r1, @selector(layer));
    r17 = DYMsg(r16, @selector(setShadowOffset:), r9);
    r18 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r19 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    r20 = DYMsg(r19, @selector(setTag:), 201);
    r21 = DYMsg(r19, @selector(setContentMode:), 2);
    r22 = DYMsg(r19, @selector(setClipsToBounds:), 1);
    r23 = DYMsg(r19, @selector(layer));
    r24 = DYMsg(r23, @selector(setCornerRadius:), 9);
    r25 = DYMsg(r19, @selector(layer));
    r26 = DYMsg(r25, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r27 = DYMsg(r1, @selector(addSubview:), r19);
    r28 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r29 = DYMsg(r28, @selector(setTag:), 202);
    r30 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 202, v3);
    r31 = DYMsg(r28, @selector(setFont:), r30);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r33 = DYMsg(r28, @selector(setTextColor:), r32);
    r34 = DYMsg(r1, @selector(addSubview:), r28);
    r35 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r36 = DYMsg(r35, @selector(setTag:), 203);
    r37 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 203, v3);
    r38 = DYMsg(r35, @selector(setFont:), r37);
    r39 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e67c);
    r40 = DYMsg(r35, @selector(setTextColor:), r39);
    r41 = DYMsg(r35, @selector(setTextAlignment:), 2);
    r42 = DYMsg(r1, @selector(addSubview:), r35);
    return r1;
}

// [0x143ec4..0x143fb8]
- (void)applyPolaroidStackTransformsAnimated:(BOOL)applyPolaroidStackTransformsAnimated {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v30, v5, v6, v7;
    r1 = DYMsg(self->_polaroidCards, @selector(count));
    if (r1 < 3) goto label_0x143fb0;
    r2 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    r3 = DYMsg(r2, @selector(setDateFormat:), @"MM.dd");
    r4 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r5 = DYMsg(r2, @selector(stringFromDate:), r4);
    if (!applyPolaroidStackTransformsAnimated) goto label_0x143f98;
    r6 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    goto label_0x143f9c;
    (DYVal(&local_0x8[0x10]))(&local_0x8, v30, 2, &local_0x8);
    return;

label_0x143fb0: ;
    return;

label_0x143f98: ;
label_0x143f9c: ;
    return;
}

// [0x143fb8..0x1440fc]
- (void)handleFlipPolaroid {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x38, local_0x8;
    DYVal v5, v6;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(piecesImagesForScope:), @"bento");
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x1440ac;

label_0x144004: ;
    if ((self->_isFlipping & 1)) goto label_0x1440a4;
    r4 = DYMsg(self->_polaroidCards, @selector(count));
    if (r4 < 3) goto label_0x1440a4;
    self->_isFlipping = 1;
    r5 = hook_or_fn_0x1458d4(r4);
    r6 = DYMsg(self->_polaroidCards, @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10000, &local_0x38, &local_0x8, v5, v6);

label_0x1440a4: ;
    return;

label_0x1440ac: ;
    r8 = DYMsg(self, @selector(onTapPickPhoto));
    if (!r8) goto label_0x144004;
    r9 = hook_or_fn_0x1458d4(r6);
    r10 = DYMsg(self, @selector(onTapPickPhoto));
    (r10[0x10])(r10);
    return;
    return;
}

// [0x1440fc..0x14419c] // Keys: DYInsBentoFlipTipShownV1
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSBentoPolaroidHeaderView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x144194;
    r3 = DYMsg(self, @selector(stackTipLabel));
    r4 = DYMsg(r3, @selector(isHidden));
    if ((r4 & 1)) goto label_0x144194;
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(boolForKey:), @"DYInsBentoFlipTipShownV1");
    if ((r6 & 1)) goto label_0x144190;
    r7 = DYMsg(r5, @selector(setBool:forKey:), 1, @"DYInsBentoFlipTipShownV1");
    r8 = DYMsg(r5, @selector(synchronize));

label_0x144194: ;
    return;

label_0x144190: ;
    return;
}

// [0x14419c..0x144268]
- (void)handleLongPressStack:(id)handleLongPressStack {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = DYMsg(handleLongPressStack, @selector(state));
    if (r1 != 1) goto label_0x144248;
    r2 = hook_or_fn_0x1458d4(r1, v30, handleLongPressStack);
    *&local_0x28 = /* weak */ self;
    r3 = DYMsg(self, @selector(leftCard));
    r4 = DYMsg(self, @selector(leftCard));
    r5 = DYMsg(self, @selector(deckCursor));
    r6 = DYMsg(self, @selector(onTapPickPhoto));
    r7 = hook_or_fn_0x1459d4(((r3 == 0) ? DYVal(self ) : DYVal(r3)), r4, @"bento", r5);
    return;
    goto label_0x144260;
    r8 = __Unwind_Resume((&local_0x0 + 0x20), r4, @"bento", r5);

label_0x144248: ;
label_0x144260: ;
    return;
}

// [0x144268..0x1442c0]
- (void)handleCycleMood {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x1458d4(self);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(cycleTodayMood));
    r4 = DYMsg(self->_moodButton, @selector(setTitle:forState:), r3, 0);
    r5 = DYMsg(self, @selector(setNeedsLayout));
    return;
}

// [0x1442c0..0x144310]
- (void)handleTapCoupleCard {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x1458d4(self);
    r2 = DYMsg(self, @selector(onTapEditCouple));
    if (!r2) goto label_0x144308;
    r3 = DYMsg(self, @selector(onTapEditCouple));
    (r3[0x10])(r3, _cmd);
    return;
    return;

label_0x144308: ;
    return;
}

// [0x144310..0x144434]
- (void)reloadFromConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = hook_or_fn_0x1458fc(@"bento", v30);
    self->_photoDeck = r2;
    r3 = DYMsg(r1, @selector(daysSinceCoupleStart));
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"♥ %ld 天");
    r5 = DYMsg(self->_coupleDaysLabel, @selector(setText:), r4);
    r6 = DYMsg(r1, @selector(todayMoodText));
    r7 = DYMsg(self->_moodButton, @selector(setTitle:forState:), r6, 0);
    r8 = DYMsg(r1, @selector(daysUntilCountdownTarget));
    r9 = DYMsg(r1, @selector(countdownLabel));
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · 还有 %ld 天");
    r11 = DYMsg(self->_countdownSubLabel, @selector(setText:), r10);
    r12 = DYMsg(self, @selector(applyPolaroidStackTransformsAnimated:), 0);
    r13 = DYMsg(self, @selector(applyUnreadAccentColor));
    r14 = DYMsg(self, @selector(setNeedsLayout));
    return;
}

// [0x144434..0x144608]
- (void)applyUnreadAccentColor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v2, v3, v4, v5, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(bentoUnreadAccentColor));
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r4 = DYMsg(r1, @selector(textColorForZone:), 0);
    if (self->_lastTotalUnread < 1) goto label_0x1444f8;
    r5 = DYMsg(self->_unreadCountLabel, @selector(setTextColor:), ((r2 == 0) ? ((r4 == 0) ? DYVal(r3 ) : DYVal(r4)) : r2));
    if (r2) goto label_0x14452c;
    goto label_0x144540;

label_0x1444f8: ;
    if (r4) goto label_0x144514;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);

label_0x144514: ;
    r7 = DYMsg(self->_unreadCountLabel, @selector(setTextColor:), r6);
    if (!r4) goto label_0x144538;
    if (!r2) goto label_0x144540;
    goto label_0x144564;
    if (r2) goto label_0x14452c;

label_0x144540: ;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r9 = DYMsg(self->_quickAvatarsHost, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r10) goto label_0x1445dc;

label_0x144590: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x1445a0;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYMsg((*DYVal(v8))[0], @selector(viewWithTag:), 302);
    if (!r12) goto label_0x1445c4;
    r13 = DYMsg(r12, @selector(setBackgroundColor:), r8);
    if ((0 + 1) < r10) goto label_0x144594;
    r14 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r14) goto label_0x144590;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x144604;
    return;

label_0x144604: ;

label_0x14452c: ;
label_0x144538: ;
label_0x144564: ;
label_0x144594: ;
label_0x1445a0: ;
label_0x1445c4: ;
label_0x1445dc: ;
    return;
}

// [0x144608..0x144a90]
- (void)updateWithChats:(id)chats dailyAvatars:(id)dailyAvatars {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal local_0x38, local_0x68, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v2, v3, v30, v4, v5, v8, v9;
    r1 = hook_or_fn_0x1454f0(chats, v30, chats, dailyAvatars);
    self->_lastTotalUnread = r1;
    if (r1 > 0x63) goto label_0x14467c;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    goto label_0x144684;

label_0x14467c: ;

label_0x144684: ;
    r3 = DYMsg(self->_unreadCountLabel, @selector(setText:), @"99+");
    if (r1 > 0x63) goto label_0x1446a4;
    r4 = hook_or_fn_0x145598(chats, 4, @"99+");
    r5 = DYMsg(self, @selector(setQuickChats:), r4);
    r6 = DYMsg(self->_quickAvatarsHost, @selector(subviews));
    r7 = DYMsg(r6, @selector(copy));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (!r8) goto label_0x144734;

label_0x144704: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x144714;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg((*DYVal(v8))[0], @selector(removeFromSuperview));
    if ((0 + 1) < r8) goto label_0x144708;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (r11) goto label_0x144704;
    r12 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r13 = DYMsg(r12, @selector(bentoUnreadAccentColor));
    if (!r13) goto label_0x144774;
    goto label_0x1447a0;

label_0x144774: ;
    r14 = DYMsg(v8[0xbb0], @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    *&local_0x68 = /* weak */ self;
    r15 = DYMsg(r4, @selector(count));
    if (0 >= r15) goto label_0x144a14;
    r16 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r17 = DYMsg(DYMsg(objc_getClass("UIControl"), @selector(alloc)), @selector(init));
    r18 = DYMsg(r17, @selector(setTag:), 0);
    r19 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x38);
    r20 = DYMsg(r17, @selector(addAction:forControlEvents:), r19, 64);
    r21 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    r22 = DYMsg(r21, @selector(setTag:), 301);
    r23 = DYMsg(r21, @selector(setContentMode:), 2);
    r24 = DYMsg(r21, @selector(setClipsToBounds:), 1);
    r25 = DYMsg(r21, @selector(layer));
    r26 = DYMsg(r25, @selector(setBorderWidth:), 1.5);
    r27 = DYMsg(v8[0xbb0], @selector(colorWithWhite:alpha:), 1, 64);
    r28 = DYMsg(r27, @selector(CGColor));
    r29 = DYMsg(r21, @selector(layer));
    r30 = DYMsg(r29, @selector(setBorderColor:), r28);
    r31 = DYMsg(r21, @selector(setUserInteractionEnabled:), 0);
    r32 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r33 = DYMsg(r16, @selector(avatarURL));
    r34 = DYMsg(r16, @selector(placeholderAvatar));
    r35 = DYMsg(r16, @selector(title));
    r36 = DYMsg(r32, @selector(loadURL:placeholder:title:intoImageView:), r33, r34, r35, r21);
    r37 = DYMsg(r17, @selector(addSubview:), r21);
    r38 = DYMsg(r16, @selector(unreadCount));
    if (r38 < 1) goto label_0x1449e4;
    r39 = DYMsg(r16, @selector(isMuted));
    if ((r39 & 1)) goto label_0x1449e4;
    r40 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r41 = DYMsg(r40, @selector(setTag:), 302);
    r42 = DYMsg(r40, @selector(setBackgroundColor:), r14);
    r43 = DYMsg(r40, @selector(layer));
    r44 = DYMsg(r43, @selector(setBorderWidth:), 1.5);
    r45 = DYMsg(v8[0xbb0], @selector(whiteColor));
    r46 = DYMsg(r45, @selector(CGColor));
    r47 = DYMsg(r40, @selector(layer));
    r48 = DYMsg(r47, @selector(setBorderColor:), r46);
    r49 = DYMsg(r40, @selector(setUserInteractionEnabled:), 0);
    r50 = DYMsg(r17, @selector(addSubview:), r40);

label_0x1449e4: ;
    r51 = DYMsg(v8[v9], @selector(addSubview:), r17);
    goto label_0x1447c4;

label_0x144a14: ;
    r52 = DYMsg(self, @selector(applyUnreadAccentColor));
    r53 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != v8) goto label_0x144a48;
    return;

label_0x144a48: ;
    goto label_0x144a58;
    goto label_0x144a58;
    goto label_0x144a58;

label_0x144a58: ;
    goto label_0x144a80;
    goto label_0x144a80;
    goto label_0x144a74;

label_0x144a74: ;
    goto label_0x144a8c;
    r54 = __Unwind_Resume(&local_0x68);

label_0x1446a4: ;
label_0x144708: ;
label_0x144714: ;
label_0x144734: ;
label_0x1447a0: ;
label_0x1447c4: ;
label_0x144a80: ;
label_0x144a8c: ;
    return;
}

// [0x144a90..0x145070]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x20, local_0x80, local_0xd0;
    DYVal stack_chk_guard, v2, v8;
    double d1 = 0.0, d10 = 0.0, d11 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSBentoPolaroidHeaderView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(bounds));
    if ((d2 + -32) <= 40) goto label_0x145058;
    r4 = DYMsg(self->_leftCard, @selector(setFrame:), CGRectMake(16, 4, d2, d3));
    r5 = DYMsg(self->_rightTopCard, @selector(setFrame:), CGRectMake((d11 + 16), 4, d2, d3));
    r6 = DYMsg(self->_rightBottomCard, @selector(setFrame:), CGRectMake(((d3 + -10) - d14), ((d14 + 4) + 10), d2, (((d3 + -10) - d14) + -10)));
    r7 = DYMsg(self->_stackContainer, @selector(setFrame:), CGRectMake(((d11 - ((d11 + 16) + 10)) * 0.5), 14, d2, (((d3 + -10) - d14) + -10)));
    r8 = DYMsg(self->_polaroidCards, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xd0, 16);
    if (!r8) goto label_0x144d28;

label_0x144c28: ;

label_0x144c2c: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x144c3c;
    r9 = DYCallSDK(objc_enumerationMutation, self->_polaroidCards);

label_0x144c3c: ;
    if (!v8[0]) goto label_0x144c54;
    r10 = DYMsg(v8[0], @selector(transform));
    goto label_0x144c60;

label_0x144c54: ;

label_0x144c60: ;
    r11 = DYMsg(v8[0], @selector(setTransform:), &local_0x20);
    r12 = DYMsg(self->_stackContainer, @selector(bounds));
    r13 = DYMsg(v8[0], @selector(setFrame:), CGRectMake(CGAffineTransformIdentity[0x20], d1, d2, d3));
    r14 = DYMsg(v8[0], @selector(viewWithTag:), 201);
    r15 = DYMsg(v8[0], @selector(viewWithTag:), 202);
    r16 = DYMsg(v8[0], @selector(viewWithTag:), 203);
    r17 = DYMsg(r14, @selector(setFrame:), CGRectMake(6, 6, d2, d3));
    r18 = DYMsg(r15, @selector(setFrame:), CGRectMake(8, 6, d2, 14));
    r19 = DYMsg(r16, @selector(setFrame:), CGRectMake(8, 6, d2, 14));
    r20 = DYMsg(v8[0], @selector(setTransform:), &local_0x20);
    if ((0 + 1) < r8) goto label_0x144c2c;
    r21 = DYMsg(self->_polaroidCards, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xd0, 16);
    if (r21) goto label_0x144c28;
    r22 = DYMsg(self->_stackTipLabel, @selector(setFrame:), CGRectMake(8, (d10 + -22), (d11 + -16), 14));
    r23 = DYMsg(self->_unreadTitleLabel, @selector(setFrame:), CGRectMake(12, 11, (d11 + -16), 16));
    r24 = DYMsg(self->_unreadCountLabel, @selector(setFrame:), CGRectMake(12, 6, 52, 28));
    r25 = DYMsg(self->_quickAvatarsHost, @selector(setFrame:), CGRectMake(11, (6 + -42), (d14 + -22), 34));
    r26 = DYMsg(self->_quickAvatarsHost, @selector(subviews));
    r27 = DYMsg(self->_quickAvatarsHost, @selector(bounds));
    r28 = DYMsg(r26, @selector(count));
    if (r28 < 2) goto label_0x144e24;
    r29 = DYMsg(self->_quickAvatarsHost, @selector(bounds));
    r30 = DYMsg(r26, @selector(count));
    r31 = DYMsg(r26, @selector(count));

label_0x144e24: ;
    r32 = DYMsg(r26, @selector(count));
    if (0 >= r32) goto label_0x144f14;
    r33 = DYMsg(r26, @selector(objectAtIndexedSubscript:), 0);
    r34 = DYMsg(self->_quickAvatarsHost, @selector(bounds));
    r35 = DYMsg(r33, @selector(setFrame:), CGRectMake((d3 - d8), ((d3 - d8) * 0.5), d2, d3));
    r36 = DYMsg(r33, @selector(viewWithTag:), 301);
    r37 = DYMsg(r33, @selector(bounds));
    r38 = DYMsg(r36, @selector(setFrame:), CGRectMake((d3 - d8), ((d3 - d8) * 0.5), d2, d3));
    r39 = DYMsg(r36, @selector(layer));
    r40 = DYMsg(r39, @selector(setCornerRadius:), (d3 - d8));
    r41 = DYMsg(r33, @selector(viewWithTag:), 302);
    if (!r41) goto label_0x144f00;
    r42 = DYMsg(r41, @selector(setFrame:), CGRectMake((d3 - d8), -1, 10, 10));
    r43 = DYMsg(r41, @selector(layer));
    r44 = DYMsg(r43, @selector(setCornerRadius:), 5);
    goto label_0x144e3c;

label_0x144f14: ;
    r45 = DYMsg(self->_rightBottomCard, @selector(bounds));
    r46 = DYMsg(self->_moodButton, @selector(sizeThatFits:), v2);
    r47 = DYMsg(self->_moodButton, @selector(setFrame:), CGRectMake(((d14 + -11) - 54), 10, 54, 20));
    r48 = DYMsg(self->_moodButton, @selector(frame));
    r49 = DYCallSDK(CGRectGetMinX, r48);
    r50 = DYMsg(self->_coupleDaysLabel, @selector(setFrame:), CGRectMake(12, 10, 54, 20));
    r51 = DYMsg(self->_countdownSubLabel, @selector(setFrame:), CGRectMake(12, (d8 + -36), 54, 16));
    r52 = DYMsg(self->_progressTrack, @selector(setFrame:), CGRectMake(12, (d8 + -15), 54, 5));
    r53 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r54 = DYMsg(r53, @selector(daysUntilCountdownTarget));
    r55 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r56 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r57 = DYMsg(self->_progressTrack, @selector(bounds));
    r58 = DYMsg(self->_progressFillLayer, @selector(setFrame:), CGRectMake(0.0, 0.0, (d8 * 54), 5));
    r59 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    if (stack_chk_guard != 0) goto label_0x14506c;
    return;

label_0x14506c: ;

label_0x144d28: ;
label_0x144e3c: ;
label_0x144f00: ;
label_0x145058: ;
    return;
}

// [0x145070..0x14507c]
- (id /* block */)onSelectChatItem {
    return self->_onSelectChatItem;
}

// [0x14507c..0x145088]
- (void)setOnSelectChatItem:(id /* block */)onSelectChatItem {
    self->_onSelectChatItem = onSelectChatItem;
    return;
}

// [0x145088..0x145094]
- (id /* block */)onTapEditCouple {
    return self->_onTapEditCouple;
}

// [0x145094..0x1450a0]
- (void)setOnTapEditCouple:(id /* block */)onTapEditCouple {
    self->_onTapEditCouple = onTapEditCouple;
    return;
}

// [0x1450a0..0x1450ac]
- (id /* block */)onTapPickPhoto {
    return self->_onTapPickPhoto;
}

// [0x1450ac..0x1450b8]
- (void)setOnTapPickPhoto:(id /* block */)onTapPickPhoto {
    self->_onTapPickPhoto = onTapPickPhoto;
    return;
}

// [0x1450b8..0x1450c4]
- (id /* block */)onTapOpenSettings {
    return self->_onTapOpenSettings;
}

// [0x1450c4..0x1450d0]
- (void)setOnTapOpenSettings:(id /* block */)onTapOpenSettings {
    self->_onTapOpenSettings = onTapOpenSettings;
    return;
}

// [0x1450d0..0x1450dc]
- (id)leftCard {
    return self->_leftCard;
}

// [0x1450dc..0x145108]
- (void)setLeftCard:(id)leftCard {
    self->_leftCard = leftCard;
    return;
}

// [0x145108..0x145114]
- (id)rightTopCard {
    return self->_rightTopCard;
}

// [0x145114..0x145140]
- (void)setRightTopCard:(id)rightTopCard {
    self->_rightTopCard = rightTopCard;
    return;
}

// [0x145140..0x14514c]
- (id)rightBottomCard {
    return self->_rightBottomCard;
}

// [0x14514c..0x145178]
- (void)setRightBottomCard:(id)rightBottomCard {
    self->_rightBottomCard = rightBottomCard;
    return;
}

// [0x145178..0x145184]
- (id)stackContainer {
    return self->_stackContainer;
}

// [0x145184..0x1451b0]
- (void)setStackContainer:(id)stackContainer {
    self->_stackContainer = stackContainer;
    return;
}

// [0x1451b0..0x1451bc]
- (id)polaroidCards {
    return self->_polaroidCards;
}

// [0x1451bc..0x1451e8]
- (void)setPolaroidCards:(id)polaroidCards {
    self->_polaroidCards = polaroidCards;
    return;
}

// [0x1451e8..0x1451f4]
- (id)photoDeck {
    return self->_photoDeck;
}

// [0x1451f4..0x145220]
- (void)setPhotoDeck:(id)photoDeck {
    self->_photoDeck = photoDeck;
    return;
}

// [0x145220..0x14522c]
- (NSUInteger)deckCursor {
    return self->_deckCursor;
}

// [0x14522c..0x145238]
- (void)setDeckCursor:(NSUInteger)deckCursor {
    self->_deckCursor = deckCursor;
    return;
}

// [0x145238..0x145244]
- (BOOL)isFlipping {
    return self->_isFlipping;
}

// [0x145244..0x145250]
- (void)setIsFlipping:(BOOL)isFlipping {
    self->_isFlipping = isFlipping;
    return;
}

// [0x145250..0x14525c]
- (id)stackTipLabel {
    return self->_stackTipLabel;
}

// [0x14525c..0x145288]
- (void)setStackTipLabel:(id)stackTipLabel {
    self->_stackTipLabel = stackTipLabel;
    return;
}

// [0x145288..0x145294]
- (id)unreadTitleLabel {
    return self->_unreadTitleLabel;
}

// [0x145294..0x1452c0]
- (void)setUnreadTitleLabel:(id)unreadTitleLabel {
    self->_unreadTitleLabel = unreadTitleLabel;
    return;
}

// [0x1452c0..0x1452cc]
- (id)unreadCountLabel {
    return self->_unreadCountLabel;
}

// [0x1452cc..0x1452f8]
- (void)setUnreadCountLabel:(id)unreadCountLabel {
    self->_unreadCountLabel = unreadCountLabel;
    return;
}

// [0x1452f8..0x145304]
- (id)quickAvatarsHost {
    return self->_quickAvatarsHost;
}

// [0x145304..0x145330]
- (void)setQuickAvatarsHost:(id)quickAvatarsHost {
    self->_quickAvatarsHost = quickAvatarsHost;
    return;
}

// [0x145330..0x14533c]
- (id)quickChats {
    return self->_quickChats;
}

// [0x14533c..0x145348]
- (void)setQuickChats:(id)quickChats {
    self->_quickChats = quickChats;
    return;
}

// [0x145348..0x145354]
- (NSInteger)lastTotalUnread {
    return self->_lastTotalUnread;
}

// [0x145354..0x145360]
- (void)setLastTotalUnread:(NSInteger)lastTotalUnread {
    self->_lastTotalUnread = lastTotalUnread;
    return;
}

// [0x145360..0x14536c]
- (id)coupleDaysLabel {
    return self->_coupleDaysLabel;
}

// [0x14536c..0x145398]
- (void)setCoupleDaysLabel:(id)coupleDaysLabel {
    self->_coupleDaysLabel = coupleDaysLabel;
    return;
}

// [0x145398..0x1453a4]
- (id)moodButton {
    return self->_moodButton;
}

// [0x1453a4..0x1453d0]
- (void)setMoodButton:(id)moodButton {
    self->_moodButton = moodButton;
    return;
}

// [0x1453d0..0x1453dc]
- (id)countdownSubLabel {
    return self->_countdownSubLabel;
}

// [0x1453dc..0x145408]
- (void)setCountdownSubLabel:(id)countdownSubLabel {
    self->_countdownSubLabel = countdownSubLabel;
    return;
}

// [0x145408..0x145414]
- (id)progressTrack {
    return self->_progressTrack;
}

// [0x145414..0x145440]
- (void)setProgressTrack:(id)progressTrack {
    self->_progressTrack = progressTrack;
    return;
}

// [0x145440..0x14544c]
- (id)progressFillLayer {
    return self->_progressFillLayer;
}

// [0x14544c..0x145478]
- (void)setProgressFillLayer:(id)progressFillLayer {
    self->_progressFillLayer = progressFillLayer;
    return;
}


@end
