// ============================================================================
//  DIInsHomeStoryTrayView.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsHomeStoryTrayView : UIView <UICollectionViewDataSource, UICollectionViewDelegate>
//  Layout    : Binary Class @ 0x887fc8 | Instance Size: 24 bytes
//  Members   : 2 ivars, 6 properties, 12 methods, 6 helper/hook funcs
//  Pref Keys : tkks.msg.cachedDaily.v1
//  Class Refs: CAAnimationGroup, CABasicAnimation, CAMediaTimingFunction, CAShapeLayer, CATransaction, DIInsHomeFeedStore, DIInsHomeImageLoader, DIInsHomeStoryCell (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3f9404..0x3f9724] // Refs: CAAnimationGroup, CABasicAnimation, CAMediaTimingFunction, CAShapeLayer
DYVal hook_or_fn_0x3f9404(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x10, local_0x50, local_0x60;
    DYVal stack_chk_guard, v3, v4, v5, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x3f970c;
    r1 = [(id)arg0 sublayers];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x60 count:16];
    if (!r2) goto label_0x3f94d8;

label_0x3f9468: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3f9478;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] name];
    r5 = [(id)r4 isEqualToString:@"di_home_live_pulse"];
    if (!r5) goto label_0x3f94a8;
    r6 = [CAShapeLayer class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r6, @"di_home_live_pulse");
    if ((r7 & 1)) goto label_0x3f94cc;
    goto label_0x3f94ac;
    if ((0 + 1) < r2) goto label_0x3f946c;
    r8 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x60 count:16];
    if (r8) goto label_0x3f9468;
    goto label_0x3f94d0;

label_0x3f94d0: ;
    goto label_0x3f94dc;

label_0x3f94d8: ;
    if (!arg1) goto label_0x3f94f4;
    r9 = DY_SDK_CALL(CGRectGetWidth, r1);
    if (d0 <= 10) goto label_0x3f9504;

label_0x3f94f4: ;
    if (!0) goto label_0x3f9708;
    r10 = [0 removeAllAnimations];
    r11 = [0 setHidden:1];
    goto label_0x3f9708;

label_0x3f9504: ;
    if (0) goto label_0x3f959c;
    r12 = CAShapeLayer.layer;
    r13 = [(id)r12 setName:@"di_home_live_pulse"];
    r14 = [UIColor clearColor];
    r15 = [(id)r14 CGColor];
    r16 = [(id)r12 setFillColor:r15];
    r17 = [UIColor colorWithRed:r15 green:v3 blue:v4 alpha:v5];
    r18 = [(id)r17 CGColor];
    r19 = [(id)r12 setStrokeColor:r18];
    r20 = [(id)r12 setLineWidth:r18];
    r21 = [(id)arg0 insertSublayer:r12 atIndex:0];
    r22 = [(id)r12 setHidden:0];
    r23 = [CATransaction begin];
    r24 = [CATransaction setDisableActions:1];
    r25 = [(id)r12 setFrame:CGRectMake(2, 0.0, 0.403922, 0.85)];
    r26 = [(id)r12 bounds];
    r27 = [UIBezierPath bezierPathWithOvalInRect:1];
    r28 = [(id)r27 CGPath];
    r29 = [(id)r12 setPath:r28];
    r30 = [CATransaction commit];
    r31 = [(id)r12 animationForKey:@"di_live_diffuse"];
    if (r31) goto label_0x3f9708;
    r32 = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
    r33 = [(id)r32 setFromValue:@(1.0)];
    r34 = [(id)r32 setToValue:@(1.24)];
    r35 = [CABasicAnimation animationWithKeyPath:@"opacity"];
    r36 = [(id)r35 setFromValue:@(0.72)];
    r37 = [(id)r35 setToValue:@(0.0)];
    r38 = [CAAnimationGroup animation];
    r39 = [NSArray arrayWithObjects:&local_0x50 count:2];
    r40 = [(id)r38 setAnimations:r39];
    r41 = [(id)r38 setDuration:r39];
    r42 = [(id)r38 setRepeatCount:r39];
    r43 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseOut)];
    r44 = [(id)r38 setTimingFunction:r43];
    r45 = [(id)r38 setRemovedOnCompletion:0];
    r46 = [(id)r12 addAnimation:r38 forKey:@"di_live_diffuse"];
    if ((*stack_chk_guard) != kCAMediaTimingFunctionEaseOut) goto label_0x3f9720;
    return arg0;

