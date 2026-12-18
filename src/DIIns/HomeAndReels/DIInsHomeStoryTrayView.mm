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
    r1 = DYMsg(arg0, @selector(sublayers));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (!r2) goto label_0x3f94d8;

label_0x3f9468: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3f9478;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(name));
    r5 = DYMsg(r4, @selector(isEqualToString:), @"di_home_live_pulse");
    if (!r5) goto label_0x3f94a8;
    r6 = DYMsg(objc_getClass("CAShapeLayer"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r6, @"di_home_live_pulse");
    if ((r7 & 1)) goto label_0x3f94cc;
    goto label_0x3f94ac;
    if ((0 + 1) < r2) goto label_0x3f946c;
    r8 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (r8) goto label_0x3f9468;
    goto label_0x3f94d0;

label_0x3f94d0: ;
    goto label_0x3f94dc;

label_0x3f94d8: ;
    if (!arg1) goto label_0x3f94f4;
    r9 = DYCallSDK(CGRectGetWidth, r1);
    if (d0 <= 10) goto label_0x3f9504;

label_0x3f94f4: ;
    if (!0) goto label_0x3f9708;
    r10 = DYMsg(0, @selector(removeAllAnimations));
    r11 = DYMsg(0, @selector(setHidden:), 1);
    goto label_0x3f9708;

label_0x3f9504: ;
    if (0) goto label_0x3f959c;
    r12 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    r13 = DYMsg(r12, @selector(setName:), @"di_home_live_pulse");
    r14 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r15 = DYMsg(r14, @selector(CGColor));
    r16 = DYMsg(r12, @selector(setFillColor:), r15);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r15, v3, v4, v5);
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = DYMsg(r12, @selector(setStrokeColor:), r18);
    r20 = DYMsg(r12, @selector(setLineWidth:), r18);
    r21 = DYMsg(arg0, @selector(insertSublayer:atIndex:), r12, 0);
    r22 = DYMsg(r12, @selector(setHidden:), 0);
    r23 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r24 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r25 = DYMsg(r12, @selector(setFrame:), CGRectMake(2, 0.0, 0.403922, 0.85));
    r26 = DYMsg(r12, @selector(bounds));
    r27 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), 1);
    r28 = DYMsg(r27, @selector(CGPath));
    r29 = DYMsg(r12, @selector(setPath:), r28);
    r30 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r31 = DYMsg(r12, @selector(animationForKey:), @"di_live_diffuse");
    if (r31) goto label_0x3f9708;
    r32 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.scale");
    r33 = DYMsg(r32, @selector(setFromValue:), @(1.0));
    r34 = DYMsg(r32, @selector(setToValue:), @(1.24));
    r35 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"opacity");
    r36 = DYMsg(r35, @selector(setFromValue:), @(0.72));
    r37 = DYMsg(r35, @selector(setToValue:), @(0.0));
    r38 = DYMsg(objc_getClass("CAAnimationGroup"), @selector(animation));
    r39 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 2);
    r40 = DYMsg(r38, @selector(setAnimations:), r39);
    r41 = DYMsg(r38, @selector(setDuration:), r39);
    r42 = DYMsg(r38, @selector(setRepeatCount:), r39);
    r43 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseOut));
    r44 = DYMsg(r38, @selector(setTimingFunction:), r43);
    r45 = DYMsg(r38, @selector(setRemovedOnCompletion:), 0);
    r46 = DYMsg(r12, @selector(addAnimation:forKey:), r38, @"di_live_diffuse");
    if (stack_chk_guard != kCAMediaTimingFunctionEaseOut) goto label_0x3f9720;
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
    r1 = DYMsg(*(arg0 + 0x38), @selector(image));
    if (!r1) goto label_0x3f9798;
    r2 = DYMsg(*(arg0 + 0x38), @selector(image));
    if (r2 == arg0[0x20]) goto label_0x3f97a0;
    goto label_0x3f9824;
    r3 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x38), 0x88beee, arg2, arg3);
    r4 = DYMsg(r3, @selector(isEqualToString:), arg0[0x28]);
    if (!r4) goto label_0x3f9824;
    r5 = DYMsg(objc_getClass("DIInsHomeImageLoader"), @selector(shared));
    r6 = DYMsg(r5, @selector(loadURLs:index:completion:), arg0[0x30], 0, &local_0x8);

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
    r1 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x20), 0x88beee, arg2, arg3);
    r2 = DYMsg(r1, @selector(isEqualToString:), arg2);
    if (!r2) goto label_0x3f989c;
    r3 = DYMsg(*(arg0 + 0x20), @selector(setImage:), arg1);
    return arg1;

