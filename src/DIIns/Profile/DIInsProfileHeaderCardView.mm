// ============================================================================
//  DIInsProfileHeaderCardView.mm
//  Subsystem : DIIns / Profile
//  Hierarchy : DIInsProfileHeaderCardView : UIView
//  Layout    : Binary Class @ 0x8884c8 | Instance Size: 200 bytes
//  Members   : 26 ivars, 26 properties, 73 methods, 9 helper/hook funcs
//  Pref Keys : DYInsProfileAddFriendMode, DYInsProfileAvatarPlusMode, DYInsProfileCapsuleMode, DYInsProfileEditMode, DYInsProfileHideTopSearch, DYInsProfileStatsMode, DYInsStyleProfileNoteBubble, DYInsStyleProfileNoteLoc (+3 more)
//  Class Refs: AWERouter, AWEUserService, CABasicAnimation, CAGradientLayer, CAMediaTimingFunction, CAShapeLayer, CATransaction, DIInsIconicNoteBubbleView (+31 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x42cb80..0x42cbb8] // Refs: arg1
DYVal hook_or_fn_0x42cb80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!DYCallSDK(NSClassFromString, arg1)) goto label_0x42cba4;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, arg1), arg2, arg3);
    goto label_0x42cba8;

label_0x42cba4: ;
    return arg0;

label_0x42cba8: ;
    return (DYVal)DYVal();
}

// [0x42cbb8..0x42ce7c] // Refs: AWEUserService
DYVal hook_or_fn_0x42cbb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v2, w1;
    if (!arg0) goto label_0x42cc10;
    r1 = DYMsg(arg0, @selector(ownerVC));
    r2 = hook_or_fn_0x42c810(r1, @"userModel", arg2, arg3);
    if (!r2) goto label_0x42cc18;
    goto label_0x42cd40;

label_0x42cc10: ;
    goto label_0x42ce44;

label_0x42cc18: ;
    r3 = DYMsg(arg0, @selector(ownerVC));
    r4 = hook_or_fn_0x42c810(r3, @"user");
    if (!r4) goto label_0x42cc50;
    goto label_0x42cd38;

label_0x42cc50: ;
    r5 = DYMsg(arg0, @selector(ownerVC));
    r6 = hook_or_fn_0x42c810(r5, @"profileHeaderVC");
    r7 = hook_or_fn_0x42c810(r6, @"user");
    if (!r7) goto label_0x42cca0;
    goto label_0x42cd2c;

label_0x42cca0: ;
    r8 = DYMsg(arg0, @selector(headerVC));
    r9 = hook_or_fn_0x42c810(r8, @"user");
    if (!r9) goto label_0x42ccd8;
    goto label_0x42cd24;

label_0x42ccd8: ;
    r10 = DYMsg(arg0, @selector(ownerVC));
    r11 = hook_or_fn_0x42c810(r10, @"model");
    r12 = hook_or_fn_0x42c810(r11, @"author");
    if (!r12) goto label_0x42cd58;
    goto label_0x42ce40;
    r13 = DYMsg(arg0, @selector(isMine));
    if (!r13) goto label_0x42ce3c;
    r14 = DYCallSDK(NSSelectorFromString, @"sharedService", @"author");
    if (!DYCallSDK(NSClassFromString, @"AWEUserService")) goto label_0x42ce3c;
    r15 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEUserService"), r14);
    if (!(r15 & 1)) goto label_0x42ce3c;
    r16 = DYMsg(DYCallSDK(NSClassFromString, @"AWEUserService"), r14, v2);
    r17 = DYCallSDK(NSSelectorFromString, @"currentLoginUser", r14);
    if (!r16) goto label_0x42cdd8;
    r18 = DYCallSDK(objc_opt_respondsToSelector, r16, r17);
    if (!(r18 & 1)) goto label_0x42cdd8;
    r19 = DYMsg(r16, r17, v2);
    if (!r19) goto label_0x42cdd8;
    goto label_0x42ce40;

label_0x42cdd8: ;
    r20 = hook_or_fn_0x42c810(r16, @"serviceImp");
    if (!r20) goto label_0x42ce28;
    r21 = DYCallSDK(objc_opt_respondsToSelector, r20, r17);
    if (!(r21 & 1)) goto label_0x42ce28;
    r22 = DYMsg(r20, r17, v2);
    if (!r22) goto label_0x42ce20;
    goto label_0x42ce30;

label_0x42ce28: ;
    if (!(1 & 1)) goto label_0x42ce40;

label_0x42ce3c: ;
    return 0;
    goto label_0x42ce64;
    goto label_0x42ce64;
    goto label_0x42ce64;
    goto label_0x42ce64;

label_0x42ce64: ;
    if (w1 != 1) goto label_0x42ce78;
    r23 = DYCallSDK(objc_begin_catch);
    r24 = DYCallSDK(objc_end_catch, r23);
    goto label_0x42ce3c;

label_0x42ce78: ;
    r25 = __Unwind_Resume();

label_0x42cd24: ;
label_0x42cd2c: ;
label_0x42cd38: ;
label_0x42cd40: ;
label_0x42cd58: ;
label_0x42ce20: ;
label_0x42ce30: ;
label_0x42ce40: ;
label_0x42ce44: ;
    return (DYVal)DYVal();
}

// [0x42ce7c..0x42ce88] // Keys: DYInsProfileHideTopSearch
DYVal hook_or_fn_0x42ce7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsProfileHideTopSearch", arg1, arg2, arg3);
}

// [0x42ce88..0x42d02c] // Refs: NSString
DYVal hook_or_fn_0x42ce88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v30;
    r1 = hook_or_fn_0x42c810(arg1, @"userID", v30, arg3);
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x42cf58;
    r4 = DYMsg(r1, @selector(length));
    if (!r4) goto label_0x42cf58;
    r5 = DYMsg(arg0, @selector(boundUserID));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x42cf4c;
    r7 = DYMsg(arg0, @selector(boundUserID));
    r8 = DYMsg(r7, @selector(isEqualToString:), r1);
    if ((r8 & 1)) goto label_0x42cf50;
    r9 = DYMsg(arg0, @selector(setCapturedDouyinID:), 0);
    r10 = DYMsg(arg0, @selector(setCapturedAvatarImage:), 0);
    r11 = DYMsg(arg0, @selector(setFetchedAvatarURL:), 0);
    r12 = DYMsg(arg0, @selector(setStoryRingCtrl:), 0);
    r13 = DYMsg(arg0, @selector(setLiveCtrl:), 0);
    r14 = DYMsg(arg0, @selector(setDesiredHeaderHeight:), 0);
    r15 = DYMsg(arg0, @selector(setLastReportedHeaderHeight:), 0);
    goto label_0x42cf50;
    r16 = DYMsg(arg0, @selector(setBoundUserID:), r1);

label_0x42cf58: ;
    r17 = DYMsg(arg0, @selector(capturedDouyinID));
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x42cf8c;
    r19 = DYMsg(arg0, @selector(capturedDouyinID));
    goto label_0x42d014;

label_0x42cf8c: ;
    r20 = hook_or_fn_0x42c810(arg1, @"uniqueID");
    r21 = DYMsg(objc_getClass("NSString"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21);
    if (!(r22 & 1)) goto label_0x42cfc8;
    r23 = DYMsg(r20, @selector(length));
    if (!r23) goto label_0x42cfc8;
    goto label_0x42d010;

label_0x42cfc8: ;
    r24 = hook_or_fn_0x42c810(arg1, @"shortID");
    r25 = DYMsg(objc_getClass("NSString"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r24, r25);
    if (!(r26 & 1)) goto label_0x42d004;
    r27 = DYMsg(r24, @selector(length));
    if (!r27) goto label_0x42d004;
    goto label_0x42d00c;

label_0x42d004: ;
    return @"";

label_0x42cf4c: ;
label_0x42cf50: ;
label_0x42d00c: ;
label_0x42d010: ;
label_0x42d014: ;
    return (DYVal)DYVal();
}

// [0x432088..0x4320dc]
DYVal hook_or_fn_0x432088(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!arg1) goto label_0x4320cc;
    r1 = DYMsg(*(arg0 + 0x20), @selector(bridge));
    r2 = DYMsg(*(arg0 + 0x20), @selector(refreshWithBridge:), r1);
    goto label_0x4320d0;

label_0x4320cc: ;
    r3 = DYMsg(v0, @selector(playNotePublishedAnimation));

label_0x4320d0: ;
    return *(arg0 + 0x20);
}

// [0x4320dc..0x432468] // Refs: NSArray, NSString, NSURL, NSURLSession
DYVal hook_or_fn_0x4320dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x100, local_0x148, local_0x1c8, local_0x48, local_0x78, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8, v9;
    if (!arg0) goto label_0x432354;
    r1 = DYMsg(@[@"avatarLarger", @"avatar300", @"avatarLarge", @"avatarMedium", @"avatarThumb"], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xe8), 16);
    if (!r1) goto label_0x432354;

label_0x432158: ;

label_0x43215c: ;
    if ((*DYVal(v8)) == (*DYVal(r1))) goto label_0x432174;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"avatarLarger", @"avatar300", @"avatarLarge", @"avatarMedium", @"avatarThumb"]);

label_0x432174: ;
    r3 = hook_or_fn_0x42c810(arg0, v8[0]);
    if (!r3) goto label_0x432324;
    r4 = DYMsg(@[@"URLList", @"originURLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x1c8, 16);
    if (!r4) goto label_0x43231c;

label_0x4321d0: ;

label_0x4321d4: ;
    if ((*DYVal(v8)) == (*DYVal(r4))) goto label_0x4321ec;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"URLList", @"originURLList", @"urlList"]);

label_0x4321ec: ;
    r6 = hook_or_fn_0x42c810(r3, v8[0]);
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7);
    if (!(r8 & 1)) goto label_0x4322d0;
    r9 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x148, 16);
    if (!r9) goto label_0x4322c8;

label_0x432238: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x432248;
    r10 = DYCallSDK(objc_enumerationMutation, r6);

label_0x432248: ;
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r11);
    if ((r12 & 1)) goto label_0x432294;
    r13 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r13);
    if (!(r14 & 1)) goto label_0x432290;
    r15 = DYMsg(v8[0], @selector(absoluteString));
    goto label_0x432298;

label_0x432290: ;
    r16 = DYMsg(0, @selector(length));
    if (!r16) goto label_0x4322ac;
    r17 = DYMsg(0, @selector(hasPrefix:), @"http");
    if (r17) goto label_0x4322d8;
    if ((0 + 1) < r9) goto label_0x43223c;
    r18 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x148, 16);
    if (r18) goto label_0x432238;

label_0x4322c8: ;
    goto label_0x4322dc;

label_0x4322d0: ;
    goto label_0x4322e4;
    r19 = DYMsg(0, @selector(length));
    if (!(r19 == 0)) goto label_0x43231c;
    if ((0 + 1) < r4) goto label_0x4321d4;
    r20 = DYMsg(@[@"URLList", @"originURLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x1c8, 16);
    if (r20) goto label_0x4321d0;
    r21 = DYMsg(0, @selector(length));
    if (r21) goto label_0x43235c;
    if ((v9 + 1) < r20) goto label_0x43215c;
    r22 = DYMsg(@[@"avatarLarger", @"avatar300", @"avatarLarge", @"avatarMedium", @"avatarThumb"], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xe8), 16);
    if (r22) goto label_0x432158;
    goto label_0x432360;

label_0x432354: ;
    goto label_0x432360;

label_0x432360: ;
    r23 = DYMsg(0, @selector(length));
    if (!r23) goto label_0x432418;
    r24 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), 0);
    if (!r24) goto label_0x432418;
    *&local_0x78 = /* weak */ arg2;
    r25 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r26 = DYMsg(r25, @selector(dataTaskWithURL:completionHandler:), r24, &local_0x48);
    r27 = DYMsg(r26, @selector(resume));
    goto label_0x432420;

label_0x432418: ;
    r28 = hook_or_fn_0x432468();
    if (stack_chk_guard != v8) goto label_0x432444;
    return arg0;

label_0x432444: ;
    goto label_0x432458;
    goto label_0x432464;
    r29 = __Unwind_Resume(&local_0x78);

label_0x43223c: ;
label_0x432294: ;
label_0x432298: ;
label_0x4322ac: ;
label_0x4322d8: ;
label_0x4322dc: ;
label_0x4322e4: ;
label_0x43231c: ;
label_0x432324: ;
label_0x43235c: ;
label_0x432420: ;
label_0x432458: ;
label_0x432464: ;
    return (DYVal)DYVal();
}

// [0x432468..0x432554] // Refs: DIProfImageSaveProxy, UIApplication
DYVal hook_or_fn_0x432468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x4324fc;
    r1 = DYMsg(objc_getClass("DIProfImageSaveProxy"), @selector(new));
    if (arg1) goto label_0x4324c4;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(keyWindow));
    r4 = DYMsg(r1, @selector(setWindow:), r3);
    if (arg1) goto label_0x4324d8;

label_0x4324d8: ;
    r5 = DYCallSDK(objc_setAssociatedObject, r1, @selector(image:didFinishSavingWithError:contextInfo:), r1, 1);
    r6 = DYCallSDK(UIImageWriteToSavedPhotosAlbum, arg0, r1, @selector(image:didFinishSavingWithError:contextInfo:), 0);
    goto label_0x43253c;

label_0x4324fc: ;
    if (arg1) goto label_0x432528;
    r7 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r8 = DYMsg(r7, @selector(keyWindow));

label_0x432528: ;
    r9 = hook_or_fn_0x42711c(r8, @"头像尚未加载完成");
    if (!arg1) goto label_0x43254c;
    return arg0;
    goto label_0x4324f4;

label_0x4324c4: ;
label_0x4324f4: ;
label_0x43253c: ;
label_0x43254c: ;
    return (DYVal)DYVal();
}

// [0x432554..0x432600] // Refs: UIImage
DYVal hook_or_fn_0x432554(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    if (arg3) goto label_0x432598;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x432598;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    goto label_0x43259c;

label_0x432598: ;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return arg1;

label_0x43259c: ;
    return (DYVal)DYVal();
}

// [0x432600..0x432670] // Refs: UIApplication
DYVal hook_or_fn_0x432600(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (arg0[0x20]) goto label_0x43261c;
    if (*(arg0 + 0x30)) goto label_0x432650;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(keyWindow));
    r3 = hook_or_fn_0x432468(arg0[0x28], r2, arg2, arg3);
    if (*(arg0 + 0x30)) goto label_0x432664;

