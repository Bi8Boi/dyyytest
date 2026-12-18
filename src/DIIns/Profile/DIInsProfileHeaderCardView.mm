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
    if (!DY_SDK_CALL(NSClassFromString, arg1)) goto label_0x42cba4;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, arg1), arg2, arg3);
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
    r1 = [(id)arg0 ownerVC];
    r2 = hook_or_fn_0x42c810(r1, @"userModel", arg2, arg3);
    if (!r2) goto label_0x42cc18;
    goto label_0x42cd40;

label_0x42cc10: ;
    goto label_0x42ce44;

label_0x42cc18: ;
    r3 = [(id)arg0 ownerVC];
    r4 = hook_or_fn_0x42c810(r3, @"user");
    if (!r4) goto label_0x42cc50;
    goto label_0x42cd38;

label_0x42cc50: ;
    r5 = [(id)arg0 ownerVC];
    r6 = hook_or_fn_0x42c810(r5, @"profileHeaderVC");
    r7 = hook_or_fn_0x42c810(r6, @"user");
    if (!r7) goto label_0x42cca0;
    goto label_0x42cd2c;

label_0x42cca0: ;
    r8 = [(id)arg0 headerVC];
    r9 = hook_or_fn_0x42c810(r8, @"user");
    if (!r9) goto label_0x42ccd8;
    goto label_0x42cd24;

label_0x42ccd8: ;
    r10 = [(id)arg0 ownerVC];
    r11 = hook_or_fn_0x42c810(r10, @"model");
    r12 = hook_or_fn_0x42c810(r11, @"author");
    if (!r12) goto label_0x42cd58;
    goto label_0x42ce40;
    r13 = [(id)arg0 isMine];
    if (!r13) goto label_0x42ce3c;
    r14 = DY_SDK_CALL(NSSelectorFromString, @"sharedService", @"author");
    if (!DY_SDK_CALL(NSClassFromString, @"AWEUserService")) goto label_0x42ce3c;
    r15 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEUserService"), r14);
    if (!(r15 & 1)) goto label_0x42ce3c;
    r16 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEUserService"), r14, v2);
    r17 = DY_SDK_CALL(NSSelectorFromString, @"currentLoginUser", r14);
    if (!r16) goto label_0x42cdd8;
    r18 = DY_SDK_CALL(objc_opt_respondsToSelector, r16, r17);
    if (!(r18 & 1)) goto label_0x42cdd8;
    r19 = objc_msgSend(r16, r17, v2);
    if (!r19) goto label_0x42cdd8;
    goto label_0x42ce40;

label_0x42cdd8: ;
    r20 = hook_or_fn_0x42c810(r16, @"serviceImp");
    if (!r20) goto label_0x42ce28;
    r21 = DY_SDK_CALL(objc_opt_respondsToSelector, r20, r17);
    if (!(r21 & 1)) goto label_0x42ce28;
    r22 = objc_msgSend(r20, r17, v2);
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
    r23 = DY_SDK_CALL(objc_begin_catch);
    r24 = DY_SDK_CALL(objc_end_catch, r23);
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
    r2 = [NSString class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x42cf58;
    r4 = [(id)r1 length];
    if (!r4) goto label_0x42cf58;
    r5 = [(id)arg0 boundUserID];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x42cf4c;
    r7 = [(id)arg0 boundUserID];
    r8 = [(id)r7 isEqualToString:r1];
    if ((r8 & 1)) goto label_0x42cf50;
    r9 = [(id)arg0 setCapturedDouyinID:0];
    r10 = [(id)arg0 setCapturedAvatarImage:0];
    r11 = [(id)arg0 setFetchedAvatarURL:0];
    r12 = [(id)arg0 setStoryRingCtrl:0];
    r13 = [(id)arg0 setLiveCtrl:0];
    r14 = [(id)arg0 setDesiredHeaderHeight:0];
    r15 = [(id)arg0 setLastReportedHeaderHeight:0];
    goto label_0x42cf50;
    r16 = [(id)arg0 setBoundUserID:r1];

label_0x42cf58: ;
    r17 = [(id)arg0 capturedDouyinID];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x42cf8c;
    r19 = [(id)arg0 capturedDouyinID];
    goto label_0x42d014;

label_0x42cf8c: ;
    r20 = hook_or_fn_0x42c810(arg1, @"uniqueID");
    r21 = [NSString class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21);
    if (!(r22 & 1)) goto label_0x42cfc8;
    r23 = [(id)r20 length];
    if (!r23) goto label_0x42cfc8;
    goto label_0x42d010;

label_0x42cfc8: ;
    r24 = hook_or_fn_0x42c810(arg1, @"shortID");
    r25 = [NSString class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r25);
    if (!(r26 & 1)) goto label_0x42d004;
    r27 = [(id)r24 length];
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
    r1 = [(id)*(arg0 + 0x20) bridge];
    r2 = [(id)*(arg0 + 0x20) refreshWithBridge:r1];
    goto label_0x4320d0;

label_0x4320cc: ;
    r3 = [(id)v0 playNotePublishedAnimation];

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
    r1 = [@[@"avatarLarger", @"avatar300", @"avatarLarge", @"avatarMedium", @"avatarThumb"] countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xe8) count:16];
    if (!r1) goto label_0x432354;

label_0x432158: ;

label_0x43215c: ;
    if ((*v8) == (*r1)) goto label_0x432174;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatarLarger", @"avatar300", @"avatarLarge", @"avatarMedium", @"avatarThumb"]);

label_0x432174: ;
    r3 = hook_or_fn_0x42c810(arg0, v8[0]);
    if (!r3) goto label_0x432324;
    r4 = [@[@"URLList", @"originURLList", @"urlList"] countByEnumeratingWithState:&local_0xc0 objects:&local_0x1c8 count:16];
    if (!r4) goto label_0x43231c;

label_0x4321d0: ;

label_0x4321d4: ;
    if ((*v8) == (*r4)) goto label_0x4321ec;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"URLList", @"originURLList", @"urlList"]);

label_0x4321ec: ;
    r6 = hook_or_fn_0x42c810(r3, v8[0]);
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7);
    if (!(r8 & 1)) goto label_0x4322d0;
    r9 = [(id)r6 countByEnumeratingWithState:&local_0x80 objects:&local_0x148 count:16];
    if (!r9) goto label_0x4322c8;

label_0x432238: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x432248;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x432248: ;
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r11);
    if ((r12 & 1)) goto label_0x432294;
    r13 = [NSURL class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r13);
    if (!(r14 & 1)) goto label_0x432290;
    r15 = [v8[0] absoluteString];
    goto label_0x432298;

label_0x432290: ;
    r16 = [0 length];
    if (!r16) goto label_0x4322ac;
    r17 = [0 hasPrefix:@"http"];
    if (r17) goto label_0x4322d8;
    if ((0 + 1) < r9) goto label_0x43223c;
    r18 = [(id)r6 countByEnumeratingWithState:&local_0x80 objects:&local_0x148 count:16];
    if (r18) goto label_0x432238;

label_0x4322c8: ;
    goto label_0x4322dc;

label_0x4322d0: ;
    goto label_0x4322e4;
    r19 = [0 length];
    if (!(r19 == 0)) goto label_0x43231c;
    if ((0 + 1) < r4) goto label_0x4321d4;
    r20 = [@[@"URLList", @"originURLList", @"urlList"] countByEnumeratingWithState:&local_0xc0 objects:&local_0x1c8 count:16];
    if (r20) goto label_0x4321d0;
    r21 = [0 length];
    if (r21) goto label_0x43235c;
    if ((v9 + 1) < r20) goto label_0x43215c;
    r22 = [@[@"avatarLarger", @"avatar300", @"avatarLarge", @"avatarMedium", @"avatarThumb"] countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xe8) count:16];
    if (r22) goto label_0x432158;
    goto label_0x432360;

label_0x432354: ;
    goto label_0x432360;

label_0x432360: ;
    r23 = [0 length];
    if (!r23) goto label_0x432418;
    r24 = [NSURL URLWithString:0];
    if (!r24) goto label_0x432418;
    *&local_0x78 = /* weak */ arg2;
    r25 = [NSURLSession sharedSession];
    r26 = [(id)r25 dataTaskWithURL:r24 completionHandler:&local_0x48];
    r27 = [(id)r26 resume];
    goto label_0x432420;

label_0x432418: ;
    r28 = hook_or_fn_0x432468();
    if ((*stack_chk_guard) != v8) goto label_0x432444;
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
    r1 = [DIProfImageSaveProxy new];
    if (arg1) goto label_0x4324c4;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 keyWindow];
    r4 = [(id)r1 setWindow:r3];
    if (arg1) goto label_0x4324d8;

label_0x4324d8: ;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, r1, @selector(image:didFinishSavingWithError:contextInfo:), r1, 1);
    r6 = DY_SDK_CALL(UIImageWriteToSavedPhotosAlbum, arg0, r1, @selector(image:didFinishSavingWithError:contextInfo:), 0);
    goto label_0x43253c;

label_0x4324fc: ;
    if (arg1) goto label_0x432528;
    r7 = UIApplication.sharedApplication;
    r8 = [(id)r7 keyWindow];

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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x432598;
    r2 = [UIImage imageWithData:arg1];
    goto label_0x43259c;

label_0x432598: ;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return arg1;

label_0x43259c: ;
    return (DYVal)DYVal();
}