label_0x3f989c: ;
    return (DYVal)DYVal();
}

// [0x3f98ac..0x3f98f0] // GlobalBlock struct @ 0x74b848
DYVal __global_block_invoke_0x3f98ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(NSSelectorFromString, @"setImageWithURLArray:placeholder:", arg1, arg2, arg3);
    g_data_0x88fb78 = r1;
    r2 = DYCallSDK(NSSelectorFromString, @"bd_setImageWithURL:placeholder:", arg1, arg2, arg3);
    g_data_0x88fb80 = r2;
    r3 = DYCallSDK(NSSelectorFromString, @"bd_cancelImageLoad", arg1, arg2, arg3);
    g_data_0x88fb88 = r3;
    return r3;
}

// [0x3fa8b0..0x3faa10] // Refs: DIInsHomeFeedStore, NSIndexPath
DYVal hook_or_fn_0x3fa8b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v2;
    r1 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r2 = DYMsg(r1, @selector(syncFriendsFromSkylightAndFollowing));
    r3 = DYMsg(r1, @selector(nativeSkylightAddBtn));
    if (!r3) goto label_0x3fa914;
    r4 = DYMsg(r3, @selector(isEnabled));
    if (!r4) goto label_0x3fa914;
    r5 = DYMsg(r3, @selector(sendActionsForControlEvents:), 64);
    goto label_0x3fa9fc;
    if (arg1 != 1) goto label_0x3faa0c;
    r6 = DYCallSDK(objc_begin_catch, r5, arg1, 64, arg3);
    r7 = DYCallSDK(objc_end_catch, r6, arg1, 64, arg3);

label_0x3fa914: ;
    r8 = DYMsg(r1, @selector(dailyPublishBizVM));
    r9 = DYCallSDK(NSSelectorFromString, @"invokeSelectAction");
    if (!r8) goto label_0x3fa958;
    r10 = DYCallSDK(objc_opt_respondsToSelector, r8, r9);
    if (!(r10 & 1)) goto label_0x3fa958;
    r11 = DYMsg(r8, r9, v2);
    goto label_0x3fa9f8;
    if (r9 != 1) goto label_0x3faa0c;
    r12 = DYCallSDK(objc_begin_catch, r11, r9);
    r13 = DYCallSDK(objc_end_catch, r12, r9);

label_0x3fa958: ;
    r14 = DYMsg(r1, @selector(nativeSkylightCV));
    if (!r14) goto label_0x3fa9e8;
    r15 = DYMsg(r14, @selector(delegate));
    r16 = DYCallSDK(objc_opt_respondsToSelector, r15, @selector(collectionView:didSelectItemAtIndexPath:));
    if (!(r16 & 1)) goto label_0x3fa9e8;
    r17 = DYMsg(r14, @selector(delegate));
    r18 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForItem:inSection:), 0, 0);
    r19 = DYMsg(r17, @selector(collectionView:didSelectItemAtIndexPath:), r14, r18);
    goto label_0x3fa9f4;
    if (@selector(collectionView:didSelectItemAtIndexPath:) != 1) goto label_0x3faa0c;
    r20 = DYCallSDK(objc_begin_catch, r17, @selector(collectionView:didSelectItemAtIndexPath:), r14, r18);
    r21 = DYCallSDK(objc_end_catch, r20, @selector(collectionView:didSelectItemAtIndexPath:), r14, r18);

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
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3fabe8;