label_0x3f9720: ;

label_0x3f946c: ;
label_0x3f9478: ;
label_0x3f94a8: ;
label_0x3f94ac: ;
label_0x3f94cc: ;
label_0x3f94dc: ;
label_0x3f959c: ;
label_0x3f9708: ;
label_0x3f970c: ;
    return (DYVal)DYVal();
}

// [0x3f9724..0x3f9834] // Refs: DIInsHomeImageLoader
DYVal hook_or_fn_0x3f9724(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    DYVal v0;
    if (!*(arg0 + 0x38)) goto label_0x3f9824;
    r1 = [(id)*(arg0 + 0x38) image];
    if (!r1) goto label_0x3f9798;
    r2 = [(id)*(arg0 + 0x38) image];
    if (r2 == arg0[0x20]) goto label_0x3f97a0;
    goto label_0x3f9824;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x38), 0x88beee, arg2, arg3);
    r4 = [(id)r3 isEqualToString:arg0[0x28]];
    if (!r4) goto label_0x3f9824;
    r5 = [DIInsHomeImageLoader shared];
    r6 = [(id)r5 loadURLs:arg0[0x30] index:0 completion:&local_0x8];

label_0x3f9824: ;
    return v0;
    r7 = __Unwind_Resume(v0);

label_0x3f9798: ;
label_0x3f97a0: ;
    return (DYVal)DYVal();
}

// [0x3f9834..0x3f98ac]
DYVal hook_or_fn_0x3f9834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg1) goto label_0x3f989c;
    if (!*(arg0 + 0x20)) goto label_0x3f989c;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x20), 0x88beee, arg2, arg3);
    r2 = [(id)r1 isEqualToString:arg2];
    if (!r2) goto label_0x3f989c;
    r3 = [(id)*(arg0 + 0x20) setImage:arg1];
    return arg1;

label_0x3f989c: ;
    return (DYVal)DYVal();
}

// [0x3f98ac..0x3f98f0] // GlobalBlock struct @ 0x74b848
DYVal __global_block_invoke_0x3f98ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"setImageWithURLArray:placeholder:", arg1, arg2, arg3);
    g_data_0x88fb78 = r1;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"bd_setImageWithURL:placeholder:", arg1, arg2, arg3);
    g_data_0x88fb80 = r2;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"bd_cancelImageLoad", arg1, arg2, arg3);
    g_data_0x88fb88 = r3;
    return r3;
}

// [0x3fa8b0..0x3faa10] // Refs: DIInsHomeFeedStore, NSIndexPath
DYVal hook_or_fn_0x3fa8b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v2;
    r1 = [DIInsHomeFeedStore shared];
    r2 = [(id)r1 syncFriendsFromSkylightAndFollowing];
    r3 = [(id)r1 nativeSkylightAddBtn];
    if (!r3) goto label_0x3fa914;
    r4 = [(id)r3 isEnabled];
    if (!r4) goto label_0x3fa914;
    r5 = [(id)r3 sendActionsForControlEvents:64];
    goto label_0x3fa9fc;
    if (arg1 != 1) goto label_0x3faa0c;
    r6 = DY_SDK_CALL(objc_begin_catch, r5, arg1, 64, arg3);
    r7 = DY_SDK_CALL(objc_end_catch, r6, arg1, 64, arg3);

label_0x3fa914: ;
    r8 = [(id)r1 dailyPublishBizVM];
    r9 = DY_SDK_CALL(NSSelectorFromString, @"invokeSelectAction");
    if (!r8) goto label_0x3fa958;
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, r9);
    if (!(r10 & 1)) goto label_0x3fa958;
    r11 = objc_msgSend(r8, r9, v2);
    goto label_0x3fa9f8;
    if (r9 != 1) goto label_0x3faa0c;
    r12 = DY_SDK_CALL(objc_begin_catch, r11, r9);
    r13 = DY_SDK_CALL(objc_end_catch, r12, r9);