label_0x432664: ;
    return *(arg0 + 0x30);

label_0x43261c: ;
label_0x432650: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsProfileHeaderCardView

@implementation DIInsProfileHeaderCardView

// [0x42d02c..0x42d6b8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117;
    DYVal local_0x10, local_0x18;
    DYVal v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsProfileHeaderCardView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x42d6ac;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x42b190);
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r5 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarOuterRing = r5;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r7 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarOuterRing, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarOuterRing, @selector(setUserInteractionEnabled:), 0);
    r9 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarOuterRing, @selector(setHidden:), 1);
    r10 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarRingGradLayer = r10;
    r11 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarRingGradLayer, @selector(setStartPoint:), 1);
    r12 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarRingGradLayer, @selector(setEndPoint:), 1);
    r13 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarRingMaskLayer = r13;
    r14 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r15 = DYMsg(r14, @selector(CGColor));
    r16 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarRingMaskLayer, @selector(setFillColor:), r15);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarRingMaskLayer, @selector(setStrokeColor:), r18);
    r20 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarRingMaskLayer, @selector(setLineWidth:), r18);
    r21 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarRingGradLayer, @selector(setMask:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarRingMaskLayer);
    r22 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarOuterRing, @selector(layer));
    r23 = DYMsg(r22, @selector(addSublayer:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarRingGradLayer);
    r24 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarOuterRing);
    r25 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarButton = r25;
    r26 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarButton, @selector(addTarget:action:forControlEvents:), r1, @selector(handleAvatarTap), 64);
    r27 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleAvatarLongPress:));
    r28 = DYMsg(r27, @selector(setMinimumPressDuration:), r1);
    r29 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarButton, @selector(addGestureRecognizer:), r27);
    r30 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarButton);
    r31 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarImageView = r31;
    r32 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarImageView, @selector(setContentMode:), 2);
    r33 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarImageView, @selector(setClipsToBounds:), 1);
    r34 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarImageView, @selector(layer));
    r35 = DYMsg(r34, @selector(setCornerRadius:), 43);
    r36 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarImageView, @selector(layer));
    r37 = DYMsg(r36, @selector(setBorderWidth:), 0.5);
    r38 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(handleAvatarLongPress:), 64, v5);
    r39 = DYMsg(r38, @selector(CGColor));
    r40 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarImageView, @selector(layer));
    r41 = DYMsg(r40, @selector(setBorderColor:), r39);
    r42 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarImageView, @selector(setUserInteractionEnabled:), 0);
    r43 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarButton, @selector(addSubview:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarImageView);
    r44 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarPlusBadge = r44;
    r45 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarPlusBadge, @selector(layer));
    r46 = DYMsg(r45, @selector(setCornerRadius:), 15);
    r47 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarPlusBadge, @selector(layer));
    r48 = DYMsg(r47, @selector(setBorderWidth:), 4);
    r49 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarPlusBadge, @selector(addTarget:action:forControlEvents:), r1, @selector(handleAvatarPlusTap), 64);
    r50 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_avatarPlusBadge);
    r51 = DYMsg(DYMsg(objc_getClass("DIInsIconicNoteBubbleView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(4, 0.0627451, 0.0784314, 0.15));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteBubbleView = r51;
    r52 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleNoteTap));
    r53 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteBubbleView, @selector(addGestureRecognizer:), r52);
    r54 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteBubbleView);
    r55 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteMainLabel = r55;
    r56 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteBubbleView, @selector(handleNoteTap));
    r57 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteMainLabel, @selector(setFont:), r56);
    r58 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteMainLabel, @selector(setNumberOfLines:), 2);
    r59 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteMainLabel, @selector(setTextAlignment:), 1);
    r60 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteMainLabel, @selector(setLineBreakMode:), 4);
    r61 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteMainLabel, @selector(setUserInteractionEnabled:), 0);
    r62 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteBubbleView, @selector(addSubview:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteMainLabel);
    r63 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteSubLabel = r63;
    r64 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteMainLabel, @selector(handleNoteTap));
    r65 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteSubLabel, @selector(setFont:), r64);
    r66 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteSubLabel, @selector(setNumberOfLines:), 1);
    r67 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteSubLabel, @selector(setTextAlignment:), 1);
    r68 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteSubLabel, @selector(setLineBreakMode:), 4);
    r69 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteSubLabel, @selector(setUserInteractionEnabled:), 0);
    r70 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteBubbleView, @selector(addSubview:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteSubLabel);
    r71 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_nicknameLabel = r71;
    r72 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_noteSubLabel, @selector(handleNoteTap));
    r73 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_nicknameLabel, @selector(setFont:), r72);
    r74 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_nicknameLabel, @selector(setLineBreakMode:), 4);
    r75 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_nicknameLabel);
    r76 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 4);
    r77 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 4);
    r78 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 4);

label_0x42d44c: ;
    if (0 == 4) goto label_0x42d4ac;
    r79 = DYMsg(r1, @selector(makeStatColumnWithNum:sub:subText:), &local_0x18, &local_0x10, @"");
    r80 = DYMsg(r79, @selector(setTag:), 0);
    r81 = DYMsg(r1, @selector(addSubview:), r79);
    r82 = DYMsg(r76, @selector(addObject:), r79);
    r83 = DYMsg(r77, @selector(addObject:), r79);
    r84 = DYMsg(r78, @selector(addObject:), r79);
    goto label_0x42d44c;
    r85 = DYMsg(r76, @selector(copy));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_statButtons = r85;
    r86 = DYMsg(r77, @selector(copy));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_statNumLabels = r86;
    r87 = DYMsg(r78, @selector(copy));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_statSubLabels = r87;
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_activeStatSlotCount = 3;
    r88 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_bioLabel = r88;
    r89 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r79, &local_0x10);
    r90 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_bioLabel, @selector(setFont:), r89);
    r91 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_bioLabel, @selector(setNumberOfLines:), 3);
    r92 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_bioLabel, @selector(setLineBreakMode:), 4);
    r93 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_bioLabel);
    r94 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillBtn = r94;
    r95 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillBtn, @selector(layer));
    r96 = DYMsg(r95, @selector(setCornerRadius:), 12);
    r97 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillBtn, @selector(layer));
    r98 = DYMsg(r97, @selector(setBorderWidth:), 0.7);
    r99 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleCopyIDTap), 64);
    r100 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillBtn);
    r101 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillIcon = r101;
    r102 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillIcon, @selector(setContentMode:), 1);
    r103 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillIcon, @selector(setUserInteractionEnabled:), 0);
    r104 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillBtn, @selector(addSubview:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillIcon);
    r105 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillLabel = r105;
    r106 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillIcon, @selector(handleCopyIDTap));
    r107 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillLabel, @selector(setFont:), r106);
    r108 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillLabel, @selector(setUserInteractionEnabled:), 0);
    r109 = DYMsg(((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillBtn, @selector(addSubview:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_idPillLabel);
    r110 = DYMsg(r1, @selector(makeActionPillButton:), @selector(handlePrimaryTap));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_primaryBtn = r110;
    r111 = DYMsg(r1, @selector(makeActionPillButton:), @selector(handleSecondaryTap));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_secondaryBtn = r111;
    r112 = DYMsg(r1, @selector(makeActionPillButton:), @selector(handleDiscoverTap));
    ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_discoverBtn = r112;
    r113 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_primaryBtn);
    r114 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_secondaryBtn);
    r115 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileHeaderCardView *)(id)DYVal(r1))->_discoverBtn);
    r116 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r117 = DYMsg(r116, @selector(addObserver:selector:name:object:), r1, @selector(handleMyAvatarUpdated:), @"DIInsCurrentUserAvatarUpdated", 0);

label_0x42d6ac: ;
    return r1;

label_0x42d4ac: ;
    return (id)DYVal();
}

// [0x42d6b8..0x42d700]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsProfileHeaderCardView")), @selector(dealloc));
    return;
}

// [0x42d700..0x42d810]
- (id)makeStatColumnWithNum:(id *)num sub:(id *)sub subText:(id)subText {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r2 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), self, @selector(handleStatTap:), 64);
    r3 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r4 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self, @selector(handleStatTap:));
    r5 = DYMsg(r3, @selector(setFont:), r4);
    r6 = DYMsg(r3, @selector(setTextAlignment:), 0);
    r7 = DYMsg(r3, @selector(setLineBreakMode:), 4);
    r8 = DYMsg(r3, @selector(setUserInteractionEnabled:), 0);
    r9 = DYMsg(r1, @selector(addSubview:), r3);
    r10 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r11 = DYMsg(r10, @selector(setText:), subText);
    r12 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), subText, @selector(handleStatTap:));
    r13 = DYMsg(r10, @selector(setFont:), r12);
    r14 = DYMsg(r10, @selector(setTextAlignment:), 0);
    r15 = DYMsg(r10, @selector(setLineBreakMode:), 4);
    r16 = DYMsg(r10, @selector(setUserInteractionEnabled:), 0);
    r17 = DYMsg(r1, @selector(addSubview:), r10);
    *num = r3;
    *sub = r10;
    return r1;
}

// [0x42d810..0x42d8b8]
- (id)makeActionPillButton:(SEL)makeActionPillButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v3;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r2 = DYMsg(r1, @selector(layer));
    r3 = DYMsg(r2, @selector(setCornerRadius:), 8);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r6 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), DYVal(kCACornerCurveContinuous), v3);
    r7 = DYMsg(r1, @selector(titleLabel));
    r8 = DYMsg(r7, @selector(setFont:), r6);
    r9 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), self, makeActionPillButton, 64);
    return r1;
}

// [0x42d8b8..0x42d950]
- (void)handleMyAvatarUpdated:(id)handleMyAvatarUpdated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(bridge));
    r2 = DYMsg(r1, @selector(isMine));
    if (!r2) goto label_0x42d940;
    r3 = DYMsg(handleMyAvatarUpdated, @selector(object));
    r4 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, handleMyAvatarUpdated);
    if (!(r5 & 1)) goto label_0x42d944;
    r6 = DYMsg(handleMyAvatarUpdated, @selector(object));
    r7 = DYMsg(self, @selector(avatarImageView));
    r8 = DYMsg(r7, @selector(setImage:), r6);

label_0x42d944: ;
    return;

label_0x42d940: ;
    return;
}

// [0x42d950..0x42d9a8]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsProfileHeaderCardView")), @selector(traitCollectionDidChange:), traitCollectionDidChange);
    r2 = DYMsg(self, @selector(bridge));
    if (!r2) goto label_0x42d9a0;
    r3 = DYMsg(self, @selector(bridge));
    r4 = DYMsg(self, @selector(refreshWithBridge:), r3);

label_0x42d9a0: ;
    return;
}

// [0x42d9a8..0x42db00]
- (void)startGentleNoteFloatIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v0, v2;
    r1 = DYMsg(self, @selector(noteBubbleView));
    r2 = DYMsg(r1, @selector(isHidden));
    r3 = DYMsg(self, @selector(noteBubbleView));
    r4 = DYMsg(r3, @selector(layer));
    if (!r2) goto label_0x42da08;
    r5 = DYMsg(r4, @selector(removeAnimationForKey:), @"di_note_float");
    goto label_0x42daf0;

label_0x42da08: ;
    r6 = DYMsg(v0, @selector(animationForKey:), v2);
    if (!r6) goto label_0x42da2c;
    return;

label_0x42da2c: ;
    r7 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.translation.y");
    r8 = DYMsg(r7, @selector(setFromValue:), @(0.0));
    r9 = DYMsg(r7, @selector(setToValue:), @(-2.2));
    r10 = DYMsg(r7, @selector(setDuration:), @(-2.2));
    r11 = DYMsg(r7, @selector(setAutoreverses:), 1);
    r12 = DYMsg(r7, @selector(setRepeatCount:), 1);
    r13 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseInEaseOut));
    r14 = DYMsg(r7, @selector(setTimingFunction:), r13);
    r15 = DYMsg(r7, @selector(setRemovedOnCompletion:), 0);
    r16 = DYMsg(self, @selector(noteBubbleView));
    r17 = DYMsg(r16, @selector(layer));
    r18 = DYMsg(r17, @selector(addAnimation:forKey:), r7, @"di_note_float");
    return;

label_0x42daf0: ;
    return;
}

// [0x42db00..0x42db6c]
- (void)playNotePublishedAnimation {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(bridge));
    if (!r1) goto label_0x42db40;
    r2 = DYMsg(self, @selector(bridge));
    r3 = DYMsg(self, @selector(refreshWithBridge:), r2);

label_0x42db40: ;
    r4 = DYMsg(self, @selector(noteBubbleView));
    r5 = DYMsg(r4, @selector(playShareSuccessBounceAnimation));
    DYMsg(self, @selector(startGentleNoteFloatIfNeeded));
    return;
}

// [0x42db6c..0x42fac4] // Keys: DYInsProfileAddFriendMode, DYInsProfileAvatarPlusMode, DYInsProfileCapsuleMode, DYInsProfileEditMode
- (void)refreshWithBridge:(id)bridge {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385;
    DYVal local_0x110, local_0x118, local_0x120, local_0x160, local_0x190, local_0x198, local_0x1c8, local_0x1d0, local_0x210, local_0x250, local_0x298, local_0x2b8;
    DYVal local_0x2d0, local_0x350, local_0x3d0, local_0xe0;
    DYVal stack_chk_guard, v0, v1, v2, v29, v3, v30, v4, v5, v8, v9, w1;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(setBridge:), bridge);
    r2 = DYMsg(bridge, @selector(isMine));
    r3 = DYMsg(self, @selector(traitCollection));
    r4 = DYMsg(r3, @selector(userInterfaceStyle));
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x42b190);
    r6 = DYMsg(self, @selector(traitCollection));
    r7 = DYMsg(r5, @selector(resolvedColorWithTraitCollection:), r6);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x427560);
    r9 = DYMsg(self, @selector(traitCollection));
    r10 = DYMsg(r8, @selector(resolvedColorWithTraitCollection:), r9);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x432c58);
    r12 = DYMsg(self, @selector(traitCollection));
    r13 = DYMsg(r11, @selector(resolvedColorWithTraitCollection:), r12);
    r14 = DYMsg(self, @selector(setBackgroundColor:), r7);
    r15 = hook_or_fn_0x42cbb8(bridge, v30, r7);
    r16 = DYMsg(bridge, @selector(capturedAvatarImage));
    if (!r2) goto label_0x42dd04;
    if (r16) goto label_0x42dcd4;
    r17 = hook_or_fn_0x445f08(r16, v30, r7);

