// ============================================================================
//  DISettingsHeroCardView.mm
//  Subsystem : DI / Settings
//  Hierarchy : DISettingsHeroCardView : UIView
//  Layout    : Binary Class @ 0x889490 | Instance Size: 112 bytes
//  Members   : 13 ivars, 13 properties, 40 methods, 3 helper/hook funcs
//  Pref Keys : DYInsSettingsHeroBio, DYInsSettingsHeroDouyinID, DYInsSettingsHeroNickname
//  Class Refs: NSArray, NSCharacterSet, NSString, NSURL, NSURLSession, NSUserDefaults, UIApplication, UIButton (+9 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4b34c0..0x4b3570] // Refs: NSCharacterSet
DYVal hook_or_fn_0x4b34c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [(id)*(arg0 + 0x20) textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)r3 stringByTrimmingCharactersInSet:r4];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x4b3564;
    r7 = [(id)r5 integerValue];
    r8 = [(id)*(arg0 + 0x28) applyNewValue:r7 notify:1];

label_0x4b3564: ;
    return r5;
}

// [0x4b3570..0x4b35c8]
DYVal hook_or_fn_0x4b3570(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] panelHeight];
    r4 = [arg0[0x20] panelHeight];
    r5 = [arg0[0x20] panelView];
    r6 = [(id)r5 setFrame:CGRectMake(0.0, d1, d2, d3)];
    return r5;
}

// [0x4b35c8..0x4b35f4]
DYVal hook_or_fn_0x4b35c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) applyNewValue:arg1 notify:1];
    return *(arg0 + 0x20);
}

#pragma mark - @implementation DISettingsHeroCardView

@implementation DISettingsHeroCardView

// [0x4b35f4..0x4b39ec]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x4b39e0;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIView new];
    r1->_cardView = r4;
    r5 = [UIColor clearColor];
    r6 = [r1->_cardView setBackgroundColor:r5];
    r7 = [(id)r1 addSubview:r1->_cardView];
    r8 = [UIView new];
    r1->_emblemPlate = r8;
    r9 = hook_or_fn_0x4b17cc(r1->_emblemPlate, @selector(initWithFrame:), r1->_cardView);
    r10 = [r1->_emblemPlate setBackgroundColor:r9];
    r11 = [r1->_emblemPlate layer];
    r12 = [(id)r11 setCornerRadius:42];
    r13 = [r1->_emblemPlate layer];
    r14 = [(id)r13 setBorderWidth:0.5];
    r15 = hook_or_fn_0x4b1798(r13, @selector(initWithFrame:), r9);
    r16 = [(id)r15 CGColor];
    r17 = [r1->_emblemPlate layer];
    r18 = [(id)r17 setBorderColor:r16];
    r19 = [r1->_emblemPlate setClipsToBounds:1];
    r20 = [r1->_emblemPlate setUserInteractionEnabled:1];
    r21 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleEmblemTap)];
    r22 = [r1->_emblemPlate addGestureRecognizer:r21];
    r23 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleEmblemLongPress:)];
    r24 = [(id)r23 setMinimumPressDuration:r1];
    r25 = [r1->_emblemPlate addGestureRecognizer:r23];
    r26 = [r1->_cardView addSubview:r1->_emblemPlate];
    r27 = [UIImageView new];
    r1->_emblemIcon = r27;
    r28 = [r1->_emblemIcon setContentMode:2];
    r29 = [r1->_emblemIcon setClipsToBounds:1];
    r30 = hook_or_fn_0x4b079c(r29, @selector(initWithFrame:), 1, @selector(handleEmblemLongPress:));
    r31 = [r1->_emblemIcon setTintColor:r30];
    r32 = [r1->_emblemPlate addSubview:r1->_emblemIcon];
    r33 = [UILabel new];
    r1->_brandLabel = r33;
    r34 = [r1->_brandLabel setTextAlignment:1];
    r35 = [UIFont systemFontOfSize:1 weight:@selector(handleEmblemLongPress:)];
    r36 = [r1->_brandLabel setFont:r35];
    r37 = hook_or_fn_0x4b078c(r35, @selector(initWithFrame:), r35, @selector(handleEmblemLongPress:));
    r38 = [r1->_brandLabel setTextColor:r37];
    r39 = [r1->_brandLabel setLineBreakMode:4];
    r40 = [r1->_brandLabel setUserInteractionEnabled:1];
    r41 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleNicknameTap)];
    r42 = [r1->_brandLabel addGestureRecognizer:r41];
    r43 = [r1->_cardView addSubview:r1->_brandLabel];
    r44 = [UILabel new];
    r1->_douyinIDLabel = r44;
    r45 = [r1->_douyinIDLabel setTextAlignment:1];
    r46 = [UIFont systemFontOfSize:1 weight:@selector(handleNicknameTap)];
    r47 = [r1->_douyinIDLabel setFont:r46];
    r48 = hook_or_fn_0x4b079c(r46, @selector(initWithFrame:), r46, @selector(handleNicknameTap));
    r49 = [r1->_douyinIDLabel setTextColor:r48];
    r50 = [r1->_douyinIDLabel setLineBreakMode:4];
    r51 = [r1->_douyinIDLabel setUserInteractionEnabled:1];
    r52 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleDouyinIDTap)];
    r53 = [r1->_douyinIDLabel addGestureRecognizer:r52];
    r54 = [r1->_cardView addSubview:r1->_douyinIDLabel];
    r55 = [UILabel new];
    r1->_bioLabel = r55;
    r56 = [r1->_bioLabel setTextAlignment:1];
    r57 = [UIFont systemFontOfSize:1 weight:@selector(handleDouyinIDTap)];
    r58 = [r1->_bioLabel setFont:r57];
    r59 = hook_or_fn_0x4b079c(r57, @selector(initWithFrame:), r57, @selector(handleDouyinIDTap));
    r60 = [r1->_bioLabel setTextColor:r59];
    r61 = [r1->_bioLabel setNumberOfLines:2];
    r62 = [r1->_bioLabel setLineBreakMode:4];
    r63 = [r1->_bioLabel setUserInteractionEnabled:1];
    r64 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleBioTap)];
    r65 = [r1->_bioLabel addGestureRecognizer:r64];
    r66 = [r1->_cardView addSubview:r1->_bioLabel];
    r67 = [UIButton buttonWithType:1];
    r1->_updateBannerBtn = r67;
    r68 = [r1->_updateBannerBtn setHidden:1];
    r69 = [r1->_updateBannerBtn layer];
    r70 = [(id)r69 setCornerRadius:15];
    r71 = [r1->_updateBannerBtn layer];
    r72 = [(id)r71 setCornerCurve:(*kCACornerCurveContinuous)];
    r73 = [r1->_updateBannerBtn layer];
    r74 = [(id)r73 setBorderWidth:0.5];
    r75 = [UIFont systemFontOfSize:(*kCACornerCurveContinuous) weight:@selector(handleBioTap)];
    r76 = [r1->_updateBannerBtn titleLabel];
    r77 = [(id)r76 setFont:r75];
    r78 = [r1->_updateBannerBtn setContentEdgeInsets:r75];
    r79 = [r1->_updateBannerBtn addTarget:r1 action:@selector(handleUpdateBannerTap) forControlEvents:64];
    r80 = [r1->_cardView addSubview:r1->_updateBannerBtn];