label_0x3faa38: ;
    if (0 == 2) goto label_0x3fabe8;
    r2 = DYMsg(@[@"AWERouter", @"TTKRouter"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r2) goto label_0x3fabd4;

label_0x3faa64: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3faa80;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"AWERouter", @"TTKRouter"]);
    if (!DYCallSDK(NSClassFromString, (*DYVal(v8))[0])) goto label_0x3fabb4;
    r4 = DYCallSDK(NSSelectorFromString, @"canOpenURLString:");
    r5 = DYMsg(@[@"transferToURLString:", @"openURLString:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r5) goto label_0x3fabb4;

label_0x3faabc: ;

label_0x3faac0: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x3faad8;
    r6 = DYCallSDK(objc_enumerationMutation, @[@"transferToURLString:", @"openURLString:"]);

label_0x3faad8: ;
    r7 = DYCallSDK(NSSelectorFromString, v8[0]);
    r8 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r7);
    if (!(r8 & 1)) goto label_0x3fab58;
    if (0) goto label_0x3fab0c;
    r9 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r4);
    if (!(r9 & 1)) goto label_0x3fab0c;
    r10 = DYMsg(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r4, arg0);
    if (!(r10 & 1)) goto label_0x3fab58;
    r11 = DYMsg(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), @selector(methodSignatureForSelector:), r7);
    if (!r11) goto label_0x3fab64;
    r12 = DYMsg(r11, @selector(methodReturnType));
    if (!r12) goto label_0x3fab64;
    if ((*DYVal(r12)) == 0x63) goto label_0x3fab44;
    if ((*DYVal(r12)) != 0x42) goto label_0x3fab64;
    r13 = DYMsg(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r7, arg0);
    if ((r13 & 1)) goto label_0x3fabe0;
    if ((0 + 1) < r5) goto label_0x3faac0;
    goto label_0x3fab9c;
    r14 = DYMsg(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r13, arg0);
    goto label_0x3fabdc;
    if (r13 != 1) goto label_0x3fac08;
    r15 = DYCallSDK(objc_begin_catch, r14, r13, arg0);
    r16 = DYCallSDK(objc_end_catch, r15, r13, arg0);
    goto label_0x3fab0c;
    goto label_0x3fab88;