label_0x3fa958: ;
    r14 = [(id)r1 nativeSkylightCV];
    if (!r14) goto label_0x3fa9e8;
    r15 = [(id)r14 delegate];
    r16 = DY_SDK_CALL(objc_opt_respondsToSelector, r15, @selector(collectionView:didSelectItemAtIndexPath:));
    if (!(r16 & 1)) goto label_0x3fa9e8;
    r17 = [(id)r14 delegate];
    r18 = [NSIndexPath indexPathForItem:0 inSection:0];
    r19 = [(id)r17 collectionView:r14 didSelectItemAtIndexPath:r18];
    goto label_0x3fa9f4;
    if (@selector(collectionView:didSelectItemAtIndexPath:) != 1) goto label_0x3faa0c;
    r20 = DY_SDK_CALL(objc_begin_catch, r17, @selector(collectionView:didSelectItemAtIndexPath:), r14, r18);
    r21 = DY_SDK_CALL(objc_end_catch, r20, @selector(collectionView:didSelectItemAtIndexPath:), r14, r18);

label_0x3fa9e8: ;
    r22 = hook_or_fn_0x3fadc0(@"aweme://studio/create?type=normal&shoot_way=message_tab_skylight&enter_from=message");
    return r1;

label_0x3faa0c: ;
    r23 = __Unwind_Resume();

label_0x3fa9f4: ;
label_0x3fa9f8: ;
label_0x3fa9fc: ;
    return (DYVal)DYVal();
}

// [0x3faa10..0x3fac0c]
DYVal hook_or_fn_0x3faa10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8, w1;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x3fabe8;

label_0x3faa38: ;
    if (0 == 2) goto label_0x3fabe8;
    r2 = [@[@"AWERouter", @"TTKRouter"] countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r2) goto label_0x3fabd4;

label_0x3faa64: ;
    if ((*v8) == (*v8)) goto label_0x3faa80;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWERouter", @"TTKRouter"]);
    if (!DY_SDK_CALL(NSClassFromString, (*v8)[0])) goto label_0x3fabb4;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"canOpenURLString:");
    r5 = [@[@"transferToURLString:", @"openURLString:"] countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r5) goto label_0x3fabb4;

label_0x3faabc: ;

label_0x3faac0: ;
    if ((*v8) == (*(*v8))) goto label_0x3faad8;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @[@"transferToURLString:", @"openURLString:"]);

label_0x3faad8: ;
    r7 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, (*v8)[0]), r7);
    if (!(r8 & 1)) goto label_0x3fab58;
    if (0) goto label_0x3fab0c;
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, (*v8)[0]), r4);
    if (!(r9 & 1)) goto label_0x3fab0c;
    r10 = objc_msgSend(DY_SDK_CALL(NSClassFromString, (*v8)[0]), r4, arg0);
    if (!(r10 & 1)) goto label_0x3fab58;
    r11 = [DY_SDK_CALL(NSClassFromString, (*v8)[0]) methodSignatureForSelector:r7];
    if (!r11) goto label_0x3fab64;
    r12 = [(id)r11 methodReturnType];
    if (!r12) goto label_0x3fab64;
    if ((*r12) == 0x63) goto label_0x3fab44;
    if ((*r12) != 0x42) goto label_0x3fab64;
    r13 = objc_msgSend(DY_SDK_CALL(NSClassFromString, (*v8)[0]), r7, arg0);
    if ((r13 & 1)) goto label_0x3fabe0;
    if ((0 + 1) < r5) goto label_0x3faac0;
    goto label_0x3fab9c;
    r14 = objc_msgSend(DY_SDK_CALL(NSClassFromString, (*v8)[0]), r13, arg0);
    goto label_0x3fabdc;
    if (r13 != 1) goto label_0x3fac08;
    r15 = DY_SDK_CALL(objc_begin_catch, r14, r13, arg0);
    r16 = DY_SDK_CALL(objc_end_catch, r15, r13, arg0);
    goto label_0x3fab0c;
    goto label_0x3fab88;

label_0x3fab88: ;
    if (w1 != 1) goto label_0x3fac08;
    r17 = DY_SDK_CALL(objc_begin_catch);
    r18 = DY_SDK_CALL(objc_end_catch, r17);
    goto label_0x3fab58;
    r19 = [@[@"transferToURLString:", @"openURLString:"] countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r19) goto label_0x3faabc;
    if ((0 + 1) < r2) goto label_0x3faa68;
    r20 = [@[@"AWERouter", @"TTKRouter"] countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r20) goto label_0x3faa64;

label_0x3fabd4: ;
    goto label_0x3faa38;