// [0x432600..0x432670] // Refs: UIApplication
DYVal hook_or_fn_0x432600(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (arg0[0x20]) goto label_0x43261c;
    if (*(arg0 + 0x30)) goto label_0x432650;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 keyWindow];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x42d6ac;
    r2 = [UIColor colorWithDynamicProvider:__global_block_0x42b190];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setClipsToBounds:1];
    r5 = [UIView new];
    r1->_avatarOuterRing = r5;
    r6 = [UIColor clearColor];
    r7 = [r1->_avatarOuterRing setBackgroundColor:r6];
    r8 = [r1->_avatarOuterRing setUserInteractionEnabled:0];
    r9 = [r1->_avatarOuterRing setHidden:1];
    r10 = CAGradientLayer.layer;
    r1->_avatarRingGradLayer = r10;
    r11 = [r1->_avatarRingGradLayer setStartPoint:1];
    r12 = [r1->_avatarRingGradLayer setEndPoint:1];
    r13 = CAShapeLayer.layer;
    r1->_avatarRingMaskLayer = r13;
    r14 = [UIColor clearColor];
    r15 = [(id)r14 CGColor];
    r16 = [r1->_avatarRingMaskLayer setFillColor:r15];
    r17 = [UIColor whiteColor];
    r18 = [(id)r17 CGColor];
    r19 = [r1->_avatarRingMaskLayer setStrokeColor:r18];
    r20 = [r1->_avatarRingMaskLayer setLineWidth:r18];
    r21 = [r1->_avatarRingGradLayer setMask:r1->_avatarRingMaskLayer];
    r22 = [r1->_avatarOuterRing layer];
    r23 = [(id)r22 addSublayer:r1->_avatarRingGradLayer];
    r24 = [(id)r1 addSubview:r1->_avatarOuterRing];
    r25 = [UIButton buttonWithType:0];
    r1->_avatarButton = r25;
    r26 = [r1->_avatarButton addTarget:r1 action:@selector(handleAvatarTap) forControlEvents:64];
    r27 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleAvatarLongPress:)];
    r28 = [(id)r27 setMinimumPressDuration:r1];
    r29 = [r1->_avatarButton addGestureRecognizer:r27];
    r30 = [(id)r1 addSubview:r1->_avatarButton];
    r31 = [UIImageView new];
    r1->_avatarImageView = r31;
    r32 = [r1->_avatarImageView setContentMode:2];
    r33 = [r1->_avatarImageView setClipsToBounds:1];
    r34 = [r1->_avatarImageView layer];
    r35 = [(id)r34 setCornerRadius:43];
    r36 = [r1->_avatarImageView layer];
    r37 = [(id)r36 setBorderWidth:0.5];
    r38 = [UIColor colorWithRed:1 green:@selector(handleAvatarLongPress:) blue:64 alpha:v5];
    r39 = [(id)r38 CGColor];
    r40 = [r1->_avatarImageView layer];
    r41 = [(id)r40 setBorderColor:r39];
    r42 = [r1->_avatarImageView setUserInteractionEnabled:0];
    r43 = [r1->_avatarButton addSubview:r1->_avatarImageView];
    r44 = [UIButton buttonWithType:0];
    r1->_avatarPlusBadge = r44;
    r45 = [r1->_avatarPlusBadge layer];
    r46 = [(id)r45 setCornerRadius:15];
    r47 = [r1->_avatarPlusBadge layer];
    r48 = [(id)r47 setBorderWidth:4];
    r49 = [r1->_avatarPlusBadge addTarget:r1 action:@selector(handleAvatarPlusTap) forControlEvents:64];
    r50 = [(id)r1 addSubview:r1->_avatarPlusBadge];
    r51 = [[DIInsIconicNoteBubbleView alloc] initWithFrame:CGRectMake(4, 0.0627451, 0.0784314, 0.15)];
    r1->_noteBubbleView = r51;
    r52 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleNoteTap)];
    r53 = [r1->_noteBubbleView addGestureRecognizer:r52];
    r54 = [(id)r1 addSubview:r1->_noteBubbleView];
    r55 = [UILabel new];
    r1->_noteMainLabel = r55;
    r56 = [UIFont systemFontOfSize:r1->_noteBubbleView weight:@selector(handleNoteTap)];
    r57 = [r1->_noteMainLabel setFont:r56];
    r58 = [r1->_noteMainLabel setNumberOfLines:2];
    r59 = [r1->_noteMainLabel setTextAlignment:1];
    r60 = [r1->_noteMainLabel setLineBreakMode:4];
    r61 = [r1->_noteMainLabel setUserInteractionEnabled:0];
    r62 = [r1->_noteBubbleView addSubview:r1->_noteMainLabel];
    r63 = [UILabel new];
    r1->_noteSubLabel = r63;
    r64 = [UIFont systemFontOfSize:r1->_noteMainLabel weight:@selector(handleNoteTap)];
    r65 = [r1->_noteSubLabel setFont:r64];
    r66 = [r1->_noteSubLabel setNumberOfLines:1];
    r67 = [r1->_noteSubLabel setTextAlignment:1];
    r68 = [r1->_noteSubLabel setLineBreakMode:4];
    r69 = [r1->_noteSubLabel setUserInteractionEnabled:0];
    r70 = [r1->_noteBubbleView addSubview:r1->_noteSubLabel];
    r71 = [UILabel new];
    r1->_nicknameLabel = r71;
    r72 = [UIFont systemFontOfSize:r1->_noteSubLabel weight:@selector(handleNoteTap)];
    r73 = [r1->_nicknameLabel setFont:r72];
    r74 = [r1->_nicknameLabel setLineBreakMode:4];
    r75 = [(id)r1 addSubview:r1->_nicknameLabel];
    r76 = [NSMutableArray arrayWithCapacity:4];
    r77 = [NSMutableArray arrayWithCapacity:4];
    r78 = [NSMutableArray arrayWithCapacity:4];

label_0x42d44c: ;
    if (0 == 4) goto label_0x42d4ac;
    r79 = [(id)r1 makeStatColumnWithNum:&local_0x18 sub:&local_0x10 subText:@""];
    r80 = [(id)r79 setTag:0];
    r81 = [(id)r1 addSubview:r79];
    r82 = [(id)r76 addObject:r79];
    r83 = [(id)r77 addObject:r79];
    r84 = [(id)r78 addObject:r79];
    goto label_0x42d44c;
    r85 = [(id)r76 copy];
    r1->_statButtons = r85;
    r86 = [(id)r77 copy];
    r1->_statNumLabels = r86;
    r87 = [(id)r78 copy];
    r1->_statSubLabels = r87;
    r1->_activeStatSlotCount = 3;
    r88 = [UILabel new];
    r1->_bioLabel = r88;
    r89 = [UIFont systemFontOfSize:r79 weight:&local_0x10];
    r90 = [r1->_bioLabel setFont:r89];
    r91 = [r1->_bioLabel setNumberOfLines:3];
    r92 = [r1->_bioLabel setLineBreakMode:4];
    r93 = [(id)r1 addSubview:r1->_bioLabel];
    r94 = [UIButton buttonWithType:0];
    r1->_idPillBtn = r94;
    r95 = [r1->_idPillBtn layer];
    r96 = [(id)r95 setCornerRadius:12];
    r97 = [r1->_idPillBtn layer];
    r98 = [(id)r97 setBorderWidth:0.7];
    r99 = [r1->_idPillBtn addTarget:r1 action:@selector(handleCopyIDTap) forControlEvents:64];
    r100 = [(id)r1 addSubview:r1->_idPillBtn];
    r101 = [UIImageView new];
    r1->_idPillIcon = r101;
    r102 = [r1->_idPillIcon setContentMode:1];
    r103 = [r1->_idPillIcon setUserInteractionEnabled:0];
    r104 = [r1->_idPillBtn addSubview:r1->_idPillIcon];
    r105 = [UILabel new];
    r1->_idPillLabel = r105;
    r106 = [UIFont systemFontOfSize:r1->_idPillIcon weight:@selector(handleCopyIDTap)];
    r107 = [r1->_idPillLabel setFont:r106];
    r108 = [r1->_idPillLabel setUserInteractionEnabled:0];
    r109 = [r1->_idPillBtn addSubview:r1->_idPillLabel];
    r110 = [(id)r1 makeActionPillButton:@selector(handlePrimaryTap)];
    r1->_primaryBtn = r110;
    r111 = [(id)r1 makeActionPillButton:@selector(handleSecondaryTap)];
    r1->_secondaryBtn = r111;
    r112 = [(id)r1 makeActionPillButton:@selector(handleDiscoverTap)];
    r1->_discoverBtn = r112;
    r113 = [(id)r1 addSubview:r1->_primaryBtn];
    r114 = [(id)r1 addSubview:r1->_secondaryBtn];
    r115 = [(id)r1 addSubview:r1->_discoverBtn];
    r116 = NSNotificationCenter.defaultCenter;
    r117 = [(id)r116 addObserver:r1 selector:@selector(handleMyAvatarUpdated:) name:@"DIInsCurrentUserAvatarUpdated" object:0];

label_0x42d6ac: ;
    return r1;

label_0x42d4ac: ;
    return (id)DYVal();
}

// [0x42d6b8..0x42d700]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x42d700..0x42d810]
- (id)makeStatColumnWithNum:(id *)num sub:(id *)sub subText:(id)subText {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = [UIButton buttonWithType:0];
    r2 = [(id)r1 addTarget:self action:@selector(handleStatTap:) forControlEvents:64];
    r3 = [UILabel new];
    r4 = [UIFont systemFontOfSize:self weight:@selector(handleStatTap:)];
    r5 = [(id)r3 setFont:r4];
    r6 = [(id)r3 setTextAlignment:0];
    r7 = [(id)r3 setLineBreakMode:4];
    r8 = [(id)r3 setUserInteractionEnabled:0];
    r9 = [(id)r1 addSubview:r3];
    r10 = [UILabel new];
    r11 = [(id)r10 setText:subText];
    r12 = [UIFont systemFontOfSize:subText weight:@selector(handleStatTap:)];
    r13 = [(id)r10 setFont:r12];
    r14 = [(id)r10 setTextAlignment:0];
    r15 = [(id)r10 setLineBreakMode:4];
    r16 = [(id)r10 setUserInteractionEnabled:0];
    r17 = [(id)r1 addSubview:r10];
    *num = r3;
    *sub = r10;
    return r1;
}

// [0x42d810..0x42d8b8]
- (id)makeActionPillButton:(SEL)makeActionPillButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v3;
    r1 = [UIButton buttonWithType:0];
    r2 = [(id)r1 layer];
    r3 = [(id)r2 setCornerRadius:8];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerCurve:(*kCACornerCurveContinuous)];
    r6 = [UIFont systemFontOfSize:(*kCACornerCurveContinuous) weight:v3];
    r7 = [(id)r1 titleLabel];
    r8 = [(id)r7 setFont:r6];
    r9 = [(id)r1 addTarget:self action:makeActionPillButton forControlEvents:64];
    return r1;
}

// [0x42d8b8..0x42d950]
- (void)handleMyAvatarUpdated:(id)handleMyAvatarUpdated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self bridge];
    r2 = [(id)r1 isMine];
    if (!r2) goto label_0x42d940;
    r3 = [handleMyAvatarUpdated object];
    r4 = [UIImage class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, handleMyAvatarUpdated);
    if (!(r5 & 1)) goto label_0x42d944;
    r6 = [handleMyAvatarUpdated object];
    r7 = [self avatarImageView];
    r8 = [(id)r7 setImage:r6];

label_0x42d944: ;
    return;

label_0x42d940: ;
    return;
}

// [0x42d950..0x42d9a8]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2, r3, r4;
    r1 = [super traitCollectionDidChange:traitCollectionDidChange];
    r2 = [self bridge];
    if (!r2) goto label_0x42d9a0;
    r3 = [self bridge];
    r4 = [self refreshWithBridge:r3];

label_0x42d9a0: ;
    return;
}

// [0x42d9a8..0x42db00]
- (void)startGentleNoteFloatIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v0, v2;
    r1 = [self noteBubbleView];
    r2 = [(id)r1 isHidden];
    r3 = [self noteBubbleView];
    r4 = [(id)r3 layer];
    if (!r2) goto label_0x42da08;
    r5 = [(id)r4 removeAnimationForKey:@"di_note_float"];
    goto label_0x42daf0;

label_0x42da08: ;
    r6 = [(id)v0 animationForKey:v2];
    if (!r6) goto label_0x42da2c;
    return;

label_0x42da2c: ;
    r7 = [CABasicAnimation animationWithKeyPath:@"transform.translation.y"];
    r8 = [(id)r7 setFromValue:@(0.0)];
    r9 = [(id)r7 setToValue:@(-2.2)];
    r10 = [(id)r7 setDuration:@(-2.2)];
    r11 = [(id)r7 setAutoreverses:1];
    r12 = [(id)r7 setRepeatCount:1];
    r13 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseInEaseOut)];
    r14 = [(id)r7 setTimingFunction:r13];
    r15 = [(id)r7 setRemovedOnCompletion:0];
    r16 = [self noteBubbleView];
    r17 = [(id)r16 layer];
    r18 = [(id)r17 addAnimation:r7 forKey:@"di_note_float"];
    return;

