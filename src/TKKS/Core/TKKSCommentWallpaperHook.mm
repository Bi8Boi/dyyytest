// ============================================================================
//  TKKSCommentWallpaperHook.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSCommentWallpaperHook : NSObject
//  Layout    : Binary Class @ 0x880bb0 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 1 methods, 3 helper/hook funcs
//  Class Refs: AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController, AWEListKitMagicCollectionView, TKKSConfig, TKKSRuntime, _TtC33AWECommentPanelContainerSwiftImpl35CommentContainerInnerViewController
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x07f73c..0x07f76c]
DYVal hook_or_fn_0x07f73c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07f758;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07f758: ;
    r1 = hook_or_fn_0x07f888(arg1);
    return arg1;
}

// [0x07f76c..0x07f7a0]
DYVal hook_or_fn_0x07f76c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07f78c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07f78c: ;
    r1 = hook_or_fn_0x07f888(arg1);
    return arg1;
}

// [0x07f7a0..0x07f888]
DYVal hook_or_fn_0x07f7a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07f7c4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07f7c4: ;
    r1 = [(id)arg1 window];
    if (!r1) goto label_0x07f87c;
    r2 = [(id)arg1 superview];
    if (!r2) goto label_0x07f878;

label_0x07f7f8: ;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, r2, g_data_0x88b280);
    if (r3) goto label_0x07f830;
    r4 = [(id)r2 superview];
    if (!r4) goto label_0x07f878;
    goto label_0x07f7f8;

label_0x07f830: ;
    r5 = [(id)v0 imageView];
    r6 = [(id)r5 superview];
    if (r6 != r4) goto label_0x07f874;
    r7 = [(id)v0 clearBackgroundOfView:arg1];
    r8 = [(id)v0 clearCoversInView:arg1 panel:r4 depth:10];

label_0x07f87c: ;
    return arg1;

label_0x07f874: ;
label_0x07f878: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSCommentWallpaperHook

@implementation TKKSCommentWallpaperHook

// [0x07f54c..0x07f73c]
+ (void)installHooks {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x30, local_0x50, local_0x80, local_0xa0;
    DYVal v0, v29;
    if ((g_data_0x88bdda & 1)) goto label_0x07f6cc;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 hasCustomWallpaperForSlot:8];
    if (!(r2 & 1)) goto label_0x07f6bc;
    g_data_0x88bdda = 1;
    if (DY_SDK_CALL(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController")) goto label_0x07f5bc;
    if (!DY_SDK_CALL(NSClassFromString, @"_TtC33AWECommentPanelContainerSwiftImpl35CommentContainerInnerViewController")) goto label_0x07f6cc;

label_0x07f5bc: ;
    r3 = [TKKSRuntime hookInstanceMethod:v0 selector:@selector(viewDidLayoutSubviews) withBlock:&local_0xa0];
    *((v29 - 0x70) + 0x18) = r3;
    r4 = [TKKSRuntime hookInstanceMethod:v0 selector:@selector(viewDidAppear:) withBlock:&local_0x50];
    *(&local_0x80 + 0x18) = r4;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEListKitMagicCollectionView")) goto label_0x07f6b0;
    r5 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEListKitMagicCollectionView") selector:@selector(layoutSubviews) withBlock:&local_0x0];
    *(&local_0x30 + 0x18) = r5;
    r6 = __Block_object_dispose(&local_0x30, 8, DY_SDK_CALL(NSClassFromString, @"AWEListKitMagicCollectionView"), @selector(layoutSubviews));
    r7 = __Block_object_dispose(&local_0x80, 8, DY_SDK_CALL(NSClassFromString, @"AWEListKitMagicCollectionView"), @selector(layoutSubviews));
    r8 = __Block_object_dispose((v29 - 0x70), 8, DY_SDK_CALL(NSClassFromString, @"AWEListKitMagicCollectionView"), @selector(layoutSubviews));
    goto label_0x07f6cc;

label_0x07f6bc: ;
    if (g_data_0x88cfc0 != -1) goto label_0x07f6e8;

label_0x07f6cc: ;
    return;

label_0x07f6e8: ;
    DY_SDK_CALL(dispatch_once, 0x88cfc0, __global_block_0x07f974);
    return;
    r9 = __Block_object_dispose(&local_0x30, 8);
    goto label_0x07f728;
    goto label_0x07f724;

label_0x07f724: ;
    r10 = __Block_object_dispose(&local_0x80, 8);
    goto label_0x07f734;
    r11 = __Block_object_dispose((v29 - 0x70), 8);
    r12 = __Unwind_Resume(r10, 8);

label_0x07f6b0: ;
label_0x07f728: ;
label_0x07f734: ;
    return;
}

@end