label_0x3fabe0: ;
    goto label_0x3fabec;

label_0x3fabe8: ;
    if ((*stack_chk_guard) != v8) goto label_0x3fac04;
    return 0;

label_0x3fac04: ;

label_0x3fac08: ;
    r21 = __Unwind_Resume();

label_0x3faa68: ;
label_0x3faa80: ;
label_0x3fab0c: ;
label_0x3fab44: ;
label_0x3fab58: ;
label_0x3fab64: ;
label_0x3fab9c: ;
label_0x3fabb4: ;
label_0x3fabdc: ;
label_0x3fabec: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsHomeStoryTrayView

@implementation DIInsHomeStoryTrayView

// [0x3f98f0..0x3f99e8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3f99dc;
    r2 = [UICollectionViewFlowLayout new];
    r3 = [(id)r2 setScrollDirection:1];
    r4 = [(id)r2 setItemSize:1];
    r5 = [(id)r2 setMinimumLineSpacing:1];
    r6 = [(id)r2 setSectionInset:1];
    r7 = [(id)r1 bounds];
    r8 = [[UICollectionView alloc] initWithFrame:r2 collectionViewLayout:v3];
    r1->_cv = r8;
    r9 = [UIColor clearColor];
    r10 = [r1->_cv setBackgroundColor:r9];
    r11 = [r1->_cv setShowsHorizontalScrollIndicator:0];
    r12 = [r1->_cv setDelaysContentTouches:0];
    r13 = [r1->_cv setCanCancelContentTouches:1];
    r14 = [r1->_cv setDataSource:r1];
    r15 = [r1->_cv setDelegate:r1];
    r16 = [DIInsHomeStoryCell class];
    r17 = [r1->_cv registerClass:r16 forCellWithReuseIdentifier:@"story"];
    r18 = [(id)r1 addSubview:r1->_cv];

label_0x3f99dc: ;
    return r1;
}

// [0x3f99e8..0x3f9a3c]
- (void)reloadWithAuthors:(id)authors {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self setAuthors:((authors == 0) ? NSArray0__struct : authors)];
    r2 = hook_or_fn_0x3f5004(self, ((authors == 0) ? NSArray0__struct : authors));
    r3 = hook_or_fn_0x3f5c30(r2, ((authors == 0) ? NSArray0__struct : authors));
    r4 = [self setBackgroundColor:r3];
    r5 = [self cv];
    r6 = [(id)r5 reloadData];
    return;
}

// [0x3f9a3c..0x3f9a88]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self cv];
    r4 = [(id)r3 setFrame:CGRectMake(d0, d1, d2, d3)];
    return;
}

// [0x3f9a88..0x3f9ab4]
- (NSInteger)collectionView:(id)collectionView numberOfItemsInSection:(NSInteger)numberOfItemsInSection {
    DYVal r1, r2;
    r1 = [self authors];
    r2 = [(id)r1 count];
    return r2;
}

// [0x3f9ab4..0x3f9bfc]
- (id)collectionView:(id)collectionView cellForItemAtIndexPath:(id)cellForItemAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x40, local_0x48, local_0x8;
    DYVal v30;
    r1 = [collectionView dequeueReusableCellWithReuseIdentifier:@"story" forIndexPath:cellForItemAtIndexPath];
    r2 = [cellForItemAtIndexPath item];
    r3 = [self authors];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x3f9bcc;
    r5 = [self authors];
    r6 = [cellForItemAtIndexPath item];
    r7 = [(id)r5 objectAtIndexedSubscript:r6];
    r8 = hook_or_fn_0x3f5004(self, v30, r6, cellForItemAtIndexPath);
    r9 = [(id)r1 configureWithAuthor:r7 dark:r8];
    r10 = [(id)r1 setOnSelfAddDailyTap:__global_block_0x3fae78];
    *&local_0x48 = /* weak */ self;
    *&local_0x40 = /* weak */ r1;
    r11 = [(id)r1 setOnCellTap:&local_0x8];
    goto label_0x3f9bd4;
    r12 = [(id)r1 setOnCellTap:0];
    return r1;
    r13 = __Unwind_Resume(r1, &local_0x40, 0, r8);

label_0x3f9bcc: ;
label_0x3f9bd4: ;
    return (id)DYVal();
}

