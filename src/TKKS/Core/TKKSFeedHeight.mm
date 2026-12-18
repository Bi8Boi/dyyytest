// ============================================================================
//  TKKSFeedHeight.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSFeedHeight : NSObject
//  Layout    : Binary Class @ 0x880c00 | Instance Size: 96 bytes
//  Members   : 6 ivars, 6 properties, 16 methods, 3 helper/hook funcs
//  Class Refs: AWEAwemeDetailTableViewController, AWEFeedContainerViewController, AWEProfilePostDetailContainerViewController, AWESearchVideoFeedTableViewController, NSNotificationCenter, NSOperationQueue, TKKSCommentWallpaper, TKKSCommentWallpaperHook (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x07f888..0x07f974] // Refs: TKKSCommentWallpaper, TKKSConfig
DYVal hook_or_fn_0x07f888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b288, arg2, arg3);
    if (!r1) goto label_0x07f8f8;

label_0x07f8c0: ;
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = DYCallSDK(objc_setAssociatedObject, r2, g_data_0x88b280, r1, 1);
    r4 = DYMsg(r1, @selector(refresh));
    return arg0;
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(arg0, @selector(viewIfLoaded));
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x07f96c;
    r8 = DYMsg(r5, @selector(hasCustomWallpaperForSlot:), 8);
    if (!(r8 & 1)) goto label_0x07f8e8;
    r9 = DYMsg(objc_getClass("TKKSCommentWallpaper"), @selector(new));
    r10 = DYMsg(r9, @selector(setController:), arg0);
    r11 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b288, r9, 1);
    goto label_0x07f8c0;
    goto label_0x07f8e8;

label_0x07f8e8: ;
label_0x07f8f8: ;
label_0x07f96c: ;
    return (DYVal)DYVal();
}

// [0x07f974..0x07f9dc] // GlobalBlock struct @ 0x73c348 | Refs: NSNotificationCenter, NSOperationQueue
DYVal __global_block_invoke_0x07f974(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r3 = DYMsg(r1, @selector(addObserverForName:object:queue:usingBlock:), @"TKKSConfigDidChangeNotification", 0, r2, __global_block_0x07f9dc);
    return r1;
}

// [0x07f9dc..0x07fa20] // GlobalBlock struct @ 0x73c368 | Refs: TKKSCommentWallpaperHook, TKKSConfig
DYVal __global_block_invoke_0x07f9dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(hasCustomWallpaperForSlot:), 8);
    if (!r2) goto label_0x07fa18;
    return DYMsg(objc_getClass("TKKSCommentWallpaperHook"), @selector(installHooks));

label_0x07fa18: ;
    return v0;
}

#pragma mark - @implementation TKKSFeedHeight

@implementation TKKSFeedHeight

// [0x07fa20..0x07fa74]
- (id)init {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSFeedHeight")), @selector(init));
    if (!r1) goto label_0x07fa68;
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(r2, @selector(addObserver:selector:name:object:), r1, @selector(changed:), @"TKKSConfigDidChangeNotification", 0);

label_0x07fa68: ;
    return r1;
}

// [0x07fa74..0x07fa78]
- (void)changed:(id)changed {
    DYMsg(self, @selector(update));
    return;
}

// [0x07fa78..0x07ff14]
- (void)update {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57;
    DYVal local_0x20;
    DYVal v2, v30, v8, v9;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(view));
    if (!r1) goto label_0x07fd78;
    r2 = DYMsg(r1, @selector(superview));
    r3 = DYMsg(r1, @selector(transform));
    r4 = DYCallSDK(CGAffineTransformIsIdentity, &local_0x20, v30);
    if (!r4) goto label_0x07fd74;
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(homeVideoFullScreen));
    if ((r6 & 1)) goto label_0x07faf8;
    r7 = DYMsg(self, @selector(adjusted));
    if (!r7) goto label_0x07fd70;
    r8 = DYMsg(r1, @selector(frame));
    r9 = DYMsg(self, @selector(adjusted));
    if (!r9) goto label_0x07fb70;
    r10 = DYMsg(self, @selector(parent));
    if (r2 == r10) goto label_0x07fb38;
    goto label_0x07fb70;

label_0x07fb38: ;
    r11 = DYMsg(self, @selector(appliedFrame));
    r12 = DYCallSDK(CGRectEqualToRect, r11);
    if (!r12) goto label_0x07fb70;
    r13 = DYMsg(self, @selector(nativeFrame));

label_0x07fb70: ;
    r14 = DYMsg(r1, @selector(window));
    if (((r14 == 0) ? DYVal(0 ) : DYVal(r6)) != 1) goto label_0x07fc9c;
    if (!r2) goto label_0x07fc9c;
    r15 = DYMsg(r14, @selector(bounds));
    r16 = DYCallSDK(CGRectGetHeight, r15);
    r17 = DYMsg(r14, @selector(bounds));
    r18 = DYCallSDK(CGRectGetWidth, r17);
    if (d15 <= d0) goto label_0x07fc9c;
    r19 = DYCallSDK(CGRectGetWidth, r18);
    r20 = DYMsg(r14, @selector(bounds));
    r21 = DYCallSDK(CGRectGetWidth, r20);
    if (d0 <= 3) goto label_0x07fc9c;
    r22 = DYCallSDK(CGRectGetMinX, r21);
    if (d0 > 2) goto label_0x07fc9c;
    r23 = DYCallSDK(CGRectGetMinY, r22);
    if (d0 > 2) goto label_0x07fc9c;
    if (!r1) goto label_0x07fc94;

