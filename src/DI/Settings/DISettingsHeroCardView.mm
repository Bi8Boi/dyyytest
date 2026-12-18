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
    r1 = DYMsg(*(arg0 + 0x20), @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x4b3564;
    r7 = DYMsg(r5, @selector(integerValue));
    r8 = DYMsg(*(arg0 + 0x28), @selector(applyNewValue:notify:), r7, 1);

label_0x4b3564: ;
    return r5;
}

// [0x4b3570..0x4b35c8]
DYVal hook_or_fn_0x4b3570(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(panelHeight));
    r4 = DYMsg(arg0[0x20], @selector(panelHeight));
    r5 = DYMsg(arg0[0x20], @selector(panelView));
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    return r5;
}

// [0x4b35c8..0x4b35f4]
DYVal hook_or_fn_0x4b35c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(applyNewValue:notify:), arg1, 1);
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsHeroCardView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x4b39e0;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DISettingsHeroCardView *)(id)DYVal(r1))->_cardView = r4;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r6 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_cardView, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(r1, @selector(addSubview:), ((DISettingsHeroCardView *)(id)DYVal(r1))->_cardView);
    r8 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemPlate = r8;
    r9 = hook_or_fn_0x4b17cc(((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemPlate, @selector(initWithFrame:), ((DISettingsHeroCardView *)(id)DYVal(r1))->_cardView);
    r10 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemPlate, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemPlate, @selector(layer));
    r12 = DYMsg(r11, @selector(setCornerRadius:), 42);
    r13 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemPlate, @selector(layer));
    r14 = DYMsg(r13, @selector(setBorderWidth:), 0.5);
    r15 = hook_or_fn_0x4b1798(r13, @selector(initWithFrame:), r9);
    r16 = DYMsg(r15, @selector(CGColor));
    r17 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemPlate, @selector(layer));
    r18 = DYMsg(r17, @selector(setBorderColor:), r16);
    r19 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemPlate, @selector(setClipsToBounds:), 1);
    r20 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemPlate, @selector(setUserInteractionEnabled:), 1);
    r21 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleEmblemTap));
    r22 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemPlate, @selector(addGestureRecognizer:), r21);
    r23 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleEmblemLongPress:));
    r24 = DYMsg(r23, @selector(setMinimumPressDuration:), r1);
    r25 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemPlate, @selector(addGestureRecognizer:), r23);
    r26 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemPlate);
    r27 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemIcon = r27;
    r28 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemIcon, @selector(setContentMode:), 2);
    r29 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemIcon, @selector(setClipsToBounds:), 1);
    r30 = hook_or_fn_0x4b079c(r29, @selector(initWithFrame:), 1, @selector(handleEmblemLongPress:));
    r31 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemIcon, @selector(setTintColor:), r30);
    r32 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemPlate, @selector(addSubview:), ((DISettingsHeroCardView *)(id)DYVal(r1))->_emblemIcon);
    r33 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DISettingsHeroCardView *)(id)DYVal(r1))->_brandLabel = r33;
    r34 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_brandLabel, @selector(setTextAlignment:), 1);
    r35 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleEmblemLongPress:));
    r36 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_brandLabel, @selector(setFont:), r35);
    r37 = hook_or_fn_0x4b078c(r35, @selector(initWithFrame:), r35, @selector(handleEmblemLongPress:));
    r38 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_brandLabel, @selector(setTextColor:), r37);
    r39 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_brandLabel, @selector(setLineBreakMode:), 4);
    r40 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_brandLabel, @selector(setUserInteractionEnabled:), 1);
    r41 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleNicknameTap));
    r42 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_brandLabel, @selector(addGestureRecognizer:), r41);
    r43 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DISettingsHeroCardView *)(id)DYVal(r1))->_brandLabel);
    r44 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DISettingsHeroCardView *)(id)DYVal(r1))->_douyinIDLabel = r44;
    r45 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_douyinIDLabel, @selector(setTextAlignment:), 1);
    r46 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleNicknameTap));
    r47 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_douyinIDLabel, @selector(setFont:), r46);
    r48 = hook_or_fn_0x4b079c(r46, @selector(initWithFrame:), r46, @selector(handleNicknameTap));
    r49 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_douyinIDLabel, @selector(setTextColor:), r48);
    r50 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_douyinIDLabel, @selector(setLineBreakMode:), 4);
    r51 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_douyinIDLabel, @selector(setUserInteractionEnabled:), 1);
    r52 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleDouyinIDTap));
    r53 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_douyinIDLabel, @selector(addGestureRecognizer:), r52);
    r54 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DISettingsHeroCardView *)(id)DYVal(r1))->_douyinIDLabel);
    r55 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DISettingsHeroCardView *)(id)DYVal(r1))->_bioLabel = r55;
    r56 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_bioLabel, @selector(setTextAlignment:), 1);
    r57 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleDouyinIDTap));
    r58 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_bioLabel, @selector(setFont:), r57);
    r59 = hook_or_fn_0x4b079c(r57, @selector(initWithFrame:), r57, @selector(handleDouyinIDTap));
    r60 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_bioLabel, @selector(setTextColor:), r59);
    r61 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_bioLabel, @selector(setNumberOfLines:), 2);
    r62 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_bioLabel, @selector(setLineBreakMode:), 4);
    r63 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_bioLabel, @selector(setUserInteractionEnabled:), 1);
    r64 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleBioTap));
    r65 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_bioLabel, @selector(addGestureRecognizer:), r64);
    r66 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DISettingsHeroCardView *)(id)DYVal(r1))->_bioLabel);
    r67 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    ((DISettingsHeroCardView *)(id)DYVal(r1))->_updateBannerBtn = r67;
    r68 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_updateBannerBtn, @selector(setHidden:), 1);
    r69 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_updateBannerBtn, @selector(layer));
    r70 = DYMsg(r69, @selector(setCornerRadius:), 15);
    r71 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_updateBannerBtn, @selector(layer));
    r72 = DYMsg(r71, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r73 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_updateBannerBtn, @selector(layer));
    r74 = DYMsg(r73, @selector(setBorderWidth:), 0.5);
    r75 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), DYVal(kCACornerCurveContinuous), @selector(handleBioTap));
    r76 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_updateBannerBtn, @selector(titleLabel));
    r77 = DYMsg(r76, @selector(setFont:), r75);
    r78 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_updateBannerBtn, @selector(setContentEdgeInsets:), r75);
    r79 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_updateBannerBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleUpdateBannerTap), 64);
    r80 = DYMsg(((DISettingsHeroCardView *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DISettingsHeroCardView *)(id)DYVal(r1))->_updateBannerBtn);