// [0x3f9bfc..0x3fa790] // Keys: tkks.msg.cachedDaily.v1
- (void)openStoryAuthor:(id)openStoryAuthor fromCell:(id)fromCell {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138;
    DYVal local_0x130, local_0x170, local_0x1b8, local_0x238, local_0x2b8, local_0x338, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v1, v10, v29, v8;
    double d8 = 0.0;
    if (!openStoryAuthor) goto label_0x3fa67c;
    r1 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, fromCell, openStoryAuthor, fromCell);
    r2 = [openStoryAuthor uid];
    r3 = [openStoryAuthor secUID];
    r4 = [openStoryAuthor name];
    r5 = [NSString stringWithFormat:@"%@|%@|%@"];
    r6 = [(id)r5 isEqualToString:g_data_0x88fa68];
    if (!r6) goto label_0x3f9ce8;
    if ((d8 - openStoryAuthor) > 0.28) goto label_0x3fa674;

label_0x3f9ce8: ;
    g_data_0x88fa60 = d8;
    g_data_0x88fa68 = r5;
    r7 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r8 = [(id)r7 impactOccurred];
    r9 = [openStoryAuthor isSelf];
    if (!r9) goto label_0x3f9d28;
    r10 = hook_or_fn_0x3fa8b0(r9, 0);
    goto label_0x3fa674;

label_0x3f9d28: ;
    r11 = [openStoryAuthor uid];
    r12 = [openStoryAuthor secUID];
    r13 = [openStoryAuthor liveRoomID];
    r14 = [openStoryAuthor rawUserObj];
    r15 = [(id)r11 length];
    if (r15) goto label_0x3f9d84;
    r16 = [(id)r12 length];
    if (!r16) goto label_0x3f9d94;
    r17 = [openStoryAuthor isLiving];
    if (!r17) goto label_0x3fa1c8;
    r18 = [(id)r13 length];
    if (r18) goto label_0x3fa1c8;
    r19 = [DIInsHomeFeedStore shared];
    r20 = [(id)r19 skylightFriends];
    r21 = [(id)r19 followingFriends];
    r22 = [(id)r19 concernAuthors];
    r23 = [NSArray arrayWithObjects:(v29 - 0x88) count:3];
    r24 = [(id)r23 countByEnumeratingWithState:&local_0x170 objects:&local_0x338 count:16];
    if (!r24) goto label_0x3fa1b4;

label_0x3f9e4c: ;

label_0x3f9e50: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3f9e68;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r23);

label_0x3f9e68: ;
    r26 = [v8[v10] countByEnumeratingWithState:&local_0x130 objects:&local_0x2b8 count:16];
    if (!r26) goto label_0x3fa170;

label_0x3f9e9c: ;

label_0x3f9ea0: ;
    if ((*v8) == (*v8)) goto label_0x3f9eb0;
    r27 = DY_SDK_CALL(objc_enumerationMutation, v8[v10]);

label_0x3f9eb0: ;
    r28 = [(id)r11 length];
    if (!r28) goto label_0x3f9ee8;
    r29 = [v8[0] uid];
    r30 = [(id)r29 isEqualToString:r11];
    if (!r30) goto label_0x3f9ee8;
    goto label_0x3fa028;

label_0x3f9ee8: ;
    r31 = [openStoryAuthor name];
    r32 = [(id)r31 length];
    if (!r32) goto label_0x3f9f54;
    r33 = [v8[0] name];
    r34 = [(id)r33 length];
    if (!r34) goto label_0x3f9f64;
    r35 = [v8[0] name];
    r36 = [openStoryAuthor name];
    r37 = [(id)r35 isEqualToString:r36];
    if (!(r37 & 1)) goto label_0x3f9f6c;
    goto label_0x3f9ff8;
    if (!r28) goto label_0x3fa14c;
    goto label_0x3fa14c;

label_0x3f9f64: ;
    goto label_0x3fa004;

label_0x3f9f6c: ;
    r38 = [v8[0] name];
    r39 = [openStoryAuthor name];
    r40 = [(id)r38 hasPrefix:r39];
    if (!(r40 & 1)) goto label_0x3f9fac;
    goto label_0x3f9fec;

label_0x3f9fac: ;
    r41 = [openStoryAuthor name];
    r42 = [v8[0] name];
    r43 = [(id)r41 hasPrefix:r42];
    if (!r28) goto label_0x3fa020;
    if ((r43 & 1)) goto label_0x3fa028;
    goto label_0x3fa14c;

