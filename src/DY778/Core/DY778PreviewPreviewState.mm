// ============================================================================
//  DY778PreviewPreviewState.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778PreviewPreviewState : NSObject <DY778PreviewMount, UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x886038 | Instance Size: 424 bytes
//  Members   : 46 ivars, 50 properties, 144 methods, 15 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: AWEFeedLiveTabHistoryCollectionViewCell, AWELiveFeedStatusLabel, AWESkylightLiveCell, DAITheme, DY778LiveCapsule, DY778PreviewFormatter, DY778PreviewMountRegistry, DY778PreviewPassThroughContainer (+30 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2f0e70..0x2f0eec] // Refs: UICollectionViewCell, UITableViewCell, UIView, UIViewController
DYVal hook_or_fn_0x2f0e70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    r1 = [UIViewController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2f0ea0;
    r3 = [(id)arg0 viewIfLoaded];
    goto label_0x2f0ec8;
    r4 = [UITableViewCell class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4, arg2, arg3);
    if ((r5 & 1)) goto label_0x2f0eb8;
    r6 = [UICollectionViewCell class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r6, arg2, arg3);
    if (!(r7 & 1)) goto label_0x2f0edc;

label_0x2f0eb8: ;
    r8 = [(id)arg0 contentView];

label_0x2f0ec8: ;
    return v0;
    r9 = [UIView class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r9);
    goto label_0x2f0ecc;

label_0x2f0ea0: ;
label_0x2f0ecc: ;
label_0x2f0edc: ;
    return (DYVal)DYVal();
}

// [0x2f0eec..0x2f1004] // Refs: DY778PreviewMountRegistry, DY778PreviewPreviewState, UIViewController
DYVal hook_or_fn_0x2f0eec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0;
    r1 = hook_or_fn_0x2f0e70(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2f0fec;
    if (g_data_0x88bbb0) goto label_0x2f0f44;
    r2 = [DY778PreviewMountRegistry new];
    g_data_0x88bbb0 = r2;

label_0x2f0f44: ;
    r3 = [(id)v0 mountForNode:r1];
    if (!arg1) goto label_0x2f0f98;
    if (r3) goto label_0x2f0f98;
    r4 = hook_or_fn_0x2f5000(r1, r1);
    r5 = [[DY778PreviewPreviewState alloc] initWithController:arg0 host:r4];
    r6 = [(id)g_data_0x88bbb0 attachMount:r5];

label_0x2f0f98: ;
    if (!r5) goto label_0x2f0ff0;
    r7 = [(id)r5 sourceOwners];
    r8 = [(id)r7 addObject:arg0];
    r9 = [(id)r5 controller];
    if (!r9) goto label_0x2f0fe0;
    r10 = [UIViewController class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r10, arg0);
    if (!(r11 & 1)) goto label_0x2f0ff0;
    r12 = [(id)r5 setController:arg0];
    goto label_0x2f0ff0;

label_0x2f0fec: ;
    return 0;

label_0x2f0fe0: ;
label_0x2f0ff0: ;
    return (DYVal)DYVal();
}

// [0x2f1004..0x2f1064]
DYVal hook_or_fn_0x2f1004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x190cc4(@"liveInfo.viewers", arg1, arg2, arg3);
    if (!r1) goto label_0x2f1054;
    r2 = hook_or_fn_0x191bfc(@"liveInfo.countFormat", arg1, arg2, arg3);
    r3 = [(id)r2 isEqual:@"exact"];
    goto label_0x2f1058;

label_0x2f1054: ;

label_0x2f1058: ;
    return 0;
}

// [0x2f1064..0x2f10cc]
DYVal hook_or_fn_0x2f1064(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x2f0e70(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2f5000(r1, arg1, arg2, arg3);
    if (r2 == arg1) goto label_0x2f10a8;
    goto label_0x2f10b4;
    r3 = hook_or_fn_0x2f57dc(r1, arg1, arg2, arg3);
    return r3;

label_0x2f10a8: ;
label_0x2f10b4: ;
    return (DYVal)DYVal();
}

// [0x2f10cc..0x2f1360] // Refs: UINavigationController, UITabBarController
DYVal hook_or_fn_0x2f10cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v3, v30;
    double d0 = 0.0;
    r1 = hook_or_fn_0x2f1850(arg0, arg1, v30, arg3);
    r2 = [(id)arg1 window];
    if (!r2) goto label_0x2f1334;
    if (!r1) goto label_0x2f1210;

label_0x2f1130: ;
    r3 = [(id)r1 parentViewController];
    r4 = [UINavigationController class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x2f1170;
    r6 = [(id)r3 visibleViewController];
    if (r6 != r1) goto label_0x2f131c;

label_0x2f1170: ;
    r7 = [UITabBarController class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r7);
    if (!(r8 & 1)) goto label_0x2f119c;
    r9 = [(id)r3 selectedViewController];
    if (r9 != r1) goto label_0x2f131c;

label_0x2f119c: ;
    r10 = [(id)r1 presentedViewController];
    r11 = [(id)r10 viewIfLoaded];
    r12 = [(id)r11 window];
    if (!r12) goto label_0x2f11e8;
    r13 = [(id)r10 isBeingDismissed];
    if (!(r13 & 1)) goto label_0x2f1318;
    goto label_0x2f11ec;
    r14 = [(id)r1 parentViewController];
    if (r14) goto label_0x2f1130;
    r15 = [(id)arg1 bounds];
    r16 = [(id)arg1 convertRect:r2 toView:v3];
    r17 = hook_or_fn_0x2f14ec(r16, r2);
    if (!r17) goto label_0x2f1334;
    r18 = [(id)r2 bounds];
    r19 = DY_SDK_CALL(CGRectIntersection, r18, r2);
    if (!arg1) goto label_0x2f12e0;
    r20 = [(id)arg1 isHidden];
    if ((r20 & 1)) goto label_0x2f1330;
    r21 = [(id)arg1 alpha];
    if (d0 ls 0.01) goto label_0x2f1330;
    r22 = [(id)arg1 clipsToBounds];
    if (!r22) goto label_0x2f12c4;
    r23 = [(id)arg1 bounds];
    r24 = [(id)arg1 convertRect:r2 toView:v3];
    r25 = hook_or_fn_0x2f14ec(r24, r2);
    if (!r25) goto label_0x2f1330;
    r26 = DY_SDK_CALL(CGRectIntersection, r25, r2);

label_0x2f12c4: ;
    r27 = [(id)arg1 superview];
    if (r27) goto label_0x2f1264;

label_0x2f12e0: ;
    r28 = hook_or_fn_0x2f14ec();
    goto label_0x2f1338;
    goto label_0x2f1338;

label_0x2f1334: ;
    return 0;

label_0x2f11e8: ;
label_0x2f11ec: ;
label_0x2f1210: ;
label_0x2f1264: ;
label_0x2f1318: ;
label_0x2f131c: ;
label_0x2f1330: ;
label_0x2f1338: ;
    return (DYVal)DYVal();
}

// [0x2f1360..0x2f1448] // Refs: AWELiveFeedStatusLabel
DYVal hook_or_fn_0x2f1360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x2f1424;
    if (arg1 hi 20) goto label_0x2f1424;
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x2f1420;
    r2 = [(id)arg0 alpha];
    if (d0 ls 0.01) goto label_0x2f1420;
    if (!DY_SDK_CALL(NSClassFromString, @"AWELiveFeedStatusLabel")) goto label_0x2f13c8;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWELiveFeedStatusLabel"), v30, arg3);
    if (!(r3 & 1)) goto label_0x2f13c8;
    goto label_0x2f1424;
    r4 = [(id)arg0 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x2f141c;

label_0x2f13e4: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x2f13f4;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x2f1360((*v8)[0], (arg1 + 1));
    if (r7) goto label_0x2f143c;
    if ((0 + 1) < r5) goto label_0x2f13e8;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x2f13e4;

label_0x2f1420: ;
    if ((*stack_chk_guard) != v8) goto label_0x2f1444;
    return 0;
    goto label_0x2f1424;

label_0x2f1444: ;

label_0x2f13c8: ;
label_0x2f13e8: ;
label_0x2f13f4: ;
label_0x2f141c: ;
label_0x2f1424: ;
label_0x2f143c: ;
    return (DYVal)DYVal();
}

// [0x2f1448..0x2f14ec] // Refs: UIScrollView
DYVal hook_or_fn_0x2f1448(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg0 superview];
    if (!r1) goto label_0x2f14c8;

label_0x2f147c: ;
    r2 = [UIScrollView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2);
    if (!(r3 & 1)) goto label_0x2f14ac;
    r4 = hook_or_fn_0x2f1810(r1, r2);
    if ((r4 & 1)) goto label_0x2f14d4;
    if (0) goto label_0x2f14a8;

label_0x2f14ac: ;
    r5 = [(id)r1 superview];
    if (r5) goto label_0x2f147c;
    goto label_0x2f14d8;
    return r1;

label_0x2f14a8: ;
label_0x2f14c8: ;
label_0x2f14d4: ;
label_0x2f14d8: ;
    return (DYVal)DYVal();
}

// [0x2f14ec..0x2f158c]
DYVal hook_or_fn_0x2f14ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, tmp4;
    DYVal v0, v11;
    r1 = DY_SDK_CALL(CGRectIsNull, arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x2f1514;
    r2 = DY_SDK_CALL(CGRectIsInfinite, r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2f151c;

label_0x2f1514: ;
    goto label_0x2f1584;
    r3 = DY_SDK_CALL(CGRectIsEmpty, 0);
    tmp4 = ((v11 != 0x7ff0000000000000) ? 0 : ((v11 != 0x7ff0000000000000) ? 0 : (v11 < 0x7ff0000000000000)));

label_0x2f1584: ;
    return v0;

label_0x2f151c: ;
    return (DYVal)DYVal();
}

// [0x2f158c..0x2f1710] // Refs: AWEFeedLiveTabHistoryCollectionViewCell, AWESkylightLiveCell, UIView
DYVal hook_or_fn_0x2f158c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v3, v30;
    r1 = [(id)arg0 bounds];
    r2 = [(id)arg0 safeAreaInsets];
    r3 = hook_or_fn_0x2f1710(r2, v30, arg2, arg3);
    r4 = [(id)arg0 superview];
    r5 = hook_or_fn_0x2f1714(r4, v30, arg2, arg3);
    if (!(r5 & 1)) goto label_0x2f15f0;
    r6 = [(id)arg0 superview];
    goto label_0x2f15f8;
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWESkylightLiveCell"), arg2, arg3);
    if (!(r7 & 1)) goto label_0x2f1648;
    r8 = hook_or_fn_0x2f38b4(arg0, @"entranceView", arg2, arg3);
    r9 = hook_or_fn_0x2f38b4(r8, @"topImageView", arg2, arg3);
    goto label_0x2f1680;

label_0x2f1648: ;
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWEFeedLiveTabHistoryCollectionViewCell"));
    if (!(r10 & 1)) goto label_0x2f167c;
    r11 = hook_or_fn_0x2f38b4(arg0, @"icon");
    goto label_0x2f1680;

label_0x2f167c: ;
    r12 = [UIView class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r12);
    if (!(r13 & 1)) goto label_0x2f16c4;
    r14 = [0 isDescendantOfView:arg0];
    if (!r14) goto label_0x2f16c4;
    r15 = [0 bounds];
    r16 = [0 convertRect:arg0 toView:v3];
    r17 = DY_SDK_CALL(CGRectIntersection, r16, r12, arg0);
    r18 = hook_or_fn_0x2f14ec(r17, r12, arg0);
    if (!r18) goto label_0x2f16c4;
    r19 = hook_or_fn_0x2f17a8(r18, r12, arg0);
    if ((r19 & 1)) goto label_0x2f16ec;
    r20 = hook_or_fn_0x2f17a8(r19, r12, arg0);
    if (!(r20 & 1)) goto label_0x2f16e4;
    goto label_0x2f16ec;
    return v30;

label_0x2f15f0: ;
label_0x2f15f8: ;
label_0x2f1680: ;
label_0x2f16c4: ;
label_0x2f16e4: ;
label_0x2f16ec: ;
    return (DYVal)DYVal();
}

// [0x2f1710..0x2f1714]
DYVal hook_or_fn_0x2f1710(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x2f1714..0x2f17a8]
DYVal hook_or_fn_0x2f1714(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x88bbb8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x2f1788;

label_0x2f174c: ;
    if ((*v8) == g_data_0x88b000) goto label_0x2f175c;
    r2 = DY_SDK_CALL(objc_enumerationMutation, g_data_0x88bbb8);

label_0x2f175c: ;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, v8[0]);
    if ((r3 & 1)) goto label_0x2f1784;
    if ((0 + 1) < r1) goto label_0x2f1750;
    r4 = [(id)g_data_0x88bbb8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r4) goto label_0x2f174c;
    goto label_0x2f1788;

label_0x2f1784: ;
    if ((*stack_chk_guard) != v8) goto label_0x2f17a4;
    return 1;

label_0x2f17a4: ;

label_0x2f1750: ;
label_0x2f1788: ;
    return (DYVal)DYVal();
}

// [0x2f17a8..0x2f1810]
DYVal hook_or_fn_0x2f17a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    double d0 = 0.0, d1 = 0.0;
    if (v8 <= 9218868437227405311) goto label_0x2f17bc;
    return 0;

label_0x2f17bc: ;
    return ((d1 hi 160) ? 0 : ((d1 < 40) ? 0 : ((d0 >= 48) ? 0 : (d0 ls 120))));
}

// [0x2f1810..0x2f1850]
DYVal hook_or_fn_0x2f1810(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 isTracking];
    if ((r1 & 1)) goto label_0x2f1830;
    r2 = [(id)arg0 isDragging];
    if (!(r2 & 1)) goto label_0x2f1838;

label_0x2f1830: ;
    goto label_0x2f1840;
    r3 = [(id)arg0 isDecelerating];
    return r3;

label_0x2f1838: ;
label_0x2f1840: ;
    return (DYVal)DYVal();
}

// [0x2f1850..0x2f18e4] // Refs: UIViewController
DYVal hook_or_fn_0x2f1850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [UIViewController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2f1884;
    goto label_0x2f18d4;

label_0x2f1884: ;
    r3 = hook_or_fn_0x2f0e70(arg0);
    if (!r3) goto label_0x2f18d0;

label_0x2f189c: ;
    r4 = [UIViewController class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4);
    if ((r5 & 1)) goto label_0x2f18cc;
    r6 = [(id)r3 nextResponder];
    if (!r6) goto label_0x2f18d0;
    goto label_0x2f189c;
    return r6;

label_0x2f18cc: ;
label_0x2f18d0: ;
label_0x2f18d4: ;
    return (DYVal)DYVal();
}

// [0x2f18e4..0x2f1ab0]
DYVal hook_or_fn_0x2f18e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal stack_chk_guard, v0, v8;
    double d0 = 0.0, d1 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DY_SDK_CALL(CGRectGetMaxY, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGRectGetMinY, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGRectGetMinX, r2, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGRectGetMaxX, r3, arg1, arg2, arg3);