label_0x42dcd4: ;
    r18 = DYMsg(self, @selector(avatarImageView));
    r19 = DYMsg(r18, @selector(setImage:), r17);
    if (r16) goto label_0x42dcf8;
    r20 = hook_or_fn_0x445f44(0, r17);
    goto label_0x42e118;
    if (!r16) goto label_0x42dd38;
    r21 = DYMsg(r16, @selector(capturedAvatarImage));
    r22 = DYMsg(self, @selector(avatarImageView));
    r23 = DYMsg(r22, @selector(setImage:), r21);

label_0x42dd38: ;
    *&local_0x190 = /* weak */ self;
    if (!r21) goto label_0x42e0f0;
    if (!&local_0x160) goto label_0x42e0f0;
    r24 = DYMsg(&local_0x160, @selector(capturedAvatarImage));
    if (((r24 == 0) & 1)) goto label_0x42dde8;
    r25 = DYMsg(r24, @selector(capturedAvatarImage));
    (DYVal(&local_0x160))(&local_0x160, r25);
    return;
    goto label_0x42e0ec;
    r26 = DYMsg(@[@"avatarMedium", @"avatarLarger", @"avatarThumb"], @selector(countByEnumeratingWithState:objects:count:), &local_0x250, (v29 - 0x100), 16);
    if (!r26) goto label_0x42dff4;

label_0x42de18: ;

label_0x42de1c: ;
    if ((*DYVal(v8)) == v9) goto label_0x42de3c;
    r27 = DYCallSDK(objc_enumerationMutation, @[@"avatarMedium", @"avatarLarger", @"avatarThumb"]);

label_0x42de3c: ;
    r28 = hook_or_fn_0x42c810(v8[v9]);
    if (!r28) goto label_0x42dfb0;
    r29 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x210, &local_0x3d0, 16);
    if (!r29) goto label_0x42dfa8;

label_0x42de88: ;

label_0x42de8c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x42dea4;
    r30 = DYCallSDK(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x42dea4: ;
    r31 = hook_or_fn_0x42c810(r28, v8[0]);
    r32 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, r31, r32);
    if (!(r33 & 1)) goto label_0x42df58;
    r34 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x350, 16);
    if (!r34) goto label_0x42df50;

label_0x42def8: ;

label_0x42defc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x42df0c;
    r35 = DYCallSDK(objc_enumerationMutation, r31);

label_0x42df0c: ;
    r36 = DYMsg(objc_getClass("NSString"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r36);
    if (!(r37 & 1)) goto label_0x42df34;
    r38 = DYMsg(v8[0], @selector(hasPrefix:), @"http");
    if (r38) goto label_0x42df60;
    if ((0 + 1) < r34) goto label_0x42defc;
    r39 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x350, 16);
    if (r39) goto label_0x42def8;

label_0x42df50: ;
    goto label_0x42df68;

label_0x42df58: ;
    goto label_0x42df70;
    r40 = DYMsg(0, @selector(length));
    if (!(r40 == 0)) goto label_0x42dfa8;
    if ((0 + 1) < r29) goto label_0x42de8c;
    r41 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x210, &local_0x3d0, 16);
    if (r41) goto label_0x42de88;
    r42 = DYMsg(0, @selector(length));
    if (r42) goto label_0x42dfec;
    if ((0 + 1) < v8) goto label_0x42de1c;
    r43 = DYMsg(@[@"avatarMedium", @"avatarLarger", @"avatarThumb"], @selector(countByEnumeratingWithState:objects:count:), &local_0x250, (v29 - 0x100), 16);
    if (r43) goto label_0x42de18;
    goto label_0x42dff8;
    goto label_0x42dff8;

label_0x42dff4: ;

label_0x42dff8: ;
    r44 = DYMsg(0, @selector(length));
    if (!r44) goto label_0x42e0ec;
    r45 = DYMsg(r44, @selector(fetchedAvatarURL));
    r46 = DYMsg(r45, @selector(isEqualToString:), 0);
    if ((r46 & 1)) goto label_0x42e0e8;
    r47 = DYMsg(r45, @selector(setFetchedAvatarURL:), 0);
    r48 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), 0);
    if (!r48) goto label_0x42e0e4;
    *&local_0x1c8 = /* weak */ v1;
    r49 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r50 = DYMsg(r49, @selector(dataTaskWithURL:completionHandler:), r48, &local_0x198);
    r51 = DYMsg(r50, @selector(resume));

label_0x42e0e8: ;

label_0x42e0f0: ;

label_0x42e118: ;
    r52 = hook_or_fn_0x42c810(@"userID");
    r53 = DYMsg(objc_getClass("NSString"), @selector(class));
    r54 = DYCallSDK(objc_opt_isKindOfClass, r52, r53);
    if ((r54 & 1)) goto label_0x42e158;

label_0x42e158: ;
    r55 = DYMsg(v0, @selector(liveCtrl));
    if (!r55) goto label_0x42e190;
    r56 = DYCallSDK(objc_opt_respondsToSelector, r55, @selector(canShow));
    if (!(r56 & 1)) goto label_0x42e1d0;
    r57 = DYMsg(r55, @selector(canShow));

label_0x42e190: ;
    if (!(v0 & 1)) goto label_0x42e1d8;
    goto label_0x42e224;
    goto label_0x42e1a8;

label_0x42e1a8: ;
    goto label_0x42faa8;
    goto label_0x42faa4;
    if (w1 != 1) goto label_0x42fac0;
    r58 = DYCallSDK(objc_begin_catch, &local_0x1c8);
    r59 = DYCallSDK(objc_end_catch, r58);

label_0x42e1d0: ;
    if ((0 & 1)) goto label_0x42e224;

label_0x42e1d8: ;
    if (!v8) goto label_0x42e224;
    r60 = hook_or_fn_0x42c810(@"roomID");
    r61 = DYCallSDK(objc_opt_respondsToSelector, r60, @selector(longLongValue));
    if (!(r61 & 1)) goto label_0x42e230;
    r62 = DYMsg(r60, @selector(longLongValue));
    if (((r62 > 0) & 1)) goto label_0x42e228;
    goto label_0x42e234;

label_0x42e224: ;
    if (!(v0 & 1)) goto label_0x42e234;
    goto label_0x42e558;

label_0x42e234: ;
    r63 = DYMsg(v0, @selector(storyRingCtrl));
    if (!r63) goto label_0x42e3d8;
    r64 = DYCallSDK(NSSelectorFromString, @"shouldShowColorRing");
    r65 = DYCallSDK(objc_opt_respondsToSelector, r63, r64);
    if (!(r65 & 1)) goto label_0x42e290;
    r66 = DYMsg(r63, r64, v2);
    if (!(r66 & 1)) goto label_0x42e290;
    goto label_0x42e2c8;
    if (r64 != 1) goto label_0x42fac0;
    r67 = DYCallSDK(objc_begin_catch, r66, r64);
    r68 = DYCallSDK(objc_end_catch, r67, r64);

label_0x42e290: ;
    r69 = DYCallSDK(objc_opt_respondsToSelector, r63, @selector(canShow));
    if (!(r69 & 1)) goto label_0x42e2c4;
    r70 = DYMsg(r63, @selector(canShow));
    goto label_0x42e2c8;
    if (@selector(canShow) != 1) goto label_0x42fac0;
    r71 = DYCallSDK(objc_begin_catch, r70, @selector(canShow));
    r72 = DYCallSDK(objc_end_catch, r71, @selector(canShow));

label_0x42e2c4: ;

label_0x42e2c8: ;
    r73 = hook_or_fn_0x42c810(r63, @"colorRingFacade");
    if ((0 & 1)) goto label_0x42e380;
    if (!r73) goto label_0x42e380;
    r74 = hook_or_fn_0x42c810(r73, @"currentStatus");
    r75 = DYCallSDK(objc_opt_respondsToSelector, r74, @selector(integerValue));
    if (!(r75 & 1)) goto label_0x42e354;
    r76 = DYMsg(r74, @selector(integerValue));
    if (r76 == 1) goto label_0x42e358;
    r77 = DYMsg(r74, @selector(integerValue));
    if (((r77 == 2) & 1)) goto label_0x42e358;

label_0x42e338: ;
    r78 = DYCallSDK(objc_opt_respondsToSelector, r73, r64);
    if (!(r78 & 1)) goto label_0x42e378;
    r79 = DYMsg(r73, r64, v2);
    goto label_0x42e37c;

label_0x42e354: ;
    if (!(r79 & 1)) goto label_0x42e338;

label_0x42e358: ;
    goto label_0x42e37c;
    if (w1 != 1) goto label_0x42fac0;
    r80 = DYCallSDK(objc_begin_catch, v0);
    r81 = DYCallSDK(objc_end_catch, r80);

label_0x42e378: ;

label_0x42e380: ;
    if (!0) goto label_0x42e39c;
    if (!r73) goto label_0x42e39c;
    r82 = DYMsg(@"", @selector(length));
    if (!r82) goto label_0x42e39c;
    r83 = hook_or_fn_0x432670(r73, @"");
    if (!(0 & 1)) goto label_0x42e3d8;
    r84 = DYMsg(@"", @selector(length));
    if (!r84) goto label_0x42e3d0;
    r85 = hook_or_fn_0x4329ec(r84, @"");
    r86 = DYMsg(r85, @selector(addObject:), @"");
    r87 = hook_or_fn_0x44b5e4(@"", @"", @"");

label_0x42e3d0: ;
    goto label_0x42e550;

label_0x42e3d8: ;
    r88 = DYMsg(v0, @selector(nativeAvatarCell));
    if (((r88 == 0) & 1)) goto label_0x42e510;
    r89 = DYMsg(r88, @selector(nativeAvatarCell));
    r90 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r89);
    r91 = DYMsg(r90, @selector(count));
    if (!r91) goto label_0x42e50c;
    r92 = DYMsg(r90, @selector(firstObject));
    r93 = DYMsg(r90, @selector(removeObjectAtIndex:), 0);
    r94 = hook_or_fn_0x42cb80(r92, @"AFDColorRingView", 0);
    if ((r94 & 1)) goto label_0x42e478;
    r95 = hook_or_fn_0x42cb80(r92, @"AFDColorRingGradientView", 0);
    if (!r95) goto label_0x42e49c;
    r96 = DYMsg(r92, @selector(isHidden));
    if ((r96 & 1)) goto label_0x42e49c;
    r97 = DYMsg(r92, @selector(alpha));
    if (d0 <= 0.05) goto label_0x42e49c;
    r98 = DYMsg(r92, @selector(bounds));
    r99 = DYCallSDK(CGRectGetWidth, r98, @"AFDColorRingGradientView", 0);
    if (d0 > 20) goto label_0x42eb30;
    r100 = DYMsg(r92, @selector(subviews));
    r101 = DYMsg(r100, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2d0, 16);
    if (!r101) goto label_0x42e500;

label_0x42e4c8: ;

label_0x42e4cc: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x42e4dc;
    r102 = DYCallSDK(objc_enumerationMutation, r100);

label_0x42e4dc: ;
    r103 = DYMsg(r90, @selector(addObject:), v8[0]);
    if ((0 + 1) < r101) goto label_0x42e4cc;
    r104 = DYMsg(r100, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2d0, 16);
    if (r104) goto label_0x42e4c8;
    goto label_0x42e440;
    r105 = DYMsg(@"", @selector(length));
    if (!r105) goto label_0x42e538;
    r106 = hook_or_fn_0x4329ec(r105, &local_0x120, &local_0x2d0);
    r107 = DYMsg(r106, @selector(containsObject:), @"");
    if (!(r107 & 1)) goto label_0x42e540;
    goto label_0x42e54c;

label_0x42e538: ;
    goto label_0x42e550;

label_0x42e540: ;
    r108 = hook_or_fn_0x44b51c(@"");

label_0x42e558: ;
    r109 = DYMsg(self, @selector(setBoundProfileIsLive:), 0);
    r110 = DYMsg(self, @selector(setBoundProfileHasStory:), r108);
    r111 = hook_or_fn_0x45ee4c(r110, r108);
    r112 = DYMsg(self, @selector(avatarOuterRing));
    r113 = DYMsg(r112, @selector(setHidden:), r108);
    if (!r108) goto label_0x42e7ac;
    r114 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r115 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    if (!0) goto label_0x42e690;
    r116 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r117 = DYMsg(r116, @selector(CGColor));
    r118 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r119 = DYMsg(r118, @selector(CGColor));
    r120 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r121 = DYMsg(r120, @selector(CGColor));
    r122 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x2b8, 3);
    r123 = DYMsg(self, @selector(avatarRingGradLayer));
    r124 = DYMsg(r123, @selector(setColors:), r122);
    goto label_0x42e774;

label_0x42e690: ;
    r125 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r126 = DYMsg(r125, @selector(CGColor));
    r127 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r128 = DYMsg(r127, @selector(CGColor));
    r129 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r130 = DYMsg(r129, @selector(CGColor));
    r131 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r132 = DYMsg(r131, @selector(CGColor));
    r133 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x298, 4);
    r134 = DYMsg(self, @selector(avatarRingGradLayer));
    r135 = DYMsg(r134, @selector(setColors:), r133);
    r136 = DYMsg(self, @selector(avatarRingGradLayer));
    r137 = DYMsg(r136, @selector(setLocations:), @[@(0.1435), @(0.3779), @(0.6071), @(0.831)]);
    r138 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    if (!r2) goto label_0x42e7d8;
    if (r4 != 2) goto label_0x42e808;
    r139 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x42e830;

label_0x42e7d8: ;
    r140 = DYMsg(self, @selector(avatarPlusBadge));
    r141 = DYMsg(r140, @selector(setHidden:), 1);
    r142 = DYMsg(self, @selector(noteBubbleView));
    r143 = DYMsg(r142, @selector(setHidden:), 1);
    goto label_0x42ed30;

label_0x42e808: ;
    r144 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x42e830: ;
    r145 = DYMsg(self, @selector(avatarPlusBadge));
    r146 = DYMsg(r145, @selector(setBackgroundColor:), v0);
    r147 = DYMsg(r7, @selector(CGColor));
    r148 = DYMsg(self, @selector(avatarPlusBadge));
    r149 = DYMsg(r148, @selector(layer));
    r150 = DYMsg(r149, @selector(setBorderColor:), r147);
    r151 = DYMsg(self, @selector(avatarPlusBadge));
    if (!(r4 == 2)) goto label_0x42e8c4;
    r152 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    goto label_0x42e8d0;