label_0x3fa020: ;
    if (!r43) goto label_0x3fa14c;
    r44 = [(id)r11 length];
    if (r44) goto label_0x3fa06c;
    r45 = [v8[0] uid];
    r46 = [(id)r45 length];
    if (!r46) goto label_0x3fa068;
    r47 = [v8[0] uid];

label_0x3fa068: ;
    r48 = [(id)r12 length];
    if (r48) goto label_0x3fa0b4;
    r49 = [v8[0] secUID];
    r50 = [(id)r49 length];
    if (!r50) goto label_0x3fa0b0;
    r51 = [v8[0] secUID];

label_0x3fa0b0: ;
    r52 = [(id)r13 length];
    if (r52) goto label_0x3fa0f8;
    r53 = [v8[0] liveRoomID];
    r54 = [(id)r53 length];
    if (!r54) goto label_0x3fa0f4;
    r55 = [v8[0] liveRoomID];

label_0x3fa0f4: ;

label_0x3fa0f8: ;
    if (r14) goto label_0x3fa130;
    r56 = [v8[0] rawUserObj];
    if (!r56) goto label_0x3fa12c;
    r57 = [v8[0] rawUserObj];
    goto label_0x3fa130;

label_0x3fa12c: ;

label_0x3fa130: ;
    r58 = [(id)r47 length];
    if (!r58) goto label_0x3fa14c;
    r59 = [openStoryAuthor isLiving];
    if (!r59) goto label_0x3fa170;
    r60 = [(id)r55 length];
    if (r60) goto label_0x3fa170;

label_0x3fa14c: ;
    if ((0 + 1) < r26) goto label_0x3f9ea0;
    r61 = [v8[v10] countByEnumeratingWithState:&local_0x130 objects:&local_0x2b8 count:16];
    if (r61) goto label_0x3f9e9c;
    r62 = [(id)r47 length];
    if (!r62) goto label_0x3fa190;
    r63 = [openStoryAuthor isLiving];
    if (!r63) goto label_0x3fa1b8;
    r64 = [(id)r55 length];
    if (r64) goto label_0x3fa1b8;

label_0x3fa190: ;
    if ((v10 + 1) < r24) goto label_0x3f9e50;
    r65 = [(id)r23 countByEnumeratingWithState:&local_0x170 objects:&local_0x338 count:16];
    if (r65) goto label_0x3f9e4c;
    goto label_0x3fa1b8;

label_0x3fa1b4: ;

label_0x3fa1b8: ;
    r66 = [(id)r47 length];
    if (r66) goto label_0x3fa4a0;
    r67 = [(id)r51 length];
    if (r67) goto label_0x3fa4a0;
    r68 = [openStoryAuthor name];
    r69 = [(id)r68 length];
    if (!r69) goto label_0x3fa4a0;
    r70 = NSUserDefaults.standardUserDefaults;
    r71 = [(id)r70 arrayForKey:@"tkks.msg.cachedDaily.v1"];
    r72 = [NSArray class];
    r73 = DY_SDK_CALL(objc_opt_isKindOfClass, r71, r72, @"tkks.msg.cachedDaily.v1");
    if (!(r73 & 1)) goto label_0x3fa49c;
    r74 = [(id)r71 countByEnumeratingWithState:&local_0xf0 objects:&local_0x238 count:16];
    if (!r74) goto label_0x3fa490;

label_0x3fa260: ;

label_0x3fa268: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3fa278;
    r75 = DY_SDK_CALL(objc_enumerationMutation, r71);

label_0x3fa278: ;
    r76 = [NSDictionary class];
    r77 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r76);
    if (!(r77 & 1)) goto label_0x3fa424;
    r78 = [v8[0] objectForKeyedSubscript:@"displayName"];
    r79 = [NSString class];
    r80 = DY_SDK_CALL(objc_opt_isKindOfClass, r78, r79, @"displayName");
    if (!(r80 & 1)) goto label_0x3fa2dc;
    r81 = [v8[0] objectForKeyedSubscript:@"displayName"];
    r82 = [(id)r81 length];
    if (!r82) goto label_0x3fa41c;
    r83 = [openStoryAuthor name];
    r84 = [(id)r81 isEqualToString:r83];
    if ((r84 & 1)) goto label_0x3fa334;
    r85 = [openStoryAuthor name];
    r86 = [(id)r81 hasPrefix:r85];
    if (!(r86 & 1)) goto label_0x3fa430;

