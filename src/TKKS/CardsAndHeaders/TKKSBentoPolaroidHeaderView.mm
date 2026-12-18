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
    r1 = [(id)*(arg0 + 0x20) onSelectChatItem];
    if (!r1) goto label_0x143408;
    r2 = [(id)*(arg0 + 0x20) onSelectChatItem];
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x143408: ;
    return arg1;
}

// [0x143414..0x143484]
DYVal hook_or_fn_0x143414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v30;
    r1 = [(id)*(arg0 + 0x20) onLongPressChatItem];
    if (!r1) goto label_0x143474;
    r2 = [(id)*(arg0 + 0x20) onLongPressChatItem];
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
    r1 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x145564;

label_0x14551c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x14552c;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0);
    r3 = [(*v8)[0] isMuted];
    if ((r3 & 1)) goto label_0x14554c;
    r4 = [(*v8)[0] unreadCount];
    if (r4 < 1) goto label_0x14554c;
    r5 = [(*v8)[0] unreadCount];
    if ((0 + 1) < r1) goto label_0x145520;
    r6 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x14551c;
    goto label_0x145568;

label_0x145564: ;
    if ((*stack_chk_guard) != v8) goto label_0x145594;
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
    r1 = [NSMutableArray array];
    r2 = [NSMutableArray array];
    r3 = [NSMutableArray array];
    r4 = [(id)arg0 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x1456a0;

label_0x145618: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x145628;
    r5 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x145628: ;
    r6 = [v8[0] category];
    if (r6 == 2) goto label_0x145688;
    r7 = [v8[0] unreadCount];
    if (r7 < 1) goto label_0x14565c;
    r8 = [v8[0] isMuted];
    if (!r8) goto label_0x145684;

label_0x14565c: ;
    r9 = [v8[0] isPinned];
    if ((r9 & 1)) goto label_0x145684;
    r10 = [v8[0] category];
    if (r10) goto label_0x145688;
    r11 = [(id)r3 addObject:v8[0]];
    if ((0 + 1) < r4) goto label_0x14561c;
    r12 = [(id)arg0 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (r12) goto label_0x145618;

label_0x1456a0: ;
    r13 = [NSMutableArray arrayWithCapacity:arg1];
    r14 = [NSMutableSet set];
    r15 = [NSArray arrayWithObjects:&local_0x198 count:3];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x90 objects:&local_0x1b0 count:16];
    if (!r16) goto label_0x145838;

label_0x14571c: ;

label_0x145720: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x145730;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x145730: ;
    r18 = [v8[0] countByEnumeratingWithState:&local_0x50 objects:&local_0x118 count:16];
    if (!r18) goto label_0x145818;

label_0x145758: ;
    if ((*v8) == (*v8)) goto label_0x145768;
    r19 = DY_SDK_CALL(objc_enumerationMutation, v8[0]);

label_0x145768: ;
    r20 = [(id)r13 count];
    if (r20 >= arg1) goto label_0x145818;
    r21 = [v8[0] identifier];
    r22 = [(id)r21 length];
    if (!r22) goto label_0x1457c0;
    r23 = [v8[0] identifier];
    r24 = [(id)r14 containsObject:r23];
    if (!(r24 & 1)) goto label_0x1457c4;
    goto label_0x145800;
    r25 = [(id)r13 addObject:v8[0]];
    r26 = [v8[0] identifier];
    r27 = [(id)r26 length];
    if (!r27) goto label_0x145800;
    r28 = [v8[0] identifier];
    r29 = [(id)r14 addObject:r28];
    if ((0 + 1) < r18) goto label_0x14575c;
    r30 = [v8[0] countByEnumeratingWithState:&local_0x50 objects:&local_0x118 count:16];
    if (r30) goto label_0x145758;
    if ((r28 + 1) < arg1) goto label_0x145720;
    r31 = [(id)r15 countByEnumeratingWithState:&local_0x90 objects:&local_0x1b0 count:16];
    if (r31) goto label_0x14571c;
    if ((*stack_chk_guard) != arg1) goto label_0x145868;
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
    r2 = [(id)*(arg0 + 0x28) onSelectChatItem];
    if (!r2) goto label_0x1458cc;
    r3 = [(id)*(arg0 + 0x28) onSelectChatItem];
    return (r3[0x10])(r3, arg0[0x20], arg2, arg3);
    return *(arg0 + 0x28);

label_0x1458cc: ;
    return v0;
}