label_0x4b39e0: ;
    return r1;
}

// [0x4b39ec..0x4b3be4]
- (void)loadAvatarFromURLString:(id)loadAvatarFromURLString {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x38, local_0x8;
    DYVal v3;
    r1 = loadAvatarFromURLString.length;
    if (!r1) goto label_0x4b3a64;
    if (!g_data_0x891060) goto label_0x4b3a64;
    r2 = [(id)g_data_0x891068 isEqualToString:loadAvatarFromURLString];
    if (!r2) goto label_0x4b3a64;
    r3 = [self emblemIcon];
    r4 = [(id)r3 setImage:g_data_0x891060];
    r5 = [self emblemIcon];
    r6 = [(id)r5 setContentMode:2];
    goto label_0x4b3bc0;

label_0x4b3a64: ;
    r7 = [(id)r5 emblemIcon];
    r8 = [(id)r7 image];
    if (r8) goto label_0x4b3b1c;
    r9 = [UIImageSymbolConfiguration configurationWithPointSize:4 weight:v3];
    r10 = [UIImage systemImageNamed:@"person.fill" withConfiguration:r9];
    r11 = [(id)r10 imageWithRenderingMode:2];
    r12 = [(id)r5 emblemIcon];
    r13 = [(id)r12 setImage:r11];
    r14 = [(id)r5 emblemIcon];
    r15 = [(id)r14 setContentMode:4];
    r16 = loadAvatarFromURLString.length;
    if (!r16) goto label_0x4b3bc4;
    r17 = [NSURL URLWithString:loadAvatarFromURLString];
    if (!r17) goto label_0x4b3bbc;
    *&local_0x38 = /* weak */ r5;
    r18 = loadAvatarFromURLString.copy;
    r19 = [NSURLSession sharedSession];
    r20 = [(id)r19 dataTaskWithURL:r17 completionHandler:&local_0x8];
    r21 = [(id)r20 resume];

label_0x4b3bbc: ;

label_0x4b3bc0: ;
    return;
    goto label_0x4b3bdc;
    r22 = __Unwind_Resume((&local_0x8 + 0x28));

label_0x4b3b1c: ;
label_0x4b3bc4: ;
label_0x4b3bdc: ;
    return;
}