label_0x3fa338: ;
    r87 = [v8[0] objectForKeyedSubscript:@"uid"];
    r88 = [NSString class];
    r89 = DY_SDK_CALL(objc_opt_isKindOfClass, r87, r88, @"uid");
    if (!(r89 & 1)) goto label_0x3fa37c;
    r90 = [v8[0] objectForKeyedSubscript:@"uid"];
    r91 = [v8[0] objectForKeyedSubscript:@"secUid"];
    r92 = [NSString class];
    r93 = DY_SDK_CALL(objc_opt_isKindOfClass, r91, r92, @"secUid");
    if (!(r93 & 1)) goto label_0x3fa3d0;
    r94 = [v8[0] objectForKeyedSubscript:@"secUid"];
    r95 = [(id)r90 length];
    if (!r95) goto label_0x3fa3e8;
    r96 = [(id)r94 length];
    if (!r96) goto label_0x3fa3fc;
    r97 = [(id)r90 length];
    if (r97) goto label_0x3fa480;
    r98 = [(id)r94 length];
    if (r98) goto label_0x3fa488;

label_0x3fa418: ;
    if ((0 + 1) < r74) goto label_0x3fa268;
    goto label_0x3fa468;

label_0x3fa430: ;
    r99 = [(id)r55 name];
    r100 = [(id)r99 hasPrefix:r81];
    if ((r100 & 1)) goto label_0x3fa338;
    goto label_0x3fa418;

label_0x3fa468: ;
    r101 = [@selector(iconOnlyMode) countByEnumeratingWithState:&local_0xf0 objects:&local_0x238 count:16];
    if (r101) goto label_0x3fa260;
    goto label_0x3fa490;
    r102 = [openStoryAuthor isLiving];
    if (!r102) goto label_0x3fa620;
    r103 = [(id)r71 length];
    if (!r103) goto label_0x3fa4b8;
    r104 = [(id)r71 longLongValue];
    goto label_0x3fa4c8;

label_0x3fa4b8: ;
    r105 = hook_or_fn_0x3eb59c(v0, @"roomID");

label_0x3fa4c8: ;
    r106 = [NSMutableArray array];
    if (v0 < 1) goto label_0x3fa54c;
    r107 = [NSString stringWithFormat:@"snssdk1128://webcast_room?room_id=%lld&user_id=%@&anchor_id=%@&enter_from_merge=homepage_follow"];
    r108 = [(id)r106 addObject:r107];
    r109 = [NSString stringWithFormat:@"aweme://webcast_room?room_id=%lld&user_id=%@&anchor_id=%@"];
    r110 = [(id)r106 addObject:r109];
    r111 = [(id)r90 length];
    if (!r111) goto label_0x3fa5a4;
    r112 = [NSString stringWithFormat:@"snssdk1128://webcast_room?anchor_id=%@&user_id=%@&enter_from_merge=homepage_follow"];
    r113 = [(id)r106 addObject:r112];
    r114 = [NSString stringWithFormat:@"aweme://webcast_room?anchor_id=%@&user_id=%@"];
    r115 = [(id)r106 addObject:r114];
    r116 = [(id)r106 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b8 count:16];
    if (!r116) goto label_0x3fa5f4;

label_0x3fa5c0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3fa5d0;
    r117 = DY_SDK_CALL(objc_enumerationMutation, r106);
    r118 = hook_or_fn_0x3faa10((*v8)[0]);
    if ((r118 & 1)) goto label_0x3fa610;
    if ((0 + 1) < r116) goto label_0x3fa5c4;
    r119 = [(id)r106 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b8 count:16];
    if (r119) goto label_0x3fa5c0;
    r120 = [(id)r90 length];
    if (r120) goto label_0x3fa608;
    r121 = [(id)r94 length];
    if (!r121) goto label_0x3fa61c;
    r122 = hook_or_fn_0x3fac0c(r90, r94, &local_0xb0, &local_0x1b8);
    goto label_0x3fa614;
    goto label_0x3fa664;