// [0x1458d4..0x1458fc] // Refs: UISelectionFeedbackGenerator
DYVal hook_or_fn_0x1458d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [[UISelectionFeedbackGenerator alloc] init];
    r2 = [(id)r1 selectionChanged];
    return r1;
}

// [0x1458fc..0x1459b4] // Refs: NSMutableArray, TKKSConfig, TKKSImageLoader
DYVal hook_or_fn_0x1458fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 piecesImagesForScope:arg0];
    r3 = [NSMutableArray array];
    r4 = [(id)r2 count];
    if (!r4) goto label_0x145958;
    r5 = [(id)r3 addObjectsFromArray:r2];

label_0x145958: ;
    r6 = [(id)r3 count];
    if (r6 hi 2) goto label_0x1459a0;
    r7 = [TKKSImageLoader pastelArtworkForIndex:0 size:v3];
    r8 = [(id)r3 addObject:r7];
    goto label_0x145964;
    return r3;

label_0x145964: ;
label_0x1459a0: ;
    return (DYVal)DYVal();
}

// [0x1459b4..0x1459d4]
DYVal hook_or_fn_0x1459b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) reloadFromConfig];
    return *(arg0 + 0x20);
}

// [0x1459d4..0x145dd8] // Refs: DAIInsDialogAction, DAITheme, NSMutableArray, TKKSConfig
DYVal hook_or_fn_0x1459d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x18, local_0x48, local_0x80;
    DYVal v29, v4;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 piecesImagesForScope:arg2];
    r3 = [(id)arg0 nextResponder];
    if (!r3) goto label_0x145a78;

label_0x145a4c: ;
    r4 = [UIViewController class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4);
    if ((r5 & 1)) goto label_0x145aec;
    r6 = [(id)r3 nextResponder];
    if (r6) goto label_0x145a4c;

label_0x145a78: ;
    r7 = [(id)arg0 window];
    r8 = [(id)r7 rootViewController];

label_0x145a9c: ;
    r9 = [(id)r8 presentedViewController];
    if (!r9) goto label_0x145b48;
    r10 = [(id)r8 presentedViewController];
    r11 = [(id)r10 isBeingDismissed];
    if ((r11 & 1)) goto label_0x145b48;
    r12 = [(id)r8 presentedViewController];
    goto label_0x145a9c;

label_0x145af4: ;
    r13 = [(id)r7 presentedViewController];
    if (!r13) goto label_0x145b48;
    r14 = [(id)r7 presentedViewController];
    r15 = [(id)r14 isBeingDismissed];
    if ((r15 & 1)) goto label_0x145b48;
    r16 = [(id)r7 presentedViewController];
    goto label_0x145af4;
    if (!r16) goto label_0x145b64;
    r17 = [(id)r2 count];
    if (arg1) goto label_0x145b70;
    if (r17) goto label_0x145b70;

label_0x145b64: ;
    if (!v4) goto label_0x145da8;
    return (v4[0x10])(v4);
    goto label_0x145da8;
    r18 = [NSMutableArray array];
    r19 = [DAIInsDialogAction actionWithTitle:@"上传 / 添加新照片" style:0 handler:(v29 - 0x90)];
    r20 = [(id)r18 addObject:r19];
    if (!arg1) goto label_0x145c68;
    r21 = [(id)arg1 cardMaterialKey];
    r22 = [(id)r21 length];
    if (!r22) goto label_0x145c68;
    *(v29 - 0x98) = /* weak */ arg1;
    r23 = [DAIInsDialogAction actionWithTitle:@"卡片容器材质" style:1 handler:&local_0x80];
    r24 = [(id)r18 addObject:r23];
    r25 = [(id)r2 count];
    if (!r25) goto label_0x145cec;
    r26 = [(id)r2 count];
    r27 = [DAIInsDialogAction actionWithTitle:@"清除当前照片" style:2 handler:&local_0x48];
    r28 = [(id)r18 addObject:r27];
    r29 = [(id)r2 count];
    if (r29 < 2) goto label_0x145d54;
    r30 = [DAIInsDialogAction actionWithTitle:@"清空全部照片" style:2 handler:&local_0x18];
    r31 = [(id)r18 addObject:r30];