// [0x4b3be4..0x4b47ac] // Keys: DYInsSettingsHeroBio, DYInsSettingsHeroDouyinID, DYInsSettingsHeroNickname
- (void)applyLayerAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143;
    DYVal local_0x120, local_0x160, local_0x1e0, local_0x260, local_0x50, local_0x58, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v2, v29, v3, v30, v4, v5, v8, v9, w1;
    r1 = [UIColor clearColor];
    r2 = [self cardView];
    r3 = [(id)r2 setBackgroundColor:r1];
    r4 = hook_or_fn_0x4b17cc(r1, v30, r1);
    r5 = [self emblemPlate];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = hook_or_fn_0x4b1798(r4, v30, r4);
    r8 = [(id)r7 CGColor];
    r9 = [self emblemPlate];
    r10 = [(id)r9 layer];
    r11 = [(id)r10 setBorderColor:r8];
    r12 = hook_or_fn_0x4b079c(r7, v30, r8);
    r13 = [self emblemIcon];
    r14 = [(id)r13 setTintColor:r12];
    r15 = hook_or_fn_0x4b078c(r12, v30, r12);
    r16 = [self brandLabel];
    r17 = [(id)r16 setTextColor:r15];
    r18 = [@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager", @"IESLiveUserServiceImpl"] countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xe0) count:16];
    if (!r18) goto label_0x4b3f3c;

label_0x4b3d2c: ;
    if ((*v8) == v9) goto label_0x4b3d40;
    r19 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager", @"IESLiveUserServiceImpl"]);
    if (!DY_SDK_CALL(NSClassFromString, (*v8)[0])) goto label_0x4b3f18;
    r20 = [@[@"sharedService", @"sharedInstance", @"sharedManager", @"defaultManager"] countByEnumeratingWithState:&local_0xe0 objects:&local_0x260 count:16];
    if (!r20) goto label_0x4b3e94;

label_0x4b3d74: ;
    if ((*v8) == (*(*v8))) goto label_0x4b3d8c;
    r21 = DY_SDK_CALL(objc_enumerationMutation, @[@"sharedService", @"sharedInstance", @"sharedManager", @"defaultManager"]);

label_0x4b3d8c: ;
    r22 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r23 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, (*v8)[0]), r22);
    if (!(r23 & 1)) goto label_0x4b3e3c;
    r24 = objc_msgSend(DY_SDK_CALL(NSClassFromString, (*v8)[0]), r22, v2);
    if (!r24) goto label_0x4b3e3c;
    r25 = [@[@"currentLoginUser", @"currentUser", @"user"] countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e0 count:16];
    if (!r25) goto label_0x4b3e2c;