label_0x42e8c4: ;
    r153 = DYMsg(v0, @selector(whiteColor));

label_0x42e8d0: ;
    r154 = hook_or_fn_0x41eef4(@"plus", v0);
    r155 = DYMsg(r151, @selector(setImage:forState:), r154, 0);
    r156 = hook_or_fn_0x02c5e4(@"DYInsProfileAvatarPlusMode", v0, r154, 0);
    r157 = DYMsg(self, @selector(avatarPlusBadge));
    r158 = DYMsg(r157, @selector(setHidden:), (r156 != 0));
    r159 = hook_or_fn_0x45ee74(r157, v0, (r156 != 0), 0);
    if (!r159) goto label_0x42ea88;
    r160 = hook_or_fn_0x4509e8(@"DYInsStyleProfileNoteBubble", v0, (r156 != 0), 0);
    r161 = DYMsg(self, @selector(noteBubbleView));
    r162 = DYMsg(r161, @selector(setHidden:), (r156 != 0));
    if (!r160) goto label_0x42ed34;
    r163 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r164 = DYMsg(r163, @selector(stringForKey:), @"DYInsStyleProfileNoteText");
    r165 = DYMsg(r163, @selector(stringForKey:), @"DYInsStyleProfileNoteMusic");
    r166 = DYMsg(r163, @selector(stringForKey:), @"DYInsStyleProfileNoteLoc");
    r167 = DYMsg(r163, @selector(integerForKey:), @"DYInsStyleProfileNoteStyle");
    r168 = DYMsg(((r164 == 0) ? DYVal(@"" ) : DYVal(r164)), @selector(length));
    if (r168) goto label_0x42ea08;
    r169 = DYMsg(((r165 == 0) ? DYVal(@"" ) : DYVal(r165)), @selector(length));
    if (!r169) goto label_0x42eb64;

label_0x42ea08: ;

label_0x42ea0c: ;
    r170 = hook_or_fn_0x42a9d8(r167, (r4 == 2), &local_0x118, &local_0x110);
    r171 = DYMsg(self, @selector(noteBubbleView));
    r172 = DYMsg(r171, @selector(applyFillColor:dark:), @selector(iconOnlyMode), (r4 == 2));
    if (!1) goto label_0x42eaa0;
    r173 = DYMsg(((r164 == 0) ? DYVal(@"" ) : DYVal(r164)), @selector(length));
    if (!r173) goto label_0x42eb3c;
    goto label_0x42eb94;

label_0x42ea88: ;
    r174 = DYMsg(self, @selector(noteBubbleView));
    r175 = DYMsg(r174, @selector(setHidden:), 1);
    goto label_0x42ed30;

label_0x42eaa0: ;
    r176 = DYMsg(self, @selector(noteMainLabel));
    r177 = DYMsg(r176, @selector(setText:), @"无法决定...");
    r178 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"无法决定...", v3);
    r179 = DYMsg(self, @selector(noteMainLabel));
    r180 = DYMsg(r179, @selector(setFont:), r178);
    r181 = DYMsg(self, @selector(noteMainLabel));
    r182 = DYMsg(r181, @selector(setTextColor:), r133);
    r183 = DYMsg(self, @selector(noteSubLabel));
    r184 = DYMsg(r183, @selector(setHidden:), 1);
    goto label_0x42ed0c;
    goto label_0x42e3a4;
    r185 = DYMsg(((r165 == 0) ? DYVal(@"" ) : DYVal(r165)), @selector(length));
    if (!r185) goto label_0x42eb78;
    r186 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"🎵 %@");
    goto label_0x42eb88;
    r187 = DYMsg(((r166 == 0) ? DYVal(@"" ) : DYVal(r166)), @selector(length));
    goto label_0x42ea0c;
    r188 = DYMsg(r187, @selector(stringWithFormat:), @"📍 %@");

label_0x42eb88: ;

label_0x42eb94: ;
    r189 = DYMsg(self, @selector(noteMainLabel));
    r190 = DYMsg(r189, @selector(setText:), v0);
    if (!(r185 == 0)) goto label_0x42ebb8;

label_0x42ebb8: ;
    if (!(r185 != 0)) goto label_0x42ebc0;
    r191 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r192 = DYMsg(self, @selector(noteMainLabel));
    r193 = DYMsg(r192, @selector(setFont:), r191);
    r194 = DYMsg(self, @selector(noteMainLabel));
    r195 = DYMsg(r194, @selector(setTextColor:), @selector(iconOnlyMode));
    r196 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r197 = DYMsg(((r164 == 0) ? DYVal(@"" ) : DYVal(r164)), @selector(length));
    if (!r197) goto label_0x42ec58;
    r198 = DYMsg(((r165 == 0) ? DYVal(@"" ) : DYVal(r165)), @selector(length));
    if (!r198) goto label_0x42ec58;
    r199 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"🎵 %@");
    r200 = DYMsg(r196, @selector(addObject:), r199);
    r201 = DYMsg(((r164 == 0) ? DYVal(@"" ) : DYVal(r164)), @selector(length));
    if (r201) goto label_0x42ec68;
    r202 = DYMsg(((r165 == 0) ? DYVal(@"" ) : DYVal(r165)), @selector(length));
    if (!r202) goto label_0x42ec90;
    r203 = DYMsg(((r166 == 0) ? DYVal(@"" ) : DYVal(r166)), @selector(length));
    if (!r203) goto label_0x42ec90;
    r204 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"📍 %@");
    r205 = DYMsg(r196, @selector(addObject:), r204);

label_0x42ec90: ;
    r206 = DYMsg(r196, @selector(componentsJoinedByString:), @" ");
    r207 = DYMsg(self, @selector(noteSubLabel));
    r208 = DYMsg(r207, @selector(setText:), r206);
    r209 = DYMsg(self, @selector(noteSubLabel));
    r210 = DYMsg(r209, @selector(setTextColor:), r133);
    r211 = DYMsg(r196, @selector(count));
    r212 = DYMsg(self, @selector(noteSubLabel));
    r213 = DYMsg(r212, @selector(setHidden:), (r211 == 0));
    r214 = DYMsg(self, @selector(startGentleNoteFloatIfNeeded));

label_0x42ed34: ;
    r215 = DYMsg(self, @selector(nicknameLabel));
    r216 = DYMsg(r215, @selector(setTextColor:), r10);
    r217 = DYMsg(self, @selector(bioLabel));
    r218 = DYMsg(r217, @selector(setTextColor:), r10);
    r219 = hook_or_fn_0x42c810(r217, @"nickname", r10);
    r220 = hook_or_fn_0x42ce88(r219, @"nickname", r10);
    r221 = hook_or_fn_0x42c810(r220, @"signature", r10);
    r222 = hook_or_fn_0x42c810(r221, @"awemeCount", r10);
    r223 = DYMsg(r222, @selector(longLongValue));
    r224 = hook_or_fn_0x42c810(r222, @"totalFavorited", r10);
    r225 = DYMsg(r224, @selector(longLongValue));
    r226 = hook_or_fn_0x42c810(r224, @"friendCount", r10);
    r227 = DYMsg(r226, @selector(longLongValue));
    if (r227 > 0) goto label_0x42ee6c;
    r228 = hook_or_fn_0x42c810(r226, @"mutualFriendCount", r10);
    r229 = DYMsg(r228, @selector(longLongValue));

label_0x42ee6c: ;
    r230 = hook_or_fn_0x42c810(@"followerCount");
    r231 = DYMsg(r230, @selector(longLongValue));
    r232 = hook_or_fn_0x42c810(r230, @"followingCount");
    r233 = DYMsg(r232, @selector(longLongValue));
    r234 = DYMsg(r232, @selector(nativeStatsCell));
    r235 = hook_or_fn_0x42c810(r234, @"socialStatisticView");
    r236 = hook_or_fn_0x42c810(r235, @"countLabels");
    r237 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r238 = DYCallSDK(objc_opt_isKindOfClass, r236, r237);
    if (!(r238 & 1)) goto label_0x42ef44;
    r239 = hook_or_fn_0x42c810(r235, @"countLabels");
    goto label_0x42ef48;

label_0x42ef44: ;
    r240 = hook_or_fn_0x42c810(r235, @"itemContainers");
    r241 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r242 = DYCallSDK(objc_opt_isKindOfClass, r240, r241);
    if (!(r242 & 1)) goto label_0x42ef9c;
    r243 = hook_or_fn_0x42c810(r235, @"itemContainers");
    goto label_0x42efa0;

label_0x42ef9c: ;
    r244 = DYMsg(0, @selector(objectForKeyedSubscript:), @(9007199261256542));
    if (!r244) goto label_0x42f004;
    goto label_0x42f030;

label_0x42f004: ;
    r245 = DYMsg(0, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r246 = DYMsg(self, @selector(setResolvedDouyinID:), r220);
    r247 = DYMsg(((r219 == 0) ? DYVal(@"" ) : DYVal(r219)), @selector(length));
    if (r247) goto label_0x42f064;
    r248 = DYMsg(r220, @selector(length));

label_0x42f064: ;
    r249 = DYMsg(self, @selector(nicknameLabel));
    r250 = DYMsg(r249, @selector(setText:), ((r248 == 0) ? DYVal(@"用户" ) : DYVal(r220)));
    if (!r2) goto label_0x42f0bc;
    if (r2) goto label_0x42f094;
    r251 = DYMsg(r220, @selector(length));
    if (!r251) goto label_0x42f0a0;
    r252 = DYMsg(r220, @selector(length));
    if (!r252) goto label_0x42f0a0;
    r253 = hook_or_fn_0x3813b0(r252, ((r248 == 0) ? DYVal(@"用户" ) : DYVal(r220)));

label_0x42f0a0: ;
    r254 = hook_or_fn_0x02c5e4(@"DYInsProfileStatsMode");
    goto label_0x42f0c0;

label_0x42f0bc: ;

label_0x42f0c0: ;
    r255 = hook_or_fn_0x45ef2c();
    r256 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r255);

label_0x42f0f8: ;
    if (0 == r255) goto label_0x42f1c4;
    if (0 <= 3) goto label_0x42f110;
    goto label_0x42f18c;

label_0x42f110: ;
    r257 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r258 = DYMsg(r257, @selector(objectForKey:), (v29 - 0x100)[0]);
    if (((r258 == 0) & 1)) goto label_0x42f164;
    r259 = DYMsg(r257, @selector(integerForKey:), (v29 - 0x100)[0]);
    if (r259 < 5) goto label_0x42f170;

label_0x42f164: ;

label_0x42f178: ;
    if ((24 - 8) != -8) goto label_0x42f178;

label_0x42f18c: ;
    r260 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), ((DYVal(0x610b00)[0] != 2) ? DYVal(0x610b00)[0] : (0 + 1)));
    r261 = DYMsg(r256, @selector(addObject:), r260);
    goto label_0x42f0f8;

label_0x42f1c4: ;
    r262 = DYMsg(r256, @selector(count));
    r263 = DYMsg(self, @selector(setActiveStatSlotCount:), r262);
    r264 = DYMsg(self, @selector(activeStatSlotCount));

label_0x42f240: ;
    if (0 == 4) goto label_0x42f510;
    r265 = DYMsg(self, @selector(statButtons));
    r266 = DYMsg(r265, @selector(objectAtIndexedSubscript:), 0);
    r267 = DYMsg(self, @selector(statNumLabels));
    r268 = DYMsg(r267, @selector(objectAtIndexedSubscript:), 0);
    r269 = DYMsg(self, @selector(statSubLabels));
    r270 = DYMsg(r269, @selector(objectAtIndexedSubscript:), 0);
    r271 = DYMsg(r268, @selector(setTextColor:), r10);
    r272 = DYMsg(r270, @selector(setTextColor:), r10);
    if ((0 & 1)) goto label_0x42f38c;
    r273 = DYMsg(self, @selector(activeStatSlotCount));
    if (0 >= r273) goto label_0x42f38c;
    r274 = DYMsg(r266, @selector(setHidden:), 0);
    r275 = DYMsg(r256, @selector(objectAtIndexedSubscript:), 0);
    r276 = DYMsg(r275, @selector(integerValue));
    r277 = DYMsg(r266, @selector(setTag:), r276);
    r278 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r276, v3);
    r279 = DYMsg(r268, @selector(setFont:), r278);
    r280 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r278, v3);
    r281 = DYMsg(r270, @selector(setFont:), r280);
    if (r276 > 3) goto label_0x42f4b8;
    ((0x42f364 + (DYVal(0x5c23b6)[r276] << 2)))(r280, r280);
    return;
    r282 = hook_or_fn_0x432acc(r223, r280);
    r283 = DYMsg(r268, @selector(setText:), r282);
    r284 = DYMsg(r270, @selector(setText:), ((r264 > 3) ? DYVal(@"作品" ) : DYVal(@"篇作品")));
    goto label_0x42f390;
    r285 = DYMsg(r266, @selector(setHidden:), 1);
    goto label_0x42f240;
    r286 = (DYVal(&local_0xe0[0x10]))(&local_0xe0, 4, 1);
    if (r286) goto label_0x42f3d8;
    r287 = hook_or_fn_0x432acc(r229, 4, r286);

label_0x42f3d8: ;
    r288 = DYMsg(r268, @selector(setText:), v2);
    if (!(r286 == 0)) goto label_0x42f3ec;
    r289 = DYMsg(r270, @selector(setText:), @"互关");
    goto label_0x42f390;
    r290 = (DYVal(&local_0xe0[0x10]))(&local_0xe0, 1, @"互关");
    if (r290) goto label_0x42f438;
    r291 = hook_or_fn_0x432acc(r231, 1, r290);

label_0x42f438: ;
    r292 = DYMsg(r268, @selector(setText:), v2);
    if (!(r290 == 0)) goto label_0x42f44c;
    r293 = DYMsg(r270, @selector(setText:), ((r264 > 3) ? DYVal(@"粉丝" ) : DYVal(@"位粉丝")));
    goto label_0x42f390;
    r294 = (DYVal(&local_0xe0[0x10]))(&local_0xe0, 0, ((r264 > 3) ? DYVal(@"粉丝" ) : DYVal(@"位粉丝")));
    if (r294) goto label_0x42f48c;
    r295 = hook_or_fn_0x432acc(r225, 0, r294);