label_0x145d54: ;
    r32 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r33 = [(id)r18 addObject:r32];
    r34 = [DAITheme presentInsActionsDialogFromViewController:r16 symbolName:@"photo.on.rectangle" title:@"卡片设置" message:0 actions:r18];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x1434d8;
    r2 = [NSMutableArray array];
    r1->_polaroidCards = r2;
    r1->_quickChats = NSArray0__struct;
    r3 = [(id)r1 setupUI];
    r4 = [(id)r1 reloadFromConfig];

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
    r1 = [UIColor clearColor];
    r2 = [self setBackgroundColor:r1];
    r3 = [[TKKSGlassCardView alloc] initWithCornerRadius:r1 tintAlpha:v3];
    self->_leftCard = r3;
    r4 = [self->_leftCard setCardMaterialKey:@"card_bento_l"];
    r5 = [self->_leftCard setInteractiveGlass:1];
    r6 = [self addSubview:self->_leftCard];
    r7 = [[UIView alloc] init];
    self->_stackContainer = r7;
    r8 = [UIColor clearColor];
    r9 = [self->_stackContainer setBackgroundColor:r8];
    r10 = [self->_leftCard contentView];
    r11 = [(id)r10 addSubview:self->_stackContainer];
    r12 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleFlipPolaroid)];
    r13 = [self->_leftCard contentView];
    r14 = [(id)r13 addGestureRecognizer:r12];
    r15 = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(handleFlipPolaroid)];
    r16 = [(id)r15 setDirection:2];
    r17 = [self->_leftCard contentView];
    r18 = [(id)r17 addGestureRecognizer:r15];
    r19 = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(handleFlipPolaroid)];
    r20 = [(id)r19 setDirection:1];
    r21 = [self->_leftCard contentView];
    r22 = [(id)r21 addGestureRecognizer:r19];
    r23 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleLongPressStack:)];
    r24 = [self->_stackContainer addGestureRecognizer:r23];
    if (!3) goto label_0x1436a0;

label_0x143670: ;
    r25 = [self makePolaroidPaperCard];
    r26 = [self->_stackContainer addSubview:r25];
    r27 = [self->_polaroidCards addObject:r25];
    if ((3 - 1)) goto label_0x143670;