label_0x3fab88: ;
    if (w1 != 1) goto label_0x3fac08;
    r17 = DYCallSDK(objc_begin_catch);
    r18 = DYCallSDK(objc_end_catch, r17);
    goto label_0x3fab58;
    r19 = DYMsg(@[@"transferToURLString:", @"openURLString:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r19) goto label_0x3faabc;
    if ((0 + 1) < r2) goto label_0x3faa68;
    r20 = DYMsg(@[@"AWERouter", @"TTKRouter"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r20) goto label_0x3faa64;

label_0x3fabd4: ;
    goto label_0x3faa38;

label_0x3fabe0: ;
    goto label_0x3fabec;

label_0x3fabe8: ;
    if (stack_chk_guard != v8) goto label_0x3fac04;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeStoryTrayView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3f99dc;
    r2 = DYMsg(objc_getClass("UICollectionViewFlowLayout"), @selector(new));
    r3 = DYMsg(r2, @selector(setScrollDirection:), 1);
    r4 = DYMsg(r2, @selector(setItemSize:), 1);
    r5 = DYMsg(r2, @selector(setMinimumLineSpacing:), 1);
    r6 = DYMsg(r2, @selector(setSectionInset:), 1);
    r7 = DYMsg(r1, @selector(bounds));
    r8 = DYMsg(DYMsg(objc_getClass("UICollectionView"), @selector(alloc)), @selector(initWithFrame:collectionViewLayout:), r2, v3);
    ((DIInsHomeStoryTrayView *)(id)DYVal(r1))->_cv = r8;
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(((DIInsHomeStoryTrayView *)(id)DYVal(r1))->_cv, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(((DIInsHomeStoryTrayView *)(id)DYVal(r1))->_cv, @selector(setShowsHorizontalScrollIndicator:), 0);
    r12 = DYMsg(((DIInsHomeStoryTrayView *)(id)DYVal(r1))->_cv, @selector(setDelaysContentTouches:), 0);
    r13 = DYMsg(((DIInsHomeStoryTrayView *)(id)DYVal(r1))->_cv, @selector(setCanCancelContentTouches:), 1);
    r14 = DYMsg(((DIInsHomeStoryTrayView *)(id)DYVal(r1))->_cv, @selector(setDataSource:), r1);
    r15 = DYMsg(((DIInsHomeStoryTrayView *)(id)DYVal(r1))->_cv, @selector(setDelegate:), r1);
    r16 = DYMsg(objc_getClass("DIInsHomeStoryCell"), @selector(class));
    r17 = DYMsg(((DIInsHomeStoryTrayView *)(id)DYVal(r1))->_cv, @selector(registerClass:forCellWithReuseIdentifier:), r16, @"story");
    r18 = DYMsg(r1, @selector(addSubview:), ((DIInsHomeStoryTrayView *)(id)DYVal(r1))->_cv);

label_0x3f99dc: ;
    return r1;
}

// [0x3f99e8..0x3f9a3c]
- (void)reloadWithAuthors:(id)authors {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(setAuthors:), ((authors == 0) ? DYVal(NSArray0__struct ) : DYVal(authors)));
    r2 = hook_or_fn_0x3f5004(self, ((authors == 0) ? DYVal(NSArray0__struct ) : DYVal(authors)));
    r3 = hook_or_fn_0x3f5c30(r2, ((authors == 0) ? DYVal(NSArray0__struct ) : DYVal(authors)));
    r4 = DYMsg(self, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(self, @selector(cv));
    r6 = DYMsg(r5, @selector(reloadData));
    return;
}

// [0x3f9a3c..0x3f9a88]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeStoryTrayView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(cv));
    r4 = DYMsg(r3, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    return;
}

// [0x3f9a88..0x3f9ab4]
- (NSInteger)collectionView:(id)collectionView numberOfItemsInSection:(NSInteger)numberOfItemsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(authors));
    r2 = DYMsg(r1, @selector(count));
    return r2;
}

// [0x3f9ab4..0x3f9bfc]
- (id)collectionView:(id)collectionView cellForItemAtIndexPath:(id)cellForItemAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x40, local_0x48, local_0x8;
    DYVal v30;
    r1 = DYMsg(collectionView, @selector(dequeueReusableCellWithReuseIdentifier:forIndexPath:), @"story", cellForItemAtIndexPath);
    r2 = DYMsg(cellForItemAtIndexPath, @selector(item));
    r3 = DYMsg(self, @selector(authors));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x3f9bcc;
    r5 = DYMsg(self, @selector(authors));
    r6 = DYMsg(cellForItemAtIndexPath, @selector(item));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = hook_or_fn_0x3f5004(self, v30, r6, cellForItemAtIndexPath);
    r9 = DYMsg(r1, @selector(configureWithAuthor:dark:), r7, r8);
    r10 = DYMsg(r1, @selector(setOnSelfAddDailyTap:), __global_block_0x3fae78);
    *&local_0x48 = /* weak */ self;
    *&local_0x40 = /* weak */ r1;
    r11 = DYMsg(r1, @selector(setOnCellTap:), &local_0x8);
    goto label_0x3f9bd4;
    r12 = DYMsg(r1, @selector(setOnCellTap:), 0);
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
    r1 = DYCallSDK(CFAbsoluteTimeGetCurrent, fromCell, openStoryAuthor, fromCell);
    r2 = DYMsg(openStoryAuthor, @selector(uid));
    r3 = DYMsg(openStoryAuthor, @selector(secUID));
    r4 = DYMsg(openStoryAuthor, @selector(name));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@|%@");
    r6 = DYMsg(r5, @selector(isEqualToString:), g_data_0x88fa68);
    if (!r6) goto label_0x3f9ce8;
    if ((d8 - openStoryAuthor) > 0.28) goto label_0x3fa674;

label_0x3f9ce8: ;
    g_data_0x88fa60 = d8;
    g_data_0x88fa68 = r5;
    r7 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r8 = DYMsg(r7, @selector(impactOccurred));
    r9 = DYMsg(openStoryAuthor, @selector(isSelf));
    if (!r9) goto label_0x3f9d28;
    r10 = hook_or_fn_0x3fa8b0(r9, 0);
    goto label_0x3fa674;

label_0x3f9d28: ;
    r11 = DYMsg(openStoryAuthor, @selector(uid));
    r12 = DYMsg(openStoryAuthor, @selector(secUID));
    r13 = DYMsg(openStoryAuthor, @selector(liveRoomID));
    r14 = DYMsg(openStoryAuthor, @selector(rawUserObj));
    r15 = DYMsg(r11, @selector(length));
    if (r15) goto label_0x3f9d84;
    r16 = DYMsg(r12, @selector(length));
    if (!r16) goto label_0x3f9d94;
    r17 = DYMsg(openStoryAuthor, @selector(isLiving));
    if (!r17) goto label_0x3fa1c8;
    r18 = DYMsg(r13, @selector(length));
    if (r18) goto label_0x3fa1c8;
    r19 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r20 = DYMsg(r19, @selector(skylightFriends));
    r21 = DYMsg(r19, @selector(followingFriends));
    r22 = DYMsg(r19, @selector(concernAuthors));
    r23 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x88), 3);
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x338, 16);
    if (!r24) goto label_0x3fa1b4;

