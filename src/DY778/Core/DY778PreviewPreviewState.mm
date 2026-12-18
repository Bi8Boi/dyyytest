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
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2f0ea0;
    r3 = DYMsg(arg0, @selector(viewIfLoaded));
    goto label_0x2f0ec8;
    r4 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4, arg2, arg3);
    if ((r5 & 1)) goto label_0x2f0eb8;
    r6 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6, arg2, arg3);
    if (!(r7 & 1)) goto label_0x2f0edc;

label_0x2f0eb8: ;
    r8 = DYMsg(arg0, @selector(contentView));

label_0x2f0ec8: ;
    return v0;
    r9 = DYMsg(objc_getClass("UIView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg0, r9);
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
    r2 = DYMsg(objc_getClass("DY778PreviewMountRegistry"), @selector(new));
    g_data_0x88bbb0 = r2;

label_0x2f0f44: ;
    r3 = DYMsg(v0, @selector(mountForNode:), r1);
    if (!arg1) goto label_0x2f0f98;
    if (r3) goto label_0x2f0f98;
    r4 = hook_or_fn_0x2f5000(r1, r1);
    r5 = DYMsg(DYMsg(objc_getClass("DY778PreviewPreviewState"), @selector(alloc)), @selector(initWithController:host:), arg0, r4);
    r6 = DYMsg(g_data_0x88bbb0, @selector(attachMount:), r5);

label_0x2f0f98: ;
    if (!r5) goto label_0x2f0ff0;
    r7 = DYMsg(r5, @selector(sourceOwners));
    r8 = DYMsg(r7, @selector(addObject:), arg0);
    r9 = DYMsg(r5, @selector(controller));
    if (!r9) goto label_0x2f0fe0;
    r10 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, arg0, r10, arg0);
    if (!(r11 & 1)) goto label_0x2f0ff0;
    r12 = DYMsg(r5, @selector(setController:), arg0);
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
    r3 = DYMsg(r2, @selector(isEqual:), @"exact");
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
    r2 = DYMsg(arg1, @selector(window));
    if (!r2) goto label_0x2f1334;
    if (!r1) goto label_0x2f1210;

label_0x2f1130: ;
    r3 = DYMsg(r1, @selector(parentViewController));
    r4 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x2f1170;
    r6 = DYMsg(r3, @selector(visibleViewController));
    if (r6 != r1) goto label_0x2f131c;

label_0x2f1170: ;
    r7 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r3, r7);
    if (!(r8 & 1)) goto label_0x2f119c;
    r9 = DYMsg(r3, @selector(selectedViewController));
    if (r9 != r1) goto label_0x2f131c;

label_0x2f119c: ;
    r10 = DYMsg(r1, @selector(presentedViewController));
    r11 = DYMsg(r10, @selector(viewIfLoaded));
    r12 = DYMsg(r11, @selector(window));
    if (!r12) goto label_0x2f11e8;
    r13 = DYMsg(r10, @selector(isBeingDismissed));
    if (!(r13 & 1)) goto label_0x2f1318;
    goto label_0x2f11ec;
    r14 = DYMsg(r1, @selector(parentViewController));
    if (r14) goto label_0x2f1130;
    r15 = DYMsg(arg1, @selector(bounds));
    r16 = DYMsg(arg1, @selector(convertRect:toView:), r2, v3);
    r17 = hook_or_fn_0x2f14ec(r16, r2);
    if (!r17) goto label_0x2f1334;
    r18 = DYMsg(r2, @selector(bounds));
    r19 = DYCallSDK(CGRectIntersection, r18, r2);
    if (!arg1) goto label_0x2f12e0;
    r20 = DYMsg(arg1, @selector(isHidden));
    if ((r20 & 1)) goto label_0x2f1330;
    r21 = DYMsg(arg1, @selector(alpha));
    if (d0 <= 0.01) goto label_0x2f1330;
    r22 = DYMsg(arg1, @selector(clipsToBounds));
    if (!r22) goto label_0x2f12c4;
    r23 = DYMsg(arg1, @selector(bounds));
    r24 = DYMsg(arg1, @selector(convertRect:toView:), r2, v3);
    r25 = hook_or_fn_0x2f14ec(r24, r2);
    if (!r25) goto label_0x2f1330;
    r26 = DYCallSDK(CGRectIntersection, r25, r2);

label_0x2f12c4: ;
    r27 = DYMsg(arg1, @selector(superview));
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
    if (arg1 > 20) goto label_0x2f1424;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x2f1420;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.01) goto label_0x2f1420;
    if (!DYCallSDK(NSClassFromString, @"AWELiveFeedStatusLabel")) goto label_0x2f13c8;
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWELiveFeedStatusLabel"), v30, arg3);
    if (!(r3 & 1)) goto label_0x2f13c8;
    goto label_0x2f1424;
    r4 = DYMsg(arg0, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x2f141c;

label_0x2f13e4: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x2f13f4;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x2f1360((*DYVal(v8))[0], (arg1 + 1));
    if (r7) goto label_0x2f143c;
    if ((0 + 1) < r5) goto label_0x2f13e8;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x2f13e4;

label_0x2f1420: ;
    if (stack_chk_guard != v8) goto label_0x2f1444;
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
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x2f14c8;

label_0x2f147c: ;
    r2 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2);
    if (!(r3 & 1)) goto label_0x2f14ac;
    r4 = hook_or_fn_0x2f1810(r1, r2);
    if ((r4 & 1)) goto label_0x2f14d4;
    if (0) goto label_0x2f14a8;

label_0x2f14ac: ;
    r5 = DYMsg(r1, @selector(superview));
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
    r1 = DYCallSDK(CGRectIsNull, arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x2f1514;
    r2 = DYCallSDK(CGRectIsInfinite, r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2f151c;

label_0x2f1514: ;
    goto label_0x2f1584;
    r3 = DYCallSDK(CGRectIsEmpty, 0);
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
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYMsg(arg0, @selector(safeAreaInsets));
    r3 = hook_or_fn_0x2f1710(r2, v30, arg2, arg3);
    r4 = DYMsg(arg0, @selector(superview));
    r5 = hook_or_fn_0x2f1714(r4, v30, arg2, arg3);
    if (!(r5 & 1)) goto label_0x2f15f0;
    r6 = DYMsg(arg0, @selector(superview));
    goto label_0x2f15f8;
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWESkylightLiveCell"), arg2, arg3);
    if (!(r7 & 1)) goto label_0x2f1648;
    r8 = hook_or_fn_0x2f38b4(arg0, @"entranceView", arg2, arg3);
    r9 = hook_or_fn_0x2f38b4(r8, @"topImageView", arg2, arg3);
    goto label_0x2f1680;

label_0x2f1648: ;
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEFeedLiveTabHistoryCollectionViewCell"));
    if (!(r10 & 1)) goto label_0x2f167c;
    r11 = hook_or_fn_0x2f38b4(arg0, @"icon");
    goto label_0x2f1680;

label_0x2f167c: ;
    r12 = DYMsg(objc_getClass("UIView"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, 0, r12);
    if (!(r13 & 1)) goto label_0x2f16c4;
    r14 = DYMsg(0, @selector(isDescendantOfView:), arg0);
    if (!r14) goto label_0x2f16c4;
    r15 = DYMsg(0, @selector(bounds));
    r16 = DYMsg(0, @selector(convertRect:toView:), arg0, v3);
    r17 = DYCallSDK(CGRectIntersection, r16, r12, arg0);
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
    r1 = DYMsg(g_data_0x88bbb8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x2f1788;

label_0x2f174c: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x2f175c;
    r2 = DYCallSDK(objc_enumerationMutation, g_data_0x88bbb8);

label_0x2f175c: ;
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, v8[0]);
    if ((r3 & 1)) goto label_0x2f1784;
    if ((0 + 1) < r1) goto label_0x2f1750;
    r4 = DYMsg(g_data_0x88bbb8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x2f174c;
    goto label_0x2f1788;

label_0x2f1784: ;
    if (stack_chk_guard != v8) goto label_0x2f17a4;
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
    return ((d1 > 160) ? 0 : ((d1 < 40) ? 0 : ((d0 >= 48) ? 0 : (d0 <= 120))));
}

// [0x2f1810..0x2f1850]
DYVal hook_or_fn_0x2f1810(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(isTracking));
    if ((r1 & 1)) goto label_0x2f1830;
    r2 = DYMsg(arg0, @selector(isDragging));
    if (!(r2 & 1)) goto label_0x2f1838;

label_0x2f1830: ;
    goto label_0x2f1840;
    r3 = DYMsg(arg0, @selector(isDecelerating));
    return r3;

label_0x2f1838: ;
label_0x2f1840: ;
    return (DYVal)DYVal();
}

// [0x2f1850..0x2f18e4] // Refs: UIViewController
DYVal hook_or_fn_0x2f1850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2f1884;
    goto label_0x2f18d4;

label_0x2f1884: ;
    r3 = hook_or_fn_0x2f0e70(arg0);
    if (!r3) goto label_0x2f18d0;

label_0x2f189c: ;
    r4 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if ((r5 & 1)) goto label_0x2f18cc;
    r6 = DYMsg(r3, @selector(nextResponder));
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
    r1 = DYCallSDK(CGRectGetMaxY, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(CGRectGetMinY, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGRectGetMinX, r2, arg1, arg2, arg3);
    r4 = DYCallSDK(CGRectGetMaxX, r3, arg1, arg2, arg3);

label_0x2f19f4: ;
    if (0 == 0x80) goto label_0x2f1a78;
    r5 = hook_or_fn_0x2f14ec();
    if (!r5) goto label_0x2f1a70;
    r6 = DYCallSDK(CGRectContainsRect, r5);
    if (!r6) goto label_0x2f1a70;
    r7 = DYCallSDK(CGRectInset, r6);
    r8 = DYCallSDK(CGRectIntersectsRect, r7);
    if ((r8 & 1)) goto label_0x2f1a70;
    if ((d8 - d0) <= ((d9 - d1) * (d9 - d1))) goto label_0x2f1a70;

label_0x2f1a70: ;
    goto label_0x2f19f4;
    if (stack_chk_guard != v8) goto label_0x2f1aac;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778PreviewPreviewState")), @selector(init));
    if (!r1) goto label_0x2ebd18;
    *(r1 + 16) = /* weak */ controller;
    *(r1 + 0x18) = /* weak */ host;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    *(r1 + 0x20) = r2;
    r3 = DYMsg(r1[0x20], @selector(addObject:), controller);
    r4 = DYMsg(objc_getClass("DY778PreviewRoomSession"), @selector(new));
    *(r1 + 0x28) = r4;
    *(r1 + 0x80) = 45;
    *&local_0x80 = /* weak */ r1;
    r5 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r6 = DYMsg(r5, @selector(addObserverForName:object:queue:usingBlock:), @"DYInsSparkPreferencesChangedNotification", 0, 0, &local_0x58);
    *(r1 + 0xe0) = r6;
    r7 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r8 = DYMsg(r7, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationWillResignActiveNotification), 0, 0, &local_0x30);
    *(r1 + 0xe8) = r8;
    r9 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r10 = DYMsg(r9, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidBecomeActiveNotification), 0, 0, &local_0x8);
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
    r1 = DYMsg(self[0x50], @selector(invalidate));
    r2 = DYMsg(self[0x58], @selector(invalidate));
    r3 = DYMsg(self[0x60], @selector(invalidate));
    r4 = DYMsg(self[0x100], @selector(invalidate));
    if (!self[0xe0]) goto label_0x2ebdd0;
    r5 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r6 = DYMsg(r5, @selector(removeObserver:), self[0xe0]);

label_0x2ebdd0: ;
    if (!self[0xe8]) goto label_0x2ebdf8;
    r7 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r8 = DYMsg(r7, @selector(removeObserver:), self[0xe8]);

label_0x2ebdf8: ;
    if (!self[0xf0]) goto label_0x2ebe20;
    r9 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r10 = DYMsg(r9, @selector(removeObserver:), self[0xf0]);

label_0x2ebe20: ;
    r11 = DYMsg(self[0x38], @selector(removeFromSuperview));
    r12 = DYMsg(self[0x40], @selector(removeFromSuperview));
    r13 = DYMsg(self[0xc8], @selector(view));
    r14 = DYMsg(r13, @selector(removeGestureRecognizer:), self[0xc8]);
    r15 = DYMsg(self[0xd8], @selector(view));
    r16 = DYMsg(r15, @selector(removeGestureRecognizer:), self[0xd8]);
    r17 = DYMsg(self[0x98], @selector(view));
    r18 = DYMsg(r17, @selector(removeGestureRecognizer:), self[0x98]);
    r19 = DYMsg(self[0x90], @selector(removeFromSuperview));
    r20 = DYMsg(self[0x88], @selector(removeFromSuperview));
    r21 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778PreviewPreviewState")), @selector(dealloc));
    return;
}