label_0x1436a0: ;
    r28 = [[UILabel alloc] init];
    self->_stackTipLabel = r28;
    r29 = [self->_stackTipLabel setText:@"轻点翻切 · 长按传图"];
    r30 = [UIFont systemFontOfSize:@"轻点翻切 · 长按传图" weight:v3];
    r31 = [self->_stackTipLabel setFont:r30];
    r32 = [UIColor colorWithDynamicProvider:__global_block_0x13e67c];
    r33 = [self->_stackTipLabel setTextColor:r32];
    r34 = [self->_stackTipLabel setTextAlignment:1];
    r35 = NSUserDefaults.standardUserDefaults;
    r36 = [(id)r35 boolForKey:@"DYInsBentoFlipTipShownV1"];
    r37 = [self->_stackTipLabel setHidden:r36];
    r38 = [self->_leftCard contentView];
    r39 = [(id)r38 addSubview:self->_stackTipLabel];
    r40 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_stackTipLabel tintAlpha:v3];
    self->_rightTopCard = r40;
    r41 = [self->_rightTopCard setCardMaterialKey:@"card_bento_rt"];
    r42 = [self->_rightTopCard setInteractiveGlass:1];
    r43 = [self addSubview:self->_rightTopCard];
    r44 = [[UILabel alloc] init];
    self->_unreadTitleLabel = r44;
    r45 = [self->_unreadTitleLabel setText:@"未读快达"];
    r46 = [UIFont systemFontOfSize:@"未读快达" weight:v3];
    r47 = [self->_unreadTitleLabel setFont:r46];
    r48 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r49 = [self->_unreadTitleLabel setTextColor:r48];
    r50 = [self->_rightTopCard contentView];
    r51 = [(id)r50 addSubview:self->_unreadTitleLabel];
    r52 = [[UILabel alloc] init];
    self->_unreadCountLabel = r52;
    r53 = [self->_unreadCountLabel setText:@"0"];
    r54 = [UIFont monospacedDigitSystemFontOfSize:@"0" weight:v3];
    r55 = [self->_unreadCountLabel setFont:r54];
    r56 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r57 = [self->_unreadCountLabel setTextColor:r56];
    r58 = [self->_unreadCountLabel setTextAlignment:2];
    r59 = [self->_rightTopCard contentView];
    r60 = [(id)r59 addSubview:self->_unreadCountLabel];
    r61 = [[UIView alloc] init];
    self->_quickAvatarsHost = r61;
    r62 = [UIColor clearColor];
    r63 = [self->_quickAvatarsHost setBackgroundColor:r62];
    r64 = [self->_rightTopCard contentView];
    r65 = [(id)r64 addSubview:self->_quickAvatarsHost];
    r66 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_quickAvatarsHost tintAlpha:v3];
    self->_rightBottomCard = r66;
    r67 = [self->_rightBottomCard setCardMaterialKey:@"card_bento_rb"];
    r68 = [self->_rightBottomCard setInteractiveGlass:1];
    r69 = [self addSubview:self->_rightBottomCard];
    r70 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTapCoupleCard)];
    r71 = [self->_rightBottomCard contentView];
    r72 = [(id)r71 addGestureRecognizer:r70];
    r73 = [[UILabel alloc] init];
    self->_coupleDaysLabel = r73;
    r74 = [UIFont monospacedDigitSystemFontOfSize:r70 weight:@selector(handleTapCoupleCard)];
    r75 = [self->_coupleDaysLabel setFont:r74];
    r76 = [UIColor colorWithRed:r74 green:@selector(handleTapCoupleCard) blue:v4 alpha:v5];
    r77 = [self->_coupleDaysLabel setTextColor:r76];
    r78 = [self->_rightBottomCard contentView];
    r79 = [(id)r78 addSubview:self->_coupleDaysLabel];
    r80 = [UIButton buttonWithType:0];
    self->_moodButton = r80;
    r81 = [UIFont systemFontOfSize:0 weight:@selector(handleTapCoupleCard)];
    r82 = [self->_moodButton titleLabel];
    r83 = [(id)r82 setFont:r81];
    r84 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r85 = [self->_moodButton setTitleColor:r84 forState:0];
    r86 = [UIColor colorWithDynamicProvider:__global_block_0x146344];
    r87 = [self->_moodButton setBackgroundColor:r86];
    r88 = [self->_moodButton layer];
    r89 = [(id)r88 setCornerRadius:10];
    r90 = [self->_moodButton setContentEdgeInsets:r86];
    r91 = [self->_moodButton addTarget:self action:@selector(handleCycleMood) forControlEvents:64];
    r92 = [self->_rightBottomCard contentView];
    r93 = [(id)r92 addSubview:self->_moodButton];
    r94 = [[UILabel alloc] init];
    self->_countdownSubLabel = r94;
    r95 = [UIFont systemFontOfSize:self->_moodButton weight:@selector(handleCycleMood)];
    r96 = [self->_countdownSubLabel setFont:r95];
    r97 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r98 = [self->_countdownSubLabel setTextColor:r97];
    r99 = [self->_rightBottomCard contentView];
    r100 = [(id)r99 addSubview:self->_countdownSubLabel];
    r101 = [[UIView alloc] init];
    self->_progressTrack = r101;
    r102 = [UIColor colorWithDynamicProvider:__global_block_0x146344];
    r103 = [self->_progressTrack setBackgroundColor:r102];
    r104 = [self->_progressTrack layer];
    r105 = [(id)r104 setCornerRadius:2.5];
    r106 = [self->_progressTrack setClipsToBounds:1];
    r107 = [self->_rightBottomCard contentView];
    r108 = [(id)r107 addSubview:self->_progressTrack];
    r109 = CAGradientLayer.layer;
    self->_progressFillLayer = r109;
    r110 = [UIColor colorWithRed:self->_progressTrack green:@selector(handleCycleMood) blue:64 alpha:v5];
    r111 = [(id)r110 CGColor];
    r112 = [UIColor colorWithRed:self->_progressTrack green:@selector(handleCycleMood) blue:64 alpha:v5];
    r113 = [(id)r112 CGColor];
    r114 = [NSArray arrayWithObjects:&local_0x28 count:2];
    r115 = [self->_progressFillLayer setColors:r114];
    r116 = [self->_progressFillLayer setStartPoint:r114];
    r117 = [self->_progressFillLayer setEndPoint:r114];
    r118 = [self->_progressFillLayer setCornerRadius:2.5];
    r119 = [self->_progressTrack layer];
    r120 = [(id)r119 addSublayer:self->_progressFillLayer];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x143c9c;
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
    r1 = [[UIView alloc] init];
    r2 = [UIColor colorWithDynamicProvider:__global_block_0x1462e0];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerRadius:13];
    r6 = [(id)r1 layer];
    r7 = [(id)r6 setCornerCurve:(*kCACornerCurveContinuous)];
    r8 = [UIColor blackColor];
    r9 = [(id)r8 CGColor];
    r10 = [(id)r1 layer];
    r11 = [(id)r10 setShadowColor:r9];
    r12 = [(id)r1 layer];
    r13 = [(id)r12 setShadowOpacity:r9];
    r14 = [(id)r1 layer];
    r15 = [(id)r14 setShadowRadius:r9];
    r16 = [(id)r1 layer];
    r17 = [(id)r16 setShadowOffset:r9];
    r18 = [(id)r1 setUserInteractionEnabled:0];
    r19 = [[UIImageView alloc] init];
    r20 = [(id)r19 setTag:201];
    r21 = [(id)r19 setContentMode:2];
    r22 = [(id)r19 setClipsToBounds:1];
    r23 = [(id)r19 layer];
    r24 = [(id)r23 setCornerRadius:9];
    r25 = [(id)r19 layer];
    r26 = [(id)r25 setCornerCurve:(*kCACornerCurveContinuous)];
    r27 = [(id)r1 addSubview:r19];
    r28 = [[UILabel alloc] init];
    r29 = [(id)r28 setTag:202];
    r30 = [UIFont systemFontOfSize:202 weight:v3];
    r31 = [(id)r28 setFont:r30];
    r32 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r33 = [(id)r28 setTextColor:r32];
    r34 = [(id)r1 addSubview:r28];
    r35 = [[UILabel alloc] init];
    r36 = [(id)r35 setTag:203];
    r37 = [UIFont monospacedDigitSystemFontOfSize:203 weight:v3];
    r38 = [(id)r35 setFont:r37];
    r39 = [UIColor colorWithDynamicProvider:__global_block_0x13e67c];
    r40 = [(id)r35 setTextColor:r39];
    r41 = [(id)r35 setTextAlignment:2];
    r42 = [(id)r1 addSubview:r35];
    return r1;
}