label_0x42daf0: ;
    return;
}

// [0x42db00..0x42db6c]
- (void)playNotePublishedAnimation {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self bridge];
    if (!r1) goto label_0x42db40;
    r2 = [self bridge];
    r3 = [self refreshWithBridge:r2];

label_0x42db40: ;
    r4 = [self noteBubbleView];
    r5 = [(id)r4 playShareSuccessBounceAnimation];
    [self startGentleNoteFloatIfNeeded];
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
    r1 = [self setBridge:bridge];
    r2 = [bridge isMine];
    r3 = [self traitCollection];
    r4 = [(id)r3 userInterfaceStyle];
    r5 = [UIColor colorWithDynamicProvider:__global_block_0x42b190];
    r6 = [self traitCollection];
    r7 = [(id)r5 resolvedColorWithTraitCollection:r6];
    r8 = [UIColor colorWithDynamicProvider:__global_block_0x427560];
    r9 = [self traitCollection];
    r10 = [(id)r8 resolvedColorWithTraitCollection:r9];
    r11 = [UIColor colorWithDynamicProvider:__global_block_0x432c58];
    r12 = [self traitCollection];
    r13 = [(id)r11 resolvedColorWithTraitCollection:r12];
    r14 = [self setBackgroundColor:r7];
    r15 = hook_or_fn_0x42cbb8(bridge, v30, r7);
    r16 = [bridge capturedAvatarImage];
    if (!r2) goto label_0x42dd04;
    if (r16) goto label_0x42dcd4;
    r17 = hook_or_fn_0x445f08(r16, v30, r7);

label_0x42dcd4: ;
    r18 = [self avatarImageView];
    r19 = [(id)r18 setImage:r17];
    if (r16) goto label_0x42dcf8;
    r20 = hook_or_fn_0x445f44(0, r17);
    goto label_0x42e118;
    if (!r16) goto label_0x42dd38;
    r21 = [(id)r16 capturedAvatarImage];
    r22 = [self avatarImageView];
    r23 = [(id)r22 setImage:r21];

label_0x42dd38: ;
    *&local_0x190 = /* weak */ self;
    if (!r21) goto label_0x42e0f0;
    if (!&local_0x160) goto label_0x42e0f0;
    r24 = [&local_0x160 capturedAvatarImage];
    if (((r24 == 0) & 1)) goto label_0x42dde8;
    r25 = [(id)r24 capturedAvatarImage];
    (&local_0x160)(&local_0x160, r25);
    return;
    goto label_0x42e0ec;
    r26 = [@[@"avatarMedium", @"avatarLarger", @"avatarThumb"] countByEnumeratingWithState:&local_0x250 objects:(v29 - 0x100) count:16];
    if (!r26) goto label_0x42dff4;

label_0x42de18: ;

label_0x42de1c: ;
    if ((*v8) == v9) goto label_0x42de3c;
    r27 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatarMedium", @"avatarLarger", @"avatarThumb"]);

label_0x42de3c: ;
    r28 = hook_or_fn_0x42c810(v8[v9]);
    if (!r28) goto label_0x42dfb0;
    r29 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0x210 objects:&local_0x3d0 count:16];
    if (!r29) goto label_0x42dfa8;

label_0x42de88: ;

label_0x42de8c: ;
    if ((*v8) == (*v8)) goto label_0x42dea4;
    r30 = DY_SDK_CALL(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x42dea4: ;
    r31 = hook_or_fn_0x42c810(r28, v8[0]);
    r32 = [NSArray class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, r31, r32);
    if (!(r33 & 1)) goto label_0x42df58;
    r34 = [(id)r31 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x350 count:16];
    if (!r34) goto label_0x42df50;

label_0x42def8: ;

label_0x42defc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x42df0c;
    r35 = DY_SDK_CALL(objc_enumerationMutation, r31);

label_0x42df0c: ;
    r36 = [NSString class];
    r37 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r36);
    if (!(r37 & 1)) goto label_0x42df34;
    r38 = [v8[0] hasPrefix:@"http"];
    if (r38) goto label_0x42df60;
    if ((0 + 1) < r34) goto label_0x42defc;
    r39 = [(id)r31 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x350 count:16];
    if (r39) goto label_0x42def8;

label_0x42df50: ;
    goto label_0x42df68;

label_0x42df58: ;
    goto label_0x42df70;
    r40 = [0 length];
    if (!(r40 == 0)) goto label_0x42dfa8;
    if ((0 + 1) < r29) goto label_0x42de8c;
    r41 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0x210 objects:&local_0x3d0 count:16];
    if (r41) goto label_0x42de88;
    r42 = [0 length];
    if (r42) goto label_0x42dfec;
    if ((0 + 1) < v8) goto label_0x42de1c;
    r43 = [@[@"avatarMedium", @"avatarLarger", @"avatarThumb"] countByEnumeratingWithState:&local_0x250 objects:(v29 - 0x100) count:16];
    if (r43) goto label_0x42de18;
    goto label_0x42dff8;
    goto label_0x42dff8;

label_0x42dff4: ;

label_0x42dff8: ;
    r44 = [0 length];
    if (!r44) goto label_0x42e0ec;
    r45 = [(id)r44 fetchedAvatarURL];
    r46 = [(id)r45 isEqualToString:0];
    if ((r46 & 1)) goto label_0x42e0e8;
    r47 = [(id)r45 setFetchedAvatarURL:0];
    r48 = [NSURL URLWithString:0];
    if (!r48) goto label_0x42e0e4;
    *&local_0x1c8 = /* weak */ v1;
    r49 = [NSURLSession sharedSession];
    r50 = [(id)r49 dataTaskWithURL:r48 completionHandler:&local_0x198];
    r51 = [(id)r50 resume];

label_0x42e0e8: ;

label_0x42e0f0: ;

label_0x42e118: ;
    r52 = hook_or_fn_0x42c810(@"userID");
    r53 = [NSString class];
    r54 = DY_SDK_CALL(objc_opt_isKindOfClass, r52, r53);
    if ((r54 & 1)) goto label_0x42e158;

label_0x42e158: ;
    r55 = [(id)v0 liveCtrl];
    if (!r55) goto label_0x42e190;
    r56 = DY_SDK_CALL(objc_opt_respondsToSelector, r55, @selector(canShow));
    if (!(r56 & 1)) goto label_0x42e1d0;
    r57 = [(id)r55 canShow];

label_0x42e190: ;
    if (!(v0 & 1)) goto label_0x42e1d8;
    goto label_0x42e224;
    goto label_0x42e1a8;

label_0x42e1a8: ;
    goto label_0x42faa8;
    goto label_0x42faa4;
    if (w1 != 1) goto label_0x42fac0;
    r58 = DY_SDK_CALL(objc_begin_catch, &local_0x1c8);
    r59 = DY_SDK_CALL(objc_end_catch, r58);

label_0x42e1d0: ;
    if ((0 & 1)) goto label_0x42e224;

label_0x42e1d8: ;
    if (!v8) goto label_0x42e224;
    r60 = hook_or_fn_0x42c810(@"roomID");
    r61 = DY_SDK_CALL(objc_opt_respondsToSelector, r60, @selector(longLongValue));
    if (!(r61 & 1)) goto label_0x42e230;
    r62 = [(id)r60 longLongValue];
    if (((r62 > 0) & 1)) goto label_0x42e228;
    goto label_0x42e234;

label_0x42e224: ;
    if (!(v0 & 1)) goto label_0x42e234;
    goto label_0x42e558;

label_0x42e234: ;
    r63 = [(id)v0 storyRingCtrl];
    if (!r63) goto label_0x42e3d8;
    r64 = DY_SDK_CALL(NSSelectorFromString, @"shouldShowColorRing");
    r65 = DY_SDK_CALL(objc_opt_respondsToSelector, r63, r64);
    if (!(r65 & 1)) goto label_0x42e290;
    r66 = objc_msgSend(r63, r64, v2);
    if (!(r66 & 1)) goto label_0x42e290;
    goto label_0x42e2c8;
    if (r64 != 1) goto label_0x42fac0;
    r67 = DY_SDK_CALL(objc_begin_catch, r66, r64);
    r68 = DY_SDK_CALL(objc_end_catch, r67, r64);

label_0x42e290: ;
    r69 = DY_SDK_CALL(objc_opt_respondsToSelector, r63, @selector(canShow));
    if (!(r69 & 1)) goto label_0x42e2c4;
    r70 = [(id)r63 canShow];
    goto label_0x42e2c8;
    if (@selector(canShow) != 1) goto label_0x42fac0;
    r71 = DY_SDK_CALL(objc_begin_catch, r70, @selector(canShow));
    r72 = DY_SDK_CALL(objc_end_catch, r71, @selector(canShow));

label_0x42e2c4: ;

label_0x42e2c8: ;
    r73 = hook_or_fn_0x42c810(r63, @"colorRingFacade");
    if ((0 & 1)) goto label_0x42e380;
    if (!r73) goto label_0x42e380;
    r74 = hook_or_fn_0x42c810(r73, @"currentStatus");
    r75 = DY_SDK_CALL(objc_opt_respondsToSelector, r74, @selector(integerValue));
    if (!(r75 & 1)) goto label_0x42e354;
    r76 = [(id)r74 integerValue];
    if (r76 == 1) goto label_0x42e358;
    r77 = [(id)r74 integerValue];
    if (((r77 == 2) & 1)) goto label_0x42e358;

label_0x42e338: ;
    r78 = DY_SDK_CALL(objc_opt_respondsToSelector, r73, r64);
    if (!(r78 & 1)) goto label_0x42e378;
    r79 = objc_msgSend(r73, r64, v2);
    goto label_0x42e37c;

label_0x42e354: ;
    if (!(r79 & 1)) goto label_0x42e338;

label_0x42e358: ;
    goto label_0x42e37c;
    if (w1 != 1) goto label_0x42fac0;
    r80 = DY_SDK_CALL(objc_begin_catch, v0);
    r81 = DY_SDK_CALL(objc_end_catch, r80);

label_0x42e378: ;

label_0x42e380: ;
    if (!0) goto label_0x42e39c;
    if (!r73) goto label_0x42e39c;
    r82 = [@"" length];
    if (!r82) goto label_0x42e39c;
    r83 = hook_or_fn_0x432670(r73, @"");
    if (!(0 & 1)) goto label_0x42e3d8;
    r84 = [@"" length];
    if (!r84) goto label_0x42e3d0;
    r85 = hook_or_fn_0x4329ec(r84, @"");
    r86 = [(id)r85 addObject:@""];
    r87 = hook_or_fn_0x44b5e4(@"", @"", @"");

label_0x42e3d0: ;
    goto label_0x42e550;