// [0x2ebec0..0x2ebef4]
- (void)stopLayoutRetry {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(layoutRetryTimer));
    r2 = DYMsg(r1, @selector(invalidate));
    DYMsg(self, @selector(setLayoutRetryTimer:), 0);
    return;
}

// [0x2ebef4..0x2ebef8]
- (id)previewHost {
    return DYMsg(self, @selector(hostView));
}

// [0x2ebef8..0x2ebf1c]
- (void)retirePreviewMount {
    DYVal r1;
    r1 = DYMsg(self, @selector(setRetired:), 1);
    DYMsg(self, @selector(deactivate));
    return;
}

// [0x2ebf1c..0x2ebf90]
- (void)hideBadges {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(badgeContainer));
    r2 = DYMsg(r1, @selector(setHidden:), 1);
    r3 = DYMsg(self, @selector(identityChoiceControl));
    r4 = DYMsg(r3, @selector(setHidden:), 1);
    r5 = DYMsg(self, @selector(badge));
    r6 = DYMsg(r5, @selector(setHidden:), 1);
    r7 = DYMsg(self, @selector(durationBadge));
    r8 = DYMsg(r7, @selector(setHidden:), 1);
    return;
}

// [0x2ebf90..0x2ec164]
- (void)removeBadge {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    r1 = DYMsg(self, @selector(stopLayoutRetry));
    r2 = DYMsg(self, @selector(hostView));
    r3 = DYCallSDK(objc_getAssociatedObject, r2, 0x88bba9);
    r4 = DYMsg(self, @selector(badgeContainer));
    if (r3 != r4) goto label_0x2ec010;
    r5 = DYMsg(self, @selector(hostView));
    r6 = DYCallSDK(objc_setAssociatedObject, r5, 0x88bba9, 0, 1);

label_0x2ec010: ;
    r7 = DYMsg(self, @selector(badge));
    r8 = DYMsg(r7, @selector(removeFromSuperview));
    r9 = DYMsg(self, @selector(setBadge:), 0);
    r10 = DYMsg(self, @selector(durationBadge));
    r11 = DYMsg(r10, @selector(removeFromSuperview));
    r12 = DYMsg(self, @selector(setDurationBadge:), 0);
    r13 = DYMsg(self, @selector(identityChoiceControl));
    r14 = DYMsg(r13, @selector(removeFromSuperview));
    r15 = DYMsg(self, @selector(setIdentityChoiceControl:), 0);
    r16 = DYMsg(self, @selector(setGuestIdentityButton:), 0);
    r17 = DYMsg(self, @selector(setAccountIdentityButton:), 0);
    r18 = DYMsg(self, @selector(badgeHold));
    r19 = DYMsg(r18, @selector(view));
    r20 = DYMsg(self, @selector(badgeHold));
    r21 = DYMsg(r19, @selector(removeGestureRecognizer:), r20);
    r22 = DYMsg(self, @selector(setBadgeHold:), 0);
    r23 = DYMsg(self, @selector(identityHold));
    r24 = DYMsg(r23, @selector(view));
    r25 = DYMsg(self, @selector(identityHold));
    r26 = DYMsg(r24, @selector(removeGestureRecognizer:), r25);
    r27 = DYMsg(self, @selector(setIdentityHold:), 0);
    r28 = DYMsg(self, @selector(setIdentityPan:), 0);
    r29 = DYMsg(self, @selector(badgeContainer));
    r30 = DYMsg(r29, @selector(removeFromSuperview));
    r31 = DYMsg(self, @selector(setBadgeContainer:), 0);
    r32 = DYMsg(self, @selector(setBadgePan:), 0);
    r33 = DYMsg(self, @selector(setBadgeDragging:), 0);
    DYMsg(self, @selector(setIdentityDragging:), 0);
    return;
}

// [0x2ec164..0x2ec198]
- (void)stopTimer {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(timer));
    r2 = DYMsg(r1, @selector(invalidate));
    DYMsg(self, @selector(setTimer:), 0);
    return;
}

// [0x2ec198..0x2ec1f8]
- (void)cancelDisappearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(visibilityTimer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setVisibilityTimer:), 0);
    r4 = DYMsg(self, @selector(setDisappearancePending:), 0);
    r5 = DYMsg(self, @selector(setTransitionInProgress:), 0);
    r6 = DYMsg(self, @selector(setDisappearingScrollView:), 0);
    r7 = DYMsg(self, @selector(setSettledVisibilityPasses:), 0);
    r8 = DYMsg(self, @selector(disappearanceGeneration));
    DYMsg(self, @selector(setDisappearanceGeneration:), (r8 + 1));
    return;
}

// [0x2ec1f8..0x2ec234]
- (void)activate {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(retired));
    if (!(r1 & 1)) goto label_0x2ec218;
    return;
    r2 = DYMsg(self, @selector(cancelDisappearance));
    r3 = DYMsg(self, @selector(setActive:), 1);
    DYMsg(self, @selector(scheduleRefresh));
    return;

label_0x2ec218: ;
    return;
}

// [0x2ec234..0x2ec3ac]
- (void)checkVisibilityAfterTransition {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v2, v3, v30;
    r1 = DYMsg(self, @selector(active));
    if (!r1) goto label_0x2ec2c8;
    r2 = DYMsg(self, @selector(disappearancePending));
    if (!r2) goto label_0x2ec2c8;
    r3 = DYMsg(self, @selector(hostView));
    r4 = hook_or_fn_0x2f1448(r3, v30);
    r5 = DYMsg(self, @selector(transitionInProgress));
    if ((r5 & 1)) goto label_0x2ec2b0;
    r6 = hook_or_fn_0x2f1810(r4, v30);
    if ((r6 & 1)) goto label_0x2ec2b0;
    r7 = DYMsg(self, @selector(disappearingScrollView));
    r8 = hook_or_fn_0x2f1810(r7, v30);
    if (!r8) goto label_0x2ec2d0;
    r9 = DYMsg(self, @selector(setSettledVisibilityPasses:), 0);
    return;

label_0x2ec2c8: ;
    return;

label_0x2ec2d0: ;
    r10 = DYMsg(r3, @selector(window));
    if (!r10) goto label_0x2ec314;
    r11 = DYMsg(r3, @selector(bounds));
    r12 = DYMsg(r3, @selector(window));
    r13 = DYMsg(r3, @selector(convertRect:toView:), r12, v3);
    goto label_0x2ec318;
    r14 = DYMsg(self, @selector(lastVisibilityRect));
    r15 = DYCallSDK(CGRectEqualToRect, r14, r12);
    if (!r15) goto label_0x2ec33c;
    r16 = DYMsg(self, @selector(settledVisibilityPasses));
    goto label_0x2ec340;

label_0x2ec33c: ;

label_0x2ec340: ;
    r17 = DYMsg(self, @selector(setSettledVisibilityPasses:), v2);
    r18 = DYMsg(self, @selector(setLastVisibilityRect:), v2);
    r19 = DYMsg(self, @selector(settledVisibilityPasses));
    if (r19 < 2) goto label_0x2ec2b8;
    r20 = DYMsg(self, @selector(controller));
    r21 = DYMsg(self, @selector(hostView));
    r22 = hook_or_fn_0x2f10cc(r20, r21);
    if (!r22) goto label_0x2ec3a4;
    r23 = DYMsg(self, @selector(cancelDisappearance));
    r24 = DYMsg(self, @selector(scheduleRefresh));
    goto label_0x2ec2b8;
    r25 = DYMsg(self, @selector(deactivate));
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
    r1 = DYMsg(self, @selector(active));
    if (!r1) goto label_0x2ec5d4;
    r2 = DYMsg(self, @selector(disappearancePending));
    if ((r2 & 1)) goto label_0x2ec3f8;
    r3 = DYMsg(self, @selector(setDisappearancePending:), 1);
    r4 = DYMsg(self, @selector(disappearanceGeneration));
    r5 = DYMsg(self, @selector(setDisappearanceGeneration:), (r4 + 1));
    r6 = DYMsg(self, @selector(setSettledVisibilityPasses:), 0);
    r7 = DYMsg(self, @selector(setLastVisibilityRect:), 0);

label_0x2ec3f8: ;
    r8 = DYMsg(self, @selector(hostView));
    r9 = hook_or_fn_0x2f1448(r8);
    if (r9) goto label_0x2ec434;
    r10 = DYMsg(self, @selector(disappearingScrollView));
    r11 = DYMsg(self, @selector(setDisappearingScrollView:), r10);
    if (r9) goto label_0x2ec444;
    r12 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r13 = DYMsg(r12, @selector(applicationState));
    if (r13) goto label_0x2ec5d4;
    *(v29 - 0x38) = /* weak */ self;
    r14 = DYMsg(self, @selector(visibilityTimer));
    if (r14) goto label_0x2ec528;
    r15 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x30, v4);
    r16 = DYMsg(self, @selector(setVisibilityTimer:), r15);
    r17 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r18 = DYMsg(self, @selector(visibilityTimer));
    r19 = DYMsg(r17, @selector(addTimer:forMode:), r18, DYVal(NSRunLoopCommonModes));

label_0x2ec528: ;
    r20 = DYMsg(self, @selector(controller));
    r21 = hook_or_fn_0x2f1850(r20);
    r22 = DYMsg(r21, @selector(transitionCoordinator));
    r23 = DYMsg(r22, @selector(isAnimated));
    if (!r23) goto label_0x2ec5cc;
    r24 = DYMsg(self, @selector(transitionInProgress));
    if ((r24 & 1)) goto label_0x2ec5cc;
    r25 = DYMsg(self, @selector(setTransitionInProgress:), 1);
    r26 = DYMsg(self, @selector(disappearanceGeneration));
    r27 = DYMsg(r22, @selector(animateAlongsideTransition:completion:), 0, &local_0x0);
    if ((r27 & 1)) goto label_0x2ec5c8;
    r28 = DYMsg(self, @selector(setTransitionInProgress:), 0);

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
    r1 = DYMsg(self, @selector(setActive:), 0);
    r2 = DYMsg(self, @selector(cancelDisappearance));
    r3 = DYMsg(self, @selector(stopTimer));
    DYMsg(self, @selector(clearContent));
    return;
}

// [0x2ec634..0x2ec6a8]
- (void)resetViewerCount {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(requestTimeoutTimer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setRequestTimeoutTimer:), 0);
    r4 = DYMsg(self, @selector(session));
    r5 = DYMsg(r4, @selector(invalidateRequest));
    r6 = DYMsg(self, @selector(session));
    r7 = DYMsg(r6, @selector(bindRoomID:), 0);
    DYMsg(self, @selector(setRoomAPI:), 0);
    return;
}

// [0x2ec6a8..0x2ec700]
- (void)clearContent {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(setCardGuestChoice:), 0);
    r2 = DYMsg(self, @selector(setCardGuestChoiceRoomID:), 0);
    r3 = DYMsg(self, @selector(setOverlaysCollapsed:), 0);
    r4 = DYMsg(self, @selector(resetViewerCount));
    r5 = DYMsg(self, @selector(setStableAt:), 0);
    r6 = DYMsg(self, @selector(removeBadge));
    r7 = DYMsg(self, @selector(setStatusLabel:), 0);
    DYMsg(self, @selector(setLayoutRetriesRemaining:), 45);
    return;
}

// [0x2ec700..0x2ec764]
- (void)scheduleRefresh {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v29;
    r1 = DYMsg(self, @selector(active));
    if (!r1) goto label_0x2ec75c;
    r2 = DYMsg(self, @selector(retired));
    if ((r2 & 1)) goto label_0x2ec75c;
    r3 = DYMsg(self, @selector(refreshScheduled));
    if ((r3 & 1)) goto label_0x2ec75c;
    r4 = DYMsg(self, @selector(setRefreshScheduled:), 1);
    *(v29 - 0x18) = /* weak */ self;
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 1);

label_0x2ec75c: ;
    return;
}

// [0x2ec764..0x2ec898]
- (void)startTimer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x28;
    DYVal v0, v4;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(timer));
    r2 = DYMsg(r1, @selector(isValid));
    if (!(r2 & 1)) goto label_0x2ec7d0;
    r3 = DYMsg(self, @selector(timer));
    r4 = DYMsg(r3, @selector(timeInterval));
    if (d8 <= 0.01) goto label_0x2ec7d4;
    goto label_0x2ec880;