// [0x143ec4..0x143fb8]
- (void)applyPolaroidStackTransformsAnimated:(BOOL)applyPolaroidStackTransformsAnimated {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v30, v5, v6, v7;
    r1 = [self->_polaroidCards count];
    if (r1 < 3) goto label_0x143fb0;
    r2 = [[NSDateFormatter alloc] init];
    r3 = [(id)r2 setDateFormat:@"MM.dd"];
    r4 = [NSDate date];
    r5 = [(id)r2 stringFromDate:r4];
    if (!applyPolaroidStackTransformsAnimated) goto label_0x143f98;
    r6 = [UIView animateWithDuration:2 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x143f9c;
    (&local_0x8[0x10])(&local_0x8, v30, 2, &local_0x8);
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 piecesImagesForScope:@"bento"];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x1440ac;

label_0x144004: ;
    if ((self->_isFlipping & 1)) goto label_0x1440a4;
    r4 = [self->_polaroidCards count];
    if (r4 < 3) goto label_0x1440a4;
    self->_isFlipping = 1;
    r5 = hook_or_fn_0x1458d4(r4);
    r6 = [self->_polaroidCards objectAtIndexedSubscript:0];
    r7 = [UIView animateWithDuration:0x10000 delay:&local_0x38 options:&local_0x8 animations:v5 completion:v6];

label_0x1440a4: ;
    return;

label_0x1440ac: ;
    r8 = [self onTapPickPhoto];
    if (!r8) goto label_0x144004;
    r9 = hook_or_fn_0x1458d4(r6);
    r10 = [self onTapPickPhoto];
    (r10[0x10])(r10);
    return;
    return;
}