label_0x42e3d8: ;
    r88 = [(id)v0 nativeAvatarCell];
    if (((r88 == 0) & 1)) goto label_0x42e510;
    r89 = [(id)r88 nativeAvatarCell];
    r90 = [NSMutableArray arrayWithObject:r89];
    r91 = [(id)r90 count];
    if (!r91) goto label_0x42e50c;
    r92 = [(id)r90 firstObject];
    r93 = [(id)r90 removeObjectAtIndex:0];
    r94 = hook_or_fn_0x42cb80(r92, @"AFDColorRingView", 0);
    if ((r94 & 1)) goto label_0x42e478;
    r95 = hook_or_fn_0x42cb80(r92, @"AFDColorRingGradientView", 0);
    if (!r95) goto label_0x42e49c;
    r96 = [(id)r92 isHidden];
    if ((r96 & 1)) goto label_0x42e49c;
    r97 = [(id)r92 alpha];
    if (d0 <= 0.05) goto label_0x42e49c;
    r98 = [(id)r92 bounds];
    r99 = DY_SDK_CALL(CGRectGetWidth, r98, @"AFDColorRingGradientView", 0);
    if (d0 > 20) goto label_0x42eb30;
    r100 = [(id)r92 subviews];
    r101 = [(id)r100 countByEnumeratingWithState:&local_0x120 objects:&local_0x2d0 count:16];
    if (!r101) goto label_0x42e500;

label_0x42e4c8: ;

label_0x42e4cc: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x42e4dc;
    r102 = DY_SDK_CALL(objc_enumerationMutation, r100);

label_0x42e4dc: ;
    r103 = [(id)r90 addObject:v8[0]];
    if ((0 + 1) < r101) goto label_0x42e4cc;
    r104 = [(id)r100 countByEnumeratingWithState:&local_0x120 objects:&local_0x2d0 count:16];
    if (r104) goto label_0x42e4c8;
    goto label_0x42e440;
    r105 = [@"" length];
    if (!r105) goto label_0x42e538;
    r106 = hook_or_fn_0x4329ec(r105, &local_0x120, &local_0x2d0);
    r107 = [(id)r106 containsObject:@""];
    if (!(r107 & 1)) goto label_0x42e540;
    goto label_0x42e54c;

label_0x42e538: ;
    goto label_0x42e550;

label_0x42e540: ;
    r108 = hook_or_fn_0x44b51c(@"");

label_0x42e558: ;
    r109 = [self setBoundProfileIsLive:0];
    r110 = [self setBoundProfileHasStory:r108];
    r111 = hook_or_fn_0x45ee4c(r110, r108);
    r112 = [self avatarOuterRing];
    r113 = [(id)r112 setHidden:r108];
    if (!r108) goto label_0x42e7ac;
    r114 = [CATransaction begin];
    r115 = [CATransaction setDisableActions:1];
    if (!0) goto label_0x42e690;
    r116 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r117 = [(id)r116 CGColor];
    r118 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r119 = [(id)r118 CGColor];
    r120 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r121 = [(id)r120 CGColor];
    r122 = [NSArray arrayWithObjects:&local_0x2b8 count:3];
    r123 = [self avatarRingGradLayer];
    r124 = [(id)r123 setColors:r122];
    goto label_0x42e774;

label_0x42e690: ;
    r125 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r126 = [(id)r125 CGColor];
    r127 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r128 = [(id)r127 CGColor];
    r129 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r130 = [(id)r129 CGColor];
    r131 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r132 = [(id)r131 CGColor];
    r133 = [NSArray arrayWithObjects:&local_0x298 count:4];
    r134 = [self avatarRingGradLayer];
    r135 = [(id)r134 setColors:r133];
    r136 = [self avatarRingGradLayer];
    r137 = [(id)r136 setLocations:@[@(0.1435), @(0.3779), @(0.6071), @(0.831)]];
    r138 = [CATransaction commit];
    if (!r2) goto label_0x42e7d8;
    if (r4 != 2) goto label_0x42e808;
    r139 = [UIColor whiteColor];
    goto label_0x42e830;

label_0x42e7d8: ;
    r140 = [self avatarPlusBadge];
    r141 = [(id)r140 setHidden:1];
    r142 = [self noteBubbleView];
    r143 = [(id)r142 setHidden:1];
    goto label_0x42ed30;

label_0x42e808: ;
    r144 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x42e830: ;
    r145 = [self avatarPlusBadge];
    r146 = [(id)r145 setBackgroundColor:v0];
    r147 = [(id)r7 CGColor];
    r148 = [self avatarPlusBadge];
    r149 = [(id)r148 layer];
    r150 = [(id)r149 setBorderColor:r147];
    r151 = [self avatarPlusBadge];
    if (!(r4 == 2)) goto label_0x42e8c4;
    r152 = [UIColor blackColor];
    goto label_0x42e8d0;

label_0x42e8c4: ;
    r153 = [(id)v0 whiteColor];

label_0x42e8d0: ;
    r154 = hook_or_fn_0x41eef4(@"plus", v0);
    r155 = [(id)r151 setImage:r154 forState:0];
    r156 = hook_or_fn_0x02c5e4(@"DYInsProfileAvatarPlusMode", v0, r154, 0);
    r157 = [self avatarPlusBadge];
    r158 = [(id)r157 setHidden:(r156 != 0)];
    r159 = hook_or_fn_0x45ee74(r157, v0, (r156 != 0), 0);
    if (!r159) goto label_0x42ea88;
    r160 = hook_or_fn_0x4509e8(@"DYInsStyleProfileNoteBubble", v0, (r156 != 0), 0);
    r161 = [self noteBubbleView];
    r162 = [(id)r161 setHidden:(r156 != 0)];
    if (!r160) goto label_0x42ed34;
    r163 = NSUserDefaults.standardUserDefaults;
    r164 = [(id)r163 stringForKey:@"DYInsStyleProfileNoteText"];
    r165 = [(id)r163 stringForKey:@"DYInsStyleProfileNoteMusic"];
    r166 = [(id)r163 stringForKey:@"DYInsStyleProfileNoteLoc"];
    r167 = [(id)r163 integerForKey:@"DYInsStyleProfileNoteStyle"];
    r168 = [((r164 == 0) ? @"" : r164) length];
    if (r168) goto label_0x42ea08;
    r169 = [((r165 == 0) ? @"" : r165) length];
    if (!r169) goto label_0x42eb64;

label_0x42ea08: ;

label_0x42ea0c: ;
    r170 = hook_or_fn_0x42a9d8(r167, (r4 == 2), &local_0x118, &local_0x110);
    r171 = [self noteBubbleView];
    r172 = [(id)r171 applyFillColor:@selector(iconOnlyMode) dark:(r4 == 2)];
    if (!1) goto label_0x42eaa0;
    r173 = [((r164 == 0) ? @"" : r164) length];
    if (!r173) goto label_0x42eb3c;
    goto label_0x42eb94;

label_0x42ea88: ;
    r174 = [self noteBubbleView];
    r175 = [(id)r174 setHidden:1];
    goto label_0x42ed30;

label_0x42eaa0: ;
    r176 = [self noteMainLabel];
    r177 = [(id)r176 setText:@"无法决定..."];
    r178 = [UIFont systemFontOfSize:@"无法决定..." weight:v3];
    r179 = [self noteMainLabel];
    r180 = [(id)r179 setFont:r178];
    r181 = [self noteMainLabel];
    r182 = [(id)r181 setTextColor:r133];
    r183 = [self noteSubLabel];
    r184 = [(id)r183 setHidden:1];
    goto label_0x42ed0c;
    goto label_0x42e3a4;
    r185 = [((r165 == 0) ? @"" : r165) length];
    if (!r185) goto label_0x42eb78;
    r186 = [NSString stringWithFormat:@"🎵 %@"];
    goto label_0x42eb88;
    r187 = [((r166 == 0) ? @"" : r166) length];
    goto label_0x42ea0c;
    r188 = [(id)r187 stringWithFormat:@"📍 %@"];

label_0x42eb88: ;

label_0x42eb94: ;
    r189 = [self noteMainLabel];
    r190 = [(id)r189 setText:v0];
    if (!(r185 == 0)) goto label_0x42ebb8;

label_0x42ebb8: ;
    if (!(r185 != 0)) goto label_0x42ebc0;
    r191 = [UIFont systemFontOfSize:v2 weight:v3];
    r192 = [self noteMainLabel];
    r193 = [(id)r192 setFont:r191];
    r194 = [self noteMainLabel];
    r195 = [(id)r194 setTextColor:@selector(iconOnlyMode)];
    r196 = [NSMutableArray array];
    r197 = [((r164 == 0) ? @"" : r164) length];
    if (!r197) goto label_0x42ec58;
    r198 = [((r165 == 0) ? @"" : r165) length];
    if (!r198) goto label_0x42ec58;
    r199 = [NSString stringWithFormat:@"🎵 %@"];
    r200 = [(id)r196 addObject:r199];
    r201 = [((r164 == 0) ? @"" : r164) length];
    if (r201) goto label_0x42ec68;
    r202 = [((r165 == 0) ? @"" : r165) length];
    if (!r202) goto label_0x42ec90;
    r203 = [((r166 == 0) ? @"" : r166) length];
    if (!r203) goto label_0x42ec90;
    r204 = [NSString stringWithFormat:@"📍 %@"];
    r205 = [(id)r196 addObject:r204];

label_0x42ec90: ;
    r206 = [(id)r196 componentsJoinedByString:@" "];
    r207 = [self noteSubLabel];
    r208 = [(id)r207 setText:r206];
    r209 = [self noteSubLabel];
    r210 = [(id)r209 setTextColor:r133];
    r211 = [(id)r196 count];
    r212 = [self noteSubLabel];
    r213 = [(id)r212 setHidden:(r211 == 0)];
    r214 = [self startGentleNoteFloatIfNeeded];

label_0x42ed34: ;
    r215 = [self nicknameLabel];
    r216 = [(id)r215 setTextColor:r10];
    r217 = [self bioLabel];
    r218 = [(id)r217 setTextColor:r10];
    r219 = hook_or_fn_0x42c810(r217, @"nickname", r10);
    r220 = hook_or_fn_0x42ce88(r219, @"nickname", r10);
    r221 = hook_or_fn_0x42c810(r220, @"signature", r10);
    r222 = hook_or_fn_0x42c810(r221, @"awemeCount", r10);
    r223 = [(id)r222 longLongValue];
    r224 = hook_or_fn_0x42c810(r222, @"totalFavorited", r10);
    r225 = [(id)r224 longLongValue];
    r226 = hook_or_fn_0x42c810(r224, @"friendCount", r10);
    r227 = [(id)r226 longLongValue];
    if (r227 > 0) goto label_0x42ee6c;
    r228 = hook_or_fn_0x42c810(r226, @"mutualFriendCount", r10);
    r229 = [(id)r228 longLongValue];

label_0x42ee6c: ;
    r230 = hook_or_fn_0x42c810(@"followerCount");
    r231 = [(id)r230 longLongValue];
    r232 = hook_or_fn_0x42c810(r230, @"followingCount");
    r233 = [(id)r232 longLongValue];
    r234 = [(id)r232 nativeStatsCell];
    r235 = hook_or_fn_0x42c810(r234, @"socialStatisticView");
    r236 = hook_or_fn_0x42c810(r235, @"countLabels");
    r237 = [NSDictionary class];
    r238 = DY_SDK_CALL(objc_opt_isKindOfClass, r236, r237);
    if (!(r238 & 1)) goto label_0x42ef44;
    r239 = hook_or_fn_0x42c810(r235, @"countLabels");
    goto label_0x42ef48;