label_0x2f19f4: ;
    if (0 == 0x80) goto label_0x2f1a78;
    r5 = hook_or_fn_0x2f14ec();
    if (!r5) goto label_0x2f1a70;
    r6 = DY_SDK_CALL(CGRectContainsRect, r5);
    if (!r6) goto label_0x2f1a70;
    r7 = DY_SDK_CALL(CGRectInset, r6);
    r8 = DY_SDK_CALL(CGRectIntersectsRect, r7);
    if ((r8 & 1)) goto label_0x2f1a70;
    if ((d8 - d0) <= ((d9 - d1) * (d9 - d1))) goto label_0x2f1a70;

label_0x2f1a70: ;
    goto label_0x2f19f4;
    if ((*stack_chk_guard) != v8) goto label_0x2f1aac;
    return v0;

label_0x2f1aac: ;

label_0x2f1a78: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778PreviewPreviewState

@implementation DY778PreviewPreviewState

// [0x2ebb28..0x2ebd6c] // Keys: DYInsSparkPreferencesChangedNotification
- (id)initWithController:(id)controller host:(id)host {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x30, local_0x58, local_0x8, local_0x80;
    DYVal v0;
    r1 = [super init];
    if (!r1) goto label_0x2ebd18;
    *(r1 + 16) = /* weak */ controller;
    *(r1 + 0x18) = /* weak */ host;
    r2 = [NSHashTable weakObjectsHashTable];
    *(r1 + 0x20) = r2;
    r3 = [r1[0x20] addObject:controller];
    r4 = [DY778PreviewRoomSession new];
    *(r1 + 0x28) = r4;
    *(r1 + 0x80) = 45;
    *&local_0x80 = /* weak */ r1;
    r5 = NSNotificationCenter.defaultCenter;
    r6 = [(id)r5 addObserverForName:@"DYInsSparkPreferencesChangedNotification" object:0 queue:0 usingBlock:&local_0x58];
    *(r1 + 0xe0) = r6;
    r7 = NSNotificationCenter.defaultCenter;
    r8 = [(id)r7 addObserverForName:(*UIApplicationWillResignActiveNotification) object:0 queue:0 usingBlock:&local_0x30];
    *(r1 + 0xe8) = r8;
    r9 = NSNotificationCenter.defaultCenter;
    r10 = [(id)r9 addObserverForName:(*UIApplicationDidBecomeActiveNotification) object:0 queue:0 usingBlock:&local_0x8];
    *(r1 + 0xf0) = r10;
    return r1;
    goto label_0x2ebd48;
    goto label_0x2ebd44;

label_0x2ebd44: ;
    goto label_0x2ebd58;
    goto label_0x2ebd54;

label_0x2ebd54: ;
    r11 = __Unwind_Resume(v0);
    goto label_0x2ebd5c;

label_0x2ebd18: ;
label_0x2ebd48: ;
label_0x2ebd58: ;
label_0x2ebd5c: ;
    return (id)DYVal();
}

// [0x2ebd6c..0x2ebec0]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = [self[0x50] invalidate];
    r2 = [self[0x58] invalidate];
    r3 = [self[0x60] invalidate];
    r4 = [self[0x100] invalidate];
    if (!self[0xe0]) goto label_0x2ebdd0;
    r5 = NSNotificationCenter.defaultCenter;
    r6 = [(id)r5 removeObserver:self[0xe0]];

label_0x2ebdd0: ;
    if (!self[0xe8]) goto label_0x2ebdf8;
    r7 = NSNotificationCenter.defaultCenter;
    r8 = [(id)r7 removeObserver:self[0xe8]];

label_0x2ebdf8: ;
    if (!self[0xf0]) goto label_0x2ebe20;
    r9 = NSNotificationCenter.defaultCenter;
    r10 = [(id)r9 removeObserver:self[0xf0]];

label_0x2ebe20: ;
    r11 = [self[0x38] removeFromSuperview];
    r12 = [self[0x40] removeFromSuperview];
    r13 = [self[0xc8] view];
    r14 = [(id)r13 removeGestureRecognizer:self[0xc8]];
    r15 = [self[0xd8] view];
    r16 = [(id)r15 removeGestureRecognizer:self[0xd8]];
    r17 = [self[0x98] view];
    r18 = [(id)r17 removeGestureRecognizer:self[0x98]];
    r19 = [self[0x90] removeFromSuperview];
    r20 = [self[0x88] removeFromSuperview];
    r21 = [super dealloc];
    return;
}

// [0x2ebec0..0x2ebef4]
- (void)stopLayoutRetry {
    DYVal r1, r2;
    r1 = [self layoutRetryTimer];
    r2 = [(id)r1 invalidate];
    [self setLayoutRetryTimer:0];
    return;
}

// [0x2ebef4..0x2ebef8]
- (id)previewHost {
    return [self hostView];
}

// [0x2ebef8..0x2ebf1c]
- (void)retirePreviewMount {
    DYVal r1;
    r1 = [self setRetired:1];
    [self deactivate];
    return;
}

// [0x2ebf1c..0x2ebf90]
- (void)hideBadges {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self badgeContainer];
    r2 = [(id)r1 setHidden:1];
    r3 = [self identityChoiceControl];
    r4 = [(id)r3 setHidden:1];
    r5 = [self badge];
    r6 = [(id)r5 setHidden:1];
    r7 = [self durationBadge];
    r8 = [(id)r7 setHidden:1];
    return;
}

// [0x2ebf90..0x2ec164]
- (void)removeBadge {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    r1 = [self stopLayoutRetry];
    r2 = [self hostView];
    r3 = DY_SDK_CALL(objc_getAssociatedObject, r2, 0x88bba9);
    r4 = [self badgeContainer];
    if (r3 != r4) goto label_0x2ec010;
    r5 = [self hostView];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, r5, 0x88bba9, 0, 1);

label_0x2ec010: ;
    r7 = [self badge];
    r8 = [(id)r7 removeFromSuperview];
    r9 = [self setBadge:0];
    r10 = [self durationBadge];
    r11 = [(id)r10 removeFromSuperview];
    r12 = [self setDurationBadge:0];
    r13 = [self identityChoiceControl];
    r14 = [(id)r13 removeFromSuperview];
    r15 = [self setIdentityChoiceControl:0];
    r16 = [self setGuestIdentityButton:0];
    r17 = [self setAccountIdentityButton:0];
    r18 = [self badgeHold];
    r19 = [(id)r18 view];
    r20 = [self badgeHold];
    r21 = [(id)r19 removeGestureRecognizer:r20];
    r22 = [self setBadgeHold:0];
    r23 = [self identityHold];
    r24 = [(id)r23 view];
    r25 = [self identityHold];
    r26 = [(id)r24 removeGestureRecognizer:r25];
    r27 = [self setIdentityHold:0];
    r28 = [self setIdentityPan:0];
    r29 = [self badgeContainer];
    r30 = [(id)r29 removeFromSuperview];
    r31 = [self setBadgeContainer:0];
    r32 = [self setBadgePan:0];
    r33 = [self setBadgeDragging:0];
    [self setIdentityDragging:0];
    return;
}

// [0x2ec164..0x2ec198]
- (void)stopTimer {
    DYVal r1, r2;
    r1 = [self timer];
    r2 = [(id)r1 invalidate];
    [self setTimer:0];
    return;
}

// [0x2ec198..0x2ec1f8]
- (void)cancelDisappearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self visibilityTimer];
    r2 = [(id)r1 invalidate];
    r3 = [self setVisibilityTimer:0];
    r4 = [self setDisappearancePending:0];
    r5 = [self setTransitionInProgress:0];
    r6 = [self setDisappearingScrollView:0];
    r7 = [self setSettledVisibilityPasses:0];
    r8 = [self disappearanceGeneration];
    [self setDisappearanceGeneration:(r8 + 1)];
    return;
}

// [0x2ec1f8..0x2ec234]
- (void)activate {
    DYVal r1, r2, r3;
    r1 = [self retired];
    if (!(r1 & 1)) goto label_0x2ec218;
    return;
    r2 = [self cancelDisappearance];
    r3 = [self setActive:1];
    [self scheduleRefresh];
    return;

label_0x2ec218: ;
    return;
}

// [0x2ec234..0x2ec3ac]
- (void)checkVisibilityAfterTransition {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v2, v3, v30;
    r1 = [self active];
    if (!r1) goto label_0x2ec2c8;
    r2 = [self disappearancePending];
    if (!r2) goto label_0x2ec2c8;
    r3 = [self hostView];
    r4 = hook_or_fn_0x2f1448(r3, v30);
    r5 = [self transitionInProgress];
    if ((r5 & 1)) goto label_0x2ec2b0;
    r6 = hook_or_fn_0x2f1810(r4, v30);
    if ((r6 & 1)) goto label_0x2ec2b0;
    r7 = [self disappearingScrollView];
    r8 = hook_or_fn_0x2f1810(r7, v30);
    if (!r8) goto label_0x2ec2d0;
    r9 = [self setSettledVisibilityPasses:0];
    return;

label_0x2ec2c8: ;
    return;

label_0x2ec2d0: ;
    r10 = [(id)r3 window];
    if (!r10) goto label_0x2ec314;
    r11 = [(id)r3 bounds];
    r12 = [(id)r3 window];
    r13 = [(id)r3 convertRect:r12 toView:v3];
    goto label_0x2ec318;
    r14 = [self lastVisibilityRect];
    r15 = DY_SDK_CALL(CGRectEqualToRect, r14, r12);
    if (!r15) goto label_0x2ec33c;
    r16 = [self settledVisibilityPasses];
    goto label_0x2ec340;

label_0x2ec33c: ;

label_0x2ec340: ;
    r17 = [self setSettledVisibilityPasses:v2];
    r18 = [self setLastVisibilityRect:v2];
    r19 = [self settledVisibilityPasses];
    if (r19 < 2) goto label_0x2ec2b8;
    r20 = [self controller];
    r21 = [self hostView];
    r22 = hook_or_fn_0x2f10cc(r20, r21);
    if (!r22) goto label_0x2ec3a4;
    r23 = [self cancelDisappearance];
    r24 = [self scheduleRefresh];
    goto label_0x2ec2b8;
    r25 = [self deactivate];
    goto label_0x2ec2b8;

label_0x2ec2b0: ;
label_0x2ec2b8: ;
label_0x2ec314: ;
label_0x2ec318: ;
label_0x2ec3a4: ;
    return;
}

// [0x2ec3ac..0x2ec604]
- (void)beginDisappearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0, local_0x30;
    DYVal v0, v29, v4;
    r1 = [self active];
    if (!r1) goto label_0x2ec5d4;
    r2 = [self disappearancePending];
    if ((r2 & 1)) goto label_0x2ec3f8;
    r3 = [self setDisappearancePending:1];
    r4 = [self disappearanceGeneration];
    r5 = [self setDisappearanceGeneration:(r4 + 1)];
    r6 = [self setSettledVisibilityPasses:0];
    r7 = [self setLastVisibilityRect:0];

label_0x2ec3f8: ;
    r8 = [self hostView];
    r9 = hook_or_fn_0x2f1448(r8);
    if (r9) goto label_0x2ec434;
    r10 = [self disappearingScrollView];
    r11 = [self setDisappearingScrollView:r10];
    if (r9) goto label_0x2ec444;
    r12 = UIApplication.sharedApplication;
    r13 = [(id)r12 applicationState];
    if (r13) goto label_0x2ec5d4;
    *(v29 - 0x38) = /* weak */ self;
    r14 = [self visibilityTimer];
    if (r14) goto label_0x2ec528;
    r15 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x30 block:v4];
    r16 = [self setVisibilityTimer:r15];
    r17 = [NSRunLoop mainRunLoop];
    r18 = [self visibilityTimer];
    r19 = [(id)r17 addTimer:r18 forMode:(*NSRunLoopCommonModes)];

label_0x2ec528: ;
    r20 = [self controller];
    r21 = hook_or_fn_0x2f1850(r20);
    r22 = [(id)r21 transitionCoordinator];
    r23 = [(id)r22 isAnimated];
    if (!r23) goto label_0x2ec5cc;
    r24 = [self transitionInProgress];
    if ((r24 & 1)) goto label_0x2ec5cc;
    r25 = [self setTransitionInProgress:1];
    r26 = [self disappearanceGeneration];
    r27 = [(id)r22 animateAlongsideTransition:0 completion:&local_0x0];
    if ((r27 & 1)) goto label_0x2ec5c8;
    r28 = [self setTransitionInProgress:0];

label_0x2ec5d4: ;
    return;
    goto label_0x2ec5f0;
    goto label_0x2ec5f0;
    goto label_0x2ec5f8;
    goto label_0x2ec5f0;
    goto label_0x2ec5f8;
    goto label_0x2ec5fc;

label_0x2ec5f8: ;
    r29 = __Unwind_Resume(v0);

label_0x2ec434: ;
label_0x2ec444: ;
label_0x2ec5c8: ;
label_0x2ec5cc: ;
label_0x2ec5f0: ;
label_0x2ec5fc: ;
    return;
}

// [0x2ec604..0x2ec634]
- (void)deactivate {
    DYVal r1, r2, r3;
    r1 = [self setActive:0];
    r2 = [self cancelDisappearance];
    r3 = [self stopTimer];
    [self clearContent];
    return;
}

// [0x2ec634..0x2ec6a8]
- (void)resetViewerCount {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self requestTimeoutTimer];
    r2 = [(id)r1 invalidate];
    r3 = [self setRequestTimeoutTimer:0];
    r4 = [self session];
    r5 = [(id)r4 invalidateRequest];
    r6 = [self session];
    r7 = [(id)r6 bindRoomID:0];
    [self setRoomAPI:0];
    return;
}

// [0x2ec6a8..0x2ec700]
- (void)clearContent {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self setCardGuestChoice:0];
    r2 = [self setCardGuestChoiceRoomID:0];
    r3 = [self setOverlaysCollapsed:0];
    r4 = [self resetViewerCount];
    r5 = [self setStableAt:0];
    r6 = [self removeBadge];
    r7 = [self setStatusLabel:0];
    [self setLayoutRetriesRemaining:45];
    return;
}

// [0x2ec700..0x2ec764]
- (void)scheduleRefresh {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v29;
    r1 = [self active];
    if (!r1) goto label_0x2ec75c;
    r2 = [self retired];
    if ((r2 & 1)) goto label_0x2ec75c;
    r3 = [self refreshScheduled];
    if ((r3 & 1)) goto label_0x2ec75c;
    r4 = [self setRefreshScheduled:1];
    *(v29 - 0x18) = /* weak */ self;
    r5 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, 1);

label_0x2ec75c: ;
    return;
}

// [0x2ec764..0x2ec898]
- (void)startTimer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x28;
    DYVal v0, v4;
    double d8 = 0.0;
    r1 = [self timer];
    r2 = [(id)r1 isValid];
    if (!(r2 & 1)) goto label_0x2ec7d0;
    r3 = [self timer];
    r4 = [(id)r3 timeInterval];
    if (d8 <= 0.01) goto label_0x2ec7d4;
    goto label_0x2ec880;