label_0x2ec7d4: ;
    r5 = DYMsg(self, @selector(stopTimer));
    *&local_0x28 = /* weak */ self;
    r6 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x0, v4);
    r7 = DYMsg(self, @selector(setTimer:), r6);
    r8 = DYMsg(self, @selector(timer));
    r9 = DYMsg(r8, @selector(setTolerance:), r6);
    r10 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r11 = DYMsg(self, @selector(timer));
    r12 = DYMsg(r10, @selector(addTimer:forMode:), r11, DYVal(NSRunLoopCommonModes));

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
    r1 = DYMsg(self, @selector(stopTimer));
    r2 = DYMsg(self, @selector(visibilityTimer));
    r3 = DYMsg(r2, @selector(invalidate));
    r4 = DYMsg(self, @selector(setVisibilityTimer:), 0);
    r5 = DYMsg(self, @selector(setTransitionInProgress:), 0);
    r6 = DYMsg(self, @selector(disappearanceGeneration));
    r7 = DYMsg(self, @selector(setDisappearanceGeneration:), (r6 + 1));
    r8 = DYMsg(self, @selector(requestTimeoutTimer));
    r9 = DYMsg(r8, @selector(invalidate));
    r10 = DYMsg(self, @selector(setRequestTimeoutTimer:), 0);
    r11 = DYMsg(self, @selector(session));
    r12 = DYMsg(r11, @selector(invalidateRequest));
    r13 = DYMsg(self, @selector(setRoomAPI:), 0);
    r14 = DYMsg(self, @selector(setStableAt:), 0);
    DYMsg(self, @selector(removeBadge));
    return;
}

// [0x2ec93c..0x2ec980]
- (void)resumeForApplicationState {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(active));
    if (!r1) goto label_0x2ec958;
    r2 = DYMsg(self, @selector(retired));
    if (!(r2 & 1)) goto label_0x2ec960;

label_0x2ec958: ;
    return;
    r3 = DYMsg(self, @selector(disappearancePending));
    if (!r3) goto label_0x2ec970;
    r4 = DYMsg(self, @selector(beginDisappearance));

label_0x2ec970: ;
    DYMsg(self, @selector(scheduleRefresh));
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
    r1 = DYMsg(self, @selector(active));
    if (!r1) goto label_0x2ec9cc;
    r2 = DYMsg(self, @selector(retired));
    if ((r2 & 1)) goto label_0x2ec9cc;
    r3 = DYMsg(self, @selector(session));
    r4 = DYMsg(r3, @selector(requestInFlight));
    if (!r4) goto label_0x2ec9d8;
    return;
    r5 = DYMsg(requestViewerCountForRoomID, @selector(length));
    if (!r5) goto label_0x2ec9cc;
    r6 = hook_or_fn_0x2f39e0(requestViewerCountForRoomID, v30, requestViewerCountForRoomID);
    r7 = DYMsg(r6, @selector(longLongValue));
    if (r7 < 1) goto label_0x2ec9c8;
    r8 = hook_or_fn_0x2e1a1c(DYCallSDK(NSClassFromString, @"HTSLiveRoomAPI"), v30, requestViewerCountForRoomID);
    if (!r8) goto label_0x2ec9c8;
    r9 = DYMsg(self, @selector(session));
    r10 = DYCallSDK(CACurrentMediaTime, r9, v30, requestViewerCountForRoomID);
    r11 = hook_or_fn_0x191ba4(@"liveInfo.refresh", v30, requestViewerCountForRoomID);
    r12 = DYMsg(r9, @selector(beginRequestAt:interval:), requestViewerCountForRoomID, v3);
    if (!r12) goto label_0x2ec9c8;
    r13 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveRoomAPI"), @selector(alloc)), @selector(initWithRoomID:), r6);
    if (!r13) goto label_0x2ecb98;
    r14 = DYMsg(self, @selector(setRoomAPI:), r13);
    *(v29 - 0x58) = /* weak */ self;
    r15 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 0, &local_0x40, v4);
    r16 = DYMsg(self, @selector(setRequestTimeoutTimer:), r15);
    r17 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r18 = DYMsg(self, @selector(requestTimeoutTimer));
    r19 = DYMsg(r17, @selector(addTimer:forMode:), r18, DYVal(NSRunLoopCommonModes));
    r20 = DYMsg(r13, @selector(fetchRoomInfoWithRoomID:completion:), r6, &local_0x8);
    goto label_0x2ecbc4;

label_0x2ecb98: ;
    r21 = DYMsg(&local_0x8, @selector(session));
    r22 = DYCallSDK(CACurrentMediaTime, r21);
    r23 = DYMsg(r21, @selector(finishRequest:roomID:count:start:at:), r12, requestViewerCountForRoomID, 0, v5, v6);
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
    r1 = DYMsg(self, @selector(layoutRetryTimer));
    if (!r1) goto label_0x2ecc18;
    return;

label_0x2ecc18: ;
    r2 = DYMsg(self, @selector(layoutRetriesRemaining));
    if (!r2) goto label_0x2eccac;
    *&local_0x28 = /* weak */ self;
    r3 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x0, v4);
    r4 = DYMsg(self, @selector(setLayoutRetryTimer:), r3);
    r5 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r6 = DYMsg(self, @selector(layoutRetryTimer));
    r7 = DYMsg(r5, @selector(addTimer:forMode:), r6, DYVal(NSRunLoopCommonModes));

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
    r1 = DYMsg(self, @selector(badgeContainer));
    if (r1) goto label_0x2ecee0;
    r2 = DYMsg(objc_getClass("DY778PreviewPassThroughContainer"), @selector(new));
    r3 = DYMsg(self, @selector(setBadgeContainer:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(self, @selector(badgeContainer));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(self, @selector(badgeContainer));
    r8 = DYMsg(r7, @selector(setUserInteractionEnabled:), 1);
    r9 = DYMsg(self, @selector(badgeContainer));
    r10 = DYMsg(r9, @selector(setHidden:), 1);
    r11 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(dragBadges:));
    r12 = DYMsg(self, @selector(setBadgePan:), r11);
    r13 = DYMsg(self, @selector(badgePan));
    r14 = DYMsg(r13, @selector(setMaximumNumberOfTouches:), 1);
    r15 = DYMsg(self, @selector(badgePan));
    r16 = DYMsg(r15, @selector(setCancelsTouchesInView:), 1);
    r17 = DYMsg(self, @selector(badgePan));
    r18 = DYMsg(r17, @selector(setDelegate:), self);
    r19 = DYMsg(self, @selector(badgeContainer));
    r20 = DYMsg(self, @selector(badgePan));
    r21 = DYMsg(r19, @selector(addGestureRecognizer:), r20);
    r22 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(toggleBadgePin:));
    r23 = DYMsg(self, @selector(setBadgeHold:), r22);
    r24 = DYMsg(self, @selector(badgeHold));
    r25 = DYMsg(r24, @selector(setMinimumPressDuration:), r22);
    r26 = DYMsg(self, @selector(badgeHold));
    r27 = DYMsg(r26, @selector(setAllowableMovement:), r22);
    r28 = DYMsg(self, @selector(badgeHold));
    r29 = DYMsg(r28, @selector(setCancelsTouchesInView:), 1);
    r30 = DYMsg(self, @selector(badgeHold));
    r31 = DYMsg(r30, @selector(setDelaysTouchesBegan:), 0);
    r32 = DYMsg(self, @selector(badgeHold));
    r33 = DYMsg(r32, @selector(setDelaysTouchesEnded:), 0);
    r34 = DYMsg(self, @selector(badgeHold));
    r35 = DYMsg(r34, @selector(setDelegate:), self);
    r36 = DYMsg(self, @selector(updateBadgeInteraction));
    r37 = DYMsg(self, @selector(gestureArenaForRoot:), ensureBadgeContainerInView);
    r38 = DYMsg(self, @selector(badgeHold));
    r39 = DYMsg(r38, @selector(view));
    if (r39 == r37) goto label_0x2ecf7c;
    r40 = DYMsg(self, @selector(badgeHold));
    r41 = DYMsg(r40, @selector(view));
    r42 = DYMsg(self, @selector(badgeHold));
    r43 = DYMsg(r41, @selector(removeGestureRecognizer:), r42);
    r44 = DYMsg(self, @selector(badgeHold));
    r45 = DYMsg(r37, @selector(addGestureRecognizer:), r44);

label_0x2ecf7c: ;
    r46 = DYMsg(self, @selector(badgePan));
    r47 = DYMsg(self, @selector(prioritizeDrag:inRoot:), r46, ensureBadgeContainerInView);
    r48 = DYMsg(self, @selector(badgeContainer));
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
    r1 = DYMsg(inRoot, @selector(gestureRecognizers));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x2ed064;

label_0x2ed00c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2ed01c;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    if ((*DYVal(v8))[0] == prioritizeDrag) goto label_0x2ed050;
    r4 = DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r4);
    if (!(r5 & 1)) goto label_0x2ed050;
    r6 = DYMsg((*DYVal(v8))[0], @selector(minimumNumberOfTouches));
    if (r6 != 1) goto label_0x2ed050;
    r7 = DYMsg((*DYVal(v8))[0], @selector(requireGestureRecognizerToFail:), prioritizeDrag);
    if ((0 + 1) < r2) goto label_0x2ed010;
    r8 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x2ed00c;
    r9 = DYMsg(inRoot, @selector(superview));
    if (r9) goto label_0x2ecff0;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2ed09c;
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
    r1 = DYMsg(gestureArenaForRoot, @selector(superview));
    if (!r1) goto label_0x2ed110;
    r2 = DYMsg(gestureArenaForRoot, @selector(superview));
    r3 = DYMsg(gestureArenaForRoot, @selector(window));
    if (r2 == r3) goto label_0x2ed11c;
    r4 = DYMsg(gestureArenaForRoot, @selector(superview));
    goto label_0x2ed124;
    goto label_0x2ed12c;
    if (!gestureArenaForRoot) goto label_0x2ed1c0;

label_0x2ed148: ;
    r5 = DYMsg(gestureArenaForRoot, @selector(window));
    if (gestureArenaForRoot == r5) goto label_0x2ed1c0;
    r6 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, gestureArenaForRoot, r6);
    if ((r7 & 1)) goto label_0x2ed1b4;
    r8 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, gestureArenaForRoot, r8);
    if ((r9 & 1)) goto label_0x2ed1b4;
    r10 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, gestureArenaForRoot, r10);
    if ((r11 & 1)) goto label_0x2ed1c0;
    r12 = DYMsg(gestureArenaForRoot, @selector(superview));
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
    r1 = DYMsg(self, @selector(identityChoiceControl));
    if (!r1) goto label_0x2ed4b4;
    r2 = DYMsg(self, @selector(identityPan));
    if (r2) goto label_0x2ed34c;
    r3 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(dragIdentity:));
    r4 = DYMsg(self, @selector(setIdentityPan:), r3);
    r5 = DYMsg(self, @selector(identityPan));
    r6 = DYMsg(r5, @selector(setMaximumNumberOfTouches:), 1);
    r7 = DYMsg(self, @selector(identityPan));
    r8 = DYMsg(r7, @selector(setCancelsTouchesInView:), 1);
    r9 = DYMsg(self, @selector(identityPan));
    r10 = DYMsg(r9, @selector(setDelegate:), self);
    r11 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(toggleIdentityPin:));
    r12 = DYMsg(self, @selector(setIdentityHold:), r11);
    r13 = DYMsg(self, @selector(identityHold));
    r14 = DYMsg(r13, @selector(setMinimumPressDuration:), r11);
    r15 = DYMsg(self, @selector(identityHold));
    r16 = DYMsg(r15, @selector(setAllowableMovement:), r11);
    r17 = DYMsg(self, @selector(identityHold));
    r18 = DYMsg(r17, @selector(setCancelsTouchesInView:), 1);
    r19 = DYMsg(self, @selector(identityHold));
    r20 = DYMsg(r19, @selector(setDelaysTouchesBegan:), 0);
    r21 = DYMsg(self, @selector(identityHold));
    r22 = DYMsg(r21, @selector(setDelaysTouchesEnded:), 0);
    r23 = DYMsg(self, @selector(identityHold));
    r24 = DYMsg(r23, @selector(setDelegate:), self);

label_0x2ed34c: ;
    r25 = DYMsg(self, @selector(identityPan));
    r26 = DYMsg(r25, @selector(view));
    r27 = DYMsg(self, @selector(identityChoiceControl));
    if (r26 == r27) goto label_0x2ed3bc;
    r28 = DYMsg(self, @selector(identityChoiceControl));
    r29 = DYMsg(self, @selector(identityPan));
    r30 = DYMsg(r28, @selector(addGestureRecognizer:), r29);

label_0x2ed3bc: ;
    r31 = DYMsg(self, @selector(hostView));
    r32 = DYMsg(self, @selector(gestureArenaForRoot:), r31);
    r33 = DYMsg(self, @selector(identityHold));
    r34 = DYMsg(r33, @selector(view));
    if (r34 == r32) goto label_0x2ed46c;
    r35 = DYMsg(self, @selector(identityHold));
    r36 = DYMsg(r35, @selector(view));
    r37 = DYMsg(self, @selector(identityHold));
    r38 = DYMsg(r36, @selector(removeGestureRecognizer:), r37);
    r39 = DYMsg(self, @selector(identityHold));
    r40 = DYMsg(r32, @selector(addGestureRecognizer:), r39);