label_0x42ef44: ;
    r240 = hook_or_fn_0x42c810(r235, @"itemContainers");
    r241 = [NSDictionary class];
    r242 = DY_SDK_CALL(objc_opt_isKindOfClass, r240, r241);
    if (!(r242 & 1)) goto label_0x42ef9c;
    r243 = hook_or_fn_0x42c810(r235, @"itemContainers");
    goto label_0x42efa0;

label_0x42ef9c: ;
    r244 = [0 objectForKeyedSubscript:@(9007199261256542)];
    if (!r244) goto label_0x42f004;
    goto label_0x42f030;

label_0x42f004: ;
    r245 = [0 objectForKeyedSubscript:@(9007199261256542)];
    r246 = [self setResolvedDouyinID:r220];
    r247 = [((r219 == 0) ? @"" : r219) length];
    if (r247) goto label_0x42f064;
    r248 = [(id)r220 length];

label_0x42f064: ;
    r249 = [self nicknameLabel];
    r250 = [(id)r249 setText:((r248 == 0) ? @"用户" : r220)];
    if (!r2) goto label_0x42f0bc;
    if (r2) goto label_0x42f094;
    r251 = [(id)r220 length];
    if (!r251) goto label_0x42f0a0;
    r252 = [(id)r220 length];
    if (!r252) goto label_0x42f0a0;
    r253 = hook_or_fn_0x3813b0(r252, ((r248 == 0) ? @"用户" : r220));

label_0x42f0a0: ;
    r254 = hook_or_fn_0x02c5e4(@"DYInsProfileStatsMode");
    goto label_0x42f0c0;

label_0x42f0bc: ;

label_0x42f0c0: ;
    r255 = hook_or_fn_0x45ef2c();
    r256 = [NSMutableArray arrayWithCapacity:r255];

label_0x42f0f8: ;
    if (0 == r255) goto label_0x42f1c4;
    if (0 ls 3) goto label_0x42f110;
    goto label_0x42f18c;

label_0x42f110: ;
    r257 = NSUserDefaults.standardUserDefaults;
    r258 = [(id)r257 objectForKey:(v29 - 0x100)[0]];
    if (((r258 == 0) & 1)) goto label_0x42f164;
    r259 = [(id)r257 integerForKey:(v29 - 0x100)[0]];
    if (r259 < 5) goto label_0x42f170;

label_0x42f164: ;

label_0x42f178: ;
    if ((24 - 8) != -8) goto label_0x42f178;

label_0x42f18c: ;
    r260 = [NSNumber numberWithInteger:((0x610b00[0] != 2) ? 0x610b00[0] : (0 + 1))];
    r261 = [(id)r256 addObject:r260];
    goto label_0x42f0f8;

label_0x42f1c4: ;
    r262 = [(id)r256 count];
    r263 = [self setActiveStatSlotCount:r262];
    r264 = [self activeStatSlotCount];

label_0x42f240: ;
    if (0 == 4) goto label_0x42f510;
    r265 = [self statButtons];
    r266 = [(id)r265 objectAtIndexedSubscript:0];
    r267 = [self statNumLabels];
    r268 = [(id)r267 objectAtIndexedSubscript:0];
    r269 = [self statSubLabels];
    r270 = [(id)r269 objectAtIndexedSubscript:0];
    r271 = [(id)r268 setTextColor:r10];
    r272 = [(id)r270 setTextColor:r10];
    if ((0 & 1)) goto label_0x42f38c;
    r273 = [self activeStatSlotCount];
    if (0 >= r273) goto label_0x42f38c;
    r274 = [(id)r266 setHidden:0];
    r275 = [(id)r256 objectAtIndexedSubscript:0];
    r276 = [(id)r275 integerValue];
    r277 = [(id)r266 setTag:r276];
    r278 = [UIFont systemFontOfSize:r276 weight:v3];
    r279 = [(id)r268 setFont:r278];
    r280 = [UIFont systemFontOfSize:r278 weight:v3];
    r281 = [(id)r270 setFont:r280];
    if (r276 hi 3) goto label_0x42f4b8;
    ((0x42f364 + (0x5c23b6[r276] << 2)))(r280, r280);
    return;
    r282 = hook_or_fn_0x432acc(r223, r280);
    r283 = [(id)r268 setText:r282];
    r284 = [(id)r270 setText:((r264 > 3) ? @"作品" : @"篇作品")];
    goto label_0x42f390;
    r285 = [(id)r266 setHidden:1];
    goto label_0x42f240;
    r286 = (&local_0xe0[0x10])(&local_0xe0, 4, 1);
    if (r286) goto label_0x42f3d8;
    r287 = hook_or_fn_0x432acc(r229, 4, r286);

label_0x42f3d8: ;
    r288 = [(id)r268 setText:v2];
    if (!(r286 == 0)) goto label_0x42f3ec;
    r289 = [(id)r270 setText:@"互关"];
    goto label_0x42f390;
    r290 = (&local_0xe0[0x10])(&local_0xe0, 1, @"互关");
    if (r290) goto label_0x42f438;
    r291 = hook_or_fn_0x432acc(r231, 1, r290);

label_0x42f438: ;
    r292 = [(id)r268 setText:v2];
    if (!(r290 == 0)) goto label_0x42f44c;
    r293 = [(id)r270 setText:((r264 > 3) ? @"粉丝" : @"位粉丝")];
    goto label_0x42f390;
    r294 = (&local_0xe0[0x10])(&local_0xe0, 0, ((r264 > 3) ? @"粉丝" : @"位粉丝"));
    if (r294) goto label_0x42f48c;
    r295 = hook_or_fn_0x432acc(r225, 0, r294);

label_0x42f48c: ;
    r296 = [(id)r268 setText:v2];
    if (!(r294 == 0)) goto label_0x42f4a0;
    r297 = [(id)r270 setText:@"获赞"];
    goto label_0x42f390;
    r298 = (&local_0xe0[0x10])(&local_0xe0, 2, @"获赞");
    if (r298) goto label_0x42f4ec;
    r299 = hook_or_fn_0x432acc(r233, 2, r298);

label_0x42f4ec: ;
    r300 = [(id)r268 setText:v2];
    if (!(r298 == 0)) goto label_0x42f500;
    r301 = [(id)r270 setText:@"关注"];
    goto label_0x42f390;

label_0x42f510: ;
    r302 = [(id)v0 bioLabel];
    r303 = [(id)r302 setText:((r221 == 0) ? @"" : r221)];
    r304 = [((r221 == 0) ? @"" : r221) length];
    r305 = [self bioLabel];
    r306 = [(id)r305 setHidden:(r304 == 0)];
    r307 = [self idPillBtn];
    r308 = [(id)r307 setBackgroundColor:r7];
    r309 = [UIColor colorWithDynamicProvider:__global_block_0x432b94];
    r310 = [self traitCollection];
    r311 = [(id)r309 resolvedColorWithTraitCollection:r310];
    r312 = [(id)r311 CGColor];
    r313 = [self idPillBtn];
    r314 = [(id)r313 layer];
    r315 = [(id)r314 setBorderColor:r312];
    r316 = hook_or_fn_0x41eef4(@"at_id", r10, r312);
    r317 = [self idPillIcon];
    r318 = [(id)r317 setImage:r316];
    r319 = [self idPillLabel];
    r320 = [(id)r319 setTextColor:r10];
    r321 = [self idPillLabel];
    r322 = [(id)r321 setText:r220];
    if (!(r2 & 1)) goto label_0x42f684;
    r323 = [(id)r220 length];
    if (!r323) goto label_0x42f684;
    r324 = hook_or_fn_0x02c5e4(@"DYInsProfileCapsuleMode", r10, r220);
    goto label_0x42f688;

label_0x42f684: ;

label_0x42f688: ;
    r325 = [self idPillBtn];
    r326 = [(id)r325 setHidden:1];
    r327 = [self discoverBtn];
    r328 = [(id)r327 setBackgroundColor:r13];
    r329 = [self discoverBtn];
    r330 = hook_or_fn_0x41eef4(@"discover_people", r10, r13);
    r331 = [(id)r329 setImage:r330 forState:0];
    if (!r2) goto label_0x42f818;
    r332 = [self primaryBtn];
    r333 = [(id)r332 setBackgroundColor:r13];
    r334 = [self primaryBtn];
    r335 = [(id)r334 setTitle:@"编辑主页" forState:0];
    r336 = [self primaryBtn];
    r337 = [(id)r336 setTitleColor:r10 forState:0];
    r338 = hook_or_fn_0x02c5e4(@"DYInsProfileEditMode", r10, r10, 0);
    r339 = [self primaryBtn];
    r340 = [(id)r339 setHidden:(r338 != 0)];
    r341 = [self secondaryBtn];
    r342 = [(id)r341 setBackgroundColor:r13];
    r343 = [self secondaryBtn];
    r344 = [(id)r343 setTitle:@"分享主页" forState:0];
    r345 = [self secondaryBtn];
    r346 = [(id)r345 setTitleColor:r10 forState:0];
    r347 = [self secondaryBtn];
    r348 = [(id)r347 setHidden:0];
    r349 = hook_or_fn_0x02c5e4(@"DYInsProfileAddFriendMode", r10, 0, 0);
    r350 = [self discoverBtn];
    r351 = [(id)r350 setHidden:(r349 != 0)];
    goto label_0x42f990;

label_0x42f818: ;
    r352 = hook_or_fn_0x42c810(@"followStatus");
    r353 = [(id)r352 integerValue];
    if (r353 <= 0) goto label_0x42f85c;
    r354 = [self primaryBtn];
    r355 = [(id)r354 setHidden:0];
    goto label_0x42f884;

label_0x42f85c: ;
    r356 = [self localOtherFollowed];
    r357 = [self primaryBtn];
    r358 = [(id)r357 setHidden:0];
    if (!(r356 & 1)) goto label_0x42f9f4;

label_0x42f884: ;
    r359 = [self primaryBtn];
    r360 = [(id)r359 setBackgroundColor:r13];
    r361 = [self primaryBtn];
    r362 = [(id)r361 setTitle:((r353 == 2) ? @"互相关注" : @"已关注") forState:0];
    r363 = [self primaryBtn];
    r364 = [(id)r363 setTitleColor:r10 forState:0];
    r365 = [self secondaryBtn];
    r366 = [(id)r365 setBackgroundColor:r13];
    r367 = [self secondaryBtn];
    r368 = [(id)r367 setTitle:@"发消息" forState:0];
    r369 = [self secondaryBtn];
    r370 = [(id)r369 setTitleColor:r10 forState:0];
    r371 = [self secondaryBtn];
    r372 = [(id)r371 setHidden:0];
    r373 = [(id)r371 nativeSimilarBtn];
    r374 = [self discoverBtn];
    r375 = [(id)r374 setHidden:(r373 == 0)];
    r376 = [self setNeedsLayout];
    if ((*stack_chk_guard) != @"已关注") goto label_0x42fa8c;
    return;
    r377 = [UIColor colorWithRed:(r373 == 0) green:0 blue:v4 alpha:v5];
    r378 = [self primaryBtn];
    r379 = [(id)r378 setBackgroundColor:r377];
    r380 = [self primaryBtn];
    r381 = [(id)r380 setTitle:@"关注" forState:0];
    r382 = [self primaryBtn];
    r383 = [UIColor whiteColor];
    r384 = [(id)r382 setTitleColor:r383 forState:0];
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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    if (d9 <= 100) goto label_0x42fb48;