label_0x42f48c: ;
    r296 = DYMsg(r268, @selector(setText:), v2);
    if (!(r294 == 0)) goto label_0x42f4a0;
    r297 = DYMsg(r270, @selector(setText:), @"获赞");
    goto label_0x42f390;
    r298 = (DYVal(&local_0xe0[0x10]))(&local_0xe0, 2, @"获赞");
    if (r298) goto label_0x42f4ec;
    r299 = hook_or_fn_0x432acc(r233, 2, r298);

label_0x42f4ec: ;
    r300 = DYMsg(r268, @selector(setText:), v2);
    if (!(r298 == 0)) goto label_0x42f500;
    r301 = DYMsg(r270, @selector(setText:), @"关注");
    goto label_0x42f390;

label_0x42f510: ;
    r302 = DYMsg(v0, @selector(bioLabel));
    r303 = DYMsg(r302, @selector(setText:), ((r221 == 0) ? DYVal(@"" ) : DYVal(r221)));
    r304 = DYMsg(((r221 == 0) ? DYVal(@"" ) : DYVal(r221)), @selector(length));
    r305 = DYMsg(self, @selector(bioLabel));
    r306 = DYMsg(r305, @selector(setHidden:), (r304 == 0));
    r307 = DYMsg(self, @selector(idPillBtn));
    r308 = DYMsg(r307, @selector(setBackgroundColor:), r7);
    r309 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x432b94);
    r310 = DYMsg(self, @selector(traitCollection));
    r311 = DYMsg(r309, @selector(resolvedColorWithTraitCollection:), r310);
    r312 = DYMsg(r311, @selector(CGColor));
    r313 = DYMsg(self, @selector(idPillBtn));
    r314 = DYMsg(r313, @selector(layer));
    r315 = DYMsg(r314, @selector(setBorderColor:), r312);
    r316 = hook_or_fn_0x41eef4(@"at_id", r10, r312);
    r317 = DYMsg(self, @selector(idPillIcon));
    r318 = DYMsg(r317, @selector(setImage:), r316);
    r319 = DYMsg(self, @selector(idPillLabel));
    r320 = DYMsg(r319, @selector(setTextColor:), r10);
    r321 = DYMsg(self, @selector(idPillLabel));
    r322 = DYMsg(r321, @selector(setText:), r220);
    if (!(r2 & 1)) goto label_0x42f684;
    r323 = DYMsg(r220, @selector(length));
    if (!r323) goto label_0x42f684;
    r324 = hook_or_fn_0x02c5e4(@"DYInsProfileCapsuleMode", r10, r220);
    goto label_0x42f688;

label_0x42f684: ;

label_0x42f688: ;
    r325 = DYMsg(self, @selector(idPillBtn));
    r326 = DYMsg(r325, @selector(setHidden:), 1);
    r327 = DYMsg(self, @selector(discoverBtn));
    r328 = DYMsg(r327, @selector(setBackgroundColor:), r13);
    r329 = DYMsg(self, @selector(discoverBtn));
    r330 = hook_or_fn_0x41eef4(@"discover_people", r10, r13);
    r331 = DYMsg(r329, @selector(setImage:forState:), r330, 0);
    if (!r2) goto label_0x42f818;
    r332 = DYMsg(self, @selector(primaryBtn));
    r333 = DYMsg(r332, @selector(setBackgroundColor:), r13);
    r334 = DYMsg(self, @selector(primaryBtn));
    r335 = DYMsg(r334, @selector(setTitle:forState:), @"编辑主页", 0);
    r336 = DYMsg(self, @selector(primaryBtn));
    r337 = DYMsg(r336, @selector(setTitleColor:forState:), r10, 0);
    r338 = hook_or_fn_0x02c5e4(@"DYInsProfileEditMode", r10, r10, 0);
    r339 = DYMsg(self, @selector(primaryBtn));
    r340 = DYMsg(r339, @selector(setHidden:), (r338 != 0));
    r341 = DYMsg(self, @selector(secondaryBtn));
    r342 = DYMsg(r341, @selector(setBackgroundColor:), r13);
    r343 = DYMsg(self, @selector(secondaryBtn));
    r344 = DYMsg(r343, @selector(setTitle:forState:), @"分享主页", 0);
    r345 = DYMsg(self, @selector(secondaryBtn));
    r346 = DYMsg(r345, @selector(setTitleColor:forState:), r10, 0);
    r347 = DYMsg(self, @selector(secondaryBtn));
    r348 = DYMsg(r347, @selector(setHidden:), 0);
    r349 = hook_or_fn_0x02c5e4(@"DYInsProfileAddFriendMode", r10, 0, 0);
    r350 = DYMsg(self, @selector(discoverBtn));
    r351 = DYMsg(r350, @selector(setHidden:), (r349 != 0));
    goto label_0x42f990;

label_0x42f818: ;
    r352 = hook_or_fn_0x42c810(@"followStatus");
    r353 = DYMsg(r352, @selector(integerValue));
    if (r353 <= 0) goto label_0x42f85c;
    r354 = DYMsg(self, @selector(primaryBtn));
    r355 = DYMsg(r354, @selector(setHidden:), 0);
    goto label_0x42f884;

label_0x42f85c: ;
    r356 = DYMsg(self, @selector(localOtherFollowed));
    r357 = DYMsg(self, @selector(primaryBtn));
    r358 = DYMsg(r357, @selector(setHidden:), 0);
    if (!(r356 & 1)) goto label_0x42f9f4;

label_0x42f884: ;
    r359 = DYMsg(self, @selector(primaryBtn));
    r360 = DYMsg(r359, @selector(setBackgroundColor:), r13);
    r361 = DYMsg(self, @selector(primaryBtn));
    r362 = DYMsg(r361, @selector(setTitle:forState:), ((r353 == 2) ? DYVal(@"互相关注" ) : DYVal(@"已关注")), 0);
    r363 = DYMsg(self, @selector(primaryBtn));
    r364 = DYMsg(r363, @selector(setTitleColor:forState:), r10, 0);
    r365 = DYMsg(self, @selector(secondaryBtn));
    r366 = DYMsg(r365, @selector(setBackgroundColor:), r13);
    r367 = DYMsg(self, @selector(secondaryBtn));
    r368 = DYMsg(r367, @selector(setTitle:forState:), @"发消息", 0);
    r369 = DYMsg(self, @selector(secondaryBtn));
    r370 = DYMsg(r369, @selector(setTitleColor:forState:), r10, 0);
    r371 = DYMsg(self, @selector(secondaryBtn));
    r372 = DYMsg(r371, @selector(setHidden:), 0);
    r373 = DYMsg(r371, @selector(nativeSimilarBtn));
    r374 = DYMsg(self, @selector(discoverBtn));
    r375 = DYMsg(r374, @selector(setHidden:), (r373 == 0));
    r376 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != @"已关注") goto label_0x42fa8c;
    return;
    r377 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (r373 == 0), 0, v4, v5);
    r378 = DYMsg(self, @selector(primaryBtn));
    r379 = DYMsg(r378, @selector(setBackgroundColor:), r377);
    r380 = DYMsg(self, @selector(primaryBtn));
    r381 = DYMsg(r380, @selector(setTitle:forState:), @"关注", 0);
    r382 = DYMsg(self, @selector(primaryBtn));
    r383 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r384 = DYMsg(r382, @selector(setTitleColor:forState:), r383, 0);
    goto label_0x42f8ec;

label_0x42fa8c: ;
    goto label_0x42faa4;
    goto label_0x42faa4;
    goto label_0x42faa4;
    goto label_0x42faa4;
    goto label_0x42faa4;

label_0x42faa4: ;

label_0x42faa8: ;
    goto label_0x42fac0;
    r385 = __Unwind_Resume(&local_0x190);

label_0x42dcf8: ;
label_0x42dd04: ;
label_0x42dde8: ;
label_0x42df34: ;
label_0x42df60: ;
label_0x42df68: ;
label_0x42df70: ;
label_0x42dfa8: ;
label_0x42dfb0: ;
label_0x42dfec: ;
label_0x42e0e4: ;
label_0x42e0ec: ;
label_0x42e228: ;
label_0x42e230: ;
label_0x42e37c: ;
label_0x42e39c: ;
label_0x42e3a4: ;
label_0x42e440: ;
label_0x42e478: ;
label_0x42e49c: ;
label_0x42e500: ;
label_0x42e50c: ;
label_0x42e510: ;
label_0x42e54c: ;
label_0x42e550: ;
label_0x42e774: ;
label_0x42e7ac: ;
label_0x42eb30: ;
label_0x42eb3c: ;
label_0x42eb64: ;
label_0x42eb78: ;
label_0x42ebc0: ;
label_0x42ec58: ;
label_0x42ec68: ;
label_0x42ed0c: ;
label_0x42ed30: ;
label_0x42ef48: ;
label_0x42efa0: ;
label_0x42f030: ;
label_0x42f094: ;
label_0x42f170: ;
label_0x42f38c: ;
label_0x42f390: ;
label_0x42f3ec: ;
label_0x42f44c: ;
label_0x42f4a0: ;
label_0x42f4b8: ;
label_0x42f500: ;
label_0x42f8ec: ;
label_0x42f990: ;
label_0x42f9f4: ;
label_0x42fac0: ;
    return;
}

// [0x42fac4..0x4304dc]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119;
    DYVal local_0x10;
    DYVal v0, v2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsProfileHeaderCardView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    if (d9 <= 100) goto label_0x42fb48;

label_0x42fb28: ;
    return;

label_0x42fb48: ;
    r6 = DYMsg(self, @selector(window));
    r7 = DYMsg(r6, @selector(safeAreaInsets));
    r8 = DYMsg(self, @selector(noteBubbleView));
    r9 = DYMsg(r8, @selector(isHidden));
    r10 = DYMsg(self, @selector(avatarButton));
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake(16, 22, d2, d3));
    r12 = DYMsg(self, @selector(avatarOuterRing));
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(10.6, 22, 96.8, d3));
    r14 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r15 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r16 = DYMsg(self, @selector(avatarOuterRing));
    r17 = DYMsg(r16, @selector(bounds));
    r18 = DYMsg(self, @selector(avatarRingGradLayer));
    r19 = DYMsg(r18, @selector(setFrame:), CGRectMake(10.6, 22, 96.8, d3));
    r20 = DYMsg(self, @selector(avatarOuterRing));
    r21 = DYMsg(r20, @selector(bounds));
    r22 = DYMsg(self, @selector(avatarRingMaskLayer));
    r23 = DYMsg(r22, @selector(setFrame:), CGRectMake(10.6, 22, 96.8, d3));
    r24 = DYMsg(self, @selector(avatarOuterRing));
    r25 = DYMsg(r24, @selector(bounds));
    r26 = DYCallSDK(CGRectInset, r25, 1);
    r27 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), 1);
    r28 = DYMsg(r27, @selector(CGPath));
    r29 = DYMsg(self, @selector(avatarRingMaskLayer));
    r30 = DYMsg(r29, @selector(setPath:), r28);
    r31 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r32 = DYMsg(self, @selector(avatarButton));
    r33 = DYMsg(r32, @selector(bounds));
    r34 = DYMsg(self, @selector(avatarImageView));
    r35 = DYMsg(r34, @selector(setFrame:), CGRectMake(10.6, 22, 96.8, d3));
    r36 = DYMsg(self, @selector(avatarPlusBadge));
    r37 = DYMsg(r36, @selector(setFrame:), CGRectMake(76, -26, 30, 30));
    if ((r9 & 1)) goto label_0x42ff70;
    r38 = DYMsg(self, @selector(noteMainLabel));
    r39 = DYMsg(r38, @selector(sizeThatFits:), r28);
    r40 = DYMsg(self, @selector(noteSubLabel));
    r41 = DYMsg(r40, @selector(isHidden));
    r42 = DYMsg(self, @selector(noteSubLabel));
    r43 = DYMsg(r42, @selector(isHidden));
    if ((r43 & 1)) goto label_0x42fe3c;
    r44 = DYMsg(self, @selector(noteSubLabel));
    r45 = DYMsg(r44, @selector(sizeThatFits:), r28);

label_0x42fe3c: ;
    r46 = DYMsg(self, @selector(noteBubbleView));
    r47 = DYMsg(r46, @selector(setBodyHeight:), v2);
    r48 = DYMsg(self, @selector(noteBubbleView));
    r49 = DYMsg(r48, @selector(setFrame:), CGRectMake(17.3, 32.5, d2, d3));
    r50 = DYMsg(self, @selector(noteBubbleView));
    r51 = DYMsg(r50, @selector(setNeedsLayout));
    r52 = DYMsg(self, @selector(noteSubLabel));
    r53 = DYMsg(r52, @selector(isHidden));
    if (!r53) goto label_0x42ff08;
    r54 = DYMsg(self, @selector(noteMainLabel));
    goto label_0x42ff5c;

label_0x42ff08: ;
    r55 = DYMsg(self, @selector(noteMainLabel));
    r56 = DYMsg(r55, @selector(setFrame:), CGRectMake(10, 5, d2, d3));
    r57 = DYMsg(self, @selector(noteSubLabel));

label_0x42ff5c: ;
    r58 = DYMsg(r57, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x42ff70: ;
    r59 = DYMsg(self, @selector(nicknameLabel));
    r60 = DYMsg(r59, @selector(setFrame:), CGRectMake(4, 140, d2, 21));
    r61 = DYMsg(self, @selector(activeStatSlotCount));

label_0x42fff4: ;
    if (0 == 4) goto label_0x4300c0;
    r62 = DYMsg(self, @selector(statButtons));
    r63 = DYMsg(r62, @selector(objectAtIndexedSubscript:), 0);
    r64 = DYMsg(r63, @selector(isHidden));
    if ((r64 & 1)) goto label_0x4300b4;
    if (0 >= ((r61 < 4) ? 3 : (3 + 1))) goto label_0x4300b4;
    r65 = DYMsg(r63, @selector(setFrame:), CGRectMake(d0, d1, d2, 44));
    r66 = DYMsg(self, @selector(statNumLabels));
    r67 = DYMsg(r66, @selector(objectAtIndexedSubscript:), 0);
    r68 = DYMsg(r67, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 21));
    r69 = DYMsg(self, @selector(statSubLabels));
    r70 = DYMsg(r69, @selector(objectAtIndexedSubscript:), 0);
    r71 = DYMsg(r70, @selector(setFrame:), CGRectMake(0.0, 22, d2, 18));
    goto label_0x42fff4;