label_0x3fa620: ;
    r123 = [openStoryAuthor hasStoryRing];
    if (!r123) goto label_0x3fa650;
    if (v0) goto label_0x3fa640;
    r124 = [(id)r90 length];
    if (!r124) goto label_0x3fa650;

label_0x3fa640: ;
    r125 = hook_or_fn_0x44ba28(r90, fromCell);
    if ((r125 & 1)) goto label_0x3fa664;
    r126 = [(id)r90 length];
    if (r126) goto label_0x3fa660;
    r127 = [(id)r94 length];
    if (!r127) goto label_0x3fa698;
    r128 = hook_or_fn_0x3fac0c(r90, r94, fromCell);
    if ((*stack_chk_guard) != v8) goto label_0x3fa78c;
    return;

label_0x3fa698: ;
    r129 = [openStoryAuthor name];
    r130 = [(id)r129 length];
    if (!r130) goto label_0x3fa664;
    r131 = [NSCharacterSet characterSetWithCharactersInString:@"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_.~"];
    r132 = [openStoryAuthor name];
    r133 = [(id)r132 stringByAddingPercentEncodingWithAllowedCharacters:r131];
    if (!r133) goto label_0x3fa704;
    goto label_0x3fa71c;

label_0x3fa704: ;
    r134 = [openStoryAuthor name];
    r135 = [NSString stringWithFormat:@"snssdk1128://search?keyword=%@&enter_from=homepage_hot"];
    r136 = hook_or_fn_0x3faa10(r135, @"snssdk1128://search?keyword=%@&enter_from=homepage_hot");
    if ((r136 & 1)) goto label_0x3fa77c;
    r137 = [NSString stringWithFormat:@"aweme://search?keyword=%@&enter_from=homepage_hot"];
    r138 = hook_or_fn_0x3fadc0(r137, @"aweme://search?keyword=%@&enter_from=homepage_hot");
    goto label_0x3fa664;

label_0x3fa78c: ;

label_0x3f9d84: ;
label_0x3f9d94: ;
label_0x3f9f54: ;
label_0x3f9fec: ;
label_0x3f9ff8: ;
label_0x3fa004: ;
label_0x3fa028: ;
label_0x3fa06c: ;
label_0x3fa0b4: ;
label_0x3fa170: ;
label_0x3fa1c8: ;
label_0x3fa2dc: ;
label_0x3fa334: ;
label_0x3fa37c: ;
label_0x3fa3d0: ;
label_0x3fa3e8: ;
label_0x3fa3fc: ;
label_0x3fa41c: ;
label_0x3fa424: ;
label_0x3fa480: ;
label_0x3fa488: ;
label_0x3fa490: ;
label_0x3fa49c: ;
label_0x3fa4a0: ;
label_0x3fa54c: ;
label_0x3fa5a4: ;
label_0x3fa5c4: ;
label_0x3fa5d0: ;
label_0x3fa5f4: ;
label_0x3fa608: ;
label_0x3fa610: ;
label_0x3fa614: ;
label_0x3fa61c: ;
label_0x3fa650: ;
label_0x3fa660: ;
label_0x3fa664: ;
label_0x3fa674: ;
label_0x3fa67c: ;
label_0x3fa71c: ;
label_0x3fa77c: ;
    return;
}

// [0x3fa790..0x3fa838]
- (void)collectionView:(id)collectionView didSelectItemAtIndexPath:(id)didSelectItemAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [didSelectItemAtIndexPath item];
    r2 = [self authors];
    r3 = [(id)r2 count];
    if (r1 >= r3) goto label_0x3fa828;
    r4 = [self authors];
    r5 = [didSelectItemAtIndexPath item];
    r6 = [(id)r4 objectAtIndexedSubscript:r5];
    r7 = [collectionView cellForItemAtIndexPath:didSelectItemAtIndexPath];
    r8 = [self openStoryAuthor:r6 fromCell:r7];
    return;

label_0x3fa828: ;
    return;
}

// [0x3fa838..0x3fa844]
- (id)cv {
    return self->_cv;
}

// [0x3fa844..0x3fa870]
- (void)setCv:(id)cv {
    self->_cv = cv;
    return;
}

// [0x3fa870..0x3fa87c]
- (id)authors {
    return self->_authors;
}

// [0x3fa87c..0x3fa888]
- (void)setAuthors:(id)authors {
    self->_authors = authors;
    return;
}

// [0x3fa888..0x3fa8b0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