label_0x2ec7d4: ;
    r5 = [self stopTimer];
    *&local_0x28 = /* weak */ self;
    r6 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x0 block:v4];
    r7 = [self setTimer:r6];
    r8 = [self timer];
    r9 = [(id)r8 setTolerance:r6];
    r10 = [NSRunLoop mainRunLoop];
    r11 = [self timer];
    r12 = [(id)r10 addTimer:r11 forMode:(*NSRunLoopCommonModes)];

label_0x2ec880: ;
    return;
    goto label_0x2ec88c;
    r13 = __Unwind_Resume(v0);

label_0x2ec7d0: ;
label_0x2ec88c: ;
    return;
}

// [0x2ec898..0x2ec93c]
- (void)pauseForApplicationState {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = [self stopTimer];
    r2 = [self visibilityTimer];
    r3 = [(id)r2 invalidate];
    r4 = [self setVisibilityTimer:0];
    r5 = [self setTransitionInProgress:0];
    r6 = [self disappearanceGeneration];
    r7 = [self setDisappearanceGeneration:(r6 + 1)];
    r8 = [self requestTimeoutTimer];
    r9 = [(id)r8 invalidate];
    r10 = [self setRequestTimeoutTimer:0];
    r11 = [self session];
    r12 = [(id)r11 invalidateRequest];
    r13 = [self setRoomAPI:0];
    r14 = [self setStableAt:0];
    [self removeBadge];
    return;
}

// [0x2ec93c..0x2ec980]
- (void)resumeForApplicationState {
    DYVal r1, r2, r3, r4;
    r1 = [self active];
    if (!r1) goto label_0x2ec958;
    r2 = [self retired];
    if (!(r2 & 1)) goto label_0x2ec960;

label_0x2ec958: ;
    return;
    r3 = [self disappearancePending];
    if (!r3) goto label_0x2ec970;
    r4 = [self beginDisappearance];

label_0x2ec970: ;
    [self scheduleRefresh];
    return;

label_0x2ec960: ;
    return;
}

// [0x2ec980..0x2ecbe8]
- (void)requestViewerCountForRoomID:(id)requestViewerCountForRoomID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x40, local_0x8;
    DYVal v0, v29, v3, v30, v4, v5, v6;
    r1 = [self active];
    if (!r1) goto label_0x2ec9cc;
    r2 = [self retired];
    if ((r2 & 1)) goto label_0x2ec9cc;
    r3 = [self session];
    r4 = [(id)r3 requestInFlight];
    if (!r4) goto label_0x2ec9d8;
    return;
    r5 = requestViewerCountForRoomID.length;
    if (!r5) goto label_0x2ec9cc;
    r6 = hook_or_fn_0x2f39e0(requestViewerCountForRoomID, v30, requestViewerCountForRoomID);
    r7 = [(id)r6 longLongValue];
    if (r7 < 1) goto label_0x2ec9c8;
    r8 = hook_or_fn_0x2e1a1c(DY_SDK_CALL(NSClassFromString, @"HTSLiveRoomAPI"), v30, requestViewerCountForRoomID);
    if (!r8) goto label_0x2ec9c8;
    r9 = [self session];
    r10 = DY_SDK_CALL(CACurrentMediaTime, r9, v30, requestViewerCountForRoomID);
    r11 = hook_or_fn_0x191ba4(@"liveInfo.refresh", v30, requestViewerCountForRoomID);
    r12 = [(id)r9 beginRequestAt:requestViewerCountForRoomID interval:v3];
    if (!r12) goto label_0x2ec9c8;
    r13 = [[DY_SDK_CALL(NSClassFromString, @"HTSLiveRoomAPI") alloc] initWithRoomID:r6];
    if (!r13) goto label_0x2ecb98;
    r14 = [self setRoomAPI:r13];
    *(v29 - 0x58) = /* weak */ self;
    r15 = [NSTimer timerWithTimeInterval:0 repeats:&local_0x40 block:v4];
    r16 = [self setRequestTimeoutTimer:r15];
    r17 = [NSRunLoop mainRunLoop];
    r18 = [self requestTimeoutTimer];
    r19 = [(id)r17 addTimer:r18 forMode:(*NSRunLoopCommonModes)];
    r20 = [(id)r13 fetchRoomInfoWithRoomID:r6 completion:&local_0x8];
    goto label_0x2ecbc4;

label_0x2ecb98: ;
    r21 = [&local_0x8 session];
    r22 = DY_SDK_CALL(CACurrentMediaTime, r21);
    r23 = [(id)r21 finishRequest:r12 roomID:requestViewerCountForRoomID count:0 start:v5 at:v6];
    goto label_0x2ec9c8;
    goto label_0x2ecbdc;
    goto label_0x2ecbd8;

label_0x2ecbd8: ;
    r24 = __Unwind_Resume(v0);

label_0x2ec9c8: ;
label_0x2ec9cc: ;
label_0x2ec9d8: ;
label_0x2ecbc4: ;
label_0x2ecbdc: ;
    return;
}

// [0x2ecbe8..0x2eccc4]
- (void)retryInitialLayout {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28;
    DYVal v0, v4;
    r1 = [self layoutRetryTimer];
    if (!r1) goto label_0x2ecc18;
    return;

label_0x2ecc18: ;
    r2 = [self layoutRetriesRemaining];
    if (!r2) goto label_0x2eccac;
    *&local_0x28 = /* weak */ self;
    r3 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x0 block:v4];
    r4 = [self setLayoutRetryTimer:r3];
    r5 = [NSRunLoop mainRunLoop];
    r6 = [self layoutRetryTimer];
    r7 = [(id)r5 addTimer:r6 forMode:(*NSRunLoopCommonModes)];

label_0x2eccac: ;
    return;
    goto label_0x2eccb8;
    r8 = __Unwind_Resume(v0);

label_0x2eccb8: ;
    return;
}

// [0x2eccc4..0x2ecfc0]
- (id)ensureBadgeContainerInView:(id)ensureBadgeContainerInView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    r1 = [self badgeContainer];
    if (r1) goto label_0x2ecee0;
    r2 = [DY778PreviewPassThroughContainer new];
    r3 = [self setBadgeContainer:r2];
    r4 = [UIColor clearColor];
    r5 = [self badgeContainer];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = [self badgeContainer];
    r8 = [(id)r7 setUserInteractionEnabled:1];
    r9 = [self badgeContainer];
    r10 = [(id)r9 setHidden:1];
    r11 = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(dragBadges:)];
    r12 = [self setBadgePan:r11];
    r13 = [self badgePan];
    r14 = [(id)r13 setMaximumNumberOfTouches:1];
    r15 = [self badgePan];
    r16 = [(id)r15 setCancelsTouchesInView:1];
    r17 = [self badgePan];
    r18 = [(id)r17 setDelegate:self];
    r19 = [self badgeContainer];
    r20 = [self badgePan];
    r21 = [(id)r19 addGestureRecognizer:r20];
    r22 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(toggleBadgePin:)];
    r23 = [self setBadgeHold:r22];
    r24 = [self badgeHold];
    r25 = [(id)r24 setMinimumPressDuration:r22];
    r26 = [self badgeHold];
    r27 = [(id)r26 setAllowableMovement:r22];
    r28 = [self badgeHold];
    r29 = [(id)r28 setCancelsTouchesInView:1];
    r30 = [self badgeHold];
    r31 = [(id)r30 setDelaysTouchesBegan:0];
    r32 = [self badgeHold];
    r33 = [(id)r32 setDelaysTouchesEnded:0];
    r34 = [self badgeHold];
    r35 = [(id)r34 setDelegate:self];
    r36 = [self updateBadgeInteraction];
    r37 = [self gestureArenaForRoot:ensureBadgeContainerInView];
    r38 = [self badgeHold];
    r39 = [(id)r38 view];
    if (r39 == r37) goto label_0x2ecf7c;
    r40 = [self badgeHold];
    r41 = [(id)r40 view];
    r42 = [self badgeHold];
    r43 = [(id)r41 removeGestureRecognizer:r42];
    r44 = [self badgeHold];
    r45 = [(id)r37 addGestureRecognizer:r44];

label_0x2ecf7c: ;
    r46 = [self badgePan];
    r47 = [self prioritizeDrag:r46 inRoot:ensureBadgeContainerInView];
    r48 = [self badgeContainer];
    return r48;

label_0x2ecee0: ;
    return (id)DYVal();
}

// [0x2ecfc0..0x2ed0a0]
- (void)prioritizeDrag:(id)prioritizeDrag inRoot:(id)inRoot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!inRoot) goto label_0x2ed084;
    r1 = [inRoot gestureRecognizers];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x2ed064;

label_0x2ed00c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2ed01c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    if ((*v8)[0] == prioritizeDrag) goto label_0x2ed050;
    r4 = [UIPanGestureRecognizer class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r4);
    if (!(r5 & 1)) goto label_0x2ed050;
    r6 = [(*v8)[0] minimumNumberOfTouches];
    if (r6 != 1) goto label_0x2ed050;
    r7 = [(*v8)[0] requireGestureRecognizerToFail:prioritizeDrag];
    if ((0 + 1) < r2) goto label_0x2ed010;
    r8 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x2ed00c;
    r9 = inRoot.superview;
    if (r9) goto label_0x2ecff0;
    if ((*stack_chk_guard) != (*v8)) goto label_0x2ed09c;
    return;

label_0x2ed09c: ;

label_0x2ecff0: ;
label_0x2ed010: ;
label_0x2ed01c: ;
label_0x2ed050: ;
label_0x2ed064: ;
label_0x2ed084: ;
    return;
}

// [0x2ed0a0..0x2ed1d4]
- (id)gestureArenaForRoot:(id)gestureArenaForRoot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = gestureArenaForRoot.superview;
    if (!r1) goto label_0x2ed110;
    r2 = gestureArenaForRoot.superview;
    r3 = gestureArenaForRoot.window;
    if (r2 == r3) goto label_0x2ed11c;
    r4 = gestureArenaForRoot.superview;
    goto label_0x2ed124;
    goto label_0x2ed12c;
    if (!gestureArenaForRoot) goto label_0x2ed1c0;

label_0x2ed148: ;
    r5 = gestureArenaForRoot.window;
    if (gestureArenaForRoot == r5) goto label_0x2ed1c0;
    r6 = [UITableViewCell class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, gestureArenaForRoot, r6);
    if ((r7 & 1)) goto label_0x2ed1b4;
    r8 = [UICollectionViewCell class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, gestureArenaForRoot, r8);
    if ((r9 & 1)) goto label_0x2ed1b4;
    r10 = [UIScrollView class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, gestureArenaForRoot, r10);
    if ((r11 & 1)) goto label_0x2ed1c0;
    r12 = gestureArenaForRoot.superview;
    if (!r12) goto label_0x2ed1c0;
    goto label_0x2ed148;
    return r12;

label_0x2ed110: ;
label_0x2ed11c: ;
label_0x2ed124: ;
label_0x2ed12c: ;
label_0x2ed1b4: ;
label_0x2ed1c0: ;
    return (id)DYVal();
}

// [0x2ed1d4..0x2ed4bc]
- (void)ensureIdentityGestures {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    r1 = [self identityChoiceControl];
    if (!r1) goto label_0x2ed4b4;
    r2 = [self identityPan];
    if (r2) goto label_0x2ed34c;
    r3 = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(dragIdentity:)];
    r4 = [self setIdentityPan:r3];
    r5 = [self identityPan];
    r6 = [(id)r5 setMaximumNumberOfTouches:1];
    r7 = [self identityPan];
    r8 = [(id)r7 setCancelsTouchesInView:1];
    r9 = [self identityPan];
    r10 = [(id)r9 setDelegate:self];
    r11 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(toggleIdentityPin:)];
    r12 = [self setIdentityHold:r11];
    r13 = [self identityHold];
    r14 = [(id)r13 setMinimumPressDuration:r11];
    r15 = [self identityHold];
    r16 = [(id)r15 setAllowableMovement:r11];
    r17 = [self identityHold];
    r18 = [(id)r17 setCancelsTouchesInView:1];
    r19 = [self identityHold];
    r20 = [(id)r19 setDelaysTouchesBegan:0];
    r21 = [self identityHold];
    r22 = [(id)r21 setDelaysTouchesEnded:0];
    r23 = [self identityHold];
    r24 = [(id)r23 setDelegate:self];

label_0x2ed34c: ;
    r25 = [self identityPan];
    r26 = [(id)r25 view];
    r27 = [self identityChoiceControl];
    if (r26 == r27) goto label_0x2ed3bc;
    r28 = [self identityChoiceControl];
    r29 = [self identityPan];
    r30 = [(id)r28 addGestureRecognizer:r29];

label_0x2ed3bc: ;
    r31 = [self hostView];
    r32 = [self gestureArenaForRoot:r31];
    r33 = [self identityHold];
    r34 = [(id)r33 view];
    if (r34 == r32) goto label_0x2ed46c;
    r35 = [self identityHold];
    r36 = [(id)r35 view];
    r37 = [self identityHold];
    r38 = [(id)r36 removeGestureRecognizer:r37];
    r39 = [self identityHold];
    r40 = [(id)r32 addGestureRecognizer:r39];

label_0x2ed46c: ;
    r41 = [self identityPan];
    r42 = [self hostView];
    r43 = [self prioritizeDrag:r41 inRoot:r42];
    r44 = [self updateBadgeInteraction];
    return;

label_0x2ed4b4: ;
    return;
}

// [0x2ed4bc..0x2ed5c0]
- (id)badgePositionPrefix {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, tmp13;
    DYVal v30;
    double d0 = 0.0, d12 = 0.0;
    r1 = [self hostView];
    r2 = [(id)r1 window];
    r3 = [(id)r2 windowScene];
    r4 = [(id)r3 interfaceOrientation];
    if (r4) goto label_0x2ed570;
    r5 = [(id)r1 window];
    if (!r5) goto label_0x2ed550;
    r6 = [(id)r1 window];
    r7 = [(id)r6 bounds];
    goto label_0x2ed558;
    r8 = [(id)r1 bounds];
    r9 = DY_SDK_CALL(CGRectGetWidth, r5, v30);
    r10 = DY_SDK_CALL(CGRectGetHeight, r9, v30);
    r11 = hook_or_fn_0x2f158c(r1, v30);
    r12 = DY_SDK_CALL(CGRectIsNull, r11, v30);
    tmp13 = ((r12 != 0) ? (((d12 > d0) != 0) ? @"liveInfo.cardLandscape" : @"liveInfo.cardPortrait") : (((d12 > d0) != 0) ? @"liveInfo.avatarLandscape" : @"liveInfo.avatarPortrait"));
    return tmp13;

label_0x2ed550: ;
label_0x2ed558: ;
label_0x2ed570: ;
    return (id)DYVal();
}