label_0x4300c0: ;
    r72 = DYMsg(v0, @selector(avatarButton));
    r73 = DYMsg(r72, @selector(frame));
    r74 = DYCallSDK(CGRectGetMaxY, r73);
    r75 = DYMsg(self, @selector(bioLabel));
    r76 = DYMsg(r75, @selector(isHidden));
    if ((r76 & 1)) goto label_0x430164;
    r77 = DYMsg(self, @selector(bioLabel));
    r78 = DYMsg(r77, @selector(sizeThatFits:), v2);
    r79 = DYMsg(self, @selector(bioLabel));
    r80 = DYMsg(r79, @selector(setFrame:), CGRectMake(16, 12, d2, d3));

label_0x430164: ;
    r81 = DYMsg(self, @selector(idPillBtn));
    r82 = DYMsg(r81, @selector(isHidden));
    if (!r82) goto label_0x43018c;
    goto label_0x43024c;

label_0x43018c: ;
    r83 = DYMsg(self, @selector(idPillLabel));
    r84 = DYMsg(r83, @selector(sizeThatFits:), v2);
    r85 = DYMsg(self, @selector(idPillBtn));
    r86 = DYMsg(r85, @selector(setFrame:), CGRectMake(16, 34, d2, 24));
    r87 = DYMsg(self, @selector(idPillIcon));
    r88 = DYMsg(r87, @selector(setFrame:), CGRectMake(9, 6, 12, 12));
    r89 = DYMsg(self, @selector(idPillLabel));
    r90 = DYMsg(r89, @selector(setFrame:), CGRectMake(25, 0.0, 12, 24));

label_0x43024c: ;
    r91 = DYMsg(self, @selector(bridge));
    r92 = DYMsg(r91, @selector(isMine));
    r93 = DYMsg(self, @selector(discoverBtn));
    r94 = DYMsg(r93, @selector(isHidden));
    r95 = DYMsg(self, @selector(discoverBtn));
    r96 = DYMsg(r95, @selector(isHidden));
    r97 = DYMsg(self, @selector(primaryBtn));
    r98 = DYMsg(r97, @selector(isHidden));
    if (!r98) goto label_0x430308;
    r99 = DYMsg(self, @selector(secondaryBtn));
    goto label_0x430364;

label_0x430308: ;
    r100 = DYMsg(self, @selector(primaryBtn));
    r101 = DYMsg(r100, @selector(setFrame:), CGRectMake(16, 0.5, d2, 32));
    r102 = DYMsg(self, @selector(secondaryBtn));

label_0x430364: ;
    r103 = DYMsg(r102, @selector(setFrame:), CGRectMake(d0, d1, d2, 32));
    r104 = DYMsg(self, @selector(discoverBtn));
    r105 = DYMsg(r104, @selector(isHidden));
    if ((r105 & 1)) goto label_0x4303c8;
    r106 = DYMsg(self, @selector(discoverBtn));
    r107 = DYMsg(r106, @selector(setFrame:), CGRectMake((d9 + -16), d1, d2, 32));

label_0x4303c8: ;
    r108 = DYMsg(self, @selector(bridge));
    if (!r108) goto label_0x42fb28;
    if (d9 < 240) goto label_0x42fb28;
    r109 = DYMsg(self, @selector(bridge));
    r110 = DYMsg(r109, @selector(setDesiredHeaderHeight:), v2);
    if (240 <= 8) goto label_0x42fb28;
    r111 = DYMsg(self, @selector(bridge));
    r112 = DYMsg(r111, @selector(lastReportedHeaderHeight));
    if (d8 <= 4) goto label_0x42fb28;
    r113 = DYMsg(self, @selector(bridge));
    r114 = DYMsg(r113, @selector(setLastReportedHeaderHeight:), v2);
    r115 = DYMsg(self, @selector(bridge));
    r116 = DYMsg(r115, @selector(ownerVC));
    r117 = DYCallSDK(NSSelectorFromString, @"updateHeaderViewHeight");
    if (!r116) goto label_0x4304d4;
    r118 = DYCallSDK(objc_opt_respondsToSelector, r116, r117);
    if (!(r118 & 1)) goto label_0x4304d4;
    r119 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x10);
    goto label_0x42fb28;

label_0x4300b4: ;
label_0x4304d4: ;
    return;
}

// [0x4304dc..0x430678]
- (void)openAvatarPreview {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v2;
    r1 = DYMsg(self, @selector(bridge));
    r2 = DYMsg(r1, @selector(avatarSectionCtrl));
    if (!r2) goto label_0x430524;
    goto label_0x430564;

label_0x430524: ;
    r3 = DYMsg(self, @selector(bridge));
    r4 = DYMsg(r3, @selector(nativeAvatarCell));
    r5 = hook_or_fn_0x42c810(r4, @"delegate");
    r6 = DYCallSDK(NSSelectorFromString, @"showProfileAvatarPreview", @"delegate");
    if (!r5) goto label_0x43059c;
    r7 = DYCallSDK(objc_opt_respondsToSelector, r5, r6);
    if (!(r7 & 1)) goto label_0x43059c;
    r8 = DYMsg(r5, r6, v2);
    goto label_0x430668;
    if (r6 != 1) goto label_0x430674;
    r9 = DYCallSDK(objc_begin_catch, r8, r6);
    r10 = DYCallSDK(objc_end_catch, r9, r6);
    r11 = DYCallSDK(NSSelectorFromString, @"onTapGestureAction:", r6);
    if (!r5) goto label_0x43060c;
    r12 = DYCallSDK(objc_opt_respondsToSelector, r5, r11);
    if (!(r12 & 1)) goto label_0x43060c;
    r13 = DYMsg(self, @selector(bridge));
    r14 = DYMsg(r13, @selector(nativeAvatarCell));
    r15 = hook_or_fn_0x42c810(r14, @"tapGesture");
    r16 = DYMsg(r5, r11, r15);
    goto label_0x430664;
    if (r11 != 1) goto label_0x430674;
    r17 = DYCallSDK(objc_begin_catch, r16, r11, r15);
    r18 = DYCallSDK(objc_end_catch, r17, r11, r15);

label_0x43060c: ;
    r19 = DYMsg(self, @selector(bridge));
    r20 = DYMsg(r19, @selector(nativeAvatarCell));
    if (!r20) goto label_0x430668;
    r21 = DYMsg(self, @selector(bridge));
    r22 = DYMsg(r21, @selector(nativeAvatarCell));
    r23 = hook_or_fn_0x42c86c(r22);

label_0x430668: ;
    return;

label_0x430674: ;
    r24 = __Unwind_Resume();

label_0x430564: ;
label_0x43059c: ;
label_0x430664: ;
    return;
}

// [0x430678..0x430e1c]
- (void)handleAvatarTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110;
    DYVal local_0x50, local_0x90;
    DYVal stack_chk_guard, v2, v30, v8;
    r1 = DYMsg(self, @selector(boundProfileIsLive));
    if (!r1) goto label_0x430728;
    r2 = DYMsg(self, @selector(bridge));
    r3 = DYMsg(r2, @selector(liveCtrl));
    r4 = DYCallSDK(NSSelectorFromString, @"handleCustomTapAction", v30);
    r5 = DYCallSDK(NSSelectorFromString, @"enterAvatarLiveAction", v30);
    if (!r3) goto label_0x430724;
    r6 = DYCallSDK(objc_opt_respondsToSelector, r3, r4);
    if (!(r6 & 1)) goto label_0x4306f8;
    r7 = DYMsg(r3, r4, v2);
    goto label_0x430704;
    if (r4 != 1) goto label_0x430e18;
    r8 = DYCallSDK(objc_begin_catch, r7, r4);
    r9 = DYCallSDK(objc_end_catch, r8, r4);
    r10 = DYCallSDK(objc_opt_respondsToSelector, r3, r5);
    if (!(r10 & 1)) goto label_0x430724;
    r11 = DYMsg(r3, r5, v2);
    if (stack_chk_guard != stack_chk_guard) goto label_0x430e14;
    goto label_0x430a30;
    if (r5 != 1) goto label_0x430e18;
    r12 = DYCallSDK(objc_begin_catch, r3, r5);
    r13 = DYCallSDK(objc_end_catch, r12, r5);

label_0x430728: ;
    r14 = DYMsg(self, @selector(boundProfileHasStory));
    if (!r14) goto label_0x430dfc;
    r15 = DYMsg(self, @selector(bridge));
    r16 = hook_or_fn_0x42cbb8(r15);
    r17 = hook_or_fn_0x42c810(r16, @"userID");
    r18 = DYMsg(objc_getClass("NSString"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18);
    if (!(r19 & 1)) goto label_0x430790;
    goto label_0x43079c;

label_0x43079c: ;
    r20 = hook_or_fn_0x42c810(r16, @"secUid");
    r21 = DYMsg(objc_getClass("NSString"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21);
    if (!(r22 & 1)) goto label_0x4307cc;
    goto label_0x4307d8;

label_0x4307d8: ;
    r23 = DYMsg(self, @selector(bridge));
    r24 = DYMsg(r23, @selector(storyRingCtrl));
    if (!r24) goto label_0x430898;
    r25 = hook_or_fn_0x42c810(r24, @"colorRingFacade");
    if (!r25) goto label_0x430898;
    r26 = DYMsg(@"", @selector(length));
    if (!r26) goto label_0x430840;
    r27 = hook_or_fn_0x432670(r25, @"");

label_0x430840: ;
    g_data_0x88bf09 = 1;
    r28 = hook_or_fn_0x42c810(r25, @"currentItemId");
    r29 = DYMsg(@"", @selector(length));
    if (!r29) goto label_0x4308b0;
    r30 = hook_or_fn_0x4327a0(r29, @"currentItemId");
    r31 = DYMsg(r30, @selector(objectForKeyedSubscript:), @"");
    if (r28) goto label_0x4308b8;
    goto label_0x4308cc;

label_0x430898: ;
    g_data_0x88bf09 = 1;
    goto label_0x4309d0;

label_0x4308b0: ;
    if (!r28) goto label_0x4308cc;
    r32 = DYMsg(objc_getClass("NSString"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, r28, r32);
    if (!(r33 & 1)) goto label_0x4308cc;
    r34 = DYMsg(r28, @selector(length));
    if (r34) goto label_0x4308f8;
    r35 = DYMsg(0, @selector(length));
    if (!r35) goto label_0x4308f8;
    r36 = DYCallSDK(NSSelectorFromString, @"setCurrentItemId:", r32);
    r37 = DYCallSDK(objc_opt_respondsToSelector, 0, r36);
    if (!(r37 & 1)) goto label_0x4308f8;
    r38 = DYMsg(0, r36, 0);

label_0x4308f8: ;
    r39 = hook_or_fn_0x42c810(0, @"transitionManager");
    r40 = DYCallSDK(NSSelectorFromString, @"generateTransitionParams", @"transitionManager");
    if (!r39) goto label_0x430964;
    r41 = DYCallSDK(objc_opt_respondsToSelector, r39, r40);
    if (!(r41 & 1)) goto label_0x430964;
    r42 = DYMsg(r39, r40, v2);
    goto label_0x430968;
    if (r40 != 1) goto label_0x430e18;
    r43 = DYCallSDK(objc_begin_catch, r42, r40);
    r44 = DYCallSDK(objc_end_catch, r43, r40);
    goto label_0x4308f8;
    if (r40 != 1) goto label_0x430e18;
    r45 = DYCallSDK(objc_begin_catch, r44, r40);
    r46 = DYCallSDK(objc_end_catch, r45, r40);

label_0x430964: ;

label_0x430968: ;
    r47 = DYCallSDK(NSSelectorFromString, @"transferToStory25Feed");
    if (!r39) goto label_0x4309bc;
    r48 = DYCallSDK(objc_opt_respondsToSelector, r39, r47);
    if (!(r48 & 1)) goto label_0x4309bc;
    r49 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, 0, r49);
    if (!(r50 & 1)) goto label_0x4309bc;
    r51 = DYMsg(0, @selector(count));
    if (!r51) goto label_0x4309bc;
    r52 = DYMsg(r39, r47, v2);
    goto label_0x4309c0;
    if (r47 != 1) goto label_0x430e18;
    r53 = DYCallSDK(objc_begin_catch, r52, r47);
    r54 = DYCallSDK(objc_end_catch, r53, r47);

label_0x4309bc: ;

label_0x4309d0: ;
    if (!r24) goto label_0x430a0c;
    if ((0 & 1)) goto label_0x430a0c;
    r55 = DYCallSDK(NSSelectorFromString, @"handleCustomTapAction");
    r56 = DYCallSDK(objc_opt_respondsToSelector, r24, r55);
    if (!(r56 & 1)) goto label_0x430a0c;
    r57 = DYMsg(r24, r55, v2);
    goto label_0x430a10;
    if (r55 != 1) goto label_0x430e18;
    r58 = DYCallSDK(objc_begin_catch, r57, r55);
    r59 = DYCallSDK(objc_end_catch, r58, r55);

label_0x430a0c: ;
    if (!(0 & 1)) goto label_0x430a38;
    g_data_0x88bf09 = 0;
    if (stack_chk_guard != 0x88b000) goto label_0x430e14;

label_0x430a30: ;
    return;

label_0x430a38: ;
    r60 = DYMsg(@"", @selector(length));
    if (!r60) goto label_0x430b84;
    r61 = DYMsg(@"", @selector(length));
    if (!r61) goto label_0x430b7c;
    r62 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r63 = hook_or_fn_0x4327ec(r62);
    r64 = DYMsg(r63, @selector(objectForKeyedSubscript:), @"");
    r65 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r66 = DYCallSDK(objc_opt_isKindOfClass, r64, r65, @"");
    if (!(r66 & 1)) goto label_0x430ab4;
    r67 = DYMsg(r64, @selector(count));
    if (!r67) goto label_0x430ab4;
    r68 = DYMsg(r62, @selector(addEntriesFromDictionary:), r64);
    goto label_0x430b38;

label_0x430ab4: ;
    r69 = DYMsg(r62, @selector(setObject:forKeyedSubscript:), @"", @"author_id");
    r70 = DYMsg(@"", @selector(length));
    if (!r70) goto label_0x430ae4;
    r71 = DYMsg(r62, @selector(setObject:forKeyedSubscript:), @"", @"sec_uid");

label_0x430ae4: ;
    r72 = hook_or_fn_0x4327a0();
    r73 = DYMsg(r72, @selector(objectForKeyedSubscript:), @"");
    r74 = DYMsg(r73, @selector(length));
    if (!r74) goto label_0x430b20;
    r75 = DYMsg(r62, @selector(setObject:forKeyedSubscript:), r73, @"item_id");

label_0x430b20: ;
    r76 = DYMsg(r62, @selector(setObject:forKeyedSubscript:), @"others_homepage", @"enter_from");

label_0x430b38: ;
    r77 = DYCallSDK(NSSelectorFromString, @"AWERouter_stringByAddingQueryDict:");
    r78 = DYCallSDK(objc_opt_respondsToSelector, @"aweme://story25/feed", r77);
    if (!(r78 & 1)) goto label_0x430bb4;
    r79 = DYMsg(@"aweme://story25/feed", r77, r62);
    goto label_0x430bb8;
    g_data_0x88bf09 = 0;
    goto label_0x430dfc;
    if (r77 != 1) goto label_0x430e18;
    r80 = DYCallSDK(objc_begin_catch, r16, r77, r62);
    r81 = DYCallSDK(objc_end_catch, r80, r77, r62);

label_0x430bb4: ;
    r82 = DYMsg(objc_getClass("NSString"), @selector(class));
    r83 = DYCallSDK(objc_opt_isKindOfClass, 0, r82);
    if (!(r83 & 1)) goto label_0x430bcc;
    r84 = DYMsg(0, @selector(length));
    if (r84) goto label_0x430d44;

label_0x430bcc: ;
    r85 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), @"aweme://story25/feed");
    r86 = DYMsg(r62, @selector(count));
    r87 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r86);
    r88 = DYMsg(r62, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r88) goto label_0x430d00;