label_0x4b3dd4: ;
    if ((*v8) == (*v8)) goto label_0x4b3de4;
    r26 = DY_SDK_CALL(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser", @"user"]);

label_0x4b3de4: ;
    r27 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r28 = DY_SDK_CALL(objc_opt_respondsToSelector, r24, r27);
    if (!(r28 & 1)) goto label_0x4b3e14;
    r29 = objc_msgSend(r24, r27, v2);
    if (r29) goto label_0x4b3f44;
    if ((0 + 1) < r25) goto label_0x4b3dd8;
    r30 = [@[@"currentLoginUser", @"currentUser", @"user"] countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e0 count:16];
    if (r30) goto label_0x4b3dd4;
    if ((0 + 1) < r20) goto label_0x4b3d78;
    goto label_0x4b3e7c;
    goto label_0x4b3e5c;
    goto label_0x4b3e5c;
    goto label_0x4b3e5c;
    goto label_0x4b3e5c;
    goto label_0x4b3e5c;

label_0x4b3e5c: ;
    if (w1 != 1) goto label_0x4b47a8;
    r31 = DY_SDK_CALL(objc_begin_catch);
    r32 = DY_SDK_CALL(objc_end_catch, r31);
    goto label_0x4b3e3c;
    r33 = [@[@"sharedService", @"sharedInstance", @"sharedManager", @"defaultManager"] countByEnumeratingWithState:&local_0xe0 objects:&local_0x260 count:16];
    if (r33) goto label_0x4b3d74;
    r34 = [@[@"currentLoginUser", @"currentUser", @"user"] countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (!r34) goto label_0x4b3f18;

label_0x4b3eac: ;
    if ((*v8) == (*v8)) goto label_0x4b3ebc;
    r35 = DY_SDK_CALL(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser", @"user"]);
    r36 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    r37 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, (*v8)[0]), r36);
    if (!(r37 & 1)) goto label_0x4b3ee8;
    r38 = objc_msgSend(DY_SDK_CALL(NSClassFromString, (*v8)[0]), r36, v2);
    if (r38) goto label_0x4b3f48;
    if ((0 + 1) < r34) goto label_0x4b3eb0;
    goto label_0x4b3f08;
    if (r36 != 1) goto label_0x4b47a8;
    r39 = DY_SDK_CALL(objc_begin_catch, r38, r36);
    r40 = DY_SDK_CALL(objc_end_catch, r39, r36);
    goto label_0x4b3ee8;
    r41 = [@[@"currentLoginUser", @"currentUser", @"user"] countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (r41) goto label_0x4b3eac;

label_0x4b3f18: ;
    if ((0 + 1) < v8) goto label_0x4b3d30;
    r42 = [@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager", @"IESLiveUserServiceImpl"] countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xe0) count:16];
    if (v8) goto label_0x4b3d2c;

label_0x4b3f3c: ;
    goto label_0x4b3f48;

label_0x4b3f48: ;
    r43 = hook_or_fn_0x4c18ac(0, @[@"nickname"]);
    r44 = [self setAccountNickname:r43];
    r45 = hook_or_fn_0x4c18ac(0, @[@"customID", @"uniqueID", @"shortID"], r43);
    r46 = [self setAccountDouyinID:r45];
    r47 = hook_or_fn_0x4c18ac(0, @[@"signature", @"profileSignature"], r45);
    r48 = [self setAccountBio:r47];
    if (!0) goto label_0x4b41fc;
    r49 = [@[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb"] countByEnumeratingWithState:&local_0x160 objects:(v29 - 0xe0) count:16];
    if (!r49) goto label_0x4b41fc;

label_0x4b3ff8: ;

label_0x4b4000: ;
    if ((*v8) == (*v8)) goto label_0x4b4018;
    r50 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb"]);

label_0x4b4018: ;
    r51 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r52 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r51);
    if (!(r52 & 1)) goto label_0x4b417c;
    r53 = objc_msgSend(0, r51, v2);
    if (!r53) goto label_0x4b417c;
    r54 = [NSString class];
    r55 = DY_SDK_CALL(objc_opt_isKindOfClass, r53, r54);
    if (!(r55 & 1)) goto label_0x4b4064;
    r56 = [(id)r53 hasPrefix:@"http"];
    if ((r56 & 1)) goto label_0x4b479c;
    r57 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0x120 objects:&local_0x260 count:16];
    if (!r57) goto label_0x4b4178;

label_0x4b4084: ;

label_0x4b4088: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4b4098;
    r58 = DY_SDK_CALL(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x4b4098: ;
    r59 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r60 = DY_SDK_CALL(objc_opt_respondsToSelector, r53, r59);
    if (!(r60 & 1)) goto label_0x4b415c;
    r61 = objc_msgSend(r53, r59, v2);
    r62 = [NSArray class];
    r63 = DY_SDK_CALL(objc_opt_isKindOfClass, r61, r62);
    if (!(r63 & 1)) goto label_0x4b4158;
    r64 = [(id)r61 countByEnumeratingWithState:&local_0xe0 objects:&local_0x1e0 count:16];
    if (!r64) goto label_0x4b4148;

label_0x4b40f8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4b4108;
    r65 = DY_SDK_CALL(objc_enumerationMutation, r61);

label_0x4b4108: ;
    r66 = [NSString class];
    r67 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r66);
    if (!(r67 & 1)) goto label_0x4b4130;
    r68 = [v8[0] hasPrefix:@"http"];
    if ((r68 & 1)) goto label_0x4b41ec;
    if ((0 + 1) < r64) goto label_0x4b40fc;
    r69 = [(id)r61 countByEnumeratingWithState:&local_0xe0 objects:&local_0x1e0 count:16];
    if (r69) goto label_0x4b40f8;
    if ((0 + 1) < r57) goto label_0x4b4088;
    r70 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0x120 objects:&local_0x260 count:16];
    if (r70) goto label_0x4b4084;
    if ((0 + 1) < r69) goto label_0x4b4000;
    goto label_0x4b41c8;
    goto label_0x4b41a8;
    goto label_0x4b41a8;
    goto label_0x4b41a8;
    goto label_0x4b41a8;
    goto label_0x4b41a8;
    goto label_0x4b41a8;
    goto label_0x4b41a8;
    goto label_0x4b41a8;

label_0x4b41a8: ;
    if (w1 != 1) goto label_0x4b47a8;
    r71 = DY_SDK_CALL(objc_begin_catch);
    r72 = DY_SDK_CALL(objc_end_catch, r71);
    goto label_0x4b417c;

label_0x4b41c8: ;
    r73 = [@[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb"] countByEnumeratingWithState:&local_0x160 objects:(v29 - 0xe0) count:16];
    if (r73) goto label_0x4b3ff8;
    goto label_0x4b41fc;
    r74 = [self loadAvatarFromURLString:@""];
    r75 = NSUserDefaults.standardUserDefaults;
    r76 = [(id)r75 stringForKey:@"DYInsSettingsHeroNickname"];
    r77 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r78 = [(id)r76 stringByTrimmingCharactersInSet:r77];
    r79 = [(id)r75 stringForKey:@"DYInsSettingsHeroDouyinID"];
    r80 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r81 = [(id)r79 stringByTrimmingCharactersInSet:r80];
    r82 = [(id)r75 stringForKey:@"DYInsSettingsHeroBio"];
    r83 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r84 = [(id)r82 stringByTrimmingCharactersInSet:r83];
    r85 = [(id)r78 length];
    if (!r85) goto label_0x4b430c;
    goto label_0x4b434c;

label_0x4b430c: ;
    r86 = [self accountNickname];
    r87 = [(id)r86 length];
    if (!r87) goto label_0x4b433c;
    r88 = [self accountNickname];
    goto label_0x4b4348;

label_0x4b433c: ;
    r89 = [(id)r81 length];
    if (!r89) goto label_0x4b4360;
    goto label_0x4b4374;

label_0x4b4360: ;
    r90 = [self accountDouyinID];
    r91 = [(id)r84 length];
    if (!r91) goto label_0x4b4388;
    goto label_0x4b439c;

label_0x4b4388: ;
    r92 = [self accountBio];

label_0x4b439c: ;
    r93 = [self brandLabel];
    r94 = [(id)r93 setText:@"抖音用户"];
    r95 = [(id)r90 length];
    r96 = [self douyinIDLabel];
    if (((r95 == 0) & 1)) goto label_0x4b43fc;
    r97 = [(id)r96 setText:r90];
    r98 = hook_or_fn_0x4b079c(r96, r90);
    goto label_0x4b4418;

label_0x4b43fc: ;
    r99 = [(id)r96 setText:@"点击自定义抖音号"];
    r100 = hook_or_fn_0x4b17ac(r96, @"点击自定义抖音号");

label_0x4b4418: ;
    r101 = [self douyinIDLabel];
    r102 = [(id)r101 setTextColor:v0];
    r103 = [(id)r92 length];
    r104 = [self bioLabel];
    if (((r103 == 0) & 1)) goto label_0x4b4480;
    r105 = [(id)r104 setText:r92];
    r106 = hook_or_fn_0x4b079c(r104, r92);
    goto label_0x4b449c;

label_0x4b4480: ;
    r107 = [(id)r104 setText:@"点击自定义简介"];
    r108 = hook_or_fn_0x4b17ac(r104, @"点击自定义简介");

label_0x4b449c: ;
    r109 = [self bioLabel];
    r110 = [(id)r109 setTextColor:v0];
    r111 = hook_or_fn_0x37006c(&local_0x58, &local_0x50, v0);
    if (!r111) goto label_0x4b457c;
    r112 = [(id)r53 length];
    r113 = [self setCachedUpdateURL:((((v0 != 0) ? (r112 == 0) : (0 + 1)) != 0) ? @"" : v0)];
    r114 = [self updateBannerBtn];
    r115 = [(id)r114 setHidden:(r112 == 0)];
    if (((r112 == 0) & 1)) goto label_0x4b475c;
    r116 = hook_or_fn_0x457224(self, &local_0x50, (r112 == 0));
    if (!(r116 & 1)) goto label_0x4b45a4;
    r117 = [UIColor colorWithRed:(r112 == 0) green:v3 blue:v4 alpha:v5];
    goto label_0x4b45d8;

label_0x4b457c: ;
    r118 = [self setCachedUpdateURL:@""];
    r119 = [self updateBannerBtn];
    r120 = [(id)r119 setHidden:1];
    goto label_0x4b4758;

label_0x4b45a4: ;
    r121 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x4b45d8: ;
    r122 = [(id)r121 colorWithAlphaComponent:v2];
    r123 = [self updateBannerBtn];
    r124 = [(id)r123 setBackgroundColor:r122];
    r125 = [(id)r121 colorWithAlphaComponent:r122];
    r126 = [(id)r125 CGColor];
    r127 = [self updateBannerBtn];
    r128 = [(id)r127 layer];
    r129 = [(id)r128 setBorderColor:r126];
    r130 = [self updateBannerBtn];
    r131 = [(id)r130 setTintColor:r121];
    r132 = [self updateBannerBtn];
    r133 = [(id)r132 setTitleColor:r121 forState:0];
    r134 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:0];
    r135 = [UIImage systemImageNamed:@"arrow.down.circle.fill" withConfiguration:r134];
    r136 = [self updateBannerBtn];
    r137 = [(id)r136 setImage:r135 forState:0];
    r138 = [self updateBannerBtn];
    r139 = [(id)r138 setImageEdgeInsets:r135];
    r140 = [self updateBannerBtn];
    r141 = [NSString stringWithFormat:@"发现新版本 v%@ · 点击更新"];
    r142 = [(id)r140 setTitle:r141 forState:0];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x4b47a4;
    return;

label_0x4b479c: ;
    goto label_0x4b41fc;

label_0x4b47a4: ;

label_0x4b47a8: ;
    r143 = __Unwind_Resume();

label_0x4b3d30: ;
label_0x4b3d40: ;
label_0x4b3d78: ;
label_0x4b3dd8: ;
label_0x4b3e14: ;
label_0x4b3e2c: ;
label_0x4b3e3c: ;
label_0x4b3e7c: ;
label_0x4b3e94: ;
label_0x4b3eb0: ;
label_0x4b3ebc: ;
label_0x4b3ee8: ;
label_0x4b3f08: ;
label_0x4b3f44: ;
label_0x4b4064: ;
label_0x4b40fc: ;
label_0x4b4130: ;
label_0x4b4148: ;
label_0x4b4158: ;
label_0x4b415c: ;
label_0x4b4178: ;
label_0x4b417c: ;
label_0x4b41ec: ;
label_0x4b41fc: ;
label_0x4b4348: ;
label_0x4b434c: ;
label_0x4b4374: ;
label_0x4b4758: ;
label_0x4b475c: ;
    return;
}

// [0x4b47ac..0x4b485c]
- (void)refreshState {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self emblemPlate];
    r2 = [(id)r1 setIsAccessibilityElement:1];
    r3 = [self emblemPlate];
    r4 = [(id)r3 setAccessibilityTraits:(*UIAccessibilityTraitButton)];
    r5 = hook_or_fn_0x47c758(r3, (*UIAccessibilityTraitButton));
    r6 = [@"账号头像，" stringByAppendingString:r5];
    r7 = [self emblemPlate];
    r8 = [(id)r7 setAccessibilityLabel:r6];
    r9 = [self applyLayerAppearance];
    [self setNeedsLayout];
    return;
}

// [0x4b485c..0x4b4898]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2;
    r1 = [super traitCollectionDidChange:traitCollectionDidChange];
    r2 = [self applyLayerAppearance];
    return;
}