// [0x1440fc..0x14419c] // Keys: DYInsBentoFlipTipShownV1
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x144194;
    r3 = [self stackTipLabel];
    r4 = [(id)r3 isHidden];
    if ((r4 & 1)) goto label_0x144194;
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 boolForKey:@"DYInsBentoFlipTipShownV1"];
    if ((r6 & 1)) goto label_0x144190;
    r7 = [(id)r5 setBool:1 forKey:@"DYInsBentoFlipTipShownV1"];
    r8 = [(id)r5 synchronize];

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
    r1 = [handleLongPressStack state];
    if (r1 != 1) goto label_0x144248;
    r2 = hook_or_fn_0x1458d4(r1, v30, handleLongPressStack);
    *&local_0x28 = /* weak */ self;
    r3 = [self leftCard];
    r4 = [self leftCard];
    r5 = [self deckCursor];
    r6 = [self onTapPickPhoto];
    r7 = hook_or_fn_0x1459d4(((r3 == 0) ? self : r3), r4, @"bento", r5);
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
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 cycleTodayMood];
    r4 = [self->_moodButton setTitle:r3 forState:0];
    r5 = [self setNeedsLayout];
    return;
}

// [0x1442c0..0x144310]
- (void)handleTapCoupleCard {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x1458d4(self);
    r2 = [self onTapEditCouple];
    if (!r2) goto label_0x144308;
    r3 = [self onTapEditCouple];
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
    r1 = [TKKSConfig shared];
    r2 = hook_or_fn_0x1458fc(@"bento", v30);
    self->_photoDeck = r2;
    r3 = [(id)r1 daysSinceCoupleStart];
    r4 = [NSString stringWithFormat:@"♥ %ld 天"];
    r5 = [self->_coupleDaysLabel setText:r4];
    r6 = [(id)r1 todayMoodText];
    r7 = [self->_moodButton setTitle:r6 forState:0];
    r8 = [(id)r1 daysUntilCountdownTarget];
    r9 = [(id)r1 countdownLabel];
    r10 = [NSString stringWithFormat:@"%@ · 还有 %ld 天"];
    r11 = [self->_countdownSubLabel setText:r10];
    r12 = [self applyPolaroidStackTransformsAnimated:0];
    r13 = [self applyUnreadAccentColor];
    r14 = [self setNeedsLayout];
    return;
}

// [0x144434..0x144608]
- (void)applyUnreadAccentColor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v2, v3, v4, v5, v8;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 bentoUnreadAccentColor];
    r3 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r4 = [(id)r1 textColorForZone:0];
    if (self->_lastTotalUnread < 1) goto label_0x1444f8;
    r5 = [self->_unreadCountLabel setTextColor:((r2 == 0) ? ((r4 == 0) ? r3 : r4) : r2)];
    if (r2) goto label_0x14452c;
    goto label_0x144540;

label_0x1444f8: ;
    if (r4) goto label_0x144514;
    r6 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];

label_0x144514: ;
    r7 = [self->_unreadCountLabel setTextColor:r6];
    if (!r4) goto label_0x144538;
    if (!r2) goto label_0x144540;
    goto label_0x144564;
    if (r2) goto label_0x14452c;

label_0x144540: ;
    r8 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r9 = [self->_quickAvatarsHost subviews];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r10) goto label_0x1445dc;

label_0x144590: ;
    if ((*v8) == (*0)) goto label_0x1445a0;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = [(*v8)[0] viewWithTag:302];
    if (!r12) goto label_0x1445c4;
    r13 = [(id)r12 setBackgroundColor:r8];
    if ((0 + 1) < r10) goto label_0x144594;
    r14 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r14) goto label_0x144590;
    if ((*stack_chk_guard) != (*v8)) goto label_0x144604;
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
    r2 = [NSString stringWithFormat:@"%ld"];
    goto label_0x144684;

label_0x14467c: ;

label_0x144684: ;
    r3 = [self->_unreadCountLabel setText:@"99+"];
    if (r1 > 0x63) goto label_0x1446a4;
    r4 = hook_or_fn_0x145598(chats, 4, @"99+");
    r5 = [self setQuickChats:r4];
    r6 = [self->_quickAvatarsHost subviews];
    r7 = [(id)r6 copy];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (!r8) goto label_0x144734;