label_0x430c30: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x430c40;
    r89 = DYCallSDK(objc_enumerationMutation, r62);

label_0x430c40: ;
    r90 = DYMsg(r62, @selector(objectForKeyedSubscript:), v8[0]);
    r91 = DYMsg(objc_getClass("NSString"), @selector(class));
    r92 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r91, v8[0]);
    if ((r90 != 0) != 1) goto label_0x430ce4;
    r93 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (((r90 == r93) & 1)) goto label_0x430ce4;
    r94 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@");
    r95 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), v8[0], r94);
    r96 = DYMsg(r87, @selector(addObject:), r95);
    if ((0 + 1) < r88) goto label_0x430c34;
    r97 = DYMsg(r62, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r97) goto label_0x430c30;
    r98 = DYMsg(r85, @selector(setQueryItems:), r87);
    r99 = DYMsg(r85, @selector(URL));
    r100 = DYMsg(r99, @selector(absoluteString));

label_0x430d44: ;
    r101 = DYMsg(r100, @selector(length));
    if (!r101) goto label_0x430dc0;
    r102 = DYCallSDK(NSSelectorFromString, @"transferToURLString:");
    if (!DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x430d78;
    r103 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r102);
    if ((r103 & 1)) goto label_0x430d94;

label_0x430d78: ;
    r104 = DYCallSDK(NSSelectorFromString, @"openURLString:");
    if (((DYCallSDK(NSClassFromString, @"AWERouter") == 0) & 1)) goto label_0x430dc0;
    r105 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r104);
    if (!(r105 & 1)) goto label_0x430dc0;
    r106 = DYMsg(DYCallSDK(NSClassFromString, @"AWERouter"), r104, r100);
    goto label_0x430dc8;
    if (r104 != 1) goto label_0x430e18;
    r107 = DYCallSDK(objc_begin_catch, r106, r104, r100);
    r108 = DYCallSDK(objc_end_catch, r107, r104, r100);

label_0x430dc0: ;
    g_data_0x88bf09 = 0;
    if (!(1 & 1)) goto label_0x430e04;

label_0x430dfc: ;
    r109 = DYMsg(self, @selector(openAvatarPreview));
    if (stack_chk_guard != v8) goto label_0x430e14;
    return;

label_0x430e14: ;

label_0x430e18: ;
    r110 = __Unwind_Resume();

label_0x4306f8: ;
label_0x430704: ;
label_0x430724: ;
label_0x430790: ;
label_0x4307cc: ;
label_0x4308b8: ;
label_0x4308cc: ;
label_0x4309c0: ;
label_0x430a10: ;
label_0x430b7c: ;
label_0x430b84: ;
label_0x430bb8: ;
label_0x430c34: ;
label_0x430ce4: ;
label_0x430d00: ;
label_0x430d94: ;
label_0x430dc8: ;
label_0x430e04: ;
    return;
}

// [0x430e1c..0x430efc]
- (void)handleAvatarLongPress:(id)handleAvatarLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(handleAvatarLongPress, @selector(state));
    if (r1 != 1) goto label_0x430e7c;
    r2 = hook_or_fn_0x45c5d0(r1, handleAvatarLongPress);
    if (!r2) goto label_0x430e50;
    r3 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r4 = DYMsg(r3, @selector(impactOccurred));

label_0x430e50: ;
    r5 = DYMsg(self, @selector(boundProfileHasStory));
    if ((r5 & 1)) goto label_0x430e68;
    r6 = DYMsg(self, @selector(boundProfileIsLive));
    if (!r6) goto label_0x430e84;

label_0x430e68: ;
    DYMsg(self, @selector(openAvatarPreview));
    return;

label_0x430e7c: ;
    return;

label_0x430e84: ;
    r7 = DYMsg(self, @selector(bridge));
    r8 = hook_or_fn_0x42cbb8(r7);
    r9 = DYMsg(self, @selector(avatarImageView));
    r10 = DYMsg(r9, @selector(image));
    r11 = DYMsg(self, @selector(window));
    r12 = hook_or_fn_0x4320dc(r8, r10, r11);
    return;
}

// [0x430efc..0x430f90]
- (void)handleAvatarPlusTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(bridge));
    r2 = DYMsg(r1, @selector(nativeAvatarPlusBtn));
    if (!r2) goto label_0x430f78;
    r3 = DYMsg(self, @selector(bridge));
    r4 = DYMsg(r3, @selector(nativeAvatarPlusBtn));
    r5 = hook_or_fn_0x42c86c(r4);
    if (!(r5 & 1)) goto label_0x430f7c;
    return;

label_0x430f7c: ;
    hook_or_fn_0x46a294();
    return;

label_0x430f78: ;
    return;
}

// [0x430f90..0x43135c]
- (void)handleStatTap:(id)handleStatTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v3, v30, v8, w1;
    double d0 = 0.0;
    r1 = DYMsg(handleStatTap, @selector(tag));
    r2 = DYMsg(self, @selector(bridge));
    r3 = DYMsg(r2, @selector(nativeStatsCell));
    if (r1 > 4) goto label_0x43116c;
    ((0x430ffc + (DYVal(0x5c23ba)[r1] << 2)))(r2, v30, handleStatTap);
    return;
    r4 = hook_or_fn_0x45c5d0(r2, v30, handleStatTap);
    if (!r4) goto label_0x431014;
    r5 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r6 = DYMsg(r5, @selector(impactOccurred));

label_0x431014: ;
    r7 = DYMsg(self, @selector(bridge));
    r8 = DYMsg(r7, @selector(nativeSegmentView));
    if (!r8) goto label_0x431188;
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r8);
    r10 = DYMsg(r9, @selector(count));
    if (!r10) goto label_0x431174;
    r11 = DYMsg(r9, @selector(firstObject));
    r12 = DYMsg(r9, @selector(removeObjectAtIndex:), 0);
    if (r11 == r8) goto label_0x4310c0;
    r13 = hook_or_fn_0x42cb80(r11, @"AWERLSegmentItemView", 0);
    if (!r13) goto label_0x4310c0;
    r14 = DYMsg(r11, @selector(convertPoint:toView:), r8, v3);
    if (d0 <= 1.79769e+308) goto label_0x431124;
    goto label_0x431120;
    r15 = DYMsg(r11, @selector(subviews));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (!r16) goto label_0x431120;

label_0x4310e8: ;
    if ((*DYVal(v8)) == DYVal(CGPointZero)) goto label_0x4310f8;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x4310f8: ;
    r18 = DYMsg(r9, @selector(addObject:), v8[0]);
    if ((0 + 1) < r16) goto label_0x4310ec;
    r19 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (r19) goto label_0x4310e8;
    goto label_0x431058;
    if (r3) goto label_0x431140;
    goto label_0x431338;
    if (!r3) goto label_0x431338;

label_0x431140: ;
    r20 = DYCallSDK(NSSelectorFromString, @"handleClickWithItemId:");
    r21 = DYCallSDK(objc_opt_respondsToSelector, r3, r20);
    if (!(r21 & 1)) goto label_0x4311a0;
    r22 = DYMsg(r3, r20, 4);
    goto label_0x431338;
    if (r3) goto label_0x431140;
    goto label_0x431338;

label_0x43116c: ;
    if (r3) goto label_0x431330;
    goto label_0x431338;

label_0x431174: ;
    if (!1) goto label_0x431180;
    r23 = hook_or_fn_0x42c86c(1);
    goto label_0x431338;
    if (w1 != 1) goto label_0x431358;
    r24 = DYCallSDK(objc_begin_catch, r20);
    r25 = DYCallSDK(objc_end_catch, r24);

label_0x4311a0: ;
    r26 = hook_or_fn_0x42c810(r3, @"socialStatisticView");
    r27 = hook_or_fn_0x42c810(r26, @"itemContainers");
    r28 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28);
    if (!(r29 & 1)) goto label_0x4311f8;
    r30 = hook_or_fn_0x42c810(r26, @"itemContainers");
    goto label_0x4311fc;

label_0x4311f8: ;
    r31 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), 1);
    r32 = DYMsg(0, @selector(objectForKeyedSubscript:), r31);
    if (!r26) goto label_0x4312a0;
    if (r32) goto label_0x4312a0;
    r33 = DYMsg(r26, @selector(subviews));
    r34 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r34) goto label_0x431290;

label_0x431258: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x431268;
    r35 = DYCallSDK(objc_enumerationMutation, r33);
    r36 = DYMsg((*DYVal(v8))[0], @selector(tag));
    if (r36 == 1) goto label_0x431298;
    if ((0 + 1) < r34) goto label_0x43125c;
    r37 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r37) goto label_0x431258;

label_0x431290: ;
    goto label_0x43129c;

label_0x4312a0: ;
    if (!0) goto label_0x431324;
    r38 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r39 = DYCallSDK(objc_opt_isKindOfClass, 0, r38);
    if (!(r39 & 1)) goto label_0x4312c8;
    r40 = DYMsg(0, @selector(sendActionsForControlEvents:), 64);
    goto label_0x431314;

label_0x4312c8: ;
    r41 = DYCallSDK(NSSelectorFromString, @"p_handleTap:");
    if (!(r26 != 0)) goto label_0x431308;
    r42 = DYCallSDK(objc_opt_respondsToSelector, r26, r41);
    if (!(r42 & 1)) goto label_0x431308;
    r43 = DYMsg(r26, r41, 0);
    goto label_0x431314;
    if (r41 != 1) goto label_0x431358;
    r44 = DYCallSDK(objc_begin_catch, r43, r41, 0);
    r45 = DYCallSDK(objc_end_catch, r44, r41, 0);

label_0x431308: ;
    r46 = hook_or_fn_0x42c86c(0);
    if (!(r46 & 1)) goto label_0x431324;
    goto label_0x431338;

label_0x431330: ;
    r47 = hook_or_fn_0x42c86c(r3);
    if (stack_chk_guard != v8) goto label_0x431354;
    return;

label_0x431354: ;

label_0x431358: ;
    r48 = __Unwind_Resume();

label_0x431058: ;
label_0x4310c0: ;
label_0x4310ec: ;
label_0x431120: ;
label_0x431124: ;
label_0x431180: ;
label_0x431188: ;
label_0x4311fc: ;
label_0x43125c: ;
label_0x431268: ;
label_0x431298: ;
label_0x43129c: ;
label_0x431314: ;
label_0x431324: ;
label_0x431338: ;
    return;
}

// [0x43135c..0x431594]
- (void)handlePrimaryTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal v2, w1;
    r1 = DYMsg(self, @selector(bridge));
    r2 = DYMsg(r1, @selector(isMine));
    if (!r2) goto label_0x4313cc;
    r3 = DYMsg(self, @selector(bridge));
    r4 = DYMsg(r3, @selector(nativeEditCell));
    r5 = DYCallSDK(NSSelectorFromString, @"onTapGestureAction:");
    if (!r4) goto label_0x431568;
    r6 = DYCallSDK(objc_opt_respondsToSelector, r4, r5);
    if (!(r6 & 1)) goto label_0x431568;
    r7 = DYMsg(r4, r5, 0);
    goto label_0x431570;

label_0x4313cc: ;
    r8 = hook_or_fn_0x45c5d0();
    if (!r8) goto label_0x4313e4;
    r9 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r10 = DYMsg(r9, @selector(impactOccurred));

label_0x4313e4: ;
    r11 = DYMsg(r4, @selector(bridge));
    r12 = DYMsg(r11, @selector(nativeFollowBtn));
    if (!r12) goto label_0x431448;
    r13 = DYMsg(r4, @selector(bridge));
    r14 = DYMsg(r13, @selector(nativeFollowBtn));
    r15 = hook_or_fn_0x42c86c(r14);
    if (!(r15 & 1)) goto label_0x43144c;
    goto label_0x4314e8;

label_0x43144c: ;
    r16 = DYMsg(r4, @selector(bridge));
    r17 = DYMsg(r16, @selector(headerVC));
    if (!r17) goto label_0x4314e8;
    r18 = DYCallSDK(NSSelectorFromString, @"relationBtnClickedWithTag:");
    r19 = DYMsg(r4, @selector(bridge));
    r20 = DYMsg(r19, @selector(headerVC));
    r21 = DYCallSDK(objc_opt_respondsToSelector, r20, r18);
    if (!(r21 & 1)) goto label_0x4314e8;
    r22 = DYMsg(r4, @selector(bridge));
    r23 = DYMsg(r22, @selector(headerVC));
    r24 = DYMsg(r23, r18, 0);

label_0x4314e8: ;
    r25 = DYMsg(r4, @selector(localOtherFollowed));
    r26 = DYMsg(r4, @selector(setLocalOtherFollowed:), v2);
    r27 = DYMsg(r4, @selector(bridge));
    r28 = DYMsg(r4, @selector(refreshWithBridge:), r27);
    r29 = DYMsg(r4, @selector(localOtherFollowed));
    if (!r29) goto label_0x431550;
    r30 = DYMsg(r4, @selector(bridge));
    r31 = hook_or_fn_0x42cbb8(r30, r27);
    r32 = hook_or_fn_0x47cb18(r31, r27);
    goto label_0x431570;