label_0x42fb28: ;
    return;

label_0x42fb48: ;
    r6 = [self window];
    r7 = [(id)r6 safeAreaInsets];
    r8 = [self noteBubbleView];
    r9 = [(id)r8 isHidden];
    r10 = [self avatarButton];
    r11 = [(id)r10 setFrame:CGRectMake(16, 22, d2, d3)];
    r12 = [self avatarOuterRing];
    r13 = [(id)r12 setFrame:CGRectMake(10.6, 22, 96.8, d3)];
    r14 = [CATransaction begin];
    r15 = [CATransaction setDisableActions:1];
    r16 = [self avatarOuterRing];
    r17 = [(id)r16 bounds];
    r18 = [self avatarRingGradLayer];
    r19 = [(id)r18 setFrame:CGRectMake(10.6, 22, 96.8, d3)];
    r20 = [self avatarOuterRing];
    r21 = [(id)r20 bounds];
    r22 = [self avatarRingMaskLayer];
    r23 = [(id)r22 setFrame:CGRectMake(10.6, 22, 96.8, d3)];
    r24 = [self avatarOuterRing];
    r25 = [(id)r24 bounds];
    r26 = DY_SDK_CALL(CGRectInset, r25, 1);
    r27 = [UIBezierPath bezierPathWithOvalInRect:1];
    r28 = [(id)r27 CGPath];
    r29 = [self avatarRingMaskLayer];
    r30 = [(id)r29 setPath:r28];
    r31 = [CATransaction commit];
    r32 = [self avatarButton];
    r33 = [(id)r32 bounds];
    r34 = [self avatarImageView];
    r35 = [(id)r34 setFrame:CGRectMake(10.6, 22, 96.8, d3)];
    r36 = [self avatarPlusBadge];
    r37 = [(id)r36 setFrame:CGRectMake(76, -26, 30, 30)];
    if ((r9 & 1)) goto label_0x42ff70;
    r38 = [self noteMainLabel];
    r39 = [(id)r38 sizeThatFits:r28];
    r40 = [self noteSubLabel];
    r41 = [(id)r40 isHidden];
    r42 = [self noteSubLabel];
    r43 = [(id)r42 isHidden];
    if ((r43 & 1)) goto label_0x42fe3c;
    r44 = [self noteSubLabel];
    r45 = [(id)r44 sizeThatFits:r28];

label_0x42fe3c: ;
    r46 = [self noteBubbleView];
    r47 = [(id)r46 setBodyHeight:v2];
    r48 = [self noteBubbleView];
    r49 = [(id)r48 setFrame:CGRectMake(17.3, 32.5, d2, d3)];
    r50 = [self noteBubbleView];
    r51 = [(id)r50 setNeedsLayout];
    r52 = [self noteSubLabel];
    r53 = [(id)r52 isHidden];
    if (!r53) goto label_0x42ff08;
    r54 = [self noteMainLabel];
    goto label_0x42ff5c;

label_0x42ff08: ;
    r55 = [self noteMainLabel];
    r56 = [(id)r55 setFrame:CGRectMake(10, 5, d2, d3)];
    r57 = [self noteSubLabel];

label_0x42ff5c: ;
    r58 = [(id)r57 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x42ff70: ;
    r59 = [self nicknameLabel];
    r60 = [(id)r59 setFrame:CGRectMake(4, 140, d2, 21)];
    r61 = [self activeStatSlotCount];

label_0x42fff4: ;
    if (0 == 4) goto label_0x4300c0;
    r62 = [self statButtons];
    r63 = [(id)r62 objectAtIndexedSubscript:0];
    r64 = [(id)r63 isHidden];
    if ((r64 & 1)) goto label_0x4300b4;
    if (0 >= ((r61 < 4) ? 3 : (3 + 1))) goto label_0x4300b4;
    r65 = [(id)r63 setFrame:CGRectMake(d0, d1, d2, 44)];
    r66 = [self statNumLabels];
    r67 = [(id)r66 objectAtIndexedSubscript:0];
    r68 = [(id)r67 setFrame:CGRectMake(0.0, 0.0, d2, 21)];
    r69 = [self statSubLabels];
    r70 = [(id)r69 objectAtIndexedSubscript:0];
    r71 = [(id)r70 setFrame:CGRectMake(0.0, 22, d2, 18)];
    goto label_0x42fff4;

label_0x4300c0: ;
    r72 = [(id)v0 avatarButton];
    r73 = [(id)r72 frame];
    r74 = DY_SDK_CALL(CGRectGetMaxY, r73);
    r75 = [self bioLabel];
    r76 = [(id)r75 isHidden];
    if ((r76 & 1)) goto label_0x430164;
    r77 = [self bioLabel];
    r78 = [(id)r77 sizeThatFits:v2];
    r79 = [self bioLabel];
    r80 = [(id)r79 setFrame:CGRectMake(16, 12, d2, d3)];

label_0x430164: ;
    r81 = [self idPillBtn];
    r82 = [(id)r81 isHidden];
    if (!r82) goto label_0x43018c;
    goto label_0x43024c;

label_0x43018c: ;
    r83 = [self idPillLabel];
    r84 = [(id)r83 sizeThatFits:v2];
    r85 = [self idPillBtn];
    r86 = [(id)r85 setFrame:CGRectMake(16, 34, d2, 24)];
    r87 = [self idPillIcon];
    r88 = [(id)r87 setFrame:CGRectMake(9, 6, 12, 12)];
    r89 = [self idPillLabel];
    r90 = [(id)r89 setFrame:CGRectMake(25, 0.0, 12, 24)];

label_0x43024c: ;
    r91 = [self bridge];
    r92 = [(id)r91 isMine];
    r93 = [self discoverBtn];
    r94 = [(id)r93 isHidden];
    r95 = [self discoverBtn];
    r96 = [(id)r95 isHidden];
    r97 = [self primaryBtn];
    r98 = [(id)r97 isHidden];
    if (!r98) goto label_0x430308;
    r99 = [self secondaryBtn];
    goto label_0x430364;

label_0x430308: ;
    r100 = [self primaryBtn];
    r101 = [(id)r100 setFrame:CGRectMake(16, 0.5, d2, 32)];
    r102 = [self secondaryBtn];

label_0x430364: ;
    r103 = [(id)r102 setFrame:CGRectMake(d0, d1, d2, 32)];
    r104 = [self discoverBtn];
    r105 = [(id)r104 isHidden];
    if ((r105 & 1)) goto label_0x4303c8;
    r106 = [self discoverBtn];
    r107 = [(id)r106 setFrame:CGRectMake((d9 + -16), d1, d2, 32)];

label_0x4303c8: ;
    r108 = [self bridge];
    if (!r108) goto label_0x42fb28;
    if (d9 < 240) goto label_0x42fb28;
    r109 = [self bridge];
    r110 = [(id)r109 setDesiredHeaderHeight:v2];
    if (240 <= 8) goto label_0x42fb28;
    r111 = [self bridge];
    r112 = [(id)r111 lastReportedHeaderHeight];
    if (d8 <= 4) goto label_0x42fb28;
    r113 = [self bridge];
    r114 = [(id)r113 setLastReportedHeaderHeight:v2];
    r115 = [self bridge];
    r116 = [(id)r115 ownerVC];
    r117 = DY_SDK_CALL(NSSelectorFromString, @"updateHeaderViewHeight");
    if (!r116) goto label_0x4304d4;
    r118 = DY_SDK_CALL(objc_opt_respondsToSelector, r116, r117);
    if (!(r118 & 1)) goto label_0x4304d4;
    r119 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x10);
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
    r1 = [self bridge];
    r2 = [(id)r1 avatarSectionCtrl];
    if (!r2) goto label_0x430524;
    goto label_0x430564;

label_0x430524: ;
    r3 = [self bridge];
    r4 = [(id)r3 nativeAvatarCell];
    r5 = hook_or_fn_0x42c810(r4, @"delegate");
    r6 = DY_SDK_CALL(NSSelectorFromString, @"showProfileAvatarPreview", @"delegate");
    if (!r5) goto label_0x43059c;
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r6);
    if (!(r7 & 1)) goto label_0x43059c;
    r8 = objc_msgSend(r5, r6, v2);
    goto label_0x430668;
    if (r6 != 1) goto label_0x430674;
    r9 = DY_SDK_CALL(objc_begin_catch, r8, r6);
    r10 = DY_SDK_CALL(objc_end_catch, r9, r6);
    r11 = DY_SDK_CALL(NSSelectorFromString, @"onTapGestureAction:", r6);
    if (!r5) goto label_0x43060c;
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r11);
    if (!(r12 & 1)) goto label_0x43060c;
    r13 = [self bridge];
    r14 = [(id)r13 nativeAvatarCell];
    r15 = hook_or_fn_0x42c810(r14, @"tapGesture");
    r16 = objc_msgSend(r5, r11, r15);
    goto label_0x430664;
    if (r11 != 1) goto label_0x430674;
    r17 = DY_SDK_CALL(objc_begin_catch, r16, r11, r15);
    r18 = DY_SDK_CALL(objc_end_catch, r17, r11, r15);

label_0x43060c: ;
    r19 = [self bridge];
    r20 = [(id)r19 nativeAvatarCell];
    if (!r20) goto label_0x430668;
    r21 = [self bridge];
    r22 = [(id)r21 nativeAvatarCell];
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
    r1 = [self boundProfileIsLive];
    if (!r1) goto label_0x430728;
    r2 = [self bridge];
    r3 = [(id)r2 liveCtrl];
    r4 = DY_SDK_CALL(NSSelectorFromString, @"handleCustomTapAction", v30);
    r5 = DY_SDK_CALL(NSSelectorFromString, @"enterAvatarLiveAction", v30);
    if (!r3) goto label_0x430724;
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r4);
    if (!(r6 & 1)) goto label_0x4306f8;
    r7 = objc_msgSend(r3, r4, v2);
    goto label_0x430704;
    if (r4 != 1) goto label_0x430e18;
    r8 = DY_SDK_CALL(objc_begin_catch, r7, r4);
    r9 = DY_SDK_CALL(objc_end_catch, r8, r4);
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r5);
    if (!(r10 & 1)) goto label_0x430724;
    r11 = objc_msgSend(r3, r5, v2);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x430e14;
    goto label_0x430a30;
    if (r5 != 1) goto label_0x430e18;
    r12 = DY_SDK_CALL(objc_begin_catch, r3, r5);
    r13 = DY_SDK_CALL(objc_end_catch, r12, r5);

label_0x430728: ;
    r14 = [self boundProfileHasStory];
    if (!r14) goto label_0x430dfc;
    r15 = [self bridge];
    r16 = hook_or_fn_0x42cbb8(r15);
    r17 = hook_or_fn_0x42c810(r16, @"userID");
    r18 = [NSString class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18);
    if (!(r19 & 1)) goto label_0x430790;
    goto label_0x43079c;

label_0x43079c: ;
    r20 = hook_or_fn_0x42c810(r16, @"secUid");
    r21 = [NSString class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21);
    if (!(r22 & 1)) goto label_0x4307cc;
    goto label_0x4307d8;