label_0x2ed46c: ;
    r41 = DYMsg(self, @selector(identityPan));
    r42 = DYMsg(self, @selector(hostView));
    r43 = DYMsg(self, @selector(prioritizeDrag:inRoot:), r41, r42);
    r44 = DYMsg(self, @selector(updateBadgeInteraction));
    return;

label_0x2ed4b4: ;
    return;
}

// [0x2ed4bc..0x2ed5c0]
- (id)badgePositionPrefix {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, tmp13;
    DYVal v30;
    double d0 = 0.0, d12 = 0.0;
    r1 = DYMsg(self, @selector(hostView));
    r2 = DYMsg(r1, @selector(window));
    r3 = DYMsg(r2, @selector(windowScene));
    r4 = DYMsg(r3, @selector(interfaceOrientation));
    if (r4) goto label_0x2ed570;
    r5 = DYMsg(r1, @selector(window));
    if (!r5) goto label_0x2ed550;
    r6 = DYMsg(r1, @selector(window));
    r7 = DYMsg(r6, @selector(bounds));
    goto label_0x2ed558;
    r8 = DYMsg(r1, @selector(bounds));
    r9 = DYCallSDK(CGRectGetWidth, r5, v30);
    r10 = DYCallSDK(CGRectGetHeight, r9, v30);
    r11 = hook_or_fn_0x2f158c(r1, v30);
    r12 = DYCallSDK(CGRectIsNull, r11, v30);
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
    r2 = DYCallSDK(CGRectIsNull, r1, badgeAvailableRectForRoot);
    if (!(r2 & 1)) goto label_0x2ed608;
    r3 = DYMsg(badgeAvailableRectForRoot, @selector(bounds));
    r4 = DYMsg(badgeAvailableRectForRoot, @selector(safeAreaInsets));
    r5 = hook_or_fn_0x2f1710(r4, badgeAvailableRectForRoot);
    goto label_0x2ed610;

label_0x2ed610: ;
    r6 = DYCallSDK(CGRectInset);
    return CGRectMake(d0, d1, d2, d3);

label_0x2ed608: ;
    return (CGRect)DYVal();
}

// [0x2ed628..0x2ed694]
- (BOOL)badgePinned {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(self, @selector(badgePositionPrefix));
    r3 = DYMsg(r2, @selector(stringByAppendingString:), @".pinned");
    r4 = DYMsg(r1, @selector(boolForKey:), r3);
    return r4;
}

// [0x2ed694..0x2ed6dc]
- (id)identityPositionPrefix {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(badgePositionPrefix));
    r2 = DYMsg(r1, @selector(stringByReplacingOccurrencesOfString:withString:), @"liveInfo.", @"liveTools.cardIdentity.");
    return r2;
}

// [0x2ed6dc..0x2ed748]
- (BOOL)identityPinned {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(self, @selector(identityPositionPrefix));
    r3 = DYMsg(r2, @selector(stringByAppendingString:), @".pinned");
    r4 = DYMsg(r1, @selector(boolForKey:), r3);
    return r4;
}

// [0x2ed748..0x2ed8b4]
- (void)updateBadgeInteraction {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v2;
    r1 = DYMsg(self, @selector(badgePinned));
    if (!r1) goto label_0x2ed788;
    r2 = DYMsg(self, @selector(setBadgeDragging:), 0);
    goto label_0x2ed798;

label_0x2ed788: ;

label_0x2ed798: ;
    r3 = DYMsg(self, @selector(badgePan));
    r4 = DYMsg(r3, @selector(setEnabled:), v2);
    r5 = DYMsg(self, @selector(badgeContainer));
    r6 = DYMsg(r5, @selector(setUserInteractionEnabled:), v2);
    r7 = DYMsg(self, @selector(badgeContainer));
    r8 = DYMsg(r7, @selector(setAccessibilityLabel:), @"直播卡片信息，可拖动调整位置");
    r9 = DYMsg(self, @selector(badgeContainer));
    r10 = DYMsg(r9, @selector(setAccessibilityHint:), @"长按固定位置");
    r11 = DYMsg(self, @selector(identityPinned));
    if (!r11) goto label_0x2ed834;
    r12 = DYMsg(self, @selector(setIdentityDragging:), 0);
    goto label_0x2ed83c;

label_0x2ed834: ;

label_0x2ed83c: ;
    r13 = DYMsg(self, @selector(identityPan));
    r14 = DYMsg(r13, @selector(setEnabled:), v2);
    r15 = DYMsg(self, @selector(identityChoiceControl));
    r16 = DYMsg(r15, @selector(setPassesBackgroundTouches:), r11);
    r17 = DYMsg(self, @selector(identityChoiceControl));
    r18 = DYMsg(r17, @selector(setUserInteractionEnabled:), 1);
    r19 = DYMsg(self, @selector(identityChoiceControl));
    r20 = DYMsg(r19, @selector(setAccessibilityHint:), @"选择进入身份；拖动调整位置，长按固定");
    return;
}

// [0x2ed8b4..0x2edbd8]
- (void)updateIdentityChoiceSelection:(BOOL)updateIdentityChoiceSelection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r18, r19;
    DYVal r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, tmp15, tmp16, tmp17;
    DYVal local_0x40, local_0x80, local_0x90;
    DYVal stack_chk_guard, v0, v2, v8;
    r1 = DYMsg(self, @selector(guestIdentityButton));
    if (r1) goto label_0x2ed904;
    r2 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2ed904: ;
    r3 = DYMsg(self, @selector(accountIdentityButton));
    if (r3) goto label_0x2ed934;
    r4 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2ed934: ;
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x80, 2);
    if (r3) goto label_0x2ed95c;
    if (r1) goto label_0x2ed968;
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (!r6) goto label_0x2edbc0;

label_0x2ed9ac: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2ed9c0;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x2ed9c0: ;
    r8 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x2edba8;
    r10 = DYMsg(self, @selector(guestIdentityButton));
    r11 = hook_or_fn_0x191bfc(@"liveTools.cardIdentity.selectedColor", r8);
    r12 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r13 = hook_or_fn_0x192304(r11, r12);
    r14 = hook_or_fn_0x191ba4(@"liveTools.cardIdentity.backgroundOpacity", r12);
    if (self != 1) goto label_0x2edaa4;
    tmp15 = ((@selector(iconOnlyMode) >= 0) ? 0 : ((updateIdentityChoiceSelection + 0xfff0000000000000) < 0x3ff));
    tmp16 = ((@selector(iconOnlyMode) >= 0) ? 0 : ((updateIdentityChoiceSelection - 1) < 4503599627370495));
    tmp17 = ((updateIdentityChoiceSelection <= 0x7ff0000000000000) ? ((updateIdentityChoiceSelection != 0x7ff0000000000000) ? tmp16 : (0 + 1)) : (0 + 1));
    r18 = DYMsg(r13, @selector(colorWithAlphaComponent:), v2);
    goto label_0x2edac4;

label_0x2edaa4: ;
    r19 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));

label_0x2edac4: ;
    r20 = DYMsg(v8[0], @selector(setBackgroundColor:), r19);
    r21 = hook_or_fn_0x191bfc(@"liveTools.cardIdentity.textColor", r19);
    if (!self) goto label_0x2edb04;
    r22 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x2edb18;

label_0x2edb04: ;
    r23 = DYMsg(v0, @selector(labelColor));

label_0x2edb18: ;
    r24 = hook_or_fn_0x192304(r21);
    r25 = DYMsg(v8[0], @selector(setTitleColor:forState:), r24, 0);
    if (!(self & 1)) goto label_0x2edb60;
    r26 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x2edb80;
    r27 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r28 = DYMsg(v8[0], @selector(setTintColor:), r27);
    r29 = DYMsg(v8[0], @selector(setAccessibilityTraits:), r27);
    if ((0 + 1) < r6) goto label_0x2ed9b4;
    r30 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (r30) goto label_0x2ed9ac;
    if (stack_chk_guard != DYVal(UIAccessibilityTraitButton)) goto label_0x2edbd4;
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
    r1 = DYMsg(self, @selector(session));
    r2 = DYMsg(r1, @selector(roomID));
    r3 = DYMsg(self, @selector(guestIdentityButton));
    if (identityChoiceChanged == r3) goto label_0x2edcb8;

label_0x2edc38: ;
    r4 = hook_or_fn_0x2db994(r2, (identityChoiceChanged == r3));
    if (!r4) goto label_0x2edce4;
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (identityChoiceChanged == r3));
    r6 = DYMsg(self, @selector(setCardGuestChoice:), r5);
    r7 = DYMsg(self, @selector(setCardGuestChoiceRoomID:), r2);
    r8 = DYMsg(self, @selector(updateIdentityChoiceSelection:), (identityChoiceChanged == r3));
    r9 = DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(new));
    r10 = DYMsg(r9, @selector(selectionChanged));
    r11 = hook_or_fn_0x192488(((identityChoiceChanged == r3) ? DYVal(@"已选游客身份，轻点卡片进入" ) : DYVal(@"已选当前账号，轻点卡片进入")), (identityChoiceChanged == r3), (identityChoiceChanged == r3));
    goto label_0x2edce4;

label_0x2edcb8: ;
    r12 = hook_or_fn_0x2d44e8();
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x2edcf0;
    r14 = hook_or_fn_0x192488(r12);
    r15 = hook_or_fn_0x2dad14(r2);
    r16 = DYMsg(r9, @selector(updateIdentityChoiceSelection:), r15);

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
    r1 = DYMsg(self, @selector(hostView));
    if (!r1) goto label_0x2ede64;
    r2 = DYMsg(savePositionForContainer, @selector(superview));
    if (r2 == r1) goto label_0x2edd50;
    goto label_0x2ede68;
    r3 = DYMsg(savePositionForContainer, @selector(frame));
    r4 = hook_or_fn_0x2f14ec(r3, v30, savePositionForContainer, prefix);
    if (!r4) goto label_0x2ede64;
    r5 = DYMsg(self, @selector(badgeAvailableRectForRoot:), r1);
    r6 = hook_or_fn_0x2f14ec(r5, v30, r1, prefix);
    if (!r6) goto label_0x2ede64;
    r7 = DYMsg(savePositionForContainer, @selector(bounds));
    r8 = DYMsg(savePositionForContainer, @selector(bounds));
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(savePositionForContainer, @selector(frame));
    r11 = DYMsg(prefix, @selector(stringByAppendingString:), @".x");
    r12 = DYMsg(r9, @selector(setDouble:forKey:), r11, prefix);
    r13 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r14 = DYMsg(savePositionForContainer, @selector(frame));
    r15 = DYMsg(prefix, @selector(stringByAppendingString:), @".y");
    r16 = DYMsg(r13, @selector(setDouble:forKey:), r15, prefix);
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
    r1 = DYMsg(self, @selector(badgeContainer));
    r2 = DYMsg(self, @selector(badgePositionPrefix));
    r3 = DYMsg(self, @selector(savePositionForContainer:prefix:), r1, r2);
    return r3;
}

// [0x2ededc..0x2edf3c]
- (BOOL)identityGesture:(id)identityGesture {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(identityPan));
    if (identityGesture == r1) goto label_0x2edf24;
    r2 = DYMsg(self, @selector(identityHold));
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
    r1 = DYMsg(self, @selector(identityGesture:), gestureRecognizer);
    if (!(r1 & 1)) goto label_0x2edf7c;
    r2 = DYMsg(self, @selector(identityChoiceControl));
    goto label_0x2edf8c;

label_0x2edf7c: ;
    r3 = DYMsg(self, @selector(badgeContainer));
    r4 = DYMsg(self, @selector(active));
    if (!r4) goto label_0x2ee004;
    r5 = DYMsg(self, @selector(retired));
    if ((r5 & 1)) goto label_0x2ee004;
    r6 = DYMsg(self, @selector(hostView));
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x2ee000;
    r8 = DYMsg(r3, @selector(superview));
    r9 = DYMsg(self, @selector(hostView));
    if (r8 != r9) goto label_0x2edff4;
    r10 = DYMsg(r3, @selector(isHidden));
    if (!(r10 & 1)) goto label_0x2ee02c;

label_0x2ee004: ;
    return 0;
    r11 = DYMsg(r3, @selector(alpha));
    if (d8 <= 0.01) goto label_0x2ee004;
    r12 = DYMsg(0, @selector(badgePan));
    if (gestureRecognizer == r12) goto label_0x2ee0c4;
    r13 = DYMsg(0, @selector(identityPan));
    if (gestureRecognizer == r13) goto label_0x2ee0c8;
    r14 = DYMsg(0, @selector(badgeHold));
    if (gestureRecognizer == r14) goto label_0x2ee0e4;
    r15 = DYMsg(0, @selector(identityHold));
    if (gestureRecognizer != r15) goto label_0x2ee004;
    goto label_0x2ee0e8;