label_0x144704: ;
    if ((*v8) == (*0)) goto label_0x144714;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [(*v8)[0] removeFromSuperview];
    if ((0 + 1) < r8) goto label_0x144708;
    r11 = [(id)r7 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (r11) goto label_0x144704;
    r12 = [TKKSConfig shared];
    r13 = [(id)r12 bentoUnreadAccentColor];
    if (!r13) goto label_0x144774;
    goto label_0x1447a0;

label_0x144774: ;
    r14 = [v8[0xbb0] colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    *&local_0x68 = /* weak */ self;
    r15 = [(id)r4 count];
    if (0 >= r15) goto label_0x144a14;
    r16 = [(id)r4 objectAtIndexedSubscript:0];
    r17 = [[UIControl alloc] init];
    r18 = [(id)r17 setTag:0];
    r19 = [UIAction actionWithHandler:&local_0x38];
    r20 = [(id)r17 addAction:r19 forControlEvents:64];
    r21 = [[UIImageView alloc] init];
    r22 = [(id)r21 setTag:301];
    r23 = [(id)r21 setContentMode:2];
    r24 = [(id)r21 setClipsToBounds:1];
    r25 = [(id)r21 layer];
    r26 = [(id)r25 setBorderWidth:1.5];
    r27 = [v8[0xbb0] colorWithWhite:1 alpha:64];
    r28 = [(id)r27 CGColor];
    r29 = [(id)r21 layer];
    r30 = [(id)r29 setBorderColor:r28];
    r31 = [(id)r21 setUserInteractionEnabled:0];
    r32 = [TKKSImageLoader shared];
    r33 = [(id)r16 avatarURL];
    r34 = [(id)r16 placeholderAvatar];
    r35 = [(id)r16 title];
    r36 = [(id)r32 loadURL:r33 placeholder:r34 title:r35 intoImageView:r21];
    r37 = [(id)r17 addSubview:r21];
    r38 = [(id)r16 unreadCount];
    if (r38 < 1) goto label_0x1449e4;
    r39 = [(id)r16 isMuted];
    if ((r39 & 1)) goto label_0x1449e4;
    r40 = [[UIView alloc] init];
    r41 = [(id)r40 setTag:302];
    r42 = [(id)r40 setBackgroundColor:r14];
    r43 = [(id)r40 layer];
    r44 = [(id)r43 setBorderWidth:1.5];
    r45 = [v8[0xbb0] whiteColor];
    r46 = [(id)r45 CGColor];
    r47 = [(id)r40 layer];
    r48 = [(id)r47 setBorderColor:r46];
    r49 = [(id)r40 setUserInteractionEnabled:0];
    r50 = [(id)r17 addSubview:r40];

label_0x1449e4: ;
    r51 = [v8[v9] addSubview:r17];
    goto label_0x1447c4;

label_0x144a14: ;
    r52 = [self applyUnreadAccentColor];
    r53 = [self setNeedsLayout];
    if ((*stack_chk_guard) != v8) goto label_0x144a48;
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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self bounds];
    if ((d2 + -32) ls 40) goto label_0x145058;
    r4 = [self->_leftCard setFrame:CGRectMake(16, 4, d2, d3)];
    r5 = [self->_rightTopCard setFrame:CGRectMake((d11 + 16), 4, d2, d3)];
    r6 = [self->_rightBottomCard setFrame:CGRectMake(((d3 + -10) - d14), ((d14 + 4) + 10), d2, (((d3 + -10) - d14) + -10))];
    r7 = [self->_stackContainer setFrame:CGRectMake(((d11 - ((d11 + 16) + 10)) * 0.5), 14, d2, (((d3 + -10) - d14) + -10))];
    r8 = [self->_polaroidCards countByEnumeratingWithState:&local_0x80 objects:&local_0xd0 count:16];
    if (!r8) goto label_0x144d28;

label_0x144c28: ;

label_0x144c2c: ;
    if ((*v8) == (*0)) goto label_0x144c3c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, self->_polaroidCards);

label_0x144c3c: ;
    if (!v8[0]) goto label_0x144c54;
    r10 = [v8[0] transform];
    goto label_0x144c60;