// [0x4b4898..0x4b48e0]
- (void)handleEmblemLongPress:(id)handleEmblemLongPress {
    DYVal r1, r2, r3, r4;
    r1 = [handleEmblemLongPress state];
    if (r1 != 1) goto label_0x4b48d8;
    r2 = hook_or_fn_0x380e08(r1, handleEmblemLongPress);
    if (!r2) goto label_0x4b48d8;
    r3 = hook_or_fn_0x4b3434(r2, handleEmblemLongPress);
    r4 = hook_or_fn_0x375214(*0x891058, handleEmblemLongPress);
    return;

label_0x4b48d8: ;
    return;
}

// [0x4b48e0..0x4b4944]
- (void)handleEmblemTap {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = hook_or_fn_0x4b3434(self);
    r2 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
    r3 = hook_or_fn_0x47c788(*0x891058, &local_0x28, &local_0x0);
    return;
}

// [0x4b4944..0x4b49ec] // Keys: DYInsSettingsHeroNickname
- (void)handleNicknameTap {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v29;
    r1 = hook_or_fn_0x4b3434(self);
    *(v29 - 0x18) = /* weak */ self;
    r2 = [self accountNickname];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x4b498c;
    r4 = [self accountNickname];
    goto label_0x4b4994;

label_0x4b498c: ;
    r5 = hook_or_fn_0x4c0948(@"DYInsSettingsHeroNickname", @"自定义昵称", @"输入自定义昵称（留空恢复账号昵称）", &local_0x0);
    return;
    goto label_0x4b49e4;
    r6 = __Unwind_Resume((&local_0x0 + 0x20), @"自定义昵称", @"输入自定义昵称（留空恢复账号昵称）", &local_0x0);

label_0x4b4994: ;
label_0x4b49e4: ;
    return;
}