label_0x2ee0c8: ;
    if (!r1) goto label_0x2ee0d8;
    r16 = DYMsg(0, @selector(identityPinned));
    goto label_0x2ee0dc;

label_0x2ee0d8: ;
    r17 = DYMsg(v0, @selector(badgePinned));

label_0x2ee0dc: ;
    goto label_0x2ee008;

label_0x2ee0e8: ;
    if (!(r1 & 1)) goto label_0x2ee100;
    r18 = DYMsg(0, @selector(badgeContainer));
    goto label_0x2ee10c;

label_0x2ee100: ;
    r19 = DYMsg(v0, @selector(identityChoiceControl));

label_0x2ee10c: ;
    r20 = DYMsg(v0, @selector(superview));
    r21 = DYMsg(0, @selector(hostView));
    if (r20 != r21) goto label_0x2ee140;
    r22 = DYMsg(v0, @selector(isHidden));
    if (!(r22 & 1)) goto label_0x2ee1bc;
    r23 = DYMsg(r3, @selector(bounds));
    r24 = DYCallSDK(CGRectGetWidth, r23);
    r25 = DYMsg(r3, @selector(bounds));
    r26 = DYCallSDK(CGRectGetHeight, r25);
    r27 = DYMsg(r3, @selector(bounds));
    r28 = DYCallSDK(CGRectInset, r27);
    r29 = DYMsg(shouldReceiveTouch, @selector(locationInView:), r3);
    r30 = DYCallSDK(CGRectContainsPoint, r29, r3);
    goto label_0x2ee008;
    r31 = DYMsg(v0, @selector(bounds));
    r32 = DYMsg(shouldReceiveTouch, @selector(locationInView:), v0);
    r33 = DYCallSDK(CGRectContainsPoint, r32, v0);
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
    r1 = DYMsg(self, @selector(identityGesture:), gestureRecognizerShouldBegin);
    if (!(r1 & 1)) goto label_0x2ee228;
    r2 = DYMsg(self, @selector(identityChoiceControl));
    goto label_0x2ee238;

label_0x2ee228: ;
    r3 = DYMsg(self, @selector(badgeContainer));
    r4 = DYMsg(self, @selector(active));
    if (!r4) goto label_0x2ee31c;
    r5 = DYMsg(self, @selector(retired));
    if ((r5 & 1)) goto label_0x2ee320;
    if (!r3) goto label_0x2ee320;
    r6 = DYMsg(r3, @selector(isHidden));
    if ((r6 & 1)) goto label_0x2ee31c;
    r7 = DYMsg(self, @selector(hostView));
    r8 = DYMsg(r7, @selector(window));
    if (!r8) goto label_0x2ee31c;
    r9 = DYMsg(self, @selector(badgePan));
    if (gestureRecognizerShouldBegin == r9) goto label_0x2ee334;
    r10 = DYMsg(self, @selector(identityPan));
    if (gestureRecognizerShouldBegin == r10) goto label_0x2ee338;
    r11 = DYMsg(self, @selector(hostView));
    r12 = hook_or_fn_0x2f1448(r11);
    r13 = DYMsg(self, @selector(badgeHold));
    if (gestureRecognizerShouldBegin == r13) goto label_0x2ee354;
    r14 = DYMsg(self, @selector(identityHold));
    if (gestureRecognizerShouldBegin == r14) goto label_0x2ee354;
    goto label_0x2ee388;

label_0x2ee31c: ;
    return 0;

label_0x2ee338: ;
    if (!r12) goto label_0x2ee348;
    r15 = DYMsg(0, @selector(identityPinned));
    goto label_0x2ee34c;

label_0x2ee348: ;
    r16 = DYMsg(v0, @selector(badgePinned));

label_0x2ee34c: ;
    goto label_0x2ee320;

label_0x2ee354: ;
    r17 = DYMsg(0, @selector(badgeDragging));
    if ((r17 & 1)) goto label_0x2ee378;
    r18 = DYMsg(0, @selector(identityDragging));
    if ((r18 & 1)) goto label_0x2ee378;
    r19 = DYMsg(r12, @selector(isDragging));
    if (!(r19 & 1)) goto label_0x2ee39c;

label_0x2ee378: ;

label_0x2ee380: ;
    if (gestureRecognizerShouldBegin == r13) goto label_0x2ee390;
    goto label_0x2ee320;

label_0x2ee39c: ;
    r20 = DYMsg(r12, @selector(isDecelerating));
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
    r1 = DYMsg(self, @selector(badgeHold));
    if (gestureRecognizer == r1) goto label_0x2ee404;
    r2 = DYMsg(self, @selector(identityHold));
    if (gestureRecognizer == r2) goto label_0x2ee404;
    goto label_0x2ee470;

label_0x2ee404: ;
    r3 = DYMsg(0, @selector(badgePan));
    if (shouldRecognizeSimultaneouslyWithGestureRecognizer == r3) goto label_0x2ee454;
    r4 = DYMsg(0, @selector(identityPan));
    if (shouldRecognizeSimultaneouslyWithGestureRecognizer == r4) goto label_0x2ee45c;
    r5 = DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, shouldRecognizeSimultaneouslyWithGestureRecognizer, r5);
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
    r1 = DYMsg(self, @selector(badgeHold));
    if (gestureRecognizer == r1) goto label_0x2ee4e8;
    r2 = DYMsg(self, @selector(identityHold));
    if (gestureRecognizer != r2) goto label_0x2ee4f0;
    goto label_0x2ee54c;

label_0x2ee4e8: ;
    if (shouldBeRequiredToFailByGestureRecognizer == gestureRecognizer) goto label_0x2ee548;

label_0x2ee4f0: ;
    r3 = DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, shouldBeRequiredToFailByGestureRecognizer, r3);
    if (gestureRecognizer == r1) goto label_0x2ee510;
    if (!(r4 & 1)) goto label_0x2ee540;
    r5 = DYMsg(shouldBeRequiredToFailByGestureRecognizer, @selector(numberOfTouchesRequired));
    if (r5 != 1) goto label_0x2ee534;
    r6 = DYMsg(shouldBeRequiredToFailByGestureRecognizer, @selector(numberOfTapsRequired));
    if (!r6) goto label_0x2ee564;

label_0x2ee534: ;
    goto label_0x2ee54c;

label_0x2ee540: ;
    goto label_0x2ee550;

label_0x2ee548: ;
    return gestureRecognizer;