// [0x2ed5c0..0x2ed628]
- (CGRect)badgeAvailableRectForRoot:(id)badgeAvailableRectForRoot {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x2f158c(badgeAvailableRectForRoot, badgeAvailableRectForRoot);
    r2 = DY_SDK_CALL(CGRectIsNull, r1, badgeAvailableRectForRoot);
    if (!(r2 & 1)) goto label_0x2ed608;
    r3 = badgeAvailableRectForRoot.bounds;
    r4 = [badgeAvailableRectForRoot safeAreaInsets];
    r5 = hook_or_fn_0x2f1710(r4, badgeAvailableRectForRoot);
    goto label_0x2ed610;

label_0x2ed610: ;
    r6 = DY_SDK_CALL(CGRectInset);
    return CGRectMake(d0, d1, d2, d3);

label_0x2ed608: ;
    return (CGRect)DYVal();
}

// [0x2ed628..0x2ed694]
- (BOOL)badgePinned {
    DYVal r1, r2, r3, r4;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [self badgePositionPrefix];
    r3 = [(id)r2 stringByAppendingString:@".pinned"];
    r4 = [(id)r1 boolForKey:r3];
    return r4;
}

// [0x2ed694..0x2ed6dc]
- (id)identityPositionPrefix {
    DYVal r1, r2;
    r1 = [self badgePositionPrefix];
    r2 = [(id)r1 stringByReplacingOccurrencesOfString:@"liveInfo." withString:@"liveTools.cardIdentity."];
    return r2;
}

// [0x2ed6dc..0x2ed748]
- (BOOL)identityPinned {
    DYVal r1, r2, r3, r4;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [self identityPositionPrefix];
    r3 = [(id)r2 stringByAppendingString:@".pinned"];
    r4 = [(id)r1 boolForKey:r3];
    return r4;
}

// [0x2ed748..0x2ed8b4]
- (void)updateBadgeInteraction {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v2;
    r1 = [self badgePinned];
    if (!r1) goto label_0x2ed788;
    r2 = [self setBadgeDragging:0];
    goto label_0x2ed798;

label_0x2ed788: ;

label_0x2ed798: ;
    r3 = [self badgePan];
    r4 = [(id)r3 setEnabled:v2];
    r5 = [self badgeContainer];
    r6 = [(id)r5 setUserInteractionEnabled:v2];
    r7 = [self badgeContainer];
    r8 = [(id)r7 setAccessibilityLabel:@"直播卡片信息，可拖动调整位置"];
    r9 = [self badgeContainer];
    r10 = [(id)r9 setAccessibilityHint:@"长按固定位置"];
    r11 = [self identityPinned];
    if (!r11) goto label_0x2ed834;
    r12 = [self setIdentityDragging:0];
    goto label_0x2ed83c;

label_0x2ed834: ;

label_0x2ed83c: ;
    r13 = [self identityPan];
    r14 = [(id)r13 setEnabled:v2];
    r15 = [self identityChoiceControl];
    r16 = [(id)r15 setPassesBackgroundTouches:r11];
    r17 = [self identityChoiceControl];
    r18 = [(id)r17 setUserInteractionEnabled:1];
    r19 = [self identityChoiceControl];
    r20 = [(id)r19 setAccessibilityHint:@"选择进入身份；拖动调整位置，长按固定"];
    return;
}

// [0x2ed8b4..0x2edbd8]
- (void)updateIdentityChoiceSelection:(BOOL)updateIdentityChoiceSelection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r18, r19;
    DYVal r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, tmp15, tmp16, tmp17;
    DYVal local_0x40, local_0x80, local_0x90;
    DYVal stack_chk_guard, v0, v2, v8;
    r1 = [self guestIdentityButton];
    if (r1) goto label_0x2ed904;
    r2 = [NSNull null];

label_0x2ed904: ;
    r3 = [self accountIdentityButton];
    if (r3) goto label_0x2ed934;
    r4 = [NSNull null];

label_0x2ed934: ;
    r5 = [NSArray arrayWithObjects:&local_0x80 count:2];
    if (r3) goto label_0x2ed95c;
    if (r1) goto label_0x2ed968;
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (!r6) goto label_0x2edbc0;

label_0x2ed9ac: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2ed9c0;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x2ed9c0: ;
    r8 = [UIButton class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x2edba8;
    r10 = [self guestIdentityButton];
    r11 = hook_or_fn_0x191bfc(@"liveTools.cardIdentity.selectedColor", r8);
    r12 = [DAITheme monoAccentBg];
    r13 = hook_or_fn_0x192304(r11, r12);
    r14 = hook_or_fn_0x191ba4(@"liveTools.cardIdentity.backgroundOpacity", r12);
    if (self != 1) goto label_0x2edaa4;
    tmp15 = ((@selector(iconOnlyMode) >= 0) ? 0 : ((updateIdentityChoiceSelection + 0xfff0000000000000) < 0x3ff));
    tmp16 = ((@selector(iconOnlyMode) >= 0) ? 0 : ((updateIdentityChoiceSelection - 1) < 4503599627370495));
    tmp17 = ((updateIdentityChoiceSelection <= 0x7ff0000000000000) ? ((updateIdentityChoiceSelection != 0x7ff0000000000000) ? tmp16 : (0 + 1)) : (0 + 1));
    r18 = [(id)r13 colorWithAlphaComponent:v2];
    goto label_0x2edac4;

label_0x2edaa4: ;
    r19 = [UIColor clearColor];

label_0x2edac4: ;
    r20 = [v8[0] setBackgroundColor:r19];
    r21 = hook_or_fn_0x191bfc(@"liveTools.cardIdentity.textColor", r19);
    if (!self) goto label_0x2edb04;
    r22 = [UIColor whiteColor];
    goto label_0x2edb18;

label_0x2edb04: ;
    r23 = [(id)v0 labelColor];

label_0x2edb18: ;
    r24 = hook_or_fn_0x192304(r21);
    r25 = [v8[0] setTitleColor:r24 forState:0];
    if (!(self & 1)) goto label_0x2edb60;
    r26 = [UIColor whiteColor];
    goto label_0x2edb80;
    r27 = [DAITheme monoAccentBg];
    r28 = [v8[0] setTintColor:r27];
    r29 = [v8[0] setAccessibilityTraits:r27];
    if ((0 + 1) < r6) goto label_0x2ed9b4;
    r30 = [(id)r5 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (r30) goto label_0x2ed9ac;
    if ((*stack_chk_guard) != (*UIAccessibilityTraitButton)) goto label_0x2edbd4;
    return;

label_0x2edbd4: ;

label_0x2ed95c: ;
label_0x2ed968: ;
label_0x2ed9b4: ;
label_0x2edb60: ;
label_0x2edb80: ;
label_0x2edba8: ;
label_0x2edbc0: ;
    return;
}

// [0x2edbd8..0x2edcf8]
- (void)identityChoiceChanged:(id)identityChoiceChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = [self session];
    r2 = [(id)r1 roomID];
    r3 = [self guestIdentityButton];
    if (identityChoiceChanged == r3) goto label_0x2edcb8;

label_0x2edc38: ;
    r4 = hook_or_fn_0x2db994(r2, (identityChoiceChanged == r3));
    if (!r4) goto label_0x2edce4;
    r5 = [NSNumber numberWithBool:(identityChoiceChanged == r3)];
    r6 = [self setCardGuestChoice:r5];
    r7 = [self setCardGuestChoiceRoomID:r2];
    r8 = [self updateIdentityChoiceSelection:(identityChoiceChanged == r3)];
    r9 = [UISelectionFeedbackGenerator new];
    r10 = [(id)r9 selectionChanged];
    r11 = hook_or_fn_0x192488(((identityChoiceChanged == r3) ? @"已选游客身份，轻点卡片进入" : @"已选当前账号，轻点卡片进入"), (identityChoiceChanged == r3), (identityChoiceChanged == r3));
    goto label_0x2edce4;

label_0x2edcb8: ;
    r12 = hook_or_fn_0x2d44e8();
    r13 = [(id)r12 length];
    if (!r13) goto label_0x2edcf0;
    r14 = hook_or_fn_0x192488(r12);
    r15 = hook_or_fn_0x2dad14(r2);
    r16 = [(id)r9 updateIdentityChoiceSelection:r15];

label_0x2edce4: ;
    return;
    goto label_0x2edc38;

label_0x2edcf0: ;
    return;
}

// [0x2edcf8..0x2ede8c]
- (BOOL)savePositionForContainer:(id)savePositionForContainer prefix:(id)prefix {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    r1 = [self hostView];
    if (!r1) goto label_0x2ede64;
    r2 = savePositionForContainer.superview;
    if (r2 == r1) goto label_0x2edd50;
    goto label_0x2ede68;
    r3 = savePositionForContainer.frame;
    r4 = hook_or_fn_0x2f14ec(r3, v30, savePositionForContainer, prefix);
    if (!r4) goto label_0x2ede64;
    r5 = [self badgeAvailableRectForRoot:r1];
    r6 = hook_or_fn_0x2f14ec(r5, v30, r1, prefix);
    if (!r6) goto label_0x2ede64;
    r7 = savePositionForContainer.bounds;
    r8 = savePositionForContainer.bounds;
    r9 = NSUserDefaults.standardUserDefaults;
    r10 = savePositionForContainer.frame;
    r11 = [prefix stringByAppendingString:@".x"];
    r12 = [(id)r9 setDouble:r11 forKey:prefix];
    r13 = NSUserDefaults.standardUserDefaults;
    r14 = savePositionForContainer.frame;
    r15 = [prefix stringByAppendingString:@".y"];
    r16 = [(id)r13 setDouble:r15 forKey:prefix];
    goto label_0x2edd48;

label_0x2ede64: ;
    return 0;

label_0x2edd48: ;
label_0x2edd50: ;
label_0x2ede68: ;
    return (BOOL)DYVal();
}

// [0x2ede8c..0x2ededc]
- (BOOL)saveBadgePosition {
    DYVal r1, r2, r3;
    r1 = [self badgeContainer];
    r2 = [self badgePositionPrefix];
    r3 = [self savePositionForContainer:r1 prefix:r2];
    return r3;
}

// [0x2ededc..0x2edf3c]
- (BOOL)identityGesture:(id)identityGesture {
    DYVal r1, r2;
    r1 = [self identityPan];
    if (identityGesture == r1) goto label_0x2edf24;
    r2 = [self identityHold];
    goto label_0x2edf28;

label_0x2edf24: ;
    return 1;

label_0x2edf28: ;
    return (BOOL)DYVal();
}

// [0x2edf3c..0x2ee1ec]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal v0;
    double d8 = 0.0;
    r1 = [self identityGesture:gestureRecognizer];
    if (!(r1 & 1)) goto label_0x2edf7c;
    r2 = [self identityChoiceControl];
    goto label_0x2edf8c;

label_0x2edf7c: ;
    r3 = [self badgeContainer];
    r4 = [self active];
    if (!r4) goto label_0x2ee004;
    r5 = [self retired];
    if ((r5 & 1)) goto label_0x2ee004;
    r6 = [self hostView];
    r7 = [(id)r6 window];
    if (!r7) goto label_0x2ee000;
    r8 = [(id)r3 superview];
    r9 = [self hostView];
    if (r8 != r9) goto label_0x2edff4;
    r10 = [(id)r3 isHidden];
    if (!(r10 & 1)) goto label_0x2ee02c;

label_0x2ee004: ;
    return 0;
    r11 = [(id)r3 alpha];
    if (d8 ls 0.01) goto label_0x2ee004;
    r12 = [0 badgePan];
    if (gestureRecognizer == r12) goto label_0x2ee0c4;
    r13 = [0 identityPan];
    if (gestureRecognizer == r13) goto label_0x2ee0c8;
    r14 = [0 badgeHold];
    if (gestureRecognizer == r14) goto label_0x2ee0e4;
    r15 = [0 identityHold];
    if (gestureRecognizer != r15) goto label_0x2ee004;
    goto label_0x2ee0e8;

label_0x2ee0c8: ;
    if (!r1) goto label_0x2ee0d8;
    r16 = [0 identityPinned];
    goto label_0x2ee0dc;

label_0x2ee0d8: ;
    r17 = [(id)v0 badgePinned];

label_0x2ee0dc: ;
    goto label_0x2ee008;

label_0x2ee0e8: ;
    if (!(r1 & 1)) goto label_0x2ee100;
    r18 = [0 badgeContainer];
    goto label_0x2ee10c;

label_0x2ee100: ;
    r19 = [(id)v0 identityChoiceControl];

label_0x2ee10c: ;
    r20 = [(id)v0 superview];
    r21 = [0 hostView];
    if (r20 != r21) goto label_0x2ee140;
    r22 = [(id)v0 isHidden];
    if (!(r22 & 1)) goto label_0x2ee1bc;
    r23 = [(id)r3 bounds];
    r24 = DY_SDK_CALL(CGRectGetWidth, r23);
    r25 = [(id)r3 bounds];
    r26 = DY_SDK_CALL(CGRectGetHeight, r25);
    r27 = [(id)r3 bounds];
    r28 = DY_SDK_CALL(CGRectInset, r27);
    r29 = [shouldReceiveTouch locationInView:r3];
    r30 = DY_SDK_CALL(CGRectContainsPoint, r29, r3);
    goto label_0x2ee008;
    r31 = [(id)v0 bounds];
    r32 = [shouldReceiveTouch locationInView:v0];
    r33 = DY_SDK_CALL(CGRectContainsPoint, r32, v0);
    if (!(r33 & 1)) goto label_0x2ee148;
    goto label_0x2ee1b4;

label_0x2edf8c: ;
label_0x2edff4: ;
label_0x2ee000: ;
label_0x2ee008: ;
label_0x2ee02c: ;
label_0x2ee0c4: ;
label_0x2ee0e4: ;
label_0x2ee140: ;
label_0x2ee148: ;
label_0x2ee1b4: ;
label_0x2ee1bc: ;
    return (BOOL)DYVal();
}

// [0x2ee1ec..0x2ee3b0]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v0;
    r1 = [self identityGesture:gestureRecognizerShouldBegin];
    if (!(r1 & 1)) goto label_0x2ee228;
    r2 = [self identityChoiceControl];
    goto label_0x2ee238;

label_0x2ee228: ;
    r3 = [self badgeContainer];
    r4 = [self active];
    if (!r4) goto label_0x2ee31c;
    r5 = [self retired];
    if ((r5 & 1)) goto label_0x2ee320;
    if (!r3) goto label_0x2ee320;
    r6 = [(id)r3 isHidden];
    if ((r6 & 1)) goto label_0x2ee31c;
    r7 = [self hostView];
    r8 = [(id)r7 window];
    if (!r8) goto label_0x2ee31c;
    r9 = [self badgePan];
    if (gestureRecognizerShouldBegin == r9) goto label_0x2ee334;
    r10 = [self identityPan];
    if (gestureRecognizerShouldBegin == r10) goto label_0x2ee338;
    r11 = [self hostView];
    r12 = hook_or_fn_0x2f1448(r11);
    r13 = [self badgeHold];
    if (gestureRecognizerShouldBegin == r13) goto label_0x2ee354;
    r14 = [self identityHold];
    if (gestureRecognizerShouldBegin == r14) goto label_0x2ee354;
    goto label_0x2ee388;

label_0x2ee31c: ;
    return 0;

label_0x2ee338: ;
    if (!r12) goto label_0x2ee348;
    r15 = [0 identityPinned];
    goto label_0x2ee34c;

label_0x2ee348: ;
    r16 = [(id)v0 badgePinned];