// [0x4b49ec..0x4b4a94] // Keys: DYInsSettingsHeroDouyinID
- (void)handleDouyinIDTap {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v29;
    r1 = hook_or_fn_0x4b3434(self);
    *(v29 - 0x18) = /* weak */ self;
    r2 = [self accountDouyinID];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x4b4a34;
    r4 = [self accountDouyinID];
    goto label_0x4b4a3c;

label_0x4b4a34: ;
    r5 = hook_or_fn_0x4c0948(@"DYInsSettingsHeroDouyinID", @"自定义抖音号", @"输入自定义抖音号（留空恢复账号抖音号）", &local_0x0);
    return;
    goto label_0x4b4a8c;
    r6 = __Unwind_Resume((&local_0x0 + 0x20), @"自定义抖音号", @"输入自定义抖音号（留空恢复账号抖音号）", &local_0x0);

label_0x4b4a3c: ;
label_0x4b4a8c: ;
    return;
}

// [0x4b4a94..0x4b4b3c] // Keys: DYInsSettingsHeroBio
- (void)handleBioTap {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v29;
    r1 = hook_or_fn_0x4b3434(self);
    *(v29 - 0x18) = /* weak */ self;
    r2 = [self accountBio];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x4b4adc;
    r4 = [self accountBio];
    goto label_0x4b4ae4;

label_0x4b4adc: ;
    r5 = hook_or_fn_0x4c0948(@"DYInsSettingsHeroBio", @"自定义简介", @"输入自定义简介（留空恢复账号简介）", &local_0x0);
    return;
    goto label_0x4b4b34;
    r6 = __Unwind_Resume((&local_0x0 + 0x20), @"自定义简介", @"输入自定义简介（留空恢复账号简介）", &local_0x0);

label_0x4b4ae4: ;
label_0x4b4b34: ;
    return;
}