label_0x4307d8: ;
    r23 = [self bridge];
    r24 = [(id)r23 storyRingCtrl];
    if (!r24) goto label_0x430898;
    r25 = hook_or_fn_0x42c810(r24, @"colorRingFacade");
    if (!r25) goto label_0x430898;
    r26 = [@"" length];
    if (!r26) goto label_0x430840;
    r27 = hook_or_fn_0x432670(r25, @"");

label_0x430840: ;
    g_data_0x88bf09 = 1;
    r28 = hook_or_fn_0x42c810(r25, @"currentItemId");
    r29 = [@"" length];
    if (!r29) goto label_0x4308b0;
    r30 = hook_or_fn_0x4327a0(r29, @"currentItemId");
    r31 = [(id)r30 objectForKeyedSubscript:@""];
    if (r28) goto label_0x4308b8;
    goto label_0x4308cc;

label_0x430898: ;
    g_data_0x88bf09 = 1;
    goto label_0x4309d0;

label_0x4308b0: ;
    if (!r28) goto label_0x4308cc;
    r32 = [NSString class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, r28, r32);
    if (!(r33 & 1)) goto label_0x4308cc;
    r34 = [(id)r28 length];
    if (r34) goto label_0x4308f8;
    r35 = [0 length];
    if (!r35) goto label_0x4308f8;
    r36 = DY_SDK_CALL(NSSelectorFromString, @"setCurrentItemId:", r32);
    r37 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r36);
    if (!(r37 & 1)) goto label_0x4308f8;
    r38 = objc_msgSend(0, r36, 0);

label_0x4308f8: ;
    r39 = hook_or_fn_0x42c810(0, @"transitionManager");
    r40 = DY_SDK_CALL(NSSelectorFromString, @"generateTransitionParams", @"transitionManager");
    if (!r39) goto label_0x430964;
    r41 = DY_SDK_CALL(objc_opt_respondsToSelector, r39, r40);
    if (!(r41 & 1)) goto label_0x430964;
    r42 = objc_msgSend(r39, r40, v2);
    goto label_0x430968;
    if (r40 != 1) goto label_0x430e18;
    r43 = DY_SDK_CALL(objc_begin_catch, r42, r40);
    r44 = DY_SDK_CALL(objc_end_catch, r43, r40);
    goto label_0x4308f8;
    if (r40 != 1) goto label_0x430e18;
    r45 = DY_SDK_CALL(objc_begin_catch, r44, r40);
    r46 = DY_SDK_CALL(objc_end_catch, r45, r40);

label_0x430964: ;

label_0x430968: ;
    r47 = DY_SDK_CALL(NSSelectorFromString, @"transferToStory25Feed");
    if (!r39) goto label_0x4309bc;
    r48 = DY_SDK_CALL(objc_opt_respondsToSelector, r39, r47);
    if (!(r48 & 1)) goto label_0x4309bc;
    r49 = [NSDictionary class];
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r49);
    if (!(r50 & 1)) goto label_0x4309bc;
    r51 = [0 count];
    if (!r51) goto label_0x4309bc;
    r52 = objc_msgSend(r39, r47, v2);
    goto label_0x4309c0;
    if (r47 != 1) goto label_0x430e18;
    r53 = DY_SDK_CALL(objc_begin_catch, r52, r47);
    r54 = DY_SDK_CALL(objc_end_catch, r53, r47);

label_0x4309bc: ;

label_0x4309d0: ;
    if (!r24) goto label_0x430a0c;
    if ((0 & 1)) goto label_0x430a0c;
    r55 = DY_SDK_CALL(NSSelectorFromString, @"handleCustomTapAction");
    r56 = DY_SDK_CALL(objc_opt_respondsToSelector, r24, r55);
    if (!(r56 & 1)) goto label_0x430a0c;
    r57 = objc_msgSend(r24, r55, v2);
    goto label_0x430a10;
    if (r55 != 1) goto label_0x430e18;
    r58 = DY_SDK_CALL(objc_begin_catch, r57, r55);
    r59 = DY_SDK_CALL(objc_end_catch, r58, r55);

label_0x430a0c: ;
    if (!(0 & 1)) goto label_0x430a38;
    g_data_0x88bf09 = 0;
    if ((*stack_chk_guard) != 0x88b000) goto label_0x430e14;

label_0x430a30: ;
    return;

label_0x430a38: ;
    r60 = [@"" length];
    if (!r60) goto label_0x430b84;
    r61 = [@"" length];
    if (!r61) goto label_0x430b7c;
    r62 = [NSMutableDictionary dictionary];
    r63 = hook_or_fn_0x4327ec(r62);
    r64 = [(id)r63 objectForKeyedSubscript:@""];
    r65 = [NSDictionary class];
    r66 = DY_SDK_CALL(objc_opt_isKindOfClass, r64, r65, @"");
    if (!(r66 & 1)) goto label_0x430ab4;
    r67 = [(id)r64 count];
    if (!r67) goto label_0x430ab4;
    r68 = [(id)r62 addEntriesFromDictionary:r64];
    goto label_0x430b38;

label_0x430ab4: ;
    r69 = [(id)r62 setObject:@"" forKeyedSubscript:@"author_id"];
    r70 = [@"" length];
    if (!r70) goto label_0x430ae4;
    r71 = [(id)r62 setObject:@"" forKeyedSubscript:@"sec_uid"];

label_0x430ae4: ;
    r72 = hook_or_fn_0x4327a0();
    r73 = [(id)r72 objectForKeyedSubscript:@""];
    r74 = [(id)r73 length];
    if (!r74) goto label_0x430b20;
    r75 = [(id)r62 setObject:r73 forKeyedSubscript:@"item_id"];

label_0x430b20: ;
    r76 = [(id)r62 setObject:@"others_homepage" forKeyedSubscript:@"enter_from"];

label_0x430b38: ;
    r77 = DY_SDK_CALL(NSSelectorFromString, @"AWERouter_stringByAddingQueryDict:");
    r78 = DY_SDK_CALL(objc_opt_respondsToSelector, @"aweme://story25/feed", r77);
    if (!(r78 & 1)) goto label_0x430bb4;
    r79 = objc_msgSend(@"aweme://story25/feed", r77, r62);
    goto label_0x430bb8;
    g_data_0x88bf09 = 0;
    goto label_0x430dfc;
    if (r77 != 1) goto label_0x430e18;
    r80 = DY_SDK_CALL(objc_begin_catch, r16, r77, r62);
    r81 = DY_SDK_CALL(objc_end_catch, r80, r77, r62);

label_0x430bb4: ;
    r82 = [NSString class];
    r83 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r82);
    if (!(r83 & 1)) goto label_0x430bcc;
    r84 = [0 length];
    if (r84) goto label_0x430d44;

label_0x430bcc: ;
    r85 = [NSURLComponents componentsWithString:@"aweme://story25/feed"];
    r86 = [(id)r62 count];
    r87 = [NSMutableArray arrayWithCapacity:r86];
    r88 = [(id)r62 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (!r88) goto label_0x430d00;

label_0x430c30: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x430c40;
    r89 = DY_SDK_CALL(objc_enumerationMutation, r62);

label_0x430c40: ;
    r90 = [(id)r62 objectForKeyedSubscript:v8[0]];
    r91 = [NSString class];
    r92 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r91, v8[0]);
    if ((r90 != 0) != 1) goto label_0x430ce4;
    r93 = [NSNull null];
    if (((r90 == r93) & 1)) goto label_0x430ce4;
    r94 = [NSString stringWithFormat:@"%@"];
    r95 = [NSURLQueryItem queryItemWithName:v8[0] value:r94];
    r96 = [(id)r87 addObject:r95];
    if ((0 + 1) < r88) goto label_0x430c34;
    r97 = [(id)r62 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (r97) goto label_0x430c30;
    r98 = [(id)r85 setQueryItems:r87];
    r99 = [(id)r85 URL];
    r100 = [(id)r99 absoluteString];

label_0x430d44: ;
    r101 = [(id)r100 length];
    if (!r101) goto label_0x430dc0;
    r102 = DY_SDK_CALL(NSSelectorFromString, @"transferToURLString:");
    if (!DY_SDK_CALL(NSClassFromString, @"AWERouter")) goto label_0x430d78;
    r103 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r102);
    if ((r103 & 1)) goto label_0x430d94;

label_0x430d78: ;
    r104 = DY_SDK_CALL(NSSelectorFromString, @"openURLString:");
    if (((DY_SDK_CALL(NSClassFromString, @"AWERouter") == 0) & 1)) goto label_0x430dc0;
    r105 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r104);
    if (!(r105 & 1)) goto label_0x430dc0;
    r106 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWERouter"), r104, r100);
    goto label_0x430dc8;
    if (r104 != 1) goto label_0x430e18;
    r107 = DY_SDK_CALL(objc_begin_catch, r106, r104, r100);
    r108 = DY_SDK_CALL(objc_end_catch, r107, r104, r100);

label_0x430dc0: ;
    g_data_0x88bf09 = 0;
    if (!(1 & 1)) goto label_0x430e04;

label_0x430dfc: ;
    r109 = [self openAvatarPreview];
    if ((*stack_chk_guard) != v8) goto label_0x430e14;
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
    r1 = [handleAvatarLongPress state];
    if (r1 != 1) goto label_0x430e7c;
    r2 = hook_or_fn_0x45c5d0(r1, handleAvatarLongPress);
    if (!r2) goto label_0x430e50;
    r3 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r4 = [(id)r3 impactOccurred];

label_0x430e50: ;
    r5 = [self boundProfileHasStory];
    if ((r5 & 1)) goto label_0x430e68;
    r6 = [self boundProfileIsLive];
    if (!r6) goto label_0x430e84;

label_0x430e68: ;
    [self openAvatarPreview];
    return;

label_0x430e7c: ;
    return;

label_0x430e84: ;
    r7 = [self bridge];
    r8 = hook_or_fn_0x42cbb8(r7);
    r9 = [self avatarImageView];
    r10 = [(id)r9 image];
    r11 = [self window];
    r12 = hook_or_fn_0x4320dc(r8, r10, r11);
    return;
}

// [0x430efc..0x430f90]
- (void)handleAvatarPlusTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self bridge];
    r2 = [(id)r1 nativeAvatarPlusBtn];
    if (!r2) goto label_0x430f78;
    r3 = [self bridge];
    r4 = [(id)r3 nativeAvatarPlusBtn];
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
    r1 = [handleStatTap tag];
    r2 = [self bridge];
    r3 = [(id)r2 nativeStatsCell];
    if (r1 hi 4) goto label_0x43116c;
    ((0x430ffc + (0x5c23ba[r1] << 2)))(r2, v30, handleStatTap);
    return;
    r4 = hook_or_fn_0x45c5d0(r2, v30, handleStatTap);
    if (!r4) goto label_0x431014;
    r5 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r6 = [(id)r5 impactOccurred];

label_0x431014: ;
    r7 = [self bridge];
    r8 = [(id)r7 nativeSegmentView];
    if (!r8) goto label_0x431188;
    r9 = [NSMutableArray arrayWithObject:r8];
    r10 = [(id)r9 count];
    if (!r10) goto label_0x431174;
    r11 = [(id)r9 firstObject];
    r12 = [(id)r9 removeObjectAtIndex:0];
    if (r11 == r8) goto label_0x4310c0;
    r13 = hook_or_fn_0x42cb80(r11, @"AWERLSegmentItemView", 0);
    if (!r13) goto label_0x4310c0;
    r14 = [(id)r11 convertPoint:r8 toView:v3];
    if (d0 <= 1.79769e+308) goto label_0x431124;
    goto label_0x431120;
    r15 = [(id)r11 subviews];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (!r16) goto label_0x431120;