label_0x431550: ;
    return;
    if (w1 != 1) goto label_0x431590;
    r33 = DYCallSDK(objc_begin_catch);
    r34 = DYCallSDK(objc_end_catch, r33);

label_0x431568: ;
    r35 = hook_or_fn_0x42c86c(r30);

label_0x431570: ;
    return;
    if (w1 != 1) goto label_0x431590;
    r36 = DYCallSDK(objc_begin_catch, r30);
    r37 = DYCallSDK(objc_end_catch, r36);
    goto label_0x4314e8;

label_0x431590: ;
    r38 = __Unwind_Resume();

label_0x431448: ;
    return;
}

// [0x431594..0x43188c]
- (void)handleSecondaryTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x10;
    DYVal stack_chk_guard, v0;
    r1 = DYMsg(self, @selector(bridge));
    r2 = DYMsg(r1, @selector(isMine));
    if (!r2) goto label_0x43164c;
    r3 = DYMsg(self, @selector(resolvedDouyinID));
    r4 = DYMsg(self, @selector(nicknameLabel));
    r5 = DYMsg(r4, @selector(text));
    r6 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    if (!r6) goto label_0x4316ac;
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@（抖音号：%@）");
    goto label_0x4316b4;

label_0x43164c: ;
    r8 = DYMsg(v0, @selector(bridge));
    r9 = DYMsg(r8, @selector(nativeMessageBtn));
    if (!r9) goto label_0x43174c;
    r10 = DYMsg(self, @selector(bridge));
    r11 = DYMsg(r10, @selector(nativeMessageBtn));
    r12 = hook_or_fn_0x42c86c(r11);
    if (!(r12 & 1)) goto label_0x431750;
    goto label_0x431848;

label_0x4316b4: ;
    r13 = DYMsg(self, @selector(bridge));
    r14 = DYMsg(r13, @selector(ownerVC));
    if (!r14) goto label_0x4317fc;
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x10, 1);
    r16 = DYMsg(DYMsg(objc_getClass("UIActivityViewController"), @selector(alloc)), @selector(initWithActivityItems:applicationActivities:), r15, 0);
    r17 = DYMsg(self, @selector(bridge));
    r18 = DYMsg(r17, @selector(ownerVC));
    r19 = DYMsg(r18, @selector(presentViewController:animated:completion:), r16, 1, 0);
    goto label_0x43183c;

label_0x431750: ;
    r20 = DYMsg(r17, @selector(bridge));
    r21 = DYMsg(r20, @selector(headerVC));
    if (!r21) goto label_0x431848;
    r22 = DYCallSDK(NSSelectorFromString, @"sendMsgBtnClicked:");
    r23 = DYMsg(r17, @selector(bridge));
    r24 = DYMsg(r23, @selector(headerVC));
    r25 = DYCallSDK(objc_opt_respondsToSelector, r24, r22);
    if (!(r25 & 1)) goto label_0x431848;
    r26 = DYMsg(r17, @selector(bridge));
    r27 = DYMsg(r26, @selector(headerVC));
    r28 = DYMsg(r27, r22, 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x431884;
    return;

label_0x4317fc: ;
    r29 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r30 = DYMsg(r29, @selector(setString:), r24);
    r31 = DYMsg(r26, @selector(window));
    r32 = hook_or_fn_0x42711c(r31, @"已复制主页名片", r24);
    if (stack_chk_guard != stack_chk_guard) goto label_0x431884;
    return;
    if (@"已复制主页名片" != 1) goto label_0x431888;
    r33 = DYCallSDK(objc_begin_catch, r22, @"已复制主页名片", r24);
    if (stack_chk_guard != stack_chk_guard) goto label_0x431884;
    DYCallSDK(objc_end_catch, r33, @"已复制主页名片", r24);
    return;

label_0x431884: ;

label_0x431888: ;
    r34 = __Unwind_Resume();

label_0x4316ac: ;
label_0x43174c: ;
label_0x43183c: ;
label_0x431848: ;
    return;
}

// [0x43188c..0x431964]
- (void)handleDiscoverTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0, w1;
    r1 = DYMsg(self, @selector(bridge));
    r2 = DYMsg(r1, @selector(isMine));
    r3 = DYMsg(self, @selector(bridge));
    if (!r2) goto label_0x431900;
    r4 = DYMsg(r3, @selector(navAddFriendCtrl));
    r5 = DYCallSDK(NSSelectorFromString, @"addFriendButtonClicked:");
    if (!r4) goto label_0x431928;
    r6 = DYCallSDK(objc_opt_respondsToSelector, r4, r5);
    if (!(r6 & 1)) goto label_0x431928;
    r7 = DYMsg(r4, r5, 0);
    goto label_0x431954;

label_0x431900: ;
    r8 = DYMsg(v0, @selector(nativeSimilarBtn));
    r9 = hook_or_fn_0x42c86c(r8);
    goto label_0x431950;
    if (w1 != 1) goto label_0x431960;
    r10 = DYCallSDK(objc_begin_catch, r9);
    r11 = DYCallSDK(objc_end_catch, r10);

label_0x431928: ;
    r12 = DYMsg(r8, @selector(bridge));
    r13 = DYMsg(r12, @selector(nativeAddFriendView));
    r14 = hook_or_fn_0x42c86c(r13);

label_0x431954: ;
    return;

label_0x431960: ;
    r15 = __Unwind_Resume();

label_0x431950: ;
    return;
}

// [0x431964..0x431a10]
- (void)handleCopyIDTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(resolvedDouyinID));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x431a08;
    r3 = DYMsg(self, @selector(resolvedDouyinID));
    r4 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r5 = DYMsg(r4, @selector(setString:), r3);
    r6 = hook_or_fn_0x45c5d0(r3, r3);
    if (!r6) goto label_0x4319dc;
    r7 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r8 = DYMsg(r7, @selector(impactOccurred));

label_0x4319dc: ;
    r9 = DYMsg(self, @selector(window));
    r10 = hook_or_fn_0x42711c(r9, @"已复制抖音号");
    return;

label_0x431a08: ;
    return;
}

// [0x431a10..0x431b04]
- (void)handleNoteTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x28;
    DYVal v0;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(bridge));
    r2 = DYMsg(r1, @selector(isMine));
    if (!r2) goto label_0x431af0;
    r3 = DYMsg(self, @selector(window));
    if (!r3) goto label_0x431aec;
    r4 = hook_or_fn_0x45c5d0(r3);
    if (!r4) goto label_0x431a70;
    r5 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r6 = DYMsg(r5, @selector(impactOccurred));

label_0x431a70: ;
    if (!g_data_0x88bc98) goto label_0x431a8c;
    r7 = DYMsg(g_data_0x88bc98, @selector(removeFromSuperview));
    g_data_0x88bc98 = 0;

label_0x431a8c: ;
    r8 = DYMsg(r3, @selector(bounds));
    r9 = DYMsg(DYMsg(objc_getClass("DIInsNoteComposerOverlay"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    g_data_0x88bc98 = r9;
    *&local_0x28 = /* weak */ self;
    r10 = DYMsg(r9, @selector(presentInWindow:onSaved:), r3, &local_0x0);

label_0x431af0: ;
    return;
    r11 = __Unwind_Resume(v0);

label_0x431aec: ;
    return;
}

// [0x431b04..0x431b20]
- (id)bridge {
    return self->_bridge;
}

// [0x431b20..0x431b30]
- (void)setBridge:(id)bridge {
    self->_bridge = bridge;
    return;
}

// [0x431b30..0x431b3c]
- (id)avatarOuterRing {
    return self->_avatarOuterRing;
}

// [0x431b3c..0x431b68]
- (void)setAvatarOuterRing:(id)avatarOuterRing {
    self->_avatarOuterRing = avatarOuterRing;
    return;
}

// [0x431b68..0x431b74]
- (id)avatarRingGradLayer {
    return self->_avatarRingGradLayer;
}

// [0x431b74..0x431ba0]
- (void)setAvatarRingGradLayer:(id)avatarRingGradLayer {
    self->_avatarRingGradLayer = avatarRingGradLayer;
    return;
}

// [0x431ba0..0x431bac]
- (id)avatarRingMaskLayer {
    return self->_avatarRingMaskLayer;
}

// [0x431bac..0x431bd8]
- (void)setAvatarRingMaskLayer:(id)avatarRingMaskLayer {
    self->_avatarRingMaskLayer = avatarRingMaskLayer;
    return;
}

// [0x431bd8..0x431be4]
- (BOOL)boundProfileHasStory {
    return self->_boundProfileHasStory;
}

// [0x431be4..0x431bf0]
- (void)setBoundProfileHasStory:(BOOL)boundProfileHasStory {
    self->_boundProfileHasStory = boundProfileHasStory;
    return;
}

// [0x431bf0..0x431bfc]
- (BOOL)boundProfileIsLive {
    return self->_boundProfileIsLive;
}

// [0x431bfc..0x431c08]
- (void)setBoundProfileIsLive:(BOOL)boundProfileIsLive {
    self->_boundProfileIsLive = boundProfileIsLive;
    return;
}

// [0x431c08..0x431c14]
- (id)avatarButton {
    return self->_avatarButton;
}

// [0x431c14..0x431c40]
- (void)setAvatarButton:(id)avatarButton {
    self->_avatarButton = avatarButton;
    return;
}

// [0x431c40..0x431c4c]
- (id)avatarImageView {
    return self->_avatarImageView;
}

// [0x431c4c..0x431c78]
- (void)setAvatarImageView:(id)avatarImageView {
    self->_avatarImageView = avatarImageView;
    return;
}

// [0x431c78..0x431c84]
- (id)avatarPlusBadge {
    return self->_avatarPlusBadge;
}

// [0x431c84..0x431cb0]
- (void)setAvatarPlusBadge:(id)avatarPlusBadge {
    self->_avatarPlusBadge = avatarPlusBadge;
    return;
}

// [0x431cb0..0x431cbc]
- (id)noteBubbleView {
    return self->_noteBubbleView;
}

// [0x431cbc..0x431ce8]
- (void)setNoteBubbleView:(id)noteBubbleView {
    self->_noteBubbleView = noteBubbleView;
    return;
}

// [0x431ce8..0x431cf4]
- (id)noteMainLabel {
    return self->_noteMainLabel;
}

// [0x431cf4..0x431d20]
- (void)setNoteMainLabel:(id)noteMainLabel {
    self->_noteMainLabel = noteMainLabel;
    return;
}

// [0x431d20..0x431d2c]
- (id)noteSubLabel {
    return self->_noteSubLabel;
}

// [0x431d2c..0x431d58]
- (void)setNoteSubLabel:(id)noteSubLabel {
    self->_noteSubLabel = noteSubLabel;
    return;
}

// [0x431d58..0x431d64]
- (id)nicknameLabel {
    return self->_nicknameLabel;
}

// [0x431d64..0x431d90]
- (void)setNicknameLabel:(id)nicknameLabel {
    self->_nicknameLabel = nicknameLabel;
    return;
}

// [0x431d90..0x431d9c]
- (id)statButtons {
    return self->_statButtons;
}

// [0x431d9c..0x431dc8]
- (void)setStatButtons:(id)statButtons {
    self->_statButtons = statButtons;
    return;
}

// [0x431dc8..0x431dd4]
- (id)statNumLabels {
    return self->_statNumLabels;
}

// [0x431dd4..0x431e00]
- (void)setStatNumLabels:(id)statNumLabels {
    self->_statNumLabels = statNumLabels;
    return;
}

// [0x431e00..0x431e0c]
- (id)statSubLabels {
    return self->_statSubLabels;
}

// [0x431e0c..0x431e38]
- (void)setStatSubLabels:(id)statSubLabels {
    self->_statSubLabels = statSubLabels;
    return;
}

// [0x431e38..0x431e44]
- (NSInteger)activeStatSlotCount {
    return self->_activeStatSlotCount;
}

// [0x431e44..0x431e50]
- (void)setActiveStatSlotCount:(NSInteger)activeStatSlotCount {
    self->_activeStatSlotCount = activeStatSlotCount;
    return;
}

// [0x431e50..0x431e5c]
- (id)bioLabel {
    return self->_bioLabel;
}

// [0x431e5c..0x431e88]
- (void)setBioLabel:(id)bioLabel {
    self->_bioLabel = bioLabel;
    return;
}

// [0x431e88..0x431e94]
- (id)idPillBtn {
    return self->_idPillBtn;
}

// [0x431e94..0x431ec0]
- (void)setIdPillBtn:(id)idPillBtn {
    self->_idPillBtn = idPillBtn;
    return;
}

// [0x431ec0..0x431ecc]
- (id)idPillIcon {
    return self->_idPillIcon;
}

// [0x431ecc..0x431ef8]
- (void)setIdPillIcon:(id)idPillIcon {
    self->_idPillIcon = idPillIcon;
    return;
}

// [0x431ef8..0x431f04]
- (id)idPillLabel {
    return self->_idPillLabel;
}

// [0x431f04..0x431f30]
- (void)setIdPillLabel:(id)idPillLabel {
    self->_idPillLabel = idPillLabel;
    return;
}

// [0x431f30..0x431f3c]
- (id)primaryBtn {
    return self->_primaryBtn;
}

// [0x431f3c..0x431f68]
- (void)setPrimaryBtn:(id)primaryBtn {
    self->_primaryBtn = primaryBtn;
    return;
}

// [0x431f68..0x431f74]
- (id)secondaryBtn {
    return self->_secondaryBtn;
}

// [0x431f74..0x431fa0]
- (void)setSecondaryBtn:(id)secondaryBtn {
    self->_secondaryBtn = secondaryBtn;
    return;
}

// [0x431fa0..0x431fac]
- (id)discoverBtn {
    return self->_discoverBtn;
}

// [0x431fac..0x431fd8]
- (void)setDiscoverBtn:(id)discoverBtn {
    self->_discoverBtn = discoverBtn;
    return;
}

// [0x431fd8..0x431fe4]
- (id)resolvedDouyinID {
    return self->_resolvedDouyinID;
}

// [0x431fe4..0x431ff0]
- (void)setResolvedDouyinID:(id)resolvedDouyinID {
    self->_resolvedDouyinID = resolvedDouyinID;
    return;
}

// [0x431ff0..0x431ffc]
- (BOOL)localOtherFollowed {
    return self->_localOtherFollowed;
}

// [0x431ffc..0x432008]
- (void)setLocalOtherFollowed:(BOOL)localOtherFollowed {
    self->_localOtherFollowed = localOtherFollowed;
    return;
}


@end