// [0x4b4b3c..0x4b4c48]
- (void)handleUpdateBannerTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    r1 = hook_or_fn_0x4b3434(self);
    r2 = [self cachedUpdateURL];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x4b4bb4;
    r4 = [NSURL URLWithString:r2];
    if (!r4) goto label_0x4b4bb4;
    r5 = UIApplication.sharedApplication;
    r6 = [(id)r5 openURL:r4 options:NSDictionary0__struct completionHandler:0];
    goto label_0x4b4c34;
    if (!*0x891058) goto label_0x4b4bd8;
    goto label_0x4b4be8;

label_0x4b4bd8: ;
    r7 = hook_or_fn_0x37028c();
    r8 = hook_or_fn_0x36d538(&local_0x0);

label_0x4b4c34: ;
    return;

label_0x4b4bb4: ;
label_0x4b4be8: ;
    return;
}

// [0x4b4c48..0x4b4d00]
- (double)preferredHeightForWidth:(double)preferredHeightForWidth {
    DYVal r1, r2, r3, r4;
    double d8 = 0.0;
    r1 = [self bioLabel];
    r2 = [(id)r1 sizeThatFits:preferredHeightForWidth];
    r3 = [self updateBannerBtn];
    r4 = [(id)r3 isHidden];
    return ((38 + (d8 + 146)) + 10);
}

// [0x4b4d00..0x4b4fe4]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal v2;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = [self cardView];
    r7 = [(id)r6 setFrame:CGRectMake(16, 0.0, d2, d3)];
    r8 = [self cardView];
    r9 = [(id)r8 bounds];
    r10 = DY_SDK_CALL(CGRectGetWidth, r9, @selector(layoutSubviews));
    r11 = [self emblemPlate];
    r12 = [(id)r11 setFrame:CGRectMake(((d8 + -32) + -80), 4, 80, d3)];
    r13 = [self emblemPlate];
    r14 = [(id)r13 layer];
    r15 = [(id)r14 setCornerRadius:40];
    r16 = [self emblemPlate];
    r17 = [(id)r16 bounds];
    r18 = [self emblemIcon];
    r19 = [(id)r18 setFrame:CGRectMake(40, 4, 80, d3)];
    r20 = [self emblemPlate];
    r21 = [(id)r20 frame];
    r22 = DY_SDK_CALL(CGRectGetMaxY, r21, @selector(layoutSubviews));
    r23 = [self brandLabel];
    r24 = [(id)r23 setFrame:CGRectMake(((d8 + -32) - (((d8 + -32) + -80) * 0.5)), 140, 80, 26)];
    r25 = [self brandLabel];
    r26 = [(id)r25 frame];
    r27 = DY_SDK_CALL(CGRectGetMaxY, r26, @selector(layoutSubviews));
    r28 = [self douyinIDLabel];
    r29 = [(id)r28 setFrame:CGRectMake(((d8 + -32) - (((d8 + -32) + -80) * 0.5)), 3, 80, 19)];
    r30 = [self douyinIDLabel];
    r31 = [(id)r30 frame];
    r32 = DY_SDK_CALL(CGRectGetMaxY, r31, @selector(layoutSubviews));
    r33 = [self bioLabel];
    r34 = [(id)r33 sizeThatFits:v2];
    r35 = [self bioLabel];
    r36 = [(id)r35 setFrame:CGRectMake(((d8 + -32) - (((d8 + -32) + -80) * 0.5)), 3, 80, 19)];
    r37 = [self updateBannerBtn];
    r38 = [(id)r37 isHidden];
    if ((r38 & 1)) goto label_0x4b4fdc;
    r39 = [self updateBannerBtn];
    r40 = [(id)r39 sizeThatFits:v2];
    r41 = [self bioLabel];
    r42 = [(id)r41 frame];
    r43 = DY_SDK_CALL(CGRectGetMaxY, r42, @selector(layoutSubviews));
    r44 = [self updateBannerBtn];
    r45 = [(id)r44 setFrame:CGRectMake(((d8 + -32) - (((d8 + -32) + -80) * 0.5)), 0.5, 80, 30)];