label_0x3f9e4c: ;

label_0x3f9e50: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3f9e68;
    r25 = DYCallSDK(objc_enumerationMutation, r23);

label_0x3f9e68: ;
    r26 = DYMsg(v8[v10], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x2b8, 16);
    if (!r26) goto label_0x3fa170;

label_0x3f9e9c: ;

label_0x3f9ea0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3f9eb0;
    r27 = DYCallSDK(objc_enumerationMutation, v8[v10]);

label_0x3f9eb0: ;
    r28 = DYMsg(r11, @selector(length));
    if (!r28) goto label_0x3f9ee8;
    r29 = DYMsg(v8[0], @selector(uid));
    r30 = DYMsg(r29, @selector(isEqualToString:), r11);
    if (!r30) goto label_0x3f9ee8;
    goto label_0x3fa028;

label_0x3f9ee8: ;
    r31 = DYMsg(openStoryAuthor, @selector(name));
    r32 = DYMsg(r31, @selector(length));
    if (!r32) goto label_0x3f9f54;
    r33 = DYMsg(v8[0], @selector(name));
    r34 = DYMsg(r33, @selector(length));
    if (!r34) goto label_0x3f9f64;
    r35 = DYMsg(v8[0], @selector(name));
    r36 = DYMsg(openStoryAuthor, @selector(name));
    r37 = DYMsg(r35, @selector(isEqualToString:), r36);
    if (!(r37 & 1)) goto label_0x3f9f6c;
    goto label_0x3f9ff8;
    if (!r28) goto label_0x3fa14c;
    goto label_0x3fa14c;

label_0x3f9f64: ;
    goto label_0x3fa004;

label_0x3f9f6c: ;
    r38 = DYMsg(v8[0], @selector(name));
    r39 = DYMsg(openStoryAuthor, @selector(name));
    r40 = DYMsg(r38, @selector(hasPrefix:), r39);
    if (!(r40 & 1)) goto label_0x3f9fac;
    goto label_0x3f9fec;

label_0x3f9fac: ;
    r41 = DYMsg(openStoryAuthor, @selector(name));
    r42 = DYMsg(v8[0], @selector(name));
    r43 = DYMsg(r41, @selector(hasPrefix:), r42);
    if (!r28) goto label_0x3fa020;
    if ((r43 & 1)) goto label_0x3fa028;
    goto label_0x3fa14c;

label_0x3fa020: ;
    if (!r43) goto label_0x3fa14c;
    r44 = DYMsg(r11, @selector(length));
    if (r44) goto label_0x3fa06c;
    r45 = DYMsg(v8[0], @selector(uid));
    r46 = DYMsg(r45, @selector(length));
    if (!r46) goto label_0x3fa068;
    r47 = DYMsg(v8[0], @selector(uid));

label_0x3fa068: ;
    r48 = DYMsg(r12, @selector(length));
    if (r48) goto label_0x3fa0b4;
    r49 = DYMsg(v8[0], @selector(secUID));
    r50 = DYMsg(r49, @selector(length));
    if (!r50) goto label_0x3fa0b0;
    r51 = DYMsg(v8[0], @selector(secUID));

label_0x3fa0b0: ;
    r52 = DYMsg(r13, @selector(length));
    if (r52) goto label_0x3fa0f8;
    r53 = DYMsg(v8[0], @selector(liveRoomID));
    r54 = DYMsg(r53, @selector(length));
    if (!r54) goto label_0x3fa0f4;
    r55 = DYMsg(v8[0], @selector(liveRoomID));

label_0x3fa0f4: ;

label_0x3fa0f8: ;
    if (r14) goto label_0x3fa130;
    r56 = DYMsg(v8[0], @selector(rawUserObj));
    if (!r56) goto label_0x3fa12c;
    r57 = DYMsg(v8[0], @selector(rawUserObj));
    goto label_0x3fa130;

label_0x3fa12c: ;

label_0x3fa130: ;
    r58 = DYMsg(r47, @selector(length));
    if (!r58) goto label_0x3fa14c;
    r59 = DYMsg(openStoryAuthor, @selector(isLiving));
    if (!r59) goto label_0x3fa170;
    r60 = DYMsg(r55, @selector(length));
    if (r60) goto label_0x3fa170;