label_0x2ee34c: ;
    goto label_0x2ee320;

label_0x2ee354: ;
    r17 = [0 badgeDragging];
    if ((r17 & 1)) goto label_0x2ee378;
    r18 = [0 identityDragging];
    if ((r18 & 1)) goto label_0x2ee378;
    r19 = [(id)r12 isDragging];
    if (!(r19 & 1)) goto label_0x2ee39c;

label_0x2ee378: ;

label_0x2ee380: ;
    if (gestureRecognizerShouldBegin == r13) goto label_0x2ee390;
    goto label_0x2ee320;

label_0x2ee39c: ;
    r20 = [(id)r12 isDecelerating];
    goto label_0x2ee380;

label_0x2ee238: ;
label_0x2ee320: ;
label_0x2ee334: ;
label_0x2ee388: ;
label_0x2ee390: ;
    return (BOOL)DYVal();
}

// [0x2ee3b0..0x2ee48c]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self badgeHold];
    if (gestureRecognizer == r1) goto label_0x2ee404;
    r2 = [self identityHold];
    if (gestureRecognizer == r2) goto label_0x2ee404;
    goto label_0x2ee470;

label_0x2ee404: ;
    r3 = [0 badgePan];
    if (shouldRecognizeSimultaneouslyWithGestureRecognizer == r3) goto label_0x2ee454;
    r4 = [0 identityPan];
    if (shouldRecognizeSimultaneouslyWithGestureRecognizer == r4) goto label_0x2ee45c;
    r5 = [UIPanGestureRecognizer class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, shouldRecognizeSimultaneouslyWithGestureRecognizer, r5);
    goto label_0x2ee460;

label_0x2ee454: ;
    goto label_0x2ee464;

label_0x2ee45c: ;
    if (gestureRecognizer == r1) goto label_0x2ee474;
    return gestureRecognizer;

label_0x2ee460: ;
label_0x2ee464: ;
label_0x2ee470: ;
label_0x2ee474: ;
    return (BOOL)DYVal();
}

// [0x2ee48c..0x2ee594]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldBeRequiredToFailByGestureRecognizer:(id)shouldBeRequiredToFailByGestureRecognizer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self badgeHold];
    if (gestureRecognizer == r1) goto label_0x2ee4e8;
    r2 = [self identityHold];
    if (gestureRecognizer != r2) goto label_0x2ee4f0;
    goto label_0x2ee54c;

label_0x2ee4e8: ;
    if (shouldBeRequiredToFailByGestureRecognizer == gestureRecognizer) goto label_0x2ee548;

label_0x2ee4f0: ;
    r3 = [UILongPressGestureRecognizer class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, shouldBeRequiredToFailByGestureRecognizer, r3);
    if (gestureRecognizer == r1) goto label_0x2ee510;
    if (!(r4 & 1)) goto label_0x2ee540;
    r5 = [shouldBeRequiredToFailByGestureRecognizer numberOfTouchesRequired];
    if (r5 != 1) goto label_0x2ee534;
    r6 = [shouldBeRequiredToFailByGestureRecognizer numberOfTapsRequired];
    if (!r6) goto label_0x2ee564;

label_0x2ee534: ;
    goto label_0x2ee54c;

label_0x2ee540: ;
    goto label_0x2ee550;

label_0x2ee548: ;
    return gestureRecognizer;

label_0x2ee564: ;
    r7 = [shouldBeRequiredToFailByGestureRecognizer delegate];
    r8 = [DY778PreviewPreviewState class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8);
    goto label_0x2ee4e0;

label_0x2ee4e0: ;
label_0x2ee510: ;
label_0x2ee54c: ;
label_0x2ee550: ;
    return (BOOL)DYVal();
}

// [0x2ee594..0x2ee7cc] // Keys: DYInsSparkPreferencesChangedNotification
- (void)togglePreviewPin:(id)togglePreviewPin identity:(BOOL)identity {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard, v0;
    if (!(identity & 1)) goto label_0x2ee5dc;
    r1 = [self identityChoiceControl];
    r2 = [self identityHold];
    goto label_0x2ee5f8;

label_0x2ee5dc: ;
    r3 = [(id)v0 badgeContainer];
    r4 = [self badgeHold];
    if (togglePreviewPin != r4) goto label_0x2ee65c;
    r5 = [togglePreviewPin state];
    if (r5 != 1) goto label_0x2ee65c;
    r6 = [self active];
    if (!r6) goto label_0x2ee65c;
    r7 = [self retired];
    if ((r7 & 1)) goto label_0x2ee660;
    if (!r3) goto label_0x2ee660;
    r8 = [(id)r3 isHidden];
    if ((r8 & 1)) goto label_0x2ee660;
    r9 = [self hostView];
    r10 = [(id)r9 window];
    goto label_0x2ee660;

label_0x2ee65c: ;

label_0x2ee660: ;
    if (!identity) goto label_0x2ee69c;
    if ((1 & 1)) goto label_0x2ee7b0;
    r11 = [self identityPositionPrefix];
    r12 = [self identityPinned];
    if (!(r12 & 1)) goto label_0x2ee6c0;

label_0x2ee68c: ;
    goto label_0x2ee6dc;

label_0x2ee69c: ;
    if ((0 & 1)) goto label_0x2ee7b0;
    r13 = [self badgePositionPrefix];
    r14 = [self badgePinned];
    if ((r14 & 1)) goto label_0x2ee68c;
    r15 = [self savePositionForContainer:r3 prefix:r13];
    if (!r15) goto label_0x2ee7ac;
    r16 = NSUserDefaults.standardUserDefaults;
    r17 = [(id)r13 stringByAppendingString:@".pinned"];
    r18 = [(id)r16 setBool:1 forKey:r17];
    r19 = [self updateBadgeInteraction];
    r20 = NSNotificationCenter.defaultCenter;
    r21 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r22 = [(id)r20 postNotificationName:@"DYInsSparkPreferencesChangedNotification" object:0 userInfo:r21];
    r23 = hook_or_fn_0x192894(@"liveCardPosition", @"位置已固定，再次长按可取消", 0, 1);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2ee7c8;
    return;

label_0x2ee7c8: ;

label_0x2ee5f8: ;
label_0x2ee6c0: ;
label_0x2ee6dc: ;
label_0x2ee7ac: ;
label_0x2ee7b0: ;
    return;
}

// [0x2ee7cc..0x2ee7d4]
- (void)toggleBadgePin:(id)toggleBadgePin {
    [self togglePreviewPin:toggleBadgePin identity:0];
    return;
}

// [0x2ee7d4..0x2ee7dc]
- (void)toggleIdentityPin:(id)toggleIdentityPin {
    [self togglePreviewPin:toggleIdentityPin identity:1];
    return;
}

// [0x2ee7dc..0x2eebb8]
- (void)dragPreview:(id)dragPreview identity:(BOOL)identity {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal v0, v2;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!identity) goto label_0x2ee824;
    r1 = [self identityPinned];
    if (!(r1 & 1)) goto label_0x2ee838;
    r2 = [self setIdentityDragging:0];
    goto label_0x2ee8b4;

label_0x2ee824: ;
    r3 = [(id)v0 badgePinned];
    if (!(r3 & 1)) goto label_0x2ee838;
    r4 = [self setBadgeDragging:0];
    goto label_0x2ee8b4;

label_0x2ee838: ;
    r5 = [self hostView];
    if (!(identity & 1)) goto label_0x2ee860;
    r6 = [self identityChoiceControl];
    goto label_0x2ee86c;

label_0x2ee860: ;
    r7 = [(id)v0 badgeContainer];
    r8 = [self active];
    if (!r8) goto label_0x2ee8ac;
    r9 = [self retired];
    if ((r9 & 1)) goto label_0x2ee8ac;
    r10 = [(id)r5 window];
    if (!r10) goto label_0x2ee8a8;
    if (!r7) goto label_0x2ee8a8;
    r11 = [(id)r7 isHidden];
    if (!r11) goto label_0x2ee8d8;

label_0x2ee8b4: ;
    return;

label_0x2ee8d8: ;
    r12 = [(id)r7 superview];
    if (r12 != r5) goto label_0x2ee8ac;
    r13 = [self badgeAvailableRectForRoot:r5];
    r14 = hook_or_fn_0x2f14ec(r13, r5);
    if (!r14) goto label_0x2ee8ac;
    r15 = [(id)r7 bounds];
    if (d2 ls 0.0) goto label_0x2ee8ac;
    r16 = [(id)r7 bounds];
    if (d3 ls 0.0) goto label_0x2ee8ac;
    r17 = [dragPreview state];
    if (r17 != 1) goto label_0x2ee980;
    if (!identity) goto label_0x2ee95c;
    r18 = [self setIdentityDragging:1];
    r19 = [(id)r7 frame];
    r20 = [self setIdentityDragOrigin:1];
    r21 = [(id)r5 bounds];
    r22 = [self setIdentityDragBounds:1];
    goto label_0x2ee97c;

label_0x2ee95c: ;
    r23 = [(id)v0 setBadgeDragging:v2];
    r24 = [(id)r7 frame];
    r25 = [self setBadgeDragOrigin:v2];
    r26 = [(id)r5 bounds];
    r27 = [self setBadgeDragBounds:v2];
    r28 = [(id)r5 bringSubviewToFront:r7];

label_0x2ee980: ;
    if (!identity) goto label_0x2ee990;
    r29 = [self identityDragBounds];
    goto label_0x2ee994;

label_0x2ee990: ;
    r30 = [(id)v0 badgeDragBounds];
    r31 = [(id)r5 bounds];
    if (d12 == d2) goto label_0x2ee9c4;
    r32 = [self setIdentityDragging:0];
    r33 = [self setBadgeDragging:0];
    r34 = [self layoutBadgeInView:r5];
    goto label_0x2ee8ac;

label_0x2ee9c4: ;
    if (!identity) goto label_0x2ee9d4;
    r35 = [self identityDragOrigin];
    goto label_0x2ee9d8;

label_0x2ee9d4: ;
    r36 = [(id)v0 badgeDragOrigin];

label_0x2ee9d8: ;
    r37 = [dragPreview translationInView:r5];
    r38 = [(id)r7 bounds];
    r39 = DY_SDK_CALL(CGRectGetMinX, r38, r5);
    r40 = DY_SDK_CALL(CGRectGetMaxX, r39, r5);
    r41 = DY_SDK_CALL(CGRectGetMinY, r40, r5);
    r42 = DY_SDK_CALL(CGRectGetMaxY, r41, r5);
    if (!(identity & 1)) goto label_0x2eea70;
    r43 = [self badgeContainer];
    goto label_0x2eea7c;

label_0x2eea70: ;
    r44 = [(id)v0 identityChoiceControl];

label_0x2eea7c: ;
    r45 = [(id)v0 superview];
    if (r45 != r5) goto label_0x2eeb10;
    r46 = [(id)v0 isHidden];
    if ((r46 & 1)) goto label_0x2eeb10;
    r47 = [(id)v0 frame];
    r48 = hook_or_fn_0x2f14ec(r47);
    if (!r48) goto label_0x2eeb10;
    r49 = [(id)v0 frame];
    r50 = DY_SDK_CALL(CGRectInset, r49);
    r51 = DY_SDK_CALL(CGRectIntersectsRect, r50);
    if (!r51) goto label_0x2eeb18;
    r52 = [(id)v0 frame];
    r53 = hook_or_fn_0x2f18e4(r52);
    r54 = hook_or_fn_0x2f14ec(r53);
    if ((r54 & 1)) goto label_0x2eeb18;
    r55 = [(id)r7 frame];
    goto label_0x2eeb18;

label_0x2eeb18: ;
    r56 = [(id)r7 setFrame:CGRectMake(d0, d1, d2, d3)];
    r57 = [dragPreview state];
    if (r57 != 3) goto label_0x2eeb4c;
    if (!identity) goto label_0x2eeb6c;
    r58 = [self identityPositionPrefix];
    goto label_0x2eeb78;
    r59 = [dragPreview state];
    if (r59 == 4) goto label_0x2eeb64;
    r60 = [dragPreview state];
    if (r60 != 5) goto label_0x2ee8a8;

label_0x2eeb64: ;
    if (identity) goto label_0x2eeb94;
    goto label_0x2eeba4;

label_0x2eeb6c: ;
    r61 = [(id)v0 badgePositionPrefix];

label_0x2eeb78: ;
    r62 = [self savePositionForContainer:r7 prefix:v0];
    if (!(identity & 1)) goto label_0x2eeba0;
    r63 = [self setIdentityDragging:0];
    goto label_0x2eebac;

label_0x2eeba0: ;
    r64 = [self setBadgeDragging:0];
    r65 = [self layoutBadgeInView:r5];
    goto label_0x2ee8a8;

label_0x2ee86c: ;
label_0x2ee8a8: ;
label_0x2ee8ac: ;
label_0x2ee97c: ;
label_0x2ee994: ;
label_0x2eeb10: ;
label_0x2eeb4c: ;
label_0x2eeb94: ;
label_0x2eeba4: ;
label_0x2eebac: ;
    return;
}

// [0x2eebb8..0x2eebc0]
- (void)dragBadges:(id)dragBadges {
    [self dragPreview:dragBadges identity:0];
    return;
}

// [0x2eebc0..0x2eebc8]
- (void)dragIdentity:(id)dragIdentity {
    [self dragPreview:dragIdentity identity:1];
    return;
}

// [0x2eebc8..0x2eed54]
- (CGRect)frameForSize:(CGSize)frameForSize prefix:(id)prefix available:(CGRect)available defaultY:(double)defaultY {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v8;
    double d0 = 0.0, d1 = 0.0, d13 = 0.0, d2 = 0.0;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [frameForSize stringByAppendingString:@".x"];
    r3 = [(id)r1 objectForKey:r2];
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [frameForSize stringByAppendingString:@".y"];
    r6 = [(id)r4 objectForKey:r5];
    r7 = [NSNumber class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r7, r5, prefix);
    if (!(r8 & 1)) goto label_0x2eecdc;
    r9 = [NSNumber class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r9, r5, prefix);
    if (!(r10 & 1)) goto label_0x2eecdc;
    r11 = [(id)r3 doubleValue];
    if (v8 > 9218868437227405311) goto label_0x2eecdc;
    r12 = [(id)r6 doubleValue];
    if (v8 <= 9218868437227405311) goto label_0x2eed3c;

label_0x2eecdc: ;

label_0x2eece4: ;
    r13 = hook_or_fn_0x2f1e44(0);
    r14 = hook_or_fn_0x2f1e44(0);
    return CGRectMake((d1 + (d13 + d0)), d1, d2, 0.5);
    r15 = [(id)r3 doubleValue];
    r16 = [(id)r6 doubleValue];
    goto label_0x2eece4;

label_0x2eed3c: ;
    return (CGRect)DYVal();
}