label_0x144c54: ;

label_0x144c60: ;
    r11 = [v8[0] setTransform:&local_0x20];
    r12 = [self->_stackContainer bounds];
    r13 = [v8[0] setFrame:CGRectMake(CGAffineTransformIdentity[0x20], d1, d2, d3)];
    r14 = [v8[0] viewWithTag:201];
    r15 = [v8[0] viewWithTag:202];
    r16 = [v8[0] viewWithTag:203];
    r17 = [(id)r14 setFrame:CGRectMake(6, 6, d2, d3)];
    r18 = [(id)r15 setFrame:CGRectMake(8, 6, d2, 14)];
    r19 = [(id)r16 setFrame:CGRectMake(8, 6, d2, 14)];
    r20 = [v8[0] setTransform:&local_0x20];
    if ((0 + 1) < r8) goto label_0x144c2c;
    r21 = [self->_polaroidCards countByEnumeratingWithState:&local_0x80 objects:&local_0xd0 count:16];
    if (r21) goto label_0x144c28;
    r22 = [self->_stackTipLabel setFrame:CGRectMake(8, (d10 + -22), (d11 + -16), 14)];
    r23 = [self->_unreadTitleLabel setFrame:CGRectMake(12, 11, (d11 + -16), 16)];
    r24 = [self->_unreadCountLabel setFrame:CGRectMake(12, 6, 52, 28)];
    r25 = [self->_quickAvatarsHost setFrame:CGRectMake(11, (6 + -42), (d14 + -22), 34)];
    r26 = [self->_quickAvatarsHost subviews];
    r27 = [self->_quickAvatarsHost bounds];
    r28 = [(id)r26 count];
    if (r28 < 2) goto label_0x144e24;
    r29 = [self->_quickAvatarsHost bounds];
    r30 = [(id)r26 count];
    r31 = [(id)r26 count];

label_0x144e24: ;
    r32 = [(id)r26 count];
    if (0 >= r32) goto label_0x144f14;
    r33 = [(id)r26 objectAtIndexedSubscript:0];
    r34 = [self->_quickAvatarsHost bounds];
    r35 = [(id)r33 setFrame:CGRectMake((d3 - d8), ((d3 - d8) * 0.5), d2, d3)];
    r36 = [(id)r33 viewWithTag:301];
    r37 = [(id)r33 bounds];
    r38 = [(id)r36 setFrame:CGRectMake((d3 - d8), ((d3 - d8) * 0.5), d2, d3)];
    r39 = [(id)r36 layer];
    r40 = [(id)r39 setCornerRadius:(d3 - d8)];
    r41 = [(id)r33 viewWithTag:302];
    if (!r41) goto label_0x144f00;
    r42 = [(id)r41 setFrame:CGRectMake((d3 - d8), -1, 10, 10)];
    r43 = [(id)r41 layer];
    r44 = [(id)r43 setCornerRadius:5];
    goto label_0x144e3c;

label_0x144f14: ;
    r45 = [self->_rightBottomCard bounds];
    r46 = [self->_moodButton sizeThatFits:v2];
    r47 = [self->_moodButton setFrame:CGRectMake(((d14 + -11) - 54), 10, 54, 20)];
    r48 = [self->_moodButton frame];
    r49 = DY_SDK_CALL(CGRectGetMinX, r48);
    r50 = [self->_coupleDaysLabel setFrame:CGRectMake(12, 10, 54, 20)];
    r51 = [self->_countdownSubLabel setFrame:CGRectMake(12, (d8 + -36), 54, 16)];
    r52 = [self->_progressTrack setFrame:CGRectMake(12, (d8 + -15), 54, 5)];
    r53 = [TKKSConfig shared];
    r54 = [(id)r53 daysUntilCountdownTarget];
    r55 = [CATransaction begin];
    r56 = [CATransaction setDisableActions:1];
    r57 = [self->_progressTrack bounds];
    r58 = [self->_progressFillLayer setFrame:CGRectMake(0.0, 0.0, (d8 * 54), 5)];
    r59 = [CATransaction commit];
    if ((*stack_chk_guard) != 0) goto label_0x14506c;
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

// [0x145478..0x1454f0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