label_0x3fa14c: ;
    if ((0 + 1) < r26) goto label_0x3f9ea0;
    r61 = DYMsg(v8[v10], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x2b8, 16);
    if (r61) goto label_0x3f9e9c;
    r62 = DYMsg(r47, @selector(length));
    if (!r62) goto label_0x3fa190;
    r63 = DYMsg(openStoryAuthor, @selector(isLiving));
    if (!r63) goto label_0x3fa1b8;
    r64 = DYMsg(r55, @selector(length));
    if (r64) goto label_0x3fa1b8;

label_0x3fa190: ;
    if ((v10 + 1) < r24) goto label_0x3f9e50;
    r65 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x338, 16);
    if (r65) goto label_0x3f9e4c;
    goto label_0x3fa1b8;

label_0x3fa1b4: ;

label_0x3fa1b8: ;
    r66 = DYMsg(r47, @selector(length));
    if (r66) goto label_0x3fa4a0;
    r67 = DYMsg(r51, @selector(length));
    if (r67) goto label_0x3fa4a0;
    r68 = DYMsg(openStoryAuthor, @selector(name));
    r69 = DYMsg(r68, @selector(length));
    if (!r69) goto label_0x3fa4a0;
    r70 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r71 = DYMsg(r70, @selector(arrayForKey:), @"tkks.msg.cachedDaily.v1");
    r72 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r73 = DYCallSDK(objc_opt_isKindOfClass, r71, r72, @"tkks.msg.cachedDaily.v1");
    if (!(r73 & 1)) goto label_0x3fa49c;
    r74 = DYMsg(r71, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x238, 16);
    if (!r74) goto label_0x3fa490;

label_0x3fa260: ;

label_0x3fa268: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3fa278;
    r75 = DYCallSDK(objc_enumerationMutation, r71);

label_0x3fa278: ;
    r76 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r77 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r76);
    if (!(r77 & 1)) goto label_0x3fa424;
    r78 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"displayName");
    r79 = DYMsg(objc_getClass("NSString"), @selector(class));
    r80 = DYCallSDK(objc_opt_isKindOfClass, r78, r79, @"displayName");
    if (!(r80 & 1)) goto label_0x3fa2dc;
    r81 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"displayName");
    r82 = DYMsg(r81, @selector(length));
    if (!r82) goto label_0x3fa41c;
    r83 = DYMsg(openStoryAuthor, @selector(name));
    r84 = DYMsg(r81, @selector(isEqualToString:), r83);
    if ((r84 & 1)) goto label_0x3fa334;
    r85 = DYMsg(openStoryAuthor, @selector(name));
    r86 = DYMsg(r81, @selector(hasPrefix:), r85);
    if (!(r86 & 1)) goto label_0x3fa430;

label_0x3fa338: ;
    r87 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r88 = DYMsg(objc_getClass("NSString"), @selector(class));
    r89 = DYCallSDK(objc_opt_isKindOfClass, r87, r88, @"uid");
    if (!(r89 & 1)) goto label_0x3fa37c;
    r90 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r91 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"secUid");
    r92 = DYMsg(objc_getClass("NSString"), @selector(class));
    r93 = DYCallSDK(objc_opt_isKindOfClass, r91, r92, @"secUid");
    if (!(r93 & 1)) goto label_0x3fa3d0;
    r94 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"secUid");
    r95 = DYMsg(r90, @selector(length));
    if (!r95) goto label_0x3fa3e8;
    r96 = DYMsg(r94, @selector(length));
    if (!r96) goto label_0x3fa3fc;
    r97 = DYMsg(r90, @selector(length));
    if (r97) goto label_0x3fa480;
    r98 = DYMsg(r94, @selector(length));
    if (r98) goto label_0x3fa488;

label_0x3fa418: ;
    if ((0 + 1) < r74) goto label_0x3fa268;
    goto label_0x3fa468;

label_0x3fa430: ;
    r99 = DYMsg(r55, @selector(name));
    r100 = DYMsg(r99, @selector(hasPrefix:), r81);
    if ((r100 & 1)) goto label_0x3fa338;
    goto label_0x3fa418;

label_0x3fa468: ;
    r101 = DYMsg(@selector(iconOnlyMode), @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x238, 16);
    if (r101) goto label_0x3fa260;
    goto label_0x3fa490;
    r102 = DYMsg(openStoryAuthor, @selector(isLiving));
    if (!r102) goto label_0x3fa620;
    r103 = DYMsg(r71, @selector(length));
    if (!r103) goto label_0x3fa4b8;
    r104 = DYMsg(r71, @selector(longLongValue));
    goto label_0x3fa4c8;