// [0x2eed54..0x2ef8b0]
- (void)layoutBadgeInView:(id)layoutBadgeInView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126;
    DYVal local_0x150, local_0x190, local_0x1a8, local_0x250, local_0x268, local_0x278, local_0x70;
    DYVal stack_chk_guard, v2, v3, v30, v4, v5, v8, w24;
    double d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [(id)g_data_0x88bbb0 ownsMount:self];
    if (!(r1 & 1)) goto label_0x2eef28;
    r2 = [self badgeDragging];
    if ((r2 & 1)) goto label_0x2eef30;
    r3 = [self identityDragging];
    if ((r3 & 1)) goto label_0x2eef30;
    r4 = [self badgeAvailableRectForRoot:layoutBadgeInView];
    r5 = hook_or_fn_0x2f14ec(r4, v30, layoutBadgeInView);
    if (!(r5 & 1)) goto label_0x2eef48;
    r6 = NSUserDefaults.standardUserDefaults;
    r7 = [(id)r6 objectForKey:@"liveInfo.cardAppearance"];
    r8 = hook_or_fn_0x2cb85c(&local_0x250, r7, @"liveInfo.cardAppearance");
    r9 = hook_or_fn_0x2f158c(layoutBadgeInView, r7, @"liveInfo.cardAppearance");
    r10 = DY_SDK_CALL(CGRectIsNull, r9, r7, @"liveInfo.cardAppearance");
    r11 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity.quickHide", r7, @"liveInfo.cardAppearance");
    r12 = [self overlayToggle];
    if (!r11) goto label_0x2eef5c;
    if (!r10) goto label_0x2eef5c;
    if (r12) goto label_0x2eeebc;
    r13 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(toggleCardOverlays:)];
    r14 = [self setOverlayToggle:r13];
    r15 = [self overlayToggle];
    r16 = [(id)r15 setNumberOfTapsRequired:2];
    r17 = [self overlayToggle];
    r18 = [(id)r17 setNumberOfTouchesRequired:2];
    r19 = [self overlayToggle];
    r20 = [(id)r19 setCancelsTouchesInView:0];

label_0x2eeebc: ;
    r21 = [self overlayToggle];
    r22 = [(id)r21 setEnabled:1];
    r23 = [self overlayToggle];
    r24 = [(id)r23 view];
    if (r24 == layoutBadgeInView) goto label_0x2eef70;
    r25 = [self overlayToggle];
    r26 = [layoutBadgeInView addGestureRecognizer:r25];
    goto label_0x2eef70;

label_0x2eef28: ;
    r27 = [self retirePreviewMount];
    if ((*stack_chk_guard) != v8) goto label_0x2ef8ac;
    return;

label_0x2eef48: ;
    r28 = [self hideBadges];
    r29 = [self retryInitialLayout];
    goto label_0x2eef30;
    r30 = [(id)r25 setEnabled:0];
    r31 = [self setOverlaysCollapsed:0];

label_0x2eef70: ;
    r32 = [self badge];
    r33 = [(id)r32 setCompact:v2];
    r34 = [self durationBadge];
    r35 = [(id)r34 setCompact:v2];
    if ((r10 & 1)) goto label_0x2eefb4;

label_0x2eefb4: ;
    r36 = [self badge];
    if (!r36) goto label_0x2eefd8;
    goto label_0x2eeff0;

label_0x2eefd8: ;
    r37 = [self durationBadge];
    if (!(r37 != 0)) goto label_0x2ef090;
    r38 = [self badge];
    r39 = [self durationBadge];
    r40 = hook_or_fn_0x2c9f0c(&local_0x1a8, &local_0x190, r38, r39);
    goto label_0x2ef09c;

label_0x2ef090: ;

label_0x2ef09c: ;
    r41 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity");
    if (!(r41 & 1)) goto label_0x2ef514;
    r42 = [self session];
    r43 = [(id)r42 roomID];
    r44 = [(id)r43 length];
    if (!r44) goto label_0x2ef520;
    if (d14 < 88) goto label_0x2ef520;
    r45 = [self identityChoiceControl];
    if (r45) goto label_0x2ef480;
    r46 = [[DY778PreviewPassThroughContainer alloc] initWithFrame:CGRectMake(28, d1, d2, d3)];
    r47 = [(id)r46 layer];
    r48 = [(id)r47 setCornerRadius:15];
    r49 = [(id)r46 layer];
    r50 = [(id)r49 setCornerCurve:(*kCACornerCurveContinuous)];
    r51 = [(id)r46 layer];
    r52 = [(id)r51 setBorderWidth:0.5];
    r53 = [UIColor separatorColor];
    r54 = [(id)r53 colorWithAlphaComponent:(*kCACornerCurveContinuous)];
    r55 = [(id)r54 CGColor];
    r56 = [(id)r46 layer];
    r57 = [(id)r56 setBorderColor:r55];
    r58 = [(id)r46 setClipsToBounds:1];
    r59 = [(id)r46 setAccessibilityLabel:@"直播卡片进入身份"];
    r60 = [(id)r46 setAccessibilityHint:@"选择游客或账号后，轻点直播卡片进入该直播间"];
    r61 = [self setIdentityChoiceControl:r46];
    r62 = [UIButton buttonWithType:1];
    r63 = [self setGuestIdentityButton:r62];
    r64 = [UIButton buttonWithType:1];
    r65 = [self setAccountIdentityButton:r64];
    r66 = [self guestIdentityButton];
    r67 = [self accountIdentityButton];
    r68 = [NSArray arrayWithObjects:&local_0x268 count:2];
    r69 = [(id)r68 countByEnumeratingWithState:&local_0x150 objects:&local_0x278 count:16];
    if (!r69) goto label_0x2ef39c;

label_0x2ef2d0: ;

label_0x2ef2dc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2ef2f0;
    r70 = DY_SDK_CALL(objc_enumerationMutation, r68);

label_0x2ef2f0: ;
    r71 = [UIFont systemFontOfSize:v2 weight:v3];
    r72 = [v8[0] titleLabel];
    r73 = [(id)r72 setFont:r71];
    r74 = [v8[0] layer];
    r75 = [(id)r74 setCornerRadius:12];
    r76 = [v8[0] layer];
    r77 = [(id)r76 setCornerCurve:(*kCACornerCurveContinuous)];
    r78 = [v8[0] setClipsToBounds:1];
    r79 = [v8[0] addTarget:self action:@selector(identityChoiceChanged:) forControlEvents:64];
    r80 = [(id)r46 addSubview:v8[0]];
    if ((0 + 1) < r69) goto label_0x2ef2dc;
    r81 = [(id)r68 countByEnumeratingWithState:&local_0x150 objects:&local_0x278 count:16];
    if (r81) goto label_0x2ef2d0;
    r82 = [self guestIdentityButton];
    r83 = [(id)r82 setImage:0 forState:0];
    r84 = [self accountIdentityButton];
    r85 = [(id)r84 setImage:0 forState:0];
    r86 = [self guestIdentityButton];
    r87 = [(id)r86 setTitle:@"游客" forState:0];
    r88 = [self accountIdentityButton];
    r89 = [(id)r88 setTitle:@"账号" forState:0];
    r90 = [self guestIdentityButton];
    r91 = [(id)r90 setAccessibilityLabel:@"选择游客身份进入直播间"];
    r92 = [self accountIdentityButton];
    r93 = [(id)r92 setAccessibilityLabel:@"选择当前账号进入直播间"];

label_0x2ef480: ;
    r94 = [self ensureIdentityGestures];
    r95 = [self cardGuestChoice];
    if (!r95) goto label_0x2ef558;
    r96 = [self cardGuestChoiceRoomID];
    r97 = [self session];
    r98 = [(id)r97 roomID];
    r99 = [(id)r96 isEqualToString:r98];
    if (!r99) goto label_0x2ef558;
    r100 = [self cardGuestChoice];
    r101 = [(id)r100 boolValue];
    goto label_0x2ef584;

label_0x2ef514: ;

label_0x2ef520: ;
    r102 = [self identityChoiceControl];
    r103 = [(id)r102 removeFromSuperview];
    r104 = [self setIdentityChoiceControl:0];
    r105 = [self setGuestIdentityButton:0];
    r106 = [self setAccountIdentityButton:0];
    goto label_0x2ef5ac;

label_0x2ef558: ;
    r107 = [self session];
    r108 = [(id)r107 roomID];
    r109 = hook_or_fn_0x2dad14(r108);

label_0x2ef584: ;
    r110 = [self updateIdentityChoiceSelection:v2];
    if (!(0 & 1)) goto label_0x2ef598;
    goto label_0x2ef5a0;

label_0x2ef5a0: ;

label_0x2ef5ac: ;
    if (!(w24 & 1)) goto label_0x2ef618;
    r111 = [self badgePositionPrefix];
    r112 = [self frameForSize:r111 prefix:v3 available:v4 defaultY:v5];
    goto label_0x2ef62c;

label_0x2ef618: ;

label_0x2ef62c: ;
    if (!(1 & 1)) goto label_0x2ef714;
    r113 = [self identityPositionPrefix];
    r114 = [self frameForSize:r113 prefix:v3 available:v4 defaultY:v5];
    if (!w24) goto label_0x2ef730;
    r115 = DY_SDK_CALL(CGRectInset, r113, r113);
    r116 = DY_SDK_CALL(CGRectIntersectsRect, r115, r113);
    if (!r116) goto label_0x2ef758;
    r117 = [self identityPinned];
    if (!r117) goto label_0x2ef6d4;
    r118 = [self badgePinned];
    if (!(r118 & 1)) goto label_0x2ef76c;
    r119 = hook_or_fn_0x2f18e4(r118, r113);
    goto label_0x2ef7ac;

label_0x2ef714: ;
    if (!(w24 & 1)) goto label_0x2ef73c;
    goto label_0x2ef7e4;

label_0x2ef730: ;

label_0x2ef73c: ;
    r120 = [self badgeContainer];
    goto label_0x2ef7fc;

label_0x2ef758: ;
    goto label_0x2ef7e4;
    r121 = hook_or_fn_0x2f18e4();

label_0x2ef7ac: ;
    r122 = hook_or_fn_0x2f14ec();
    r123 = hook_or_fn_0x2f14ec(r122);
    if (!(r122 & 1)) goto label_0x2ef73c;
    r124 = [self ensureBadgeContainerInView:layoutBadgeInView];

label_0x2ef7fc: ;
    r125 = [UIView performWithoutAnimation:&local_0x70];
    r126 = [self stopLayoutRetry];
    goto label_0x2eef30;

label_0x2ef8ac: ;

label_0x2eef30: ;
label_0x2eef5c: ;
label_0x2eeff0: ;
label_0x2ef39c: ;
label_0x2ef598: ;
label_0x2ef6d4: ;
label_0x2ef76c: ;
label_0x2ef7e4: ;
    return;
}

// [0x2ef8b0..0x2ef950]
- (void)toggleCardOverlays:(id)toggleCardOverlays {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [toggleCardOverlays state];
    if (r1 != 3) goto label_0x2ef948;
    r2 = [self active];
    if (!r2) goto label_0x2ef948;
    r3 = [self retired];
    if ((r3 & 1)) goto label_0x2ef948;
    r4 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity.quickHide", toggleCardOverlays);
    if (!r4) goto label_0x2ef948;
    r5 = [(id)g_data_0x88bbb0 ownsMount:self];
    if (!r5) goto label_0x2ef948;
    r6 = [self overlaysCollapsed];
    r7 = [self setOverlaysCollapsed:self];
    r8 = [self hostView];
    r9 = [self layoutBadgeInView:r8];
    r10 = [self overlaysCollapsed];
    hook_or_fn_0x192894(@"liveCardVisibility", ((r10 != 0) ? @"已隐藏卡片插件信息，双指双击可恢复" : @"已显示卡片插件信息"), 0, 0);
    return;

label_0x2ef948: ;
    return;
}

// [0x2ef950..0x2efbfc]
- (id)currentSources {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = [self hostView];
    r2 = [NSMutableArray array];
    r3 = [(id)r1 superview];
    r4 = hook_or_fn_0x2f1714(r3, v30);
    if (!(r4 & 1)) goto label_0x2ef9c4;
    r5 = [(id)r1 superview];
    goto label_0x2ef9cc;
    r6 = [(id)r2 addObject:r1];
    r7 = [@[@"preStreamController", @"currentController", @"viewController"] countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x2efa84;

label_0x2ef9fc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2efa0c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, @[@"preStreamController", @"currentController", @"viewController"]);

label_0x2efa0c: ;
    r9 = hook_or_fn_0x2f38b4(r1, v8[0]);
    r10 = hook_or_fn_0x2f0e70(r9, v8[0]);
    if (!r10) goto label_0x2efa64;
    r11 = hook_or_fn_0x2f1064(r9, r1);
    if (!r11) goto label_0x2efa64;
    r12 = [self sourceOwners];
    r13 = [(id)r12 addObject:r9];
    if ((0 + 1) < r7) goto label_0x2efa00;
    r14 = [@[@"preStreamController", @"currentController", @"viewController"] countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r14) goto label_0x2ef9fc;

label_0x2efa84: ;
    r15 = [self controller];
    if (!r15) goto label_0x2efb0c;
    r16 = [self controller];
    r17 = hook_or_fn_0x2f1064(r16, r1);
    if (!r17) goto label_0x2efb04;
    r18 = [self controller];
    r19 = [(id)r2 indexOfObjectIdenticalTo:r18];
    if (r19 != 9223372036854775807) goto label_0x2efb0c;
    r20 = [self controller];
    r21 = [(id)r2 addObject:r20];
    goto label_0x2efb08;
    r22 = [self sourceOwners];
    r23 = [(id)r22 allObjects];
    r24 = [(id)r23 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r24) goto label_0x2efbd4;

label_0x2efb3c: ;
    if ((*v8) == (*9223372036854775807)) goto label_0x2efb4c;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r23);
    r26 = hook_or_fn_0x2f0e70((*v8)[0]);
    r27 = hook_or_fn_0x2f5000(r26);
    if (r27 == r1) goto label_0x2efb9c;
    r28 = [self sourceOwners];
    r29 = [(id)r28 removeObject:(*v8)[0]];
    goto label_0x2efbc0;
    r30 = hook_or_fn_0x2f1064((*v8)[0], r1, (*v8)[0]);
    if (!r30) goto label_0x2efbc0;
    r31 = [(id)r2 indexOfObjectIdenticalTo:(*v8)[0]];
    if (r31 != 9223372036854775807) goto label_0x2efbc0;
    r32 = [(id)r2 addObject:(*v8)[0]];
    if ((0 + 1) < r24) goto label_0x2efb40;
    r33 = [(id)r23 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r33) goto label_0x2efb3c;
    if ((*stack_chk_guard) != 9223372036854775807) goto label_0x2efbf8;
    return r2;

label_0x2efbf8: ;

label_0x2ef9c4: ;
label_0x2ef9cc: ;
label_0x2efa00: ;
label_0x2efa64: ;
label_0x2efb04: ;
label_0x2efb08: ;
label_0x2efb0c: ;
label_0x2efb40: ;
label_0x2efb4c: ;
label_0x2efb9c: ;
label_0x2efbc0: ;
label_0x2efbd4: ;
    return (id)DYVal();
}