label_0x4310e8: ;
    if ((*v8) == (*CGPointZero)) goto label_0x4310f8;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x4310f8: ;
    r18 = [(id)r9 addObject:v8[0]];
    if ((0 + 1) < r16) goto label_0x4310ec;
    r19 = [(id)r15 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (r19) goto label_0x4310e8;
    goto label_0x431058;
    if (r3) goto label_0x431140;
    goto label_0x431338;
    if (!r3) goto label_0x431338;

label_0x431140: ;
    r20 = DY_SDK_CALL(NSSelectorFromString, @"handleClickWithItemId:");
    r21 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r20);
    if (!(r21 & 1)) goto label_0x4311a0;
    r22 = objc_msgSend(r3, r20, 4);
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
    r24 = DY_SDK_CALL(objc_begin_catch, r20);
    r25 = DY_SDK_CALL(objc_end_catch, r24);

label_0x4311a0: ;
    r26 = hook_or_fn_0x42c810(r3, @"socialStatisticView");
    r27 = hook_or_fn_0x42c810(r26, @"itemContainers");
    r28 = [NSDictionary class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28);
    if (!(r29 & 1)) goto label_0x4311f8;
    r30 = hook_or_fn_0x42c810(r26, @"itemContainers");
    goto label_0x4311fc;

label_0x4311f8: ;
    r31 = [NSNumber numberWithLongLong:1];
    r32 = [0 objectForKeyedSubscript:r31];
    if (!r26) goto label_0x4312a0;
    if (r32) goto label_0x4312a0;
    r33 = [(id)r26 subviews];
    r34 = [(id)r33 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r34) goto label_0x431290;

label_0x431258: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x431268;
    r35 = DY_SDK_CALL(objc_enumerationMutation, r33);
    r36 = [(*v8)[0] tag];
    if (r36 == 1) goto label_0x431298;
    if ((0 + 1) < r34) goto label_0x43125c;
    r37 = [(id)r33 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r37) goto label_0x431258;

label_0x431290: ;
    goto label_0x43129c;

label_0x4312a0: ;
    if (!0) goto label_0x431324;
    r38 = [UIControl class];
    r39 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r38);
    if (!(r39 & 1)) goto label_0x4312c8;
    r40 = [0 sendActionsForControlEvents:64];
    goto label_0x431314;

label_0x4312c8: ;
    r41 = DY_SDK_CALL(NSSelectorFromString, @"p_handleTap:");
    if (!(r26 != 0)) goto label_0x431308;
    r42 = DY_SDK_CALL(objc_opt_respondsToSelector, r26, r41);
    if (!(r42 & 1)) goto label_0x431308;
    r43 = objc_msgSend(r26, r41, 0);
    goto label_0x431314;
    if (r41 != 1) goto label_0x431358;
    r44 = DY_SDK_CALL(objc_begin_catch, r43, r41, 0);
    r45 = DY_SDK_CALL(objc_end_catch, r44, r41, 0);

label_0x431308: ;
    r46 = hook_or_fn_0x42c86c(0);
    if (!(r46 & 1)) goto label_0x431324;
    goto label_0x431338;

label_0x431330: ;
    r47 = hook_or_fn_0x42c86c(r3);
    if ((*stack_chk_guard) != v8) goto label_0x431354;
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
    r1 = [self bridge];
    r2 = [(id)r1 isMine];
    if (!r2) goto label_0x4313cc;
    r3 = [self bridge];
    r4 = [(id)r3 nativeEditCell];
    r5 = DY_SDK_CALL(NSSelectorFromString, @"onTapGestureAction:");
    if (!r4) goto label_0x431568;
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, r5);
    if (!(r6 & 1)) goto label_0x431568;
    r7 = objc_msgSend(r4, r5, 0);
    goto label_0x431570;

label_0x4313cc: ;
    r8 = hook_or_fn_0x45c5d0();
    if (!r8) goto label_0x4313e4;
    r9 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r10 = [(id)r9 impactOccurred];

label_0x4313e4: ;
    r11 = [(id)r4 bridge];
    r12 = [(id)r11 nativeFollowBtn];
    if (!r12) goto label_0x431448;
    r13 = [(id)r4 bridge];
    r14 = [(id)r13 nativeFollowBtn];
    r15 = hook_or_fn_0x42c86c(r14);
    if (!(r15 & 1)) goto label_0x43144c;
    goto label_0x4314e8;

label_0x43144c: ;
    r16 = [(id)r4 bridge];
    r17 = [(id)r16 headerVC];
    if (!r17) goto label_0x4314e8;
    r18 = DY_SDK_CALL(NSSelectorFromString, @"relationBtnClickedWithTag:");
    r19 = [(id)r4 bridge];
    r20 = [(id)r19 headerVC];
    r21 = DY_SDK_CALL(objc_opt_respondsToSelector, r20, r18);
    if (!(r21 & 1)) goto label_0x4314e8;
    r22 = [(id)r4 bridge];
    r23 = [(id)r22 headerVC];
    r24 = objc_msgSend(r23, r18, 0);

label_0x4314e8: ;
    r25 = [(id)r4 localOtherFollowed];
    r26 = [(id)r4 setLocalOtherFollowed:v2];
    r27 = [(id)r4 bridge];
    r28 = [(id)r4 refreshWithBridge:r27];
    r29 = [(id)r4 localOtherFollowed];
    if (!r29) goto label_0x431550;
    r30 = [(id)r4 bridge];
    r31 = hook_or_fn_0x42cbb8(r30, r27);
    r32 = hook_or_fn_0x47cb18(r31, r27);
    goto label_0x431570;

label_0x431550: ;
    return;
    if (w1 != 1) goto label_0x431590;
    r33 = DY_SDK_CALL(objc_begin_catch);
    r34 = DY_SDK_CALL(objc_end_catch, r33);

label_0x431568: ;
    r35 = hook_or_fn_0x42c86c(r30);

label_0x431570: ;
    return;
    if (w1 != 1) goto label_0x431590;
    r36 = DY_SDK_CALL(objc_begin_catch, r30);
    r37 = DY_SDK_CALL(objc_end_catch, r36);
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
    r1 = [self bridge];
    r2 = [(id)r1 isMine];
    if (!r2) goto label_0x43164c;
    r3 = [self resolvedDouyinID];
    r4 = [self nicknameLabel];
    r5 = [(id)r4 text];
    r6 = [((r3 == 0) ? @"" : r3) length];
    if (!r6) goto label_0x4316ac;
    r7 = [NSString stringWithFormat:@"%@（抖音号：%@）"];
    goto label_0x4316b4;

label_0x43164c: ;
    r8 = [(id)v0 bridge];
    r9 = [(id)r8 nativeMessageBtn];
    if (!r9) goto label_0x43174c;
    r10 = [self bridge];
    r11 = [(id)r10 nativeMessageBtn];
    r12 = hook_or_fn_0x42c86c(r11);
    if (!(r12 & 1)) goto label_0x431750;
    goto label_0x431848;

label_0x4316b4: ;
    r13 = [self bridge];
    r14 = [(id)r13 ownerVC];
    if (!r14) goto label_0x4317fc;
    r15 = [NSArray arrayWithObjects:&local_0x10 count:1];
    r16 = [[UIActivityViewController alloc] initWithActivityItems:r15 applicationActivities:0];
    r17 = [self bridge];
    r18 = [(id)r17 ownerVC];
    r19 = [(id)r18 presentViewController:r16 animated:1 completion:0];
    goto label_0x43183c;

label_0x431750: ;
    r20 = [(id)r17 bridge];
    r21 = [(id)r20 headerVC];
    if (!r21) goto label_0x431848;
    r22 = DY_SDK_CALL(NSSelectorFromString, @"sendMsgBtnClicked:");
    r23 = [(id)r17 bridge];
    r24 = [(id)r23 headerVC];
    r25 = DY_SDK_CALL(objc_opt_respondsToSelector, r24, r22);
    if (!(r25 & 1)) goto label_0x431848;
    r26 = [(id)r17 bridge];
    r27 = [(id)r26 headerVC];
    r28 = objc_msgSend(r27, r22, 0);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x431884;
    return;

label_0x4317fc: ;
    r29 = [UIPasteboard generalPasteboard];
    r30 = [(id)r29 setString:r24];
    r31 = [(id)r26 window];
    r32 = hook_or_fn_0x42711c(r31, @"已复制主页名片", r24);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x431884;
    return;
    if (@"已复制主页名片" != 1) goto label_0x431888;
    r33 = DY_SDK_CALL(objc_begin_catch, r22, @"已复制主页名片", r24);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x431884;
    DY_SDK_CALL(objc_end_catch, r33, @"已复制主页名片", r24);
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
    r1 = [self bridge];
    r2 = [(id)r1 isMine];
    r3 = [self bridge];
    if (!r2) goto label_0x431900;
    r4 = [(id)r3 navAddFriendCtrl];
    r5 = DY_SDK_CALL(NSSelectorFromString, @"addFriendButtonClicked:");
    if (!r4) goto label_0x431928;
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, r5);
    if (!(r6 & 1)) goto label_0x431928;
    r7 = objc_msgSend(r4, r5, 0);
    goto label_0x431954;

label_0x431900: ;
    r8 = [(id)v0 nativeSimilarBtn];
    r9 = hook_or_fn_0x42c86c(r8);
    goto label_0x431950;
    if (w1 != 1) goto label_0x431960;
    r10 = DY_SDK_CALL(objc_begin_catch, r9);
    r11 = DY_SDK_CALL(objc_end_catch, r10);

label_0x431928: ;
    r12 = [(id)r8 bridge];
    r13 = [(id)r12 nativeAddFriendView];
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
    r1 = [self resolvedDouyinID];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x431a08;
    r3 = [self resolvedDouyinID];
    r4 = [UIPasteboard generalPasteboard];
    r5 = [(id)r4 setString:r3];
    r6 = hook_or_fn_0x45c5d0(r3, r3);
    if (!r6) goto label_0x4319dc;
    r7 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r8 = [(id)r7 impactOccurred];

label_0x4319dc: ;
    r9 = [self window];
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
    r1 = [self bridge];
    r2 = [(id)r1 isMine];
    if (!r2) goto label_0x431af0;
    r3 = [self window];
    if (!r3) goto label_0x431aec;
    r4 = hook_or_fn_0x45c5d0(r3);
    if (!r4) goto label_0x431a70;
    r5 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r6 = [(id)r5 impactOccurred];

label_0x431a70: ;
    if (!g_data_0x88bc98) goto label_0x431a8c;
    r7 = [(id)g_data_0x88bc98 removeFromSuperview];
    g_data_0x88bc98 = 0;

label_0x431a8c: ;
    r8 = [(id)r3 bounds];
    r9 = [[DIInsNoteComposerOverlay alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    g_data_0x88bc98 = r9;
    *&local_0x28 = /* weak */ self;
    r10 = [(id)r9 presentInWindow:r3 onSaved:&local_0x0];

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

// [0x432008..0x432088]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