label_0x3fa4b8: ;
    r105 = hook_or_fn_0x3eb59c(v0, @"roomID");

label_0x3fa4c8: ;
    r106 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (v0 < 1) goto label_0x3fa54c;
    r107 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://webcast_room?room_id=%lld&user_id=%@&anchor_id=%@&enter_from_merge=homepage_follow");
    r108 = DYMsg(r106, @selector(addObject:), r107);
    r109 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://webcast_room?room_id=%lld&user_id=%@&anchor_id=%@");
    r110 = DYMsg(r106, @selector(addObject:), r109);
    r111 = DYMsg(r90, @selector(length));
    if (!r111) goto label_0x3fa5a4;
    r112 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://webcast_room?anchor_id=%@&user_id=%@&enter_from_merge=homepage_follow");
    r113 = DYMsg(r106, @selector(addObject:), r112);
    r114 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://webcast_room?anchor_id=%@&user_id=%@");
    r115 = DYMsg(r106, @selector(addObject:), r114);
    r116 = DYMsg(r106, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b8, 16);
    if (!r116) goto label_0x3fa5f4;

label_0x3fa5c0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3fa5d0;
    r117 = DYCallSDK(objc_enumerationMutation, r106);
    r118 = hook_or_fn_0x3faa10((*DYVal(v8))[0]);
    if ((r118 & 1)) goto label_0x3fa610;
    if ((0 + 1) < r116) goto label_0x3fa5c4;
    r119 = DYMsg(r106, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b8, 16);
    if (r119) goto label_0x3fa5c0;
    r120 = DYMsg(r90, @selector(length));
    if (r120) goto label_0x3fa608;
    r121 = DYMsg(r94, @selector(length));
    if (!r121) goto label_0x3fa61c;
    r122 = hook_or_fn_0x3fac0c(r90, r94, &local_0xb0, &local_0x1b8);
    goto label_0x3fa614;
    goto label_0x3fa664;

label_0x3fa620: ;
    r123 = DYMsg(openStoryAuthor, @selector(hasStoryRing));
    if (!r123) goto label_0x3fa650;
    if (v0) goto label_0x3fa640;
    r124 = DYMsg(r90, @selector(length));
    if (!r124) goto label_0x3fa650;

label_0x3fa640: ;
    r125 = hook_or_fn_0x44ba28(r90, fromCell);
    if ((r125 & 1)) goto label_0x3fa664;
    r126 = DYMsg(r90, @selector(length));
    if (r126) goto label_0x3fa660;
    r127 = DYMsg(r94, @selector(length));
    if (!r127) goto label_0x3fa698;
    r128 = hook_or_fn_0x3fac0c(r90, r94, fromCell);
    if (stack_chk_guard != v8) goto label_0x3fa78c;
    return;

label_0x3fa698: ;
    r129 = DYMsg(openStoryAuthor, @selector(name));
    r130 = DYMsg(r129, @selector(length));
    if (!r130) goto label_0x3fa664;
    r131 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_.~");
    r132 = DYMsg(openStoryAuthor, @selector(name));
    r133 = DYMsg(r132, @selector(stringByAddingPercentEncodingWithAllowedCharacters:), r131);
    if (!r133) goto label_0x3fa704;
    goto label_0x3fa71c;

label_0x3fa704: ;
    r134 = DYMsg(openStoryAuthor, @selector(name));
    r135 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://search?keyword=%@&enter_from=homepage_hot");
    r136 = hook_or_fn_0x3faa10(r135, @"snssdk1128://search?keyword=%@&enter_from=homepage_hot");
    if ((r136 & 1)) goto label_0x3fa77c;
    r137 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://search?keyword=%@&enter_from=homepage_hot");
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
    r1 = DYMsg(didSelectItemAtIndexPath, @selector(item));
    r2 = DYMsg(self, @selector(authors));
    r3 = DYMsg(r2, @selector(count));
    if (r1 >= r3) goto label_0x3fa828;
    r4 = DYMsg(self, @selector(authors));
    r5 = DYMsg(didSelectItemAtIndexPath, @selector(item));
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(collectionView, @selector(cellForItemAtIndexPath:), didSelectItemAtIndexPath);
    r8 = DYMsg(self, @selector(openStoryAuthor:fromCell:), r6, r7);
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


@end