// [0x2efbfc..0x2f09d8]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81;
    DYVal r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97;
    DYVal r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113;
    DYVal r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129;
    DYVal r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145;
    DYVal r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161;
    DYVal r162, r163, r164, r165, r166, r167, r168, r169, r170, tmp70;
    DYVal local_0x108, local_0x188, local_0x70, local_0xb8, local_0xc0;
    DYVal stack_chk_guard, v0, v10, v2, v27, v29, v3, v8, v9, w27;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self active];
    if (!r1) goto label_0x2efc9c;
    r2 = [self retired];
    if ((r2 & 1)) goto label_0x2efc9c;
    r3 = [(id)g_data_0x88bbb0 ownsMount:self];
    if (!(r3 & 1)) goto label_0x2efcb0;
    r4 = [self hostView];
    r5 = [(id)r4 window];
    if (!r5) goto label_0x2efc90;
    r6 = UIApplication.sharedApplication;
    r7 = [(id)r6 applicationState];
    if (!r7) goto label_0x2efd28;

label_0x2efc90: ;
    r8 = [self pauseForApplicationState];
    if ((*stack_chk_guard) != v8) goto label_0x2f09d4;
    return;

label_0x2efcb0: ;
    r9 = [self controller];
    r10 = [self retirePreviewMount];
    r11 = hook_or_fn_0x2f0e70(r9);
    r12 = [(id)r11 window];
    if (!r12) goto label_0x2efd10;
    r13 = hook_or_fn_0x2f0eec(r9, 1);
    r14 = [(id)r13 activate];
    if ((*stack_chk_guard) != v8) goto label_0x2f09d4;
    return;

label_0x2efd28: ;
    r15 = hook_or_fn_0x2f1004();
    r16 = hook_or_fn_0x190cc4(@"liveInfo.cardDuration");
    r17 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity");
    if ((v27 & 1)) goto label_0x2efd5c;
    if ((r17 & 1)) goto label_0x2efd5c;
    r18 = [(id)r13 stopTimer];
    r19 = [(id)r13 clearContent];
    goto label_0x2efc98;

label_0x2efd5c: ;
    if (!(v27 & 1)) goto label_0x2efd6c;
    r20 = [(id)r13 startTimer];
    goto label_0x2efd70;

label_0x2efd6c: ;
    r21 = [(id)v0 stopTimer];

label_0x2efd70: ;
    r22 = [(id)r13 currentSources];
    r23 = [(id)r13 controller];
    r24 = hook_or_fn_0x2f1064(r23, r9);
    if ((r24 & 1)) goto label_0x2efdbc;
    r25 = [(id)r22 firstObject];
    r26 = [(id)r13 setController:r25];

label_0x2efdbc: ;
    r27 = [(id)r13 controller];
    r28 = hook_or_fn_0x2f10cc(r27, r9);
    if (!(r28 & 1)) goto label_0x2f01e8;
    r29 = [(id)r22 countByEnumeratingWithState:&local_0xc0 objects:&local_0x188 count:16];
    if (!r29) goto label_0x2efec8;

label_0x2efe0c: ;

label_0x2efe10: ;
    if ((*v8) == (*v8)) goto label_0x2efe20;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r22);

label_0x2efe20: ;
    r31 = hook_or_fn_0x2f38b4(v8[0], @"roomEntered");
    r32 = [(id)r31 boolValue];
    if ((r32 & 1)) goto label_0x2f0204;
    r33 = hook_or_fn_0x2f38b4(v8[0], @"willEnterLiveRoom");
    r34 = [(id)r33 boolValue];
    if ((r34 & 1)) goto label_0x2f0200;
    r35 = hook_or_fn_0x2f38b4(v8[0], @"viewModel");
    r36 = hook_or_fn_0x2f38b4(r35, @"didEndedLive");
    r37 = [(id)r36 boolValue];
    if ((r37 & 1)) goto label_0x2f0208;
    if ((0 + 1) < r29) goto label_0x2efe10;
    r38 = [(id)r22 countByEnumeratingWithState:&local_0xc0 objects:&local_0x188 count:16];
    if (r38) goto label_0x2efe0c;

label_0x2efec8: ;
    r39 = [(id)r13 statusLabel];
    r40 = hook_or_fn_0x2f57dc(r39, r9);
    if ((r40 & 1)) goto label_0x2eff0c;
    r41 = hook_or_fn_0x2f1360(r9, 0);
    r42 = [(id)r13 setStatusLabel:r41];

label_0x2eff0c: ;
    r43 = [(id)r13 statusLabel];
    r44 = hook_or_fn_0x2f3f94(r22, r43, &local_0xb8);
    r45 = [(id)r40 length];
    if (!r45) goto label_0x2f0218;
    r46 = [(id)r13 session];
    r47 = [(id)r46 roomID];
    r48 = [(id)r47 isEqualToString:r40];
    if ((r48 & 1)) goto label_0x2effa8;
    r49 = [(id)r13 clearContent];
    r50 = [(id)r13 session];
    r51 = [(id)r50 bindRoomID:r40];

label_0x2effa8: ;
    r52 = [NSDate date];
    r53 = [(id)r52 timeIntervalSince1970];
    if (!(r16 & 1)) goto label_0x2f0050;
    r54 = [(id)r13 session];
    r55 = [(id)r54 roomStart];
    if (d10 != 0.0) goto label_0x2f0050;
    r56 = [(id)r44 countByEnumeratingWithState:&local_0x70 objects:&local_0x108 count:16];
    if (!r56) goto label_0x2f004c;

label_0x2f000c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2f001c;
    r57 = DY_SDK_CALL(objc_enumerationMutation, r44);
    r58 = hook_or_fn_0x2f4b2c((*v8)[0], r40);
    if (d0 != 0.0) goto label_0x2f004c;
    if ((0 + 1) < r56) goto label_0x2f0010;
    r59 = [(id)r44 countByEnumeratingWithState:&local_0x70 objects:&local_0x108 count:16];
    if (r59) goto label_0x2f000c;

label_0x2f0050: ;
    r60 = [(id)r13 session];
    r61 = hook_or_fn_0x2f44f8(r44);
    r62 = [(id)r60 observeModelCount:r61 start:v3];
    if (!(w27 & 1)) goto label_0x2f0090;
    r63 = [(id)r13 requestViewerCountForRoomID:r40];