label_0x4b39e0: ;
    return r1;
}

// [0x4b39ec..0x4b3be4]
- (void)loadAvatarFromURLString:(id)loadAvatarFromURLString {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x38, local_0x8;
    DYVal v3;
    r1 = DYMsg(loadAvatarFromURLString, @selector(length));
    if (!r1) goto label_0x4b3a64;
    if (!g_data_0x891060) goto label_0x4b3a64;
    r2 = DYMsg(g_data_0x891068, @selector(isEqualToString:), loadAvatarFromURLString);
    if (!r2) goto label_0x4b3a64;
    r3 = DYMsg(self, @selector(emblemIcon));
    r4 = DYMsg(r3, @selector(setImage:), g_data_0x891060);
    r5 = DYMsg(self, @selector(emblemIcon));
    r6 = DYMsg(r5, @selector(setContentMode:), 2);
    goto label_0x4b3bc0;

label_0x4b3a64: ;
    r7 = DYMsg(r5, @selector(emblemIcon));
    r8 = DYMsg(r7, @selector(image));
    if (r8) goto label_0x4b3b1c;
    r9 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 4, v3);
    r10 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"person.fill", r9);
    r11 = DYMsg(r10, @selector(imageWithRenderingMode:), 2);
    r12 = DYMsg(r5, @selector(emblemIcon));
    r13 = DYMsg(r12, @selector(setImage:), r11);
    r14 = DYMsg(r5, @selector(emblemIcon));
    r15 = DYMsg(r14, @selector(setContentMode:), 4);
    r16 = DYMsg(loadAvatarFromURLString, @selector(length));
    if (!r16) goto label_0x4b3bc4;
    r17 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), loadAvatarFromURLString);
    if (!r17) goto label_0x4b3bbc;
    *&local_0x38 = /* weak */ r5;
    r18 = DYMsg(loadAvatarFromURLString, @selector(copy));
    r19 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r20 = DYMsg(r19, @selector(dataTaskWithURL:completionHandler:), r17, &local_0x8);
    r21 = DYMsg(r20, @selector(resume));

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
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r2 = DYMsg(self, @selector(cardView));
    r3 = DYMsg(r2, @selector(setBackgroundColor:), r1);
    r4 = hook_or_fn_0x4b17cc(r1, v30, r1);
    r5 = DYMsg(self, @selector(emblemPlate));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = hook_or_fn_0x4b1798(r4, v30, r4);
    r8 = DYMsg(r7, @selector(CGColor));
    r9 = DYMsg(self, @selector(emblemPlate));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(setBorderColor:), r8);
    r12 = hook_or_fn_0x4b079c(r7, v30, r8);
    r13 = DYMsg(self, @selector(emblemIcon));
    r14 = DYMsg(r13, @selector(setTintColor:), r12);
    r15 = hook_or_fn_0x4b078c(r12, v30, r12);
    r16 = DYMsg(self, @selector(brandLabel));
    r17 = DYMsg(r16, @selector(setTextColor:), r15);
    r18 = DYMsg(@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager", @"IESLiveUserServiceImpl"], @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xe0), 16);
    if (!r18) goto label_0x4b3f3c;

label_0x4b3d2c: ;
    if ((*DYVal(v8)) == v9) goto label_0x4b3d40;
    r19 = DYCallSDK(objc_enumerationMutation, @[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager", @"IESLiveUserServiceImpl"]);
    if (!DYCallSDK(NSClassFromString, (*DYVal(v8))[0])) goto label_0x4b3f18;
    r20 = DYMsg(@[@"sharedService", @"sharedInstance", @"sharedManager", @"defaultManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x260, 16);
    if (!r20) goto label_0x4b3e94;

label_0x4b3d74: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x4b3d8c;
    r21 = DYCallSDK(objc_enumerationMutation, @[@"sharedService", @"sharedInstance", @"sharedManager", @"defaultManager"]);

label_0x4b3d8c: ;
    r22 = DYCallSDK(NSSelectorFromString, v8[0]);
    r23 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r22);
    if (!(r23 & 1)) goto label_0x4b3e3c;
    r24 = DYMsg(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r22, v2);
    if (!r24) goto label_0x4b3e3c;
    r25 = DYMsg(@[@"currentLoginUser", @"currentUser", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e0, 16);
    if (!r25) goto label_0x4b3e2c;

label_0x4b3dd4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4b3de4;
    r26 = DYCallSDK(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser", @"user"]);

label_0x4b3de4: ;
    r27 = DYCallSDK(NSSelectorFromString, v8[0]);
    r28 = DYCallSDK(objc_opt_respondsToSelector, r24, r27);
    if (!(r28 & 1)) goto label_0x4b3e14;
    r29 = DYMsg(r24, r27, v2);
    if (r29) goto label_0x4b3f44;
    if ((0 + 1) < r25) goto label_0x4b3dd8;
    r30 = DYMsg(@[@"currentLoginUser", @"currentUser", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e0, 16);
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
    r31 = DYCallSDK(objc_begin_catch);
    r32 = DYCallSDK(objc_end_catch, r31);
    goto label_0x4b3e3c;
    r33 = DYMsg(@[@"sharedService", @"sharedInstance", @"sharedManager", @"defaultManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x260, 16);
    if (r33) goto label_0x4b3d74;
    r34 = DYMsg(@[@"currentLoginUser", @"currentUser", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (!r34) goto label_0x4b3f18;

label_0x4b3eac: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4b3ebc;
    r35 = DYCallSDK(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser", @"user"]);
    r36 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r37 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r36);
    if (!(r37 & 1)) goto label_0x4b3ee8;
    r38 = DYMsg(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r36, v2);
    if (r38) goto label_0x4b3f48;
    if ((0 + 1) < r34) goto label_0x4b3eb0;
    goto label_0x4b3f08;
    if (r36 != 1) goto label_0x4b47a8;
    r39 = DYCallSDK(objc_begin_catch, r38, r36);
    r40 = DYCallSDK(objc_end_catch, r39, r36);
    goto label_0x4b3ee8;
    r41 = DYMsg(@[@"currentLoginUser", @"currentUser", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (r41) goto label_0x4b3eac;

label_0x4b3f18: ;
    if ((0 + 1) < v8) goto label_0x4b3d30;
    r42 = DYMsg(@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager", @"IESLiveUserServiceImpl"], @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xe0), 16);
    if (v8) goto label_0x4b3d2c;

label_0x4b3f3c: ;
    goto label_0x4b3f48;

label_0x4b3f48: ;
    r43 = hook_or_fn_0x4c18ac(0, @[@"nickname"]);
    r44 = DYMsg(self, @selector(setAccountNickname:), r43);
    r45 = hook_or_fn_0x4c18ac(0, @[@"customID", @"uniqueID", @"shortID"], r43);
    r46 = DYMsg(self, @selector(setAccountDouyinID:), r45);
    r47 = hook_or_fn_0x4c18ac(0, @[@"signature", @"profileSignature"], r45);
    r48 = DYMsg(self, @selector(setAccountBio:), r47);
    if (!0) goto label_0x4b41fc;
    r49 = DYMsg(@[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb"], @selector(countByEnumeratingWithState:objects:count:), &local_0x160, (v29 - 0xe0), 16);
    if (!r49) goto label_0x4b41fc;

label_0x4b3ff8: ;

label_0x4b4000: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4b4018;
    r50 = DYCallSDK(objc_enumerationMutation, @[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb"]);

label_0x4b4018: ;
    r51 = DYCallSDK(NSSelectorFromString, v8[0]);
    r52 = DYCallSDK(objc_opt_respondsToSelector, 0, r51);
    if (!(r52 & 1)) goto label_0x4b417c;
    r53 = DYMsg(0, r51, v2);
    if (!r53) goto label_0x4b417c;
    r54 = DYMsg(objc_getClass("NSString"), @selector(class));
    r55 = DYCallSDK(objc_opt_isKindOfClass, r53, r54);
    if (!(r55 & 1)) goto label_0x4b4064;
    r56 = DYMsg(r53, @selector(hasPrefix:), @"http");
    if ((r56 & 1)) goto label_0x4b479c;
    r57 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x260, 16);
    if (!r57) goto label_0x4b4178;

label_0x4b4084: ;

label_0x4b4088: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4b4098;
    r58 = DYCallSDK(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x4b4098: ;
    r59 = DYCallSDK(NSSelectorFromString, v8[0]);
    r60 = DYCallSDK(objc_opt_respondsToSelector, r53, r59);
    if (!(r60 & 1)) goto label_0x4b415c;
    r61 = DYMsg(r53, r59, v2);
    r62 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r63 = DYCallSDK(objc_opt_isKindOfClass, r61, r62);
    if (!(r63 & 1)) goto label_0x4b4158;
    r64 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1e0, 16);
    if (!r64) goto label_0x4b4148;

label_0x4b40f8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4b4108;
    r65 = DYCallSDK(objc_enumerationMutation, r61);

label_0x4b4108: ;
    r66 = DYMsg(objc_getClass("NSString"), @selector(class));
    r67 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r66);
    if (!(r67 & 1)) goto label_0x4b4130;
    r68 = DYMsg(v8[0], @selector(hasPrefix:), @"http");
    if ((r68 & 1)) goto label_0x4b41ec;
    if ((0 + 1) < r64) goto label_0x4b40fc;
    r69 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1e0, 16);
    if (r69) goto label_0x4b40f8;
    if ((0 + 1) < r57) goto label_0x4b4088;
    r70 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x260, 16);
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
    r71 = DYCallSDK(objc_begin_catch);
    r72 = DYCallSDK(objc_end_catch, r71);
    goto label_0x4b417c;

label_0x4b41c8: ;
    r73 = DYMsg(@[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb"], @selector(countByEnumeratingWithState:objects:count:), &local_0x160, (v29 - 0xe0), 16);
    if (r73) goto label_0x4b3ff8;
    goto label_0x4b41fc;
    r74 = DYMsg(self, @selector(loadAvatarFromURLString:), @"");
    r75 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r76 = DYMsg(r75, @selector(stringForKey:), @"DYInsSettingsHeroNickname");
    r77 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r78 = DYMsg(r76, @selector(stringByTrimmingCharactersInSet:), r77);
    r79 = DYMsg(r75, @selector(stringForKey:), @"DYInsSettingsHeroDouyinID");
    r80 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r81 = DYMsg(r79, @selector(stringByTrimmingCharactersInSet:), r80);
    r82 = DYMsg(r75, @selector(stringForKey:), @"DYInsSettingsHeroBio");
    r83 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r84 = DYMsg(r82, @selector(stringByTrimmingCharactersInSet:), r83);
    r85 = DYMsg(r78, @selector(length));
    if (!r85) goto label_0x4b430c;
    goto label_0x4b434c;

label_0x4b430c: ;
    r86 = DYMsg(self, @selector(accountNickname));
    r87 = DYMsg(r86, @selector(length));
    if (!r87) goto label_0x4b433c;
    r88 = DYMsg(self, @selector(accountNickname));
    goto label_0x4b4348;

label_0x4b433c: ;
    r89 = DYMsg(r81, @selector(length));
    if (!r89) goto label_0x4b4360;
    goto label_0x4b4374;

label_0x4b4360: ;
    r90 = DYMsg(self, @selector(accountDouyinID));
    r91 = DYMsg(r84, @selector(length));
    if (!r91) goto label_0x4b4388;
    goto label_0x4b439c;

label_0x4b4388: ;
    r92 = DYMsg(self, @selector(accountBio));

label_0x4b439c: ;
    r93 = DYMsg(self, @selector(brandLabel));
    r94 = DYMsg(r93, @selector(setText:), @"抖音用户");
    r95 = DYMsg(r90, @selector(length));
    r96 = DYMsg(self, @selector(douyinIDLabel));
    if (((r95 == 0) & 1)) goto label_0x4b43fc;
    r97 = DYMsg(r96, @selector(setText:), r90);
    r98 = hook_or_fn_0x4b079c(r96, r90);
    goto label_0x4b4418;

label_0x4b43fc: ;
    r99 = DYMsg(r96, @selector(setText:), @"点击自定义抖音号");
    r100 = hook_or_fn_0x4b17ac(r96, @"点击自定义抖音号");

label_0x4b4418: ;
    r101 = DYMsg(self, @selector(douyinIDLabel));
    r102 = DYMsg(r101, @selector(setTextColor:), v0);
    r103 = DYMsg(r92, @selector(length));
    r104 = DYMsg(self, @selector(bioLabel));
    if (((r103 == 0) & 1)) goto label_0x4b4480;
    r105 = DYMsg(r104, @selector(setText:), r92);
    r106 = hook_or_fn_0x4b079c(r104, r92);
    goto label_0x4b449c;

label_0x4b4480: ;
    r107 = DYMsg(r104, @selector(setText:), @"点击自定义简介");
    r108 = hook_or_fn_0x4b17ac(r104, @"点击自定义简介");

label_0x4b449c: ;
    r109 = DYMsg(self, @selector(bioLabel));
    r110 = DYMsg(r109, @selector(setTextColor:), v0);
    r111 = hook_or_fn_0x37006c(&local_0x58, &local_0x50, v0);
    if (!r111) goto label_0x4b457c;
    r112 = DYMsg(r53, @selector(length));
    r113 = DYMsg(self, @selector(setCachedUpdateURL:), ((((v0 != 0) ? (r112 == 0) : (0 + 1)) != 0) ? @"" : v0));
    r114 = DYMsg(self, @selector(updateBannerBtn));
    r115 = DYMsg(r114, @selector(setHidden:), (r112 == 0));
    if (((r112 == 0) & 1)) goto label_0x4b475c;
    r116 = hook_or_fn_0x457224(self, &local_0x50, (r112 == 0));
    if (!(r116 & 1)) goto label_0x4b45a4;
    r117 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (r112 == 0), v3, v4, v5);
    goto label_0x4b45d8;

label_0x4b457c: ;
    r118 = DYMsg(self, @selector(setCachedUpdateURL:), @"");
    r119 = DYMsg(self, @selector(updateBannerBtn));
    r120 = DYMsg(r119, @selector(setHidden:), 1);
    goto label_0x4b4758;

label_0x4b45a4: ;
    r121 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x4b45d8: ;
    r122 = DYMsg(r121, @selector(colorWithAlphaComponent:), v2);
    r123 = DYMsg(self, @selector(updateBannerBtn));
    r124 = DYMsg(r123, @selector(setBackgroundColor:), r122);
    r125 = DYMsg(r121, @selector(colorWithAlphaComponent:), r122);
    r126 = DYMsg(r125, @selector(CGColor));
    r127 = DYMsg(self, @selector(updateBannerBtn));
    r128 = DYMsg(r127, @selector(layer));
    r129 = DYMsg(r128, @selector(setBorderColor:), r126);
    r130 = DYMsg(self, @selector(updateBannerBtn));
    r131 = DYMsg(r130, @selector(setTintColor:), r121);
    r132 = DYMsg(self, @selector(updateBannerBtn));
    r133 = DYMsg(r132, @selector(setTitleColor:forState:), r121, 0);
    r134 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, 0);
    r135 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"arrow.down.circle.fill", r134);
    r136 = DYMsg(self, @selector(updateBannerBtn));
    r137 = DYMsg(r136, @selector(setImage:forState:), r135, 0);
    r138 = DYMsg(self, @selector(updateBannerBtn));
    r139 = DYMsg(r138, @selector(setImageEdgeInsets:), r135);
    r140 = DYMsg(self, @selector(updateBannerBtn));
    r141 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"发现新版本 v%@ · 点击更新");
    r142 = DYMsg(r140, @selector(setTitle:forState:), r141, 0);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4b47a4;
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
    r1 = DYMsg(self, @selector(emblemPlate));
    r2 = DYMsg(r1, @selector(setIsAccessibilityElement:), 1);
    r3 = DYMsg(self, @selector(emblemPlate));
    r4 = DYMsg(r3, @selector(setAccessibilityTraits:), DYVal(UIAccessibilityTraitButton));
    r5 = hook_or_fn_0x47c758(r3, DYVal(UIAccessibilityTraitButton));
    r6 = DYMsg(@"账号头像，", @selector(stringByAppendingString:), r5);
    r7 = DYMsg(self, @selector(emblemPlate));
    r8 = DYMsg(r7, @selector(setAccessibilityLabel:), r6);
    r9 = DYMsg(self, @selector(applyLayerAppearance));
    DYMsg(self, @selector(setNeedsLayout));
    return;
}

// [0x4b485c..0x4b4898]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsHeroCardView")), @selector(traitCollectionDidChange:), traitCollectionDidChange);
    r2 = DYMsg(self, @selector(applyLayerAppearance));
    return;
}

// [0x4b4898..0x4b48e0]
- (void)handleEmblemLongPress:(id)handleEmblemLongPress {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(handleEmblemLongPress, @selector(state));
    if (r1 != 1) goto label_0x4b48d8;
    r2 = hook_or_fn_0x380e08(r1, handleEmblemLongPress);
    if (!r2) goto label_0x4b48d8;
    r3 = hook_or_fn_0x4b3434(r2, handleEmblemLongPress);
    r4 = hook_or_fn_0x375214((*DYVal(0x891058)), handleEmblemLongPress);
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
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    r3 = hook_or_fn_0x47c788((*DYVal(0x891058)), &local_0x28, &local_0x0);
    return;
}

// [0x4b4944..0x4b49ec] // Keys: DYInsSettingsHeroNickname
- (void)handleNicknameTap {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v29;
    r1 = hook_or_fn_0x4b3434(self);
    *(v29 - 0x18) = /* weak */ self;
    r2 = DYMsg(self, @selector(accountNickname));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x4b498c;
    r4 = DYMsg(self, @selector(accountNickname));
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
    r2 = DYMsg(self, @selector(accountDouyinID));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x4b4a34;
    r4 = DYMsg(self, @selector(accountDouyinID));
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
    r2 = DYMsg(self, @selector(accountBio));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x4b4adc;
    r4 = DYMsg(self, @selector(accountBio));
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
    r2 = DYMsg(self, @selector(cachedUpdateURL));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x4b4bb4;
    r4 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r2);
    if (!r4) goto label_0x4b4bb4;
    r5 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r6 = DYMsg(r5, @selector(openURL:options:completionHandler:), r4, NSDictionary0__struct, 0);
    goto label_0x4b4c34;
    if (!(*DYVal(0x891058))) goto label_0x4b4bd8;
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
    r1 = DYMsg(self, @selector(bioLabel));
    r2 = DYMsg(r1, @selector(sizeThatFits:), preferredHeightForWidth);
    r3 = DYMsg(self, @selector(updateBannerBtn));
    r4 = DYMsg(r3, @selector(isHidden));
    return ((38 + (d8 + 146)) + 10);
}

// [0x4b4d00..0x4b4fe4]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal v2;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsHeroCardView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(cardView));
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake(16, 0.0, d2, d3));
    r8 = DYMsg(self, @selector(cardView));
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYCallSDK(CGRectGetWidth, r9, @selector(layoutSubviews));
    r11 = DYMsg(self, @selector(emblemPlate));
    r12 = DYMsg(r11, @selector(setFrame:), CGRectMake(((d8 + -32) + -80), 4, 80, d3));
    r13 = DYMsg(self, @selector(emblemPlate));
    r14 = DYMsg(r13, @selector(layer));
    r15 = DYMsg(r14, @selector(setCornerRadius:), 40);
    r16 = DYMsg(self, @selector(emblemPlate));
    r17 = DYMsg(r16, @selector(bounds));
    r18 = DYMsg(self, @selector(emblemIcon));
    r19 = DYMsg(r18, @selector(setFrame:), CGRectMake(40, 4, 80, d3));
    r20 = DYMsg(self, @selector(emblemPlate));
    r21 = DYMsg(r20, @selector(frame));
    r22 = DYCallSDK(CGRectGetMaxY, r21, @selector(layoutSubviews));
    r23 = DYMsg(self, @selector(brandLabel));
    r24 = DYMsg(r23, @selector(setFrame:), CGRectMake(((d8 + -32) - (((d8 + -32) + -80) * 0.5)), 140, 80, 26));
    r25 = DYMsg(self, @selector(brandLabel));
    r26 = DYMsg(r25, @selector(frame));
    r27 = DYCallSDK(CGRectGetMaxY, r26, @selector(layoutSubviews));
    r28 = DYMsg(self, @selector(douyinIDLabel));
    r29 = DYMsg(r28, @selector(setFrame:), CGRectMake(((d8 + -32) - (((d8 + -32) + -80) * 0.5)), 3, 80, 19));
    r30 = DYMsg(self, @selector(douyinIDLabel));
    r31 = DYMsg(r30, @selector(frame));
    r32 = DYCallSDK(CGRectGetMaxY, r31, @selector(layoutSubviews));
    r33 = DYMsg(self, @selector(bioLabel));
    r34 = DYMsg(r33, @selector(sizeThatFits:), v2);
    r35 = DYMsg(self, @selector(bioLabel));
    r36 = DYMsg(r35, @selector(setFrame:), CGRectMake(((d8 + -32) - (((d8 + -32) + -80) * 0.5)), 3, 80, 19));
    r37 = DYMsg(self, @selector(updateBannerBtn));
    r38 = DYMsg(r37, @selector(isHidden));
    if ((r38 & 1)) goto label_0x4b4fdc;
    r39 = DYMsg(self, @selector(updateBannerBtn));
    r40 = DYMsg(r39, @selector(sizeThatFits:), v2);
    r41 = DYMsg(self, @selector(bioLabel));
    r42 = DYMsg(r41, @selector(frame));
    r43 = DYCallSDK(CGRectGetMaxY, r42, @selector(layoutSubviews));
    r44 = DYMsg(self, @selector(updateBannerBtn));
    r45 = DYMsg(r44, @selector(setFrame:), CGRectMake(((d8 + -32) - (((d8 + -32) + -80) * 0.5)), 0.5, 80, 30));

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


@end