label_0x2ee564: ;
    r7 = DYMsg(shouldBeRequiredToFailByGestureRecognizer, @selector(delegate));
    r8 = DYMsg(objc_getClass("DY778PreviewPreviewState"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8);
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
    r1 = DYMsg(self, @selector(identityChoiceControl));
    r2 = DYMsg(self, @selector(identityHold));
    goto label_0x2ee5f8;

label_0x2ee5dc: ;
    r3 = DYMsg(v0, @selector(badgeContainer));
    r4 = DYMsg(self, @selector(badgeHold));
    if (togglePreviewPin != r4) goto label_0x2ee65c;
    r5 = DYMsg(togglePreviewPin, @selector(state));
    if (r5 != 1) goto label_0x2ee65c;
    r6 = DYMsg(self, @selector(active));
    if (!r6) goto label_0x2ee65c;
    r7 = DYMsg(self, @selector(retired));
    if ((r7 & 1)) goto label_0x2ee660;
    if (!r3) goto label_0x2ee660;
    r8 = DYMsg(r3, @selector(isHidden));
    if ((r8 & 1)) goto label_0x2ee660;
    r9 = DYMsg(self, @selector(hostView));
    r10 = DYMsg(r9, @selector(window));
    goto label_0x2ee660;

label_0x2ee65c: ;

label_0x2ee660: ;
    if (!identity) goto label_0x2ee69c;
    if ((1 & 1)) goto label_0x2ee7b0;
    r11 = DYMsg(self, @selector(identityPositionPrefix));
    r12 = DYMsg(self, @selector(identityPinned));
    if (!(r12 & 1)) goto label_0x2ee6c0;

label_0x2ee68c: ;
    goto label_0x2ee6dc;

label_0x2ee69c: ;
    if ((0 & 1)) goto label_0x2ee7b0;
    r13 = DYMsg(self, @selector(badgePositionPrefix));
    r14 = DYMsg(self, @selector(badgePinned));
    if ((r14 & 1)) goto label_0x2ee68c;
    r15 = DYMsg(self, @selector(savePositionForContainer:prefix:), r3, r13);
    if (!r15) goto label_0x2ee7ac;
    r16 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r17 = DYMsg(r13, @selector(stringByAppendingString:), @".pinned");
    r18 = DYMsg(r16, @selector(setBool:forKey:), 1, r17);
    r19 = DYMsg(self, @selector(updateBadgeInteraction));
    r20 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r21 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r22 = DYMsg(r20, @selector(postNotificationName:object:userInfo:), @"DYInsSparkPreferencesChangedNotification", 0, r21);
    r23 = hook_or_fn_0x192894(@"liveCardPosition", @"位置已固定，再次长按可取消", 0, 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2ee7c8;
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
    DYMsg(self, @selector(togglePreviewPin:identity:), toggleBadgePin, 0);
    return;
}

// [0x2ee7d4..0x2ee7dc]
- (void)toggleIdentityPin:(id)toggleIdentityPin {
    DYMsg(self, @selector(togglePreviewPin:identity:), toggleIdentityPin, 1);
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
    r1 = DYMsg(self, @selector(identityPinned));
    if (!(r1 & 1)) goto label_0x2ee838;
    r2 = DYMsg(self, @selector(setIdentityDragging:), 0);
    goto label_0x2ee8b4;

label_0x2ee824: ;
    r3 = DYMsg(v0, @selector(badgePinned));
    if (!(r3 & 1)) goto label_0x2ee838;
    r4 = DYMsg(self, @selector(setBadgeDragging:), 0);
    goto label_0x2ee8b4;

label_0x2ee838: ;
    r5 = DYMsg(self, @selector(hostView));
    if (!(identity & 1)) goto label_0x2ee860;
    r6 = DYMsg(self, @selector(identityChoiceControl));
    goto label_0x2ee86c;

label_0x2ee860: ;
    r7 = DYMsg(v0, @selector(badgeContainer));
    r8 = DYMsg(self, @selector(active));
    if (!r8) goto label_0x2ee8ac;
    r9 = DYMsg(self, @selector(retired));
    if ((r9 & 1)) goto label_0x2ee8ac;
    r10 = DYMsg(r5, @selector(window));
    if (!r10) goto label_0x2ee8a8;
    if (!r7) goto label_0x2ee8a8;
    r11 = DYMsg(r7, @selector(isHidden));
    if (!r11) goto label_0x2ee8d8;

label_0x2ee8b4: ;
    return;

label_0x2ee8d8: ;
    r12 = DYMsg(r7, @selector(superview));
    if (r12 != r5) goto label_0x2ee8ac;
    r13 = DYMsg(self, @selector(badgeAvailableRectForRoot:), r5);
    r14 = hook_or_fn_0x2f14ec(r13, r5);
    if (!r14) goto label_0x2ee8ac;
    r15 = DYMsg(r7, @selector(bounds));
    if (d2 <= 0.0) goto label_0x2ee8ac;
    r16 = DYMsg(r7, @selector(bounds));
    if (d3 <= 0.0) goto label_0x2ee8ac;
    r17 = DYMsg(dragPreview, @selector(state));
    if (r17 != 1) goto label_0x2ee980;
    if (!identity) goto label_0x2ee95c;
    r18 = DYMsg(self, @selector(setIdentityDragging:), 1);
    r19 = DYMsg(r7, @selector(frame));
    r20 = DYMsg(self, @selector(setIdentityDragOrigin:), 1);
    r21 = DYMsg(r5, @selector(bounds));
    r22 = DYMsg(self, @selector(setIdentityDragBounds:), 1);
    goto label_0x2ee97c;

label_0x2ee95c: ;
    r23 = DYMsg(v0, @selector(setBadgeDragging:), v2);
    r24 = DYMsg(r7, @selector(frame));
    r25 = DYMsg(self, @selector(setBadgeDragOrigin:), v2);
    r26 = DYMsg(r5, @selector(bounds));
    r27 = DYMsg(self, @selector(setBadgeDragBounds:), v2);
    r28 = DYMsg(r5, @selector(bringSubviewToFront:), r7);

label_0x2ee980: ;
    if (!identity) goto label_0x2ee990;
    r29 = DYMsg(self, @selector(identityDragBounds));
    goto label_0x2ee994;

label_0x2ee990: ;
    r30 = DYMsg(v0, @selector(badgeDragBounds));
    r31 = DYMsg(r5, @selector(bounds));
    if (d12 == d2) goto label_0x2ee9c4;
    r32 = DYMsg(self, @selector(setIdentityDragging:), 0);
    r33 = DYMsg(self, @selector(setBadgeDragging:), 0);
    r34 = DYMsg(self, @selector(layoutBadgeInView:), r5);
    goto label_0x2ee8ac;

label_0x2ee9c4: ;
    if (!identity) goto label_0x2ee9d4;
    r35 = DYMsg(self, @selector(identityDragOrigin));
    goto label_0x2ee9d8;

label_0x2ee9d4: ;
    r36 = DYMsg(v0, @selector(badgeDragOrigin));

label_0x2ee9d8: ;
    r37 = DYMsg(dragPreview, @selector(translationInView:), r5);
    r38 = DYMsg(r7, @selector(bounds));
    r39 = DYCallSDK(CGRectGetMinX, r38, r5);
    r40 = DYCallSDK(CGRectGetMaxX, r39, r5);
    r41 = DYCallSDK(CGRectGetMinY, r40, r5);
    r42 = DYCallSDK(CGRectGetMaxY, r41, r5);
    if (!(identity & 1)) goto label_0x2eea70;
    r43 = DYMsg(self, @selector(badgeContainer));
    goto label_0x2eea7c;

label_0x2eea70: ;
    r44 = DYMsg(v0, @selector(identityChoiceControl));

label_0x2eea7c: ;
    r45 = DYMsg(v0, @selector(superview));
    if (r45 != r5) goto label_0x2eeb10;
    r46 = DYMsg(v0, @selector(isHidden));
    if ((r46 & 1)) goto label_0x2eeb10;
    r47 = DYMsg(v0, @selector(frame));
    r48 = hook_or_fn_0x2f14ec(r47);
    if (!r48) goto label_0x2eeb10;
    r49 = DYMsg(v0, @selector(frame));
    r50 = DYCallSDK(CGRectInset, r49);
    r51 = DYCallSDK(CGRectIntersectsRect, r50);
    if (!r51) goto label_0x2eeb18;
    r52 = DYMsg(v0, @selector(frame));
    r53 = hook_or_fn_0x2f18e4(r52);
    r54 = hook_or_fn_0x2f14ec(r53);
    if ((r54 & 1)) goto label_0x2eeb18;
    r55 = DYMsg(r7, @selector(frame));
    goto label_0x2eeb18;

label_0x2eeb18: ;
    r56 = DYMsg(r7, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r57 = DYMsg(dragPreview, @selector(state));
    if (r57 != 3) goto label_0x2eeb4c;
    if (!identity) goto label_0x2eeb6c;
    r58 = DYMsg(self, @selector(identityPositionPrefix));
    goto label_0x2eeb78;
    r59 = DYMsg(dragPreview, @selector(state));
    if (r59 == 4) goto label_0x2eeb64;
    r60 = DYMsg(dragPreview, @selector(state));
    if (r60 != 5) goto label_0x2ee8a8;

label_0x2eeb64: ;
    if (identity) goto label_0x2eeb94;
    goto label_0x2eeba4;

label_0x2eeb6c: ;
    r61 = DYMsg(v0, @selector(badgePositionPrefix));

label_0x2eeb78: ;
    r62 = DYMsg(self, @selector(savePositionForContainer:prefix:), r7, v0);
    if (!(identity & 1)) goto label_0x2eeba0;
    r63 = DYMsg(self, @selector(setIdentityDragging:), 0);
    goto label_0x2eebac;

label_0x2eeba0: ;
    r64 = DYMsg(self, @selector(setBadgeDragging:), 0);
    r65 = DYMsg(self, @selector(layoutBadgeInView:), r5);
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
    DYMsg(self, @selector(dragPreview:identity:), dragBadges, 0);
    return;
}

// [0x2eebc0..0x2eebc8]
- (void)dragIdentity:(id)dragIdentity {
    DYMsg(self, @selector(dragPreview:identity:), dragIdentity, 1);
    return;
}

// [0x2eebc8..0x2eed54]
- (CGRect)frameForSize:(CGSize)frameForSize prefix:(id)prefix available:(CGRect)available defaultY:(double)defaultY {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v8;
    double d0 = 0.0, d1 = 0.0, d13 = 0.0, d2 = 0.0;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(frameForSize, @selector(stringByAppendingString:), @".x");
    r3 = DYMsg(r1, @selector(objectForKey:), r2);
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(frameForSize, @selector(stringByAppendingString:), @".y");
    r6 = DYMsg(r4, @selector(objectForKey:), r5);
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r3, r7, r5, prefix);
    if (!(r8 & 1)) goto label_0x2eecdc;
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r6, r9, r5, prefix);
    if (!(r10 & 1)) goto label_0x2eecdc;
    r11 = DYMsg(r3, @selector(doubleValue));
    if (v8 > 9218868437227405311) goto label_0x2eecdc;
    r12 = DYMsg(r6, @selector(doubleValue));
    if (v8 <= 9218868437227405311) goto label_0x2eed3c;

label_0x2eecdc: ;

label_0x2eece4: ;
    r13 = hook_or_fn_0x2f1e44(0);
    r14 = hook_or_fn_0x2f1e44(0);
    return CGRectMake((d1 + (d13 + d0)), d1, d2, 0.5);
    r15 = DYMsg(r3, @selector(doubleValue));
    r16 = DYMsg(r6, @selector(doubleValue));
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
    r1 = DYMsg(g_data_0x88bbb0, @selector(ownsMount:), self);
    if (!(r1 & 1)) goto label_0x2eef28;
    r2 = DYMsg(self, @selector(badgeDragging));
    if ((r2 & 1)) goto label_0x2eef30;
    r3 = DYMsg(self, @selector(identityDragging));
    if ((r3 & 1)) goto label_0x2eef30;
    r4 = DYMsg(self, @selector(badgeAvailableRectForRoot:), layoutBadgeInView);
    r5 = hook_or_fn_0x2f14ec(r4, v30, layoutBadgeInView);
    if (!(r5 & 1)) goto label_0x2eef48;
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(objectForKey:), @"liveInfo.cardAppearance");
    r8 = hook_or_fn_0x2cb85c(&local_0x250, r7, @"liveInfo.cardAppearance");
    r9 = hook_or_fn_0x2f158c(layoutBadgeInView, r7, @"liveInfo.cardAppearance");
    r10 = DYCallSDK(CGRectIsNull, r9, r7, @"liveInfo.cardAppearance");
    r11 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity.quickHide", r7, @"liveInfo.cardAppearance");
    r12 = DYMsg(self, @selector(overlayToggle));
    if (!r11) goto label_0x2eef5c;
    if (!r10) goto label_0x2eef5c;
    if (r12) goto label_0x2eeebc;
    r13 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(toggleCardOverlays:));
    r14 = DYMsg(self, @selector(setOverlayToggle:), r13);
    r15 = DYMsg(self, @selector(overlayToggle));
    r16 = DYMsg(r15, @selector(setNumberOfTapsRequired:), 2);
    r17 = DYMsg(self, @selector(overlayToggle));
    r18 = DYMsg(r17, @selector(setNumberOfTouchesRequired:), 2);
    r19 = DYMsg(self, @selector(overlayToggle));
    r20 = DYMsg(r19, @selector(setCancelsTouchesInView:), 0);

label_0x2eeebc: ;
    r21 = DYMsg(self, @selector(overlayToggle));
    r22 = DYMsg(r21, @selector(setEnabled:), 1);
    r23 = DYMsg(self, @selector(overlayToggle));
    r24 = DYMsg(r23, @selector(view));
    if (r24 == layoutBadgeInView) goto label_0x2eef70;
    r25 = DYMsg(self, @selector(overlayToggle));
    r26 = DYMsg(layoutBadgeInView, @selector(addGestureRecognizer:), r25);
    goto label_0x2eef70;

label_0x2eef28: ;
    r27 = DYMsg(self, @selector(retirePreviewMount));
    if (stack_chk_guard != v8) goto label_0x2ef8ac;
    return;

label_0x2eef48: ;
    r28 = DYMsg(self, @selector(hideBadges));
    r29 = DYMsg(self, @selector(retryInitialLayout));
    goto label_0x2eef30;
    r30 = DYMsg(r25, @selector(setEnabled:), 0);
    r31 = DYMsg(self, @selector(setOverlaysCollapsed:), 0);

label_0x2eef70: ;
    r32 = DYMsg(self, @selector(badge));
    r33 = DYMsg(r32, @selector(setCompact:), v2);
    r34 = DYMsg(self, @selector(durationBadge));
    r35 = DYMsg(r34, @selector(setCompact:), v2);
    if ((r10 & 1)) goto label_0x2eefb4;

label_0x2eefb4: ;
    r36 = DYMsg(self, @selector(badge));
    if (!r36) goto label_0x2eefd8;
    goto label_0x2eeff0;

label_0x2eefd8: ;
    r37 = DYMsg(self, @selector(durationBadge));
    if (!(r37 != 0)) goto label_0x2ef090;
    r38 = DYMsg(self, @selector(badge));
    r39 = DYMsg(self, @selector(durationBadge));
    r40 = hook_or_fn_0x2c9f0c(&local_0x1a8, &local_0x190, r38, r39);
    goto label_0x2ef09c;

label_0x2ef090: ;