label_0x2f0090: ;
    r64 = [(id)r13 session];
    r65 = [(id)r64 viewerCount];
    if (!(r16 & 1)) goto label_0x2f0228;
    r66 = [(id)r13 session];
    r67 = [(id)r66 roomStart];
    r68 = [NSDate date];
    r69 = [(id)r68 timeIntervalSince1970];
    tmp70 = (((0 + 1) != 0x7ff0000000000000) ? ((v8 != 0) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    if (!(((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) & 1)) goto label_0x2f03a8;

label_0x2f0150: ;
    if (v9 < 0) goto label_0x2f0234;
    if (d1 > v8[0x400]) goto label_0x2f0234;
    r71 = DY_SDK_CALL(snprintf, (v29 - 0xc8), 40, "%02llu:%02llu:%02llu");
    if (!0xfff0000000000000) goto label_0x2f0238;
    r72 = [NSString stringWithUTF8String:(v29 - 0xc8)];
    goto label_0x2f023c;
    r73 = [(id)r13 setStableAt:(v29 - 0xc8)];
    r74 = [(id)r13 hideBadges];
    r75 = [(id)r13 stopLayoutRetry];
    goto label_0x2f06a4;
    r76 = [(id)r13 clearContent];
    goto label_0x2f06a4;
    r77 = [(id)r13 hideBadges];
    r78 = [(id)r13 retryInitialLayout];
    goto label_0x2f0698;

label_0x2f0228: ;
    goto label_0x2f0248;

label_0x2f0238: ;

label_0x2f023c: ;

label_0x2f0248: ;
    if (!(w27 & 1)) goto label_0x2f02c4;
    r79 = [0 length];
    if (r65 != 0) goto label_0x2f02cc;
    if (((r79 != 0) & 1)) goto label_0x2f02cc;
    r80 = [(id)r13 badge];
    r81 = [(id)r80 removeFromSuperview];
    r82 = [(id)r13 setBadge:0];
    r83 = [(id)r13 durationBadge];
    r84 = [(id)r83 removeFromSuperview];
    r85 = [(id)r13 setDurationBadge:0];
    r86 = [(id)r13 badgeContainer];
    r87 = [(id)r86 setHidden:1];

label_0x2f02c4: ;
    r88 = [(id)r9 bounds];
    r89 = [(id)r9 window];
    r90 = [(id)r9 convertRect:r89 toView:v3];
    r91 = hook_or_fn_0x2f1448(r9, r89);
    r92 = [(id)r13 badgeHold];
    r93 = [(id)r92 numberOfTouches];
    if (r93 != 1) goto label_0x2f0350;
    r94 = [(id)r13 badgeHold];
    r95 = [(id)r94 state];
    if (r95 != 5) goto label_0x2f03cc;

label_0x2f0354: ;
    r96 = [(id)r13 identityHold];
    r97 = [(id)r96 numberOfTouches];
    if (r97 != 1) goto label_0x2f03a0;
    r98 = [(id)r13 identityHold];
    r99 = [(id)r98 state];
    if (r99 != 5) goto label_0x2f0418;
    goto label_0x2f043c;

label_0x2f03a0: ;
    goto label_0x2f0450;

label_0x2f03a8: ;
    if (d8 <= 1e+17) goto label_0x2f05c0;
    goto label_0x2f0804;

label_0x2f03cc: ;
    r100 = [(id)r13 badgeHold];
    r101 = [(id)r100 state];
    if (r101 == 4) goto label_0x2f0354;
    goto label_0x2f0454;

label_0x2f0418: ;
    r102 = [(id)r13 identityHold];
    r103 = [(id)r102 state];

label_0x2f0454: ;
    r104 = [(id)r91 isDragging];
    if ((r104 & 1)) goto label_0x2f046c;
    r105 = [(id)r91 isDecelerating];
    if (!(r105 & 1)) goto label_0x2f0474;

label_0x2f046c: ;
    goto label_0x2f05f0;

label_0x2f0474: ;
    r106 = [(id)r91 isTracking];
    if ((v8 & 1)) goto label_0x2f04ac;
    r107 = [(id)r13 badgeDragging];
    if ((r107 & 1)) goto label_0x2f04ac;
    r108 = [(id)r13 identityDragging];
    if (!r108) goto label_0x2f085c;
    if (!r9) goto label_0x2f05b8;

label_0x2f04c4: ;
    r109 = [UIWindow class];
    r110 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r109);
    if ((r110 & 1)) goto label_0x2f05b8;
    r111 = [(id)r9 layer];
    r112 = [(id)r111 presentationLayer];
    if (!r112) goto label_0x2f0598;
    r113 = [(id)r112 frame];
    r114 = [(id)r9 layer];
    r115 = [(id)r114 frame];
    if (v8 > 9218868437227405311) goto label_0x2f05dc;
    if (v8 hi 0x7ff0000000000000) goto label_0x2f05dc;
    r116 = [(id)r9 superview];
    if (r116) goto label_0x2f04c4;

label_0x2f05b8: ;
    goto label_0x2f05e4;

label_0x2f05c0: ;
    if (d8 <= 1e+14) goto label_0x2f07f0;
    goto label_0x2f0804;

label_0x2f05f0: ;
    r117 = DY_SDK_CALL(CACurrentMediaTime);
    r118 = hook_or_fn_0x2f14ec(r117);
    if ((1 & 1)) goto label_0x2f0660;
    if (!r118) goto label_0x2f0660;
    r119 = [(id)r13 stableAt];
    if (d0 == 0.0) goto label_0x2f0660;
    r120 = [(id)r13 stableRect];
    r121 = DY_SDK_CALL(CGRectEqualToRect, r120);
    if (!r121) goto label_0x2f0660;
    r122 = [(id)r13 stableInsets];
    r123 = [(id)r9 safeAreaInsets];
    if (d9 == d1) goto label_0x2f06ac;

label_0x2f0660: ;
    r124 = [(id)r13 setStableRect:v2];
    r125 = [(id)r9 safeAreaInsets];
    r126 = [(id)r13 setStableInsets:v2];
    r127 = [(id)r13 setStableAt:v2];
    r128 = [(id)r13 hideBadges];
    r129 = [(id)r13 retryInitialLayout];
    goto label_0x2efc98;

label_0x2f06ac: ;
    r130 = [(id)r13 stableAt];
    if ((d12 - d0) > 0.25) goto label_0x2f0680;
    r131 = [(id)r13 badge];
    if (((r65 == 0) ? 0 : 0) != 1) goto label_0x2f0868;
    if (r131) goto label_0x2f072c;
    r132 = [[DY778LiveCapsule alloc] initWithFrame:CGRectMake((d12 - d0), 0.25, d2, d3)];
    r133 = [(id)r13 setBadge:r132];
    r134 = [(id)r13 badge];
    r135 = [(id)r134 setHidden:1];
    r136 = [(id)r13 ensureBadgeContainerInView:r9];
    r137 = [(id)r13 badge];
    r138 = [(id)r137 superview];
    r139 = [(id)r13 badgeContainer];
    if (r138 == r139) goto label_0x2f07b0;
    r140 = [(id)r13 badgeContainer];
    r141 = [(id)r13 badge];
    r142 = [(id)r140 addSubview:r141];
    r143 = hook_or_fn_0x2f158c(r9, r141);
    r144 = DY_SDK_CALL(CGRectIsNull, r143, r141);
    r145 = [(id)r65 longLongValue];
    if (r15 != 2) goto label_0x2f087c;
    if (!(r144 & 1)) goto label_0x2f087c;
    r146 = [DY778PreviewFormatter preciseViewerCount:r145];
    goto label_0x2f088c;

label_0x2f07f0: ;
    if (d8 <= v9[0x878]) goto label_0x2f0808;

label_0x2f0804: ;

label_0x2f0808: ;
    if (d8 < v10[0x470]) goto label_0x2f0150;
    if (d8 <= v9[0x878]) goto label_0x2f0150;
    if (v9 > 9218868437227405311) goto label_0x2f0150;
    goto label_0x2f0150;

label_0x2f085c: ;
    goto label_0x2f05f0;

label_0x2f0868: ;
    r147 = [(id)v0 removeFromSuperview];
    r148 = [(id)r13 setBadge:0];
    goto label_0x2f08ac;

label_0x2f087c: ;
    r149 = [1 formatViewerCount:v2];
    r150 = [(id)r13 badge];
    r151 = [(id)r150 setViewerCountString:r149];

label_0x2f08ac: ;
    if (!(0 & 1)) goto label_0x2f09a4;
    r152 = [0 length];
    if (!r152) goto label_0x2f09a4;
    r153 = [(id)r13 durationBadge];
    if (r153) goto label_0x2f0900;
    r154 = [[DY778LiveCapsule alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r155 = [(id)r13 setDurationBadge:r154];
    r156 = [(id)r13 durationBadge];
    r157 = [(id)r156 setHidden:1];
    r158 = [(id)r13 ensureBadgeContainerInView:r9];
    r159 = [(id)r13 durationBadge];
    r160 = [(id)r159 superview];
    r161 = [(id)r13 badgeContainer];
    if (r160 == r161) goto label_0x2f0984;
    r162 = [(id)r13 badgeContainer];
    r163 = [(id)r13 durationBadge];
    r164 = [(id)r162 addSubview:r163];

label_0x2f0984: ;
    r165 = [(id)r13 durationBadge];
    r166 = [(id)r165 setElapsedString:0];
    goto label_0x2f09c4;

label_0x2f09a4: ;
    r167 = [(id)r13 durationBadge];
    r168 = [(id)r167 removeFromSuperview];
    r169 = [(id)r13 setDurationBadge:0];
    r170 = [(id)r13 layoutBadgeInView:r9];
    goto label_0x2f068c;

label_0x2f09d4: ;

label_0x2efc98: ;
label_0x2efc9c: ;
label_0x2efd10: ;
label_0x2f0010: ;
label_0x2f001c: ;
label_0x2f004c: ;
label_0x2f01e8: ;
label_0x2f0200: ;
label_0x2f0204: ;
label_0x2f0208: ;
label_0x2f0218: ;
label_0x2f0234: ;
label_0x2f02cc: ;
label_0x2f0350: ;
label_0x2f043c: ;
label_0x2f0450: ;
label_0x2f04ac: ;
label_0x2f0598: ;
label_0x2f05dc: ;
label_0x2f05e4: ;
label_0x2f0680: ;
label_0x2f068c: ;
label_0x2f0698: ;
label_0x2f06a4: ;
label_0x2f072c: ;
label_0x2f07b0: ;
label_0x2f088c: ;
label_0x2f0900: ;
label_0x2f09c4: ;
    return;
}

// [0x2f09d8..0x2f09ec]
- (id)controller {
    return self->_controller;
}

// [0x2f09ec..0x2f09f0]
- (void)setController:(id)controller {
    self->_controller = controller;
    return;
}

// [0x2f09f0..0x2f0a04]
- (id)hostView {
    return self->_hostView;
}

// [0x2f0a04..0x2f0a08]
- (void)setHostView:(id)hostView {
    self->_hostView = hostView;
    return;
}

// [0x2f0a08..0x2f0a0c]
- (id)sourceOwners {
    return self->_sourceOwners;
}

// [0x2f0a0c..0x2f0a28]
- (void)setSourceOwners:(id)sourceOwners {
    self->_sourceOwners = sourceOwners;
    return;
}

// [0x2f0a28..0x2f0a2c]
- (id)session {
    return self->_session;
}

// [0x2f0a2c..0x2f0a48]
- (void)setSession:(id)session {
    self->_session = session;
    return;
}

// [0x2f0a48..0x2f0a4c]
- (BOOL)retired {
    return self->_retired;
}

// [0x2f0a4c..0x2f0a50]
- (void)setRetired:(BOOL)retired {
    self->_retired = retired;
    return;
}

// [0x2f0a50..0x2f0a64]
- (id)statusLabel {
    return self->_statusLabel;
}

// [0x2f0a64..0x2f0a68]
- (void)setStatusLabel:(id)statusLabel {
    self->_statusLabel = statusLabel;
    return;
}

// [0x2f0a68..0x2f0a6c]
- (id)badge {
    return self->_badge;
}

// [0x2f0a6c..0x2f0a88]
- (void)setBadge:(id)badge {
    self->_badge = badge;
    return;
}

// [0x2f0a88..0x2f0a8c]
- (id)durationBadge {
    return self->_durationBadge;
}

// [0x2f0a8c..0x2f0aa8]
- (void)setDurationBadge:(id)durationBadge {
    self->_durationBadge = durationBadge;
    return;
}

// [0x2f0aa8..0x2f0aac]
- (double)stableAt {
    return self->_stableAt;
}

// [0x2f0aac..0x2f0ab0]
- (void)setStableAt:(double)stableAt {
    self->_stableAt = stableAt;
    return;
}

// [0x2f0ab0..0x2f0abc]
- (UIEdgeInsets)stableInsets {
    return self->_stableInsets;
}

// [0x2f0abc..0x2f0ac8]
- (void)setStableInsets:(UIEdgeInsets)stableInsets {
    self->_stableInsets = stableInsets;
    return;
}

// [0x2f0ac8..0x2f0ad4]
- (CGRect)stableRect {
    return self->_stableRect;
}

// [0x2f0ad4..0x2f0ae0]
- (void)setStableRect:(CGRect)stableRect {
    self->_stableRect = stableRect;
    return;
}

// [0x2f0ae0..0x2f0ae4]
- (id)timer {
    return self->_timer;
}

// [0x2f0ae4..0x2f0b00]
- (void)setTimer:(id)timer {
    self->_timer = timer;
    return;
}

// [0x2f0b00..0x2f0b04]
- (id)visibilityTimer {
    return self->_visibilityTimer;
}

// [0x2f0b04..0x2f0b20]
- (void)setVisibilityTimer:(id)visibilityTimer {
    self->_visibilityTimer = visibilityTimer;
    return;
}

// [0x2f0b20..0x2f0b24]
- (id)layoutRetryTimer {
    return self->_layoutRetryTimer;
}

// [0x2f0b24..0x2f0b40]
- (void)setLayoutRetryTimer:(id)layoutRetryTimer {
    self->_layoutRetryTimer = layoutRetryTimer;
    return;
}

// [0x2f0b40..0x2f0b54]
- (id)disappearingScrollView {
    return self->_disappearingScrollView;
}

// [0x2f0b54..0x2f0b58]
- (void)setDisappearingScrollView:(id)disappearingScrollView {
    self->_disappearingScrollView = disappearingScrollView;
    return;
}

// [0x2f0b58..0x2f0b5c]
- (BOOL)disappearancePending {
    return self->_disappearancePending;
}

// [0x2f0b5c..0x2f0b60]
- (void)setDisappearancePending:(BOOL)disappearancePending {
    self->_disappearancePending = disappearancePending;
    return;
}

// [0x2f0b60..0x2f0b64]
- (BOOL)transitionInProgress {
    return self->_transitionInProgress;
}

// [0x2f0b64..0x2f0b68]
- (void)setTransitionInProgress:(BOOL)transitionInProgress {
    self->_transitionInProgress = transitionInProgress;
    return;
}

// [0x2f0b68..0x2f0b6c]
- (NSUInteger)disappearanceGeneration {
    return self->_disappearanceGeneration;
}

// [0x2f0b6c..0x2f0b70]
- (void)setDisappearanceGeneration:(NSUInteger)disappearanceGeneration {
    self->_disappearanceGeneration = disappearanceGeneration;
    return;
}

// [0x2f0b70..0x2f0b74]
- (NSUInteger)settledVisibilityPasses {
    return self->_settledVisibilityPasses;
}

// [0x2f0b74..0x2f0b78]
- (void)setSettledVisibilityPasses:(NSUInteger)settledVisibilityPasses {
    self->_settledVisibilityPasses = settledVisibilityPasses;
    return;
}

// [0x2f0b78..0x2f0b7c]
- (NSUInteger)layoutRetriesRemaining {
    return self->_layoutRetriesRemaining;
}

// [0x2f0b7c..0x2f0b80]
- (void)setLayoutRetriesRemaining:(NSUInteger)layoutRetriesRemaining {
    self->_layoutRetriesRemaining = layoutRetriesRemaining;
    return;
}

// [0x2f0b80..0x2f0b8c]
- (CGRect)lastVisibilityRect {
    return self->_lastVisibilityRect;
}

// [0x2f0b8c..0x2f0b98]
- (void)setLastVisibilityRect:(CGRect)lastVisibilityRect {
    self->_lastVisibilityRect = lastVisibilityRect;
    return;
}

// [0x2f0b98..0x2f0b9c]
- (id)badgeContainer {
    return self->_badgeContainer;
}

// [0x2f0b9c..0x2f0bb8]
- (void)setBadgeContainer:(id)badgeContainer {
    self->_badgeContainer = badgeContainer;
    return;
}

// [0x2f0bb8..0x2f0bbc]
- (id)identityChoiceControl {
    return self->_identityChoiceControl;
}

// [0x2f0bbc..0x2f0bd8]
- (void)setIdentityChoiceControl:(id)identityChoiceControl {
    self->_identityChoiceControl = identityChoiceControl;
    return;
}

// [0x2f0bd8..0x2f0bdc]
- (id)overlayToggle {
    return self->_overlayToggle;
}

// [0x2f0bdc..0x2f0bf8]
- (void)setOverlayToggle:(id)overlayToggle {
    self->_overlayToggle = overlayToggle;
    return;
}

// [0x2f0bf8..0x2f0bfc]
- (BOOL)overlaysCollapsed {
    return self->_overlaysCollapsed;
}

// [0x2f0bfc..0x2f0c00]
- (void)setOverlaysCollapsed:(BOOL)overlaysCollapsed {
    self->_overlaysCollapsed = overlaysCollapsed;
    return;
}

// [0x2f0c00..0x2f0c04]
- (id)cardGuestChoice {
    return self->_cardGuestChoice;
}

// [0x2f0c04..0x2f0c20]
- (void)setCardGuestChoice:(id)cardGuestChoice {
    self->_cardGuestChoice = cardGuestChoice;
    return;
}

// [0x2f0c20..0x2f0c24]
- (id)cardGuestChoiceRoomID {
    return self->_cardGuestChoiceRoomID;
}

// [0x2f0c24..0x2f0c28]
- (void)setCardGuestChoiceRoomID:(id)cardGuestChoiceRoomID {
    self->_cardGuestChoiceRoomID = cardGuestChoiceRoomID;
    return;
}

// [0x2f0c28..0x2f0c2c]
- (id)guestIdentityButton {
    return self->_guestIdentityButton;
}

// [0x2f0c2c..0x2f0c48]
- (void)setGuestIdentityButton:(id)guestIdentityButton {
    self->_guestIdentityButton = guestIdentityButton;
    return;
}

// [0x2f0c48..0x2f0c4c]
- (id)accountIdentityButton {
    return self->_accountIdentityButton;
}

// [0x2f0c4c..0x2f0c68]
- (void)setAccountIdentityButton:(id)accountIdentityButton {
    self->_accountIdentityButton = accountIdentityButton;
    return;
}

// [0x2f0c68..0x2f0c6c]
- (id)badgePan {
    return self->_badgePan;
}

// [0x2f0c6c..0x2f0c88]
- (void)setBadgePan:(id)badgePan {
    self->_badgePan = badgePan;
    return;
}

// [0x2f0c88..0x2f0c8c]
- (id)badgeHold {
    return self->_badgeHold;
}

// [0x2f0c8c..0x2f0ca8]
- (void)setBadgeHold:(id)badgeHold {
    self->_badgeHold = badgeHold;
    return;
}

// [0x2f0ca8..0x2f0cac]
- (id)identityPan {
    return self->_identityPan;
}

// [0x2f0cac..0x2f0cc8]
- (void)setIdentityPan:(id)identityPan {
    self->_identityPan = identityPan;
    return;
}

// [0x2f0cc8..0x2f0ccc]
- (id)identityHold {
    return self->_identityHold;
}

// [0x2f0ccc..0x2f0ce8]
- (void)setIdentityHold:(id)identityHold {
    self->_identityHold = identityHold;
    return;
}

// [0x2f0ce8..0x2f0cf0]
- (CGPoint)identityDragOrigin {
    return self->_identityDragOrigin;
}

// [0x2f0cf0..0x2f0cf8]
- (void)setIdentityDragOrigin:(CGPoint)identityDragOrigin {
    self->_identityDragOrigin = identityDragOrigin;
    return;
}

// [0x2f0cf8..0x2f0d00]
- (CGSize)identityDragBounds {
    return self->_identityDragBounds;
}

// [0x2f0d00..0x2f0d08]
- (void)setIdentityDragBounds:(CGSize)identityDragBounds {
    self->_identityDragBounds = identityDragBounds;
    return;
}

// [0x2f0d08..0x2f0d0c]
- (BOOL)identityDragging {
    return self->_identityDragging;
}

// [0x2f0d0c..0x2f0d10]
- (void)setIdentityDragging:(BOOL)identityDragging {
    self->_identityDragging = identityDragging;
    return;
}

// [0x2f0d10..0x2f0d18]
- (CGPoint)badgeDragOrigin {
    return self->_badgeDragOrigin;
}

// [0x2f0d18..0x2f0d20]
- (void)setBadgeDragOrigin:(CGPoint)badgeDragOrigin {
    self->_badgeDragOrigin = badgeDragOrigin;
    return;
}

// [0x2f0d20..0x2f0d28]
- (CGSize)badgeDragBounds {
    return self->_badgeDragBounds;
}

// [0x2f0d28..0x2f0d30]
- (void)setBadgeDragBounds:(CGSize)badgeDragBounds {
    self->_badgeDragBounds = badgeDragBounds;
    return;
}

// [0x2f0d30..0x2f0d34]
- (BOOL)badgeDragging {
    return self->_badgeDragging;
}

// [0x2f0d34..0x2f0d38]
- (void)setBadgeDragging:(BOOL)badgeDragging {
    self->_badgeDragging = badgeDragging;
    return;
}

// [0x2f0d38..0x2f0d3c]
- (id)defaultsObserver {
    return self->_defaultsObserver;
}

// [0x2f0d3c..0x2f0d58]
- (void)setDefaultsObserver:(id)defaultsObserver {
    self->_defaultsObserver = defaultsObserver;
    return;
}

// [0x2f0d58..0x2f0d5c]
- (id)backgroundObserver {
    return self->_backgroundObserver;
}

// [0x2f0d5c..0x2f0d78]
- (void)setBackgroundObserver:(id)backgroundObserver {
    self->_backgroundObserver = backgroundObserver;
    return;
}

// [0x2f0d78..0x2f0d7c]
- (id)foregroundObserver {
    return self->_foregroundObserver;
}

// [0x2f0d7c..0x2f0d98]
- (void)setForegroundObserver:(id)foregroundObserver {
    self->_foregroundObserver = foregroundObserver;
    return;
}

// [0x2f0d98..0x2f0d9c]
- (id)roomAPI {
    return self->_roomAPI;
}

// [0x2f0d9c..0x2f0db8]
- (void)setRoomAPI:(id)roomAPI {
    self->_roomAPI = roomAPI;
    return;
}

// [0x2f0db8..0x2f0dbc]
- (id)requestTimeoutTimer {
    return self->_requestTimeoutTimer;
}

// [0x2f0dbc..0x2f0dd8]
- (void)setRequestTimeoutTimer:(id)requestTimeoutTimer {
    self->_requestTimeoutTimer = requestTimeoutTimer;
    return;
}

// [0x2f0dd8..0x2f0ddc]
- (BOOL)active {
    return self->_active;
}

// [0x2f0ddc..0x2f0de0]
- (void)setActive:(BOOL)active {
    self->_active = active;
    return;
}

// [0x2f0de0..0x2f0de4]
- (BOOL)refreshScheduled {
    return self->_refreshScheduled;
}

// [0x2f0de4..0x2f0de8]
- (void)setRefreshScheduled:(BOOL)refreshScheduled {
    self->_refreshScheduled = refreshScheduled;
    return;
}

// [0x2f0de8..0x2f0e70]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