label_0x07fc38: ;
    r24 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r1, r24);
    if (!(r25 & 1)) goto label_0x07fc78;
    r26 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"AWEAwemeDetailTableViewController"));
    if ((r26 & 1)) goto label_0x07fc94;
    r27 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"AWESearchVideoFeedTableViewController"));
    if ((r27 & 1)) goto label_0x07fc94;
    r28 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"AWEProfilePostDetailContainerViewController"));
    if ((r28 & 1)) goto label_0x07fc94;
    r29 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"AWEFeedContainerViewController"));
    if ((r29 & 1)) goto label_0x07fdd8;

label_0x07fc78: ;
    r30 = DYMsg(r1, @selector(nextResponder));
    if (r30) goto label_0x07fc38;

label_0x07fc94: ;
    r31 = DYCallSDK(CGRectEqualToRect, r30);
    r32 = DYMsg(self, @selector(setAdjusted:), v2);
    r33 = DYMsg(self, @selector(setParent:), r2);
    r34 = DYMsg(self, @selector(setNativeFrame:), r2);
    r35 = DYMsg(self, @selector(setAppliedFrame:), r2);
    r36 = DYCallSDK(CGRectEqualToRect, r35, r2);
    if ((r36 & 1)) goto label_0x07fd6c;
    r37 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r1, r37, r2);
    if (!(r38 & 1)) goto label_0x07fd60;
    r39 = DYCallSDK(CGRectGetHeight, r1, r37, r2);
    r40 = DYMsg(r1, @selector(contentOffset));
    r41 = DYMsg(r1, @selector(isPagingEnabled));
    if (!r41) goto label_0x07fd4c;
    r42 = DYMsg(r1, @selector(isDragging));
    if (!(r42 & 1)) goto label_0x07fd84;

label_0x07fd4c: ;
    r43 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    goto label_0x07fd6c;

label_0x07fd60: ;
    r44 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    return;
    r45 = DYMsg(r1, @selector(isDecelerating));
    if ((r45 & 1)) goto label_0x07fd4c;
    if (d11 <= 0.0) goto label_0x07fd4c;
    r46 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if (d9 <= 1) goto label_0x07fd58;
    r47 = DYMsg(r1, @selector(contentSize));
    if ((d15 + (d15 * d11)) hi (d1 + 1)) goto label_0x07fd58;
    r48 = DYMsg(r1, @selector(setContentOffset:), v2);
    goto label_0x07fd58;
    r49 = DYMsg(objc_getClass("TKKSTabBarHook"), @selector(nativeBarHeightForHome:), r30);
    r50 = DYMsg(r2, @selector(bounds));
    r51 = DYCallSDK(CGRectGetHeight, r50, r30);
    r52 = DYCallSDK(CGRectGetMinY, r51, r30);
    r53 = DYCallSDK(CGRectGetHeight, r52, r30);
    if (d1 > 32) goto label_0x07fe30;
    if (d1 <= 140) goto label_0x07fe40;
    r54 = DYMsg(r14, @selector(safeAreaInsets));

label_0x07fe40: ;
    r55 = DYMsg(r14, @selector(bounds));
    r56 = DYCallSDK(CGRectGetHeight, r55);
    if (0.75 <= (d0 * 0.75)) goto label_0x07fc94;
    r57 = DYMsg(self, @selector(player));
    if (v9 > 9218868437227405311) goto label_0x07fc94;
    if (((v8 > 9218868437227405311) & 1)) goto label_0x07fc94;
    if (d11 > (0.75 * 0.65)) goto label_0x07fc94;
    if (d3 > 140) goto label_0x07fc94;
    if ((((v8 > 9218868437227405311) > 9218868437227405311) & 1)) goto label_0x07fc94;
    if (((d2 <= 2) ? DYVal(0 ) : DYVal(r57)) != 1) goto label_0x07fc98;
    if ((0.75 - d11) > 2) goto label_0x07fc94;
    goto label_0x07fc98;

label_0x07faf8: ;
label_0x07fc98: ;
label_0x07fc9c: ;
label_0x07fd58: ;
label_0x07fd6c: ;
label_0x07fd70: ;
label_0x07fd74: ;
label_0x07fd78: ;
label_0x07fd84: ;
label_0x07fdd8: ;
label_0x07fe30: ;
    return;
}

// [0x07ff14..0x07ff28]
- (id)view {
    return self->_view;
}

// [0x07ff28..0x07ff2c]
- (void)setView:(id)view {
    self->_view = view;
    return;
}

// [0x07ff2c..0x07ff40]
- (id)parent {
    return self->_parent;
}

// [0x07ff40..0x07ff44]
- (void)setParent:(id)parent {
    self->_parent = parent;
    return;
}

// [0x07ff44..0x07ff48]
- (CGRect)nativeFrame {
    return self->_nativeFrame;
}

// [0x07ff48..0x07ff4c]
- (void)setNativeFrame:(CGRect)nativeFrame {
    self->_nativeFrame = nativeFrame;
    return;
}

// [0x07ff4c..0x07ff58]
- (CGRect)appliedFrame {
    return self->_appliedFrame;
}

// [0x07ff58..0x07ff64]
- (void)setAppliedFrame:(CGRect)appliedFrame {
    self->_appliedFrame = appliedFrame;
    return;
}

// [0x07ff64..0x07ff68]
- (BOOL)adjusted {
    return self->_adjusted;
}

// [0x07ff68..0x07ff6c]
- (void)setAdjusted:(BOOL)adjusted {
    self->_adjusted = adjusted;
    return;
}

// [0x07ff6c..0x07ff70]
- (BOOL)player {
    return self->_player;
}

// [0x07ff70..0x07ff74]
- (void)setPlayer:(BOOL)player {
    self->_player = player;
    return;
}


@end