label_0x2ef09c: ;
    r41 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity");
    if (!(r41 & 1)) goto label_0x2ef514;
    r42 = DYMsg(self, @selector(session));
    r43 = DYMsg(r42, @selector(roomID));
    r44 = DYMsg(r43, @selector(length));
    if (!r44) goto label_0x2ef520;
    if (d14 < 88) goto label_0x2ef520;
    r45 = DYMsg(self, @selector(identityChoiceControl));
    if (r45) goto label_0x2ef480;
    r46 = DYMsg(DYMsg(objc_getClass("DY778PreviewPassThroughContainer"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(28, d1, d2, d3));
    r47 = DYMsg(r46, @selector(layer));
    r48 = DYMsg(r47, @selector(setCornerRadius:), 15);
    r49 = DYMsg(r46, @selector(layer));
    r50 = DYMsg(r49, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r51 = DYMsg(r46, @selector(layer));
    r52 = DYMsg(r51, @selector(setBorderWidth:), 0.5);
    r53 = DYMsg(objc_getClass("UIColor"), @selector(separatorColor));
    r54 = DYMsg(r53, @selector(colorWithAlphaComponent:), DYVal(kCACornerCurveContinuous));
    r55 = DYMsg(r54, @selector(CGColor));
    r56 = DYMsg(r46, @selector(layer));
    r57 = DYMsg(r56, @selector(setBorderColor:), r55);
    r58 = DYMsg(r46, @selector(setClipsToBounds:), 1);
    r59 = DYMsg(r46, @selector(setAccessibilityLabel:), @"直播卡片进入身份");
    r60 = DYMsg(r46, @selector(setAccessibilityHint:), @"选择游客或账号后，轻点直播卡片进入该直播间");
    r61 = DYMsg(self, @selector(setIdentityChoiceControl:), r46);
    r62 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r63 = DYMsg(self, @selector(setGuestIdentityButton:), r62);
    r64 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r65 = DYMsg(self, @selector(setAccountIdentityButton:), r64);
    r66 = DYMsg(self, @selector(guestIdentityButton));
    r67 = DYMsg(self, @selector(accountIdentityButton));
    r68 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x268, 2);
    r69 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x278, 16);
    if (!r69) goto label_0x2ef39c;

label_0x2ef2d0: ;

label_0x2ef2dc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2ef2f0;
    r70 = DYCallSDK(objc_enumerationMutation, r68);

label_0x2ef2f0: ;
    r71 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r72 = DYMsg(v8[0], @selector(titleLabel));
    r73 = DYMsg(r72, @selector(setFont:), r71);
    r74 = DYMsg(v8[0], @selector(layer));
    r75 = DYMsg(r74, @selector(setCornerRadius:), 12);
    r76 = DYMsg(v8[0], @selector(layer));
    r77 = DYMsg(r76, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r78 = DYMsg(v8[0], @selector(setClipsToBounds:), 1);
    r79 = DYMsg(v8[0], @selector(addTarget:action:forControlEvents:), self, @selector(identityChoiceChanged:), 64);
    r80 = DYMsg(r46, @selector(addSubview:), v8[0]);
    if ((0 + 1) < r69) goto label_0x2ef2dc;
    r81 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x278, 16);
    if (r81) goto label_0x2ef2d0;
    r82 = DYMsg(self, @selector(guestIdentityButton));
    r83 = DYMsg(r82, @selector(setImage:forState:), 0, 0);
    r84 = DYMsg(self, @selector(accountIdentityButton));
    r85 = DYMsg(r84, @selector(setImage:forState:), 0, 0);
    r86 = DYMsg(self, @selector(guestIdentityButton));
    r87 = DYMsg(r86, @selector(setTitle:forState:), @"游客", 0);
    r88 = DYMsg(self, @selector(accountIdentityButton));
    r89 = DYMsg(r88, @selector(setTitle:forState:), @"账号", 0);
    r90 = DYMsg(self, @selector(guestIdentityButton));
    r91 = DYMsg(r90, @selector(setAccessibilityLabel:), @"选择游客身份进入直播间");
    r92 = DYMsg(self, @selector(accountIdentityButton));
    r93 = DYMsg(r92, @selector(setAccessibilityLabel:), @"选择当前账号进入直播间");

label_0x2ef480: ;
    r94 = DYMsg(self, @selector(ensureIdentityGestures));
    r95 = DYMsg(self, @selector(cardGuestChoice));
    if (!r95) goto label_0x2ef558;
    r96 = DYMsg(self, @selector(cardGuestChoiceRoomID));
    r97 = DYMsg(self, @selector(session));
    r98 = DYMsg(r97, @selector(roomID));
    r99 = DYMsg(r96, @selector(isEqualToString:), r98);
    if (!r99) goto label_0x2ef558;
    r100 = DYMsg(self, @selector(cardGuestChoice));
    r101 = DYMsg(r100, @selector(boolValue));
    goto label_0x2ef584;

label_0x2ef514: ;

label_0x2ef520: ;
    r102 = DYMsg(self, @selector(identityChoiceControl));
    r103 = DYMsg(r102, @selector(removeFromSuperview));
    r104 = DYMsg(self, @selector(setIdentityChoiceControl:), 0);
    r105 = DYMsg(self, @selector(setGuestIdentityButton:), 0);
    r106 = DYMsg(self, @selector(setAccountIdentityButton:), 0);
    goto label_0x2ef5ac;

label_0x2ef558: ;
    r107 = DYMsg(self, @selector(session));
    r108 = DYMsg(r107, @selector(roomID));
    r109 = hook_or_fn_0x2dad14(r108);

label_0x2ef584: ;
    r110 = DYMsg(self, @selector(updateIdentityChoiceSelection:), v2);
    if (!(0 & 1)) goto label_0x2ef598;
    goto label_0x2ef5a0;

label_0x2ef5a0: ;

label_0x2ef5ac: ;
    if (!(w24 & 1)) goto label_0x2ef618;
    r111 = DYMsg(self, @selector(badgePositionPrefix));
    r112 = DYMsg(self, @selector(frameForSize:prefix:available:defaultY:), r111, v3, v4, v5);
    goto label_0x2ef62c;

label_0x2ef618: ;

label_0x2ef62c: ;
    if (!(1 & 1)) goto label_0x2ef714;
    r113 = DYMsg(self, @selector(identityPositionPrefix));
    r114 = DYMsg(self, @selector(frameForSize:prefix:available:defaultY:), r113, v3, v4, v5);
    if (!w24) goto label_0x2ef730;
    r115 = DYCallSDK(CGRectInset, r113, r113);
    r116 = DYCallSDK(CGRectIntersectsRect, r115, r113);
    if (!r116) goto label_0x2ef758;
    r117 = DYMsg(self, @selector(identityPinned));
    if (!r117) goto label_0x2ef6d4;
    r118 = DYMsg(self, @selector(badgePinned));
    if (!(r118 & 1)) goto label_0x2ef76c;
    r119 = hook_or_fn_0x2f18e4(r118, r113);
    goto label_0x2ef7ac;

label_0x2ef714: ;
    if (!(w24 & 1)) goto label_0x2ef73c;
    goto label_0x2ef7e4;

label_0x2ef730: ;

label_0x2ef73c: ;
    r120 = DYMsg(self, @selector(badgeContainer));
    goto label_0x2ef7fc;

label_0x2ef758: ;
    goto label_0x2ef7e4;
    r121 = hook_or_fn_0x2f18e4();

label_0x2ef7ac: ;
    r122 = hook_or_fn_0x2f14ec();
    r123 = hook_or_fn_0x2f14ec(r122);
    if (!(r122 & 1)) goto label_0x2ef73c;
    r124 = DYMsg(self, @selector(ensureBadgeContainerInView:), layoutBadgeInView);

label_0x2ef7fc: ;
    r125 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x70);
    r126 = DYMsg(self, @selector(stopLayoutRetry));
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
    r1 = DYMsg(toggleCardOverlays, @selector(state));
    if (r1 != 3) goto label_0x2ef948;
    r2 = DYMsg(self, @selector(active));
    if (!r2) goto label_0x2ef948;
    r3 = DYMsg(self, @selector(retired));
    if ((r3 & 1)) goto label_0x2ef948;
    r4 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity.quickHide", toggleCardOverlays);
    if (!r4) goto label_0x2ef948;
    r5 = DYMsg(g_data_0x88bbb0, @selector(ownsMount:), self);
    if (!r5) goto label_0x2ef948;
    r6 = DYMsg(self, @selector(overlaysCollapsed));
    r7 = DYMsg(self, @selector(setOverlaysCollapsed:), self);
    r8 = DYMsg(self, @selector(hostView));
    r9 = DYMsg(self, @selector(layoutBadgeInView:), r8);
    r10 = DYMsg(self, @selector(overlaysCollapsed));
    hook_or_fn_0x192894(@"liveCardVisibility", ((r10 != 0) ? DYVal(@"已隐藏卡片插件信息，双指双击可恢复" ) : DYVal(@"已显示卡片插件信息")), 0, 0);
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
    r1 = DYMsg(self, @selector(hostView));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(r1, @selector(superview));
    r4 = hook_or_fn_0x2f1714(r3, v30);
    if (!(r4 & 1)) goto label_0x2ef9c4;
    r5 = DYMsg(r1, @selector(superview));
    goto label_0x2ef9cc;
    r6 = DYMsg(r2, @selector(addObject:), r1);
    r7 = DYMsg(@[@"preStreamController", @"currentController", @"viewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r7) goto label_0x2efa84;

label_0x2ef9fc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2efa0c;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"preStreamController", @"currentController", @"viewController"]);

label_0x2efa0c: ;
    r9 = hook_or_fn_0x2f38b4(r1, v8[0]);
    r10 = hook_or_fn_0x2f0e70(r9, v8[0]);
    if (!r10) goto label_0x2efa64;
    r11 = hook_or_fn_0x2f1064(r9, r1);
    if (!r11) goto label_0x2efa64;
    r12 = DYMsg(self, @selector(sourceOwners));
    r13 = DYMsg(r12, @selector(addObject:), r9);
    if ((0 + 1) < r7) goto label_0x2efa00;
    r14 = DYMsg(@[@"preStreamController", @"currentController", @"viewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r14) goto label_0x2ef9fc;

label_0x2efa84: ;
    r15 = DYMsg(self, @selector(controller));
    if (!r15) goto label_0x2efb0c;
    r16 = DYMsg(self, @selector(controller));
    r17 = hook_or_fn_0x2f1064(r16, r1);
    if (!r17) goto label_0x2efb04;
    r18 = DYMsg(self, @selector(controller));
    r19 = DYMsg(r2, @selector(indexOfObjectIdenticalTo:), r18);
    if (r19 != 9223372036854775807) goto label_0x2efb0c;
    r20 = DYMsg(self, @selector(controller));
    r21 = DYMsg(r2, @selector(addObject:), r20);
    goto label_0x2efb08;
    r22 = DYMsg(self, @selector(sourceOwners));
    r23 = DYMsg(r22, @selector(allObjects));
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r24) goto label_0x2efbd4;

label_0x2efb3c: ;
    if ((*DYVal(v8)) == (*9223372036854775807)) goto label_0x2efb4c;
    r25 = DYCallSDK(objc_enumerationMutation, r23);
    r26 = hook_or_fn_0x2f0e70((*DYVal(v8))[0]);
    r27 = hook_or_fn_0x2f5000(r26);
    if (r27 == r1) goto label_0x2efb9c;
    r28 = DYMsg(self, @selector(sourceOwners));
    r29 = DYMsg(r28, @selector(removeObject:), (*DYVal(v8))[0]);
    goto label_0x2efbc0;
    r30 = hook_or_fn_0x2f1064((*DYVal(v8))[0], r1, (*DYVal(v8))[0]);
    if (!r30) goto label_0x2efbc0;
    r31 = DYMsg(r2, @selector(indexOfObjectIdenticalTo:), (*DYVal(v8))[0]);
    if (r31 != 9223372036854775807) goto label_0x2efbc0;
    r32 = DYMsg(r2, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r24) goto label_0x2efb40;
    r33 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r33) goto label_0x2efb3c;
    if (stack_chk_guard != 9223372036854775807) goto label_0x2efbf8;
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
    r1 = DYMsg(self, @selector(active));
    if (!r1) goto label_0x2efc9c;
    r2 = DYMsg(self, @selector(retired));
    if ((r2 & 1)) goto label_0x2efc9c;
    r3 = DYMsg(g_data_0x88bbb0, @selector(ownsMount:), self);
    if (!(r3 & 1)) goto label_0x2efcb0;
    r4 = DYMsg(self, @selector(hostView));
    r5 = DYMsg(r4, @selector(window));
    if (!r5) goto label_0x2efc90;
    r6 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r7 = DYMsg(r6, @selector(applicationState));
    if (!r7) goto label_0x2efd28;

label_0x2efc90: ;
    r8 = DYMsg(self, @selector(pauseForApplicationState));
    if (stack_chk_guard != v8) goto label_0x2f09d4;
    return;

label_0x2efcb0: ;
    r9 = DYMsg(self, @selector(controller));
    r10 = DYMsg(self, @selector(retirePreviewMount));
    r11 = hook_or_fn_0x2f0e70(r9);
    r12 = DYMsg(r11, @selector(window));
    if (!r12) goto label_0x2efd10;
    r13 = hook_or_fn_0x2f0eec(r9, 1);
    r14 = DYMsg(r13, @selector(activate));
    if (stack_chk_guard != v8) goto label_0x2f09d4;
    return;

label_0x2efd28: ;
    r15 = hook_or_fn_0x2f1004();
    r16 = hook_or_fn_0x190cc4(@"liveInfo.cardDuration");
    r17 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity");
    if ((v27 & 1)) goto label_0x2efd5c;
    if ((r17 & 1)) goto label_0x2efd5c;
    r18 = DYMsg(r13, @selector(stopTimer));
    r19 = DYMsg(r13, @selector(clearContent));
    goto label_0x2efc98;

label_0x2efd5c: ;
    if (!(v27 & 1)) goto label_0x2efd6c;
    r20 = DYMsg(r13, @selector(startTimer));
    goto label_0x2efd70;

label_0x2efd6c: ;
    r21 = DYMsg(v0, @selector(stopTimer));

label_0x2efd70: ;
    r22 = DYMsg(r13, @selector(currentSources));
    r23 = DYMsg(r13, @selector(controller));
    r24 = hook_or_fn_0x2f1064(r23, r9);
    if ((r24 & 1)) goto label_0x2efdbc;
    r25 = DYMsg(r22, @selector(firstObject));
    r26 = DYMsg(r13, @selector(setController:), r25);

label_0x2efdbc: ;
    r27 = DYMsg(r13, @selector(controller));
    r28 = hook_or_fn_0x2f10cc(r27, r9);
    if (!(r28 & 1)) goto label_0x2f01e8;
    r29 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x188, 16);
    if (!r29) goto label_0x2efec8;

label_0x2efe0c: ;

label_0x2efe10: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2efe20;
    r30 = DYCallSDK(objc_enumerationMutation, r22);

label_0x2efe20: ;
    r31 = hook_or_fn_0x2f38b4(v8[0], @"roomEntered");
    r32 = DYMsg(r31, @selector(boolValue));
    if ((r32 & 1)) goto label_0x2f0204;
    r33 = hook_or_fn_0x2f38b4(v8[0], @"willEnterLiveRoom");
    r34 = DYMsg(r33, @selector(boolValue));
    if ((r34 & 1)) goto label_0x2f0200;
    r35 = hook_or_fn_0x2f38b4(v8[0], @"viewModel");
    r36 = hook_or_fn_0x2f38b4(r35, @"didEndedLive");
    r37 = DYMsg(r36, @selector(boolValue));
    if ((r37 & 1)) goto label_0x2f0208;
    if ((0 + 1) < r29) goto label_0x2efe10;
    r38 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x188, 16);
    if (r38) goto label_0x2efe0c;

label_0x2efec8: ;
    r39 = DYMsg(r13, @selector(statusLabel));
    r40 = hook_or_fn_0x2f57dc(r39, r9);
    if ((r40 & 1)) goto label_0x2eff0c;
    r41 = hook_or_fn_0x2f1360(r9, 0);
    r42 = DYMsg(r13, @selector(setStatusLabel:), r41);