label_0x4b4fdc: ;
    return;
}

// [0x4b4fe4..0x4b4ff0]
- (id)cardView {
    return self->_cardView;
}

// [0x4b4ff0..0x4b501c]
- (void)setCardView:(id)cardView {
    self->_cardView = cardView;
    return;
}

// [0x4b501c..0x4b5028]
- (id)emblemPlate {
    return self->_emblemPlate;
}

// [0x4b5028..0x4b5054]
- (void)setEmblemPlate:(id)emblemPlate {
    self->_emblemPlate = emblemPlate;
    return;
}

// [0x4b5054..0x4b5060]
- (id)emblemIcon {
    return self->_emblemIcon;
}

// [0x4b5060..0x4b508c]
- (void)setEmblemIcon:(id)emblemIcon {
    self->_emblemIcon = emblemIcon;
    return;
}

// [0x4b508c..0x4b5098]
- (id)brandLabel {
    return self->_brandLabel;
}

// [0x4b5098..0x4b50c4]
- (void)setBrandLabel:(id)brandLabel {
    self->_brandLabel = brandLabel;
    return;
}

// [0x4b50c4..0x4b50d0]
- (id)douyinIDLabel {
    return self->_douyinIDLabel;
}

// [0x4b50d0..0x4b50fc]
- (void)setDouyinIDLabel:(id)douyinIDLabel {
    self->_douyinIDLabel = douyinIDLabel;
    return;
}

// [0x4b50fc..0x4b5108]
- (id)bioLabel {
    return self->_bioLabel;
}

// [0x4b5108..0x4b5134]
- (void)setBioLabel:(id)bioLabel {
    self->_bioLabel = bioLabel;
    return;
}

// [0x4b5134..0x4b5140]
- (id)updateBannerBtn {
    return self->_updateBannerBtn;
}

// [0x4b5140..0x4b516c]
- (void)setUpdateBannerBtn:(id)updateBannerBtn {
    self->_updateBannerBtn = updateBannerBtn;
    return;
}

// [0x4b516c..0x4b5178]
- (id)cachedUpdateURL {
    return self->_cachedUpdateURL;
}

// [0x4b5178..0x4b5184]
- (void)setCachedUpdateURL:(id)cachedUpdateURL {
    self->_cachedUpdateURL = cachedUpdateURL;
    return;
}

// [0x4b5184..0x4b5190]
- (id)accountNickname {
    return self->_accountNickname;
}

// [0x4b5190..0x4b519c]
- (void)setAccountNickname:(id)accountNickname {
    self->_accountNickname = accountNickname;
    return;
}

// [0x4b519c..0x4b51a8]
- (id)accountDouyinID {
    return self->_accountDouyinID;
}

// [0x4b51a8..0x4b51b4]
- (void)setAccountDouyinID:(id)accountDouyinID {
    self->_accountDouyinID = accountDouyinID;
    return;
}

// [0x4b51b4..0x4b51c0]
- (id)accountBio {
    return self->_accountBio;
}

// [0x4b51c0..0x4b51cc]
- (void)setAccountBio:(id)accountBio {
    self->_accountBio = accountBio;
    return;
}

// [0x4b51cc..0x4b51d8]
- (id)masterItem {
    return self->_masterItem;
}

// [0x4b51d8..0x4b5204]
- (void)setMasterItem:(id)masterItem {
    self->_masterItem = masterItem;
    return;
}

// [0x4b5204..0x4b5210]
- (id /* block */)onToggleChanged {
    return self->_onToggleChanged;
}

// [0x4b5210..0x4b521c]
- (void)setOnToggleChanged:(id /* block */)onToggleChanged {
    self->_onToggleChanged = onToggleChanged;
    return;
}

// [0x4b521c..0x4b5274]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