label_0x2eff0c: ;
    r43 = DYMsg(r13, @selector(statusLabel));
    r44 = hook_or_fn_0x2f3f94(r22, r43, &local_0xb8);
    r45 = DYMsg(r40, @selector(length));
    if (!r45) goto label_0x2f0218;
    r46 = DYMsg(r13, @selector(session));
    r47 = DYMsg(r46, @selector(roomID));
    r48 = DYMsg(r47, @selector(isEqualToString:), r40);
    if ((r48 & 1)) goto label_0x2effa8;
    r49 = DYMsg(r13, @selector(clearContent));
    r50 = DYMsg(r13, @selector(session));
    r51 = DYMsg(r50, @selector(bindRoomID:), r40);

label_0x2effa8: ;
    r52 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r53 = DYMsg(r52, @selector(timeIntervalSince1970));
    if (!(r16 & 1)) goto label_0x2f0050;
    r54 = DYMsg(r13, @selector(session));
    r55 = DYMsg(r54, @selector(roomStart));
    if (d10 != 0.0) goto label_0x2f0050;
    r56 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x108, 16);
    if (!r56) goto label_0x2f004c;

label_0x2f000c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2f001c;
    r57 = DYCallSDK(objc_enumerationMutation, r44);
    r58 = hook_or_fn_0x2f4b2c((*DYVal(v8))[0], r40);
    if (d0 != 0.0) goto label_0x2f004c;
    if ((0 + 1) < r56) goto label_0x2f0010;
    r59 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x108, 16);
    if (r59) goto label_0x2f000c;

label_0x2f0050: ;
    r60 = DYMsg(r13, @selector(session));
    r61 = hook_or_fn_0x2f44f8(r44);
    r62 = DYMsg(r60, @selector(observeModelCount:start:), r61, v3);
    if (!(w27 & 1)) goto label_0x2f0090;
    r63 = DYMsg(r13, @selector(requestViewerCountForRoomID:), r40);

label_0x2f0090: ;
    r64 = DYMsg(r13, @selector(session));
    r65 = DYMsg(r64, @selector(viewerCount));
    if (!(r16 & 1)) goto label_0x2f0228;
    r66 = DYMsg(r13, @selector(session));
    r67 = DYMsg(r66, @selector(roomStart));
    r68 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r69 = DYMsg(r68, @selector(timeIntervalSince1970));
    tmp70 = (((0 + 1) != 0x7ff0000000000000) ? ((v8 != 0) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    if (!(((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) & 1)) goto label_0x2f03a8;

label_0x2f0150: ;
    if (v9 < 0) goto label_0x2f0234;
    if (d1 > v8[0x400]) goto label_0x2f0234;
    r71 = DYCallSDK(snprintf, (v29 - 0xc8), 40, "%02llu:%02llu:%02llu");
    if (!0xfff0000000000000) goto label_0x2f0238;
    r72 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), (v29 - 0xc8));
    goto label_0x2f023c;
    r73 = DYMsg(r13, @selector(setStableAt:), (v29 - 0xc8));
    r74 = DYMsg(r13, @selector(hideBadges));
    r75 = DYMsg(r13, @selector(stopLayoutRetry));
    goto label_0x2f06a4;
    r76 = DYMsg(r13, @selector(clearContent));
    goto label_0x2f06a4;
    r77 = DYMsg(r13, @selector(hideBadges));
    r78 = DYMsg(r13, @selector(retryInitialLayout));
    goto label_0x2f0698;

label_0x2f0228: ;
    goto label_0x2f0248;

label_0x2f0238: ;

label_0x2f023c: ;

label_0x2f0248: ;
    if (!(w27 & 1)) goto label_0x2f02c4;
    r79 = DYMsg(0, @selector(length));
    if (r65 != 0) goto label_0x2f02cc;
    if (((r79 != 0) & 1)) goto label_0x2f02cc;
    r80 = DYMsg(r13, @selector(badge));
    r81 = DYMsg(r80, @selector(removeFromSuperview));
    r82 = DYMsg(r13, @selector(setBadge:), 0);
    r83 = DYMsg(r13, @selector(durationBadge));
    r84 = DYMsg(r83, @selector(removeFromSuperview));
    r85 = DYMsg(r13, @selector(setDurationBadge:), 0);
    r86 = DYMsg(r13, @selector(badgeContainer));
    r87 = DYMsg(r86, @selector(setHidden:), 1);

label_0x2f02c4: ;
    r88 = DYMsg(r9, @selector(bounds));
    r89 = DYMsg(r9, @selector(window));
    r90 = DYMsg(r9, @selector(convertRect:toView:), r89, v3);
    r91 = hook_or_fn_0x2f1448(r9, r89);
    r92 = DYMsg(r13, @selector(badgeHold));
    r93 = DYMsg(r92, @selector(numberOfTouches));
    if (r93 != 1) goto label_0x2f0350;
    r94 = DYMsg(r13, @selector(badgeHold));
    r95 = DYMsg(r94, @selector(state));
    if (r95 != 5) goto label_0x2f03cc;

label_0x2f0354: ;
    r96 = DYMsg(r13, @selector(identityHold));
    r97 = DYMsg(r96, @selector(numberOfTouches));
    if (r97 != 1) goto label_0x2f03a0;
    r98 = DYMsg(r13, @selector(identityHold));
    r99 = DYMsg(r98, @selector(state));
    if (r99 != 5) goto label_0x2f0418;
    goto label_0x2f043c;

label_0x2f03a0: ;
    goto label_0x2f0450;

label_0x2f03a8: ;
    if (d8 <= 1e+17) goto label_0x2f05c0;
    goto label_0x2f0804;

label_0x2f03cc: ;
    r100 = DYMsg(r13, @selector(badgeHold));
    r101 = DYMsg(r100, @selector(state));
    if (r101 == 4) goto label_0x2f0354;
    goto label_0x2f0454;

label_0x2f0418: ;
    r102 = DYMsg(r13, @selector(identityHold));
    r103 = DYMsg(r102, @selector(state));

label_0x2f0454: ;
    r104 = DYMsg(r91, @selector(isDragging));
    if ((r104 & 1)) goto label_0x2f046c;
    r105 = DYMsg(r91, @selector(isDecelerating));
    if (!(r105 & 1)) goto label_0x2f0474;

label_0x2f046c: ;
    goto label_0x2f05f0;

label_0x2f0474: ;
    r106 = DYMsg(r91, @selector(isTracking));
    if ((v8 & 1)) goto label_0x2f04ac;
    r107 = DYMsg(r13, @selector(badgeDragging));
    if ((r107 & 1)) goto label_0x2f04ac;
    r108 = DYMsg(r13, @selector(identityDragging));
    if (!r108) goto label_0x2f085c;
    if (!r9) goto label_0x2f05b8;

label_0x2f04c4: ;
    r109 = DYMsg(objc_getClass("UIWindow"), @selector(class));
    r110 = DYCallSDK(objc_opt_isKindOfClass, r9, r109);
    if ((r110 & 1)) goto label_0x2f05b8;
    r111 = DYMsg(r9, @selector(layer));
    r112 = DYMsg(r111, @selector(presentationLayer));
    if (!r112) goto label_0x2f0598;
    r113 = DYMsg(r112, @selector(frame));
    r114 = DYMsg(r9, @selector(layer));
    r115 = DYMsg(r114, @selector(frame));
    if (v8 > 9218868437227405311) goto label_0x2f05dc;
    if (v8 > 0x7ff0000000000000) goto label_0x2f05dc;
    r116 = DYMsg(r9, @selector(superview));
    if (r116) goto label_0x2f04c4;

label_0x2f05b8: ;
    goto label_0x2f05e4;

label_0x2f05c0: ;
    if (d8 <= 1e+14) goto label_0x2f07f0;
    goto label_0x2f0804;

label_0x2f05f0: ;
    r117 = DYCallSDK(CACurrentMediaTime);
    r118 = hook_or_fn_0x2f14ec(r117);
    if ((1 & 1)) goto label_0x2f0660;
    if (!r118) goto label_0x2f0660;
    r119 = DYMsg(r13, @selector(stableAt));
    if (d0 == 0.0) goto label_0x2f0660;
    r120 = DYMsg(r13, @selector(stableRect));
    r121 = DYCallSDK(CGRectEqualToRect, r120);
    if (!r121) goto label_0x2f0660;
    r122 = DYMsg(r13, @selector(stableInsets));
    r123 = DYMsg(r9, @selector(safeAreaInsets));
    if (d9 == d1) goto label_0x2f06ac;

label_0x2f0660: ;
    r124 = DYMsg(r13, @selector(setStableRect:), v2);
    r125 = DYMsg(r9, @selector(safeAreaInsets));
    r126 = DYMsg(r13, @selector(setStableInsets:), v2);
    r127 = DYMsg(r13, @selector(setStableAt:), v2);
    r128 = DYMsg(r13, @selector(hideBadges));
    r129 = DYMsg(r13, @selector(retryInitialLayout));
    goto label_0x2efc98;

label_0x2f06ac: ;
    r130 = DYMsg(r13, @selector(stableAt));
    if ((d12 - d0) > 0.25) goto label_0x2f0680;
    r131 = DYMsg(r13, @selector(badge));
    if (((r65 == 0) ? DYVal(0 ) : DYVal(0)) != 1) goto label_0x2f0868;
    if (r131) goto label_0x2f072c;
    r132 = DYMsg(DYMsg(objc_getClass("DY778LiveCapsule"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d12 - d0), 0.25, d2, d3));
    r133 = DYMsg(r13, @selector(setBadge:), r132);
    r134 = DYMsg(r13, @selector(badge));
    r135 = DYMsg(r134, @selector(setHidden:), 1);
    r136 = DYMsg(r13, @selector(ensureBadgeContainerInView:), r9);
    r137 = DYMsg(r13, @selector(badge));
    r138 = DYMsg(r137, @selector(superview));
    r139 = DYMsg(r13, @selector(badgeContainer));
    if (r138 == r139) goto label_0x2f07b0;
    r140 = DYMsg(r13, @selector(badgeContainer));
    r141 = DYMsg(r13, @selector(badge));
    r142 = DYMsg(r140, @selector(addSubview:), r141);
    r143 = hook_or_fn_0x2f158c(r9, r141);
    r144 = DYCallSDK(CGRectIsNull, r143, r141);
    r145 = DYMsg(r65, @selector(longLongValue));
    if (r15 != 2) goto label_0x2f087c;
    if (!(r144 & 1)) goto label_0x2f087c;
    r146 = DYMsg(objc_getClass("DY778PreviewFormatter"), @selector(preciseViewerCount:), r145);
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
    r147 = DYMsg(v0, @selector(removeFromSuperview));
    r148 = DYMsg(r13, @selector(setBadge:), 0);
    goto label_0x2f08ac;

label_0x2f087c: ;
    r149 = DYMsg(1, @selector(formatViewerCount:), v2);
    r150 = DYMsg(r13, @selector(badge));
    r151 = DYMsg(r150, @selector(setViewerCountString:), r149);

label_0x2f08ac: ;
    if (!(0 & 1)) goto label_0x2f09a4;
    r152 = DYMsg(0, @selector(length));
    if (!r152) goto label_0x2f09a4;
    r153 = DYMsg(r13, @selector(durationBadge));
    if (r153) goto label_0x2f0900;
    r154 = DYMsg(DYMsg(objc_getClass("DY778LiveCapsule"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r155 = DYMsg(r13, @selector(setDurationBadge:), r154);
    r156 = DYMsg(r13, @selector(durationBadge));
    r157 = DYMsg(r156, @selector(setHidden:), 1);
    r158 = DYMsg(r13, @selector(ensureBadgeContainerInView:), r9);
    r159 = DYMsg(r13, @selector(durationBadge));
    r160 = DYMsg(r159, @selector(superview));
    r161 = DYMsg(r13, @selector(badgeContainer));
    if (r160 == r161) goto label_0x2f0984;
    r162 = DYMsg(r13, @selector(badgeContainer));
    r163 = DYMsg(r13, @selector(durationBadge));
    r164 = DYMsg(r162, @selector(addSubview:), r163);

label_0x2f0984: ;
    r165 = DYMsg(r13, @selector(durationBadge));
    r166 = DYMsg(r165, @selector(setElapsedString:), 0);
    goto label_0x2f09c4;

label_0x2f09a4: ;
    r167 = DYMsg(r13, @selector(durationBadge));
    r168 = DYMsg(r167, @selector(removeFromSuperview));
    r169 = DYMsg(r13, @selector(setDurationBadge:), 0);
    r170 = DYMsg(r13, @selector(layoutBadgeInView:), r9);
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


@end
