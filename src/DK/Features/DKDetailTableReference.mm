// ============================================================================
//  DKDetailTableReference.mm
//  Subsystem : DK / Features
//  Hierarchy : DKDetailTableReference : NSObject
//  Layout    : Binary Class @ 0x8801b0 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 3 methods, 48 helper/hook funcs
//  Pref Keys : DYInsCommentGlass, DYInsVideoFullscreen, DYInsVideoFullscreenCommentScale
//  Class Refs: AWEDPlayerViewController_Merge, AWEFeedDataSafeTableView, AWEPlayInteractionViewController, AWEStoryContainerCollectionView, BDMultiContentContainer.ImageContentView, NSMutableArray, NSNumber, NSThread (+3 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x01eec4..0x01ef1c]
DYVal hook_or_fn_0x01eec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdc0, arg2, arg3);
    if (!r1) goto label_0x01ef0c;
    r2 = hook_or_fn_0x01f000(r1, 0x88bdc0, arg2, arg3);
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdc0, 0, 1);
    r4 = [(id)g_data_0x88c990 removeObject:arg0];
    return arg0;

label_0x01ef0c: ;
    return (DYVal)DYVal();
}

// [0x01ef1c..0x01f000] // Refs: UIImageView
DYVal hook_or_fn_0x01ef1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x01efe4;
    if (arg1 hi 4) goto label_0x01efe4;
    r2 = [UIImageView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x01ef80;
    r4 = [(id)arg0 image];
    if (!r4) goto label_0x01ef80;
    goto label_0x01efe4;
    r5 = [(id)arg0 subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x01efd4;

label_0x01ef9c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x01efac;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x01ef1c((*v8)[0], (arg1 + 1));
    if (r8) goto label_0x01efe0;
    if ((0 + 1) < r6) goto label_0x01efa0;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x01ef9c;
    goto label_0x01efe4;
    if ((*stack_chk_guard) != (*v8)) goto label_0x01effc;
    return r5;

label_0x01effc: ;

label_0x01ef80: ;
label_0x01efa0: ;
label_0x01efac: ;
label_0x01efd4: ;
label_0x01efe0: ;
label_0x01efe4: ;
    return (DYVal)DYVal();
}

// [0x01f000..0x01f070]
DYVal hook_or_fn_0x01f000(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg0 imageView];
    r2 = [(id)r1 contentMode];
    if (r2 != 1) goto label_0x01f05c;
    r3 = [(id)arg0 imageMode];
    r4 = [(id)arg0 imageView];
    r5 = [(id)r4 setContentMode:r3];
    r6 = [(id)arg0 setImageView:0];
    return arg0;

label_0x01f05c: ;
    return (DYVal)DYVal();
}

// [0x01f070..0x01f08c] // GlobalBlock struct @ 0x739a58 | Refs: BDMultiContentContainer.ImageContentView
DYVal __global_block_invoke_0x01f070(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88c9f0 = DY_SDK_CALL(NSClassFromString, @"BDMultiContentContainer.ImageContentView");
    return DY_SDK_CALL(NSClassFromString, @"BDMultiContentContainer.ImageContentView");
}

// [0x01f08c..0x01f0b0] // GlobalBlock struct @ 0x739a38 | Refs: AWEStoryContainerCollectionView
DYVal __global_block_invoke_0x01f08c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88c9e0 = DY_SDK_CALL(NSClassFromString, @"AWEStoryContainerCollectionView");
    return DY_SDK_CALL(NSClassFromString, @"AWEStoryContainerCollectionView");
}

// [0x01f0b0..0x01f160] // GlobalBlock struct @ 0x739a18 | Refs: NSMutableArray
DYVal __global_block_invoke_0x01f0b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSMutableArray array];
    r2 = [@[@"BDMultiContentContainer.ImageContentView", @"BDMultiContentContainer.LivePhotoContentView", @"BDMultiContentContainer.VideoContentView"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x01f134;

label_0x01f0fc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x01f10c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@"BDMultiContentContainer.ImageContentView", @"BDMultiContentContainer.LivePhotoContentView", @"BDMultiContentContainer.VideoContentView"]);
    if (!DY_SDK_CALL(NSClassFromString, (*v8)[0])) goto label_0x01f120;
    r4 = [(id)r1 addObject:NSClassFromString((*v8)[0])];
    if ((0 + 1) < r2) goto label_0x01f100;
    r5 = [@[@"BDMultiContentContainer.ImageContentView", @"BDMultiContentContainer.LivePhotoContentView", @"BDMultiContentContainer.VideoContentView"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x01f0fc;
    r6 = [(id)r1 copy];
    g_data_0x88c9d0 = r6;
    if ((*stack_chk_guard) != g_data_0x88c9d0) goto label_0x01f15c;
    return r1;

label_0x01f15c: ;

label_0x01f100: ;
label_0x01f10c: ;
label_0x01f120: ;
label_0x01f134: ;
    return (DYVal)DYVal();
}

// [0x01f3d0..0x01f44c] // Refs: NSThread
DYVal hook_or_fn_0x01f3d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = (g_data_0x88ca20)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x020708(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x01f440;
    r3 = [NSThread isMainThread];
    if (!r3) goto label_0x01f440;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdc1, arg2, arg3);
    r5 = [(id)r4 table];
    r6 = hook_or_fn_0x01f9a0(r5, 0, arg2, arg3);

label_0x01f440: ;
    return v0;
}

// [0x01f44c..0x01f4fc]
DYVal hook_or_fn_0x01f44c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v30;
    r1 = hook_or_fn_0x020708(arg2, arg1, arg2, v30);
    if (!(r1 & 1)) goto label_0x01f4d8;
    r2 = [(id)arg0 tableView];
    r3 = [(id)arg0 pageInfo];
    r4 = [(id)r3 tmp_containerVC];
    r5 = hook_or_fn_0x01f810(r4, r2, arg2, v30);
    r6 = (g_data_0x88ca30)(arg0, arg1, arg2, v30);
    r7 = hook_or_fn_0x01f940(r2, 0x891fa8, arg2, v30);
    goto label_0x01f4ec;

label_0x01f4d8: ;
    r8 = (g_data_0x88ca30)(arg0, arg1, arg2);
    return arg2;

label_0x01f4ec: ;
    return (DYVal)DYVal();
}

// [0x01f4fc..0x01f54c]
DYVal hook_or_fn_0x01f4fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88ca40)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x020708(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x01f544;
    r3 = [(id)arg0 tableView];
    r4 = hook_or_fn_0x01f810(arg0, r3, arg2, arg3);
    return r3;

label_0x01f544: ;
    return v0;
}

// [0x01f54c..0x01f5c4]
DYVal hook_or_fn_0x01f54c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x01f584;
    r2 = [(id)arg0 tableView];
    r3 = hook_or_fn_0x01f810(arg0, r2, arg2, arg3);

label_0x01f584: ;
    return (g_data_0x88ca48)(arg0, arg1);
    r4 = hook_or_fn_0x020708(arg0, arg1);
    if (!r4) goto label_0x01f5bc;
    r5 = [(id)arg0 tableView];
    r6 = hook_or_fn_0x01f810(arg0, r5);
    return r5;

label_0x01f5bc: ;
    return v0;
}

// [0x01f5c4..0x01f64c]
DYVal hook_or_fn_0x01f5c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x01f62c;
    r2 = [(id)arg0 tableView];
    r3 = hook_or_fn_0x01f810(arg0, r2, arg2, arg3);
    r4 = (g_data_0x88ca50)(arg0, arg1, arg2, arg3);
    r5 = hook_or_fn_0x01f940(r2, 0x891f78, arg2, arg3);
    return r2;

label_0x01f62c: ;
    return (g_data_0x88ca50)(arg0, arg1, g_data_0x88ca50);
}

// [0x01f64c..0x01f6d4]
DYVal hook_or_fn_0x01f64c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x01f6b4;
    r2 = [(id)arg0 tableView];
    r3 = hook_or_fn_0x01f810(arg0, r2, arg2, arg3);
    r4 = (g_data_0x88ca58)(arg0, arg1, arg2, arg3);
    r5 = hook_or_fn_0x01f940(r2, 0x891f88, arg2, arg3);
    return r2;

label_0x01f6b4: ;
    return (g_data_0x88ca58)(arg0, arg1, arg2, g_data_0x88ca58);
}

// [0x01f6d4..0x01f748]
DYVal hook_or_fn_0x01f6d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x020708(arg3, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x01f724;
    r2 = hook_or_fn_0x01f810(arg0, arg2, arg2, arg3);
    r3 = (g_data_0x88ca60)(arg0, arg1, arg2, arg3);
    r4 = hook_or_fn_0x01f940(arg2, 0x891f98, arg2, arg3);
    goto label_0x01f734;

label_0x01f724: ;
    r5 = (g_data_0x88ca60)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x01f734: ;
    return (DYVal)DYVal();
}

// [0x01f748..0x01f794]
DYVal hook_or_fn_0x01f748(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x01f780;
    r2 = [(id)arg0 tableView];
    r3 = hook_or_fn_0x01f810(arg0, r2, arg2, arg3);

label_0x01f780: ;
    return (g_data_0x88ca68)(arg0, arg1, arg2, g_data_0x88ca68);
}

// [0x01f794..0x01f810]
DYVal hook_or_fn_0x01f794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x01f7cc;
    r2 = [(id)arg0 tableView];
    r3 = hook_or_fn_0x01f810(arg0, r2, arg2, arg3);

label_0x01f7cc: ;
    r4 = (g_data_0x88ca70)(arg0, arg1, arg2);
    r5 = hook_or_fn_0x020708(r4, arg1, arg2);
    if (!r5) goto label_0x01f808;
    r6 = [(id)arg0 tableView];
    r7 = hook_or_fn_0x01f810(arg0, r6, arg2);
    return r6;

label_0x01f808: ;
    return v0;
}

// [0x01f810..0x01f940] // Refs: DKDetailTableReference, NSThread
DYVal hook_or_fn_0x01f810(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = hook_or_fn_0x020708(arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x01f930;
    if (!arg1) goto label_0x01f8fc;
    if (!g_data_0x88ca10) goto label_0x01f8fc;
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x01f8fc;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(liveCardLayoutController), arg2, arg3);
    if (!(r3 & 1)) goto label_0x01f8fc;
    r4 = [(id)arg0 liveCardLayoutController];
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, @selector(dataLayer), arg2, arg3);
    if (!(r5 & 1)) goto label_0x01f8f8;
    r6 = [(id)r4 dataLayer];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, g_data_0x88ca10, arg2, arg3);
    if (!(r7 & 1)) goto label_0x01f8f4;
    r8 = DY_SDK_CALL(objc_getAssociatedObject, r6, 0x88bdc1, arg2, arg3);
    if (r8) goto label_0x01f8e8;
    r9 = [DKDetailTableReference new];
    r10 = DY_SDK_CALL(objc_setAssociatedObject, r6, 0x88bdc1, r9, 1);
    r11 = [(id)r9 setTable:arg1];
    g_data_0x88ca00 = (g_data_0x88ca00 + 1);
    r12 = hook_or_fn_0x020520(arg0, arg1, arg1, 1);
    if (!r12) goto label_0x01f930;
    g_data_0x88ca08 = (g_data_0x88ca08 + 1);
    return arg0;

label_0x01f8e8: ;
label_0x01f8f4: ;
label_0x01f8f8: ;
label_0x01f8fc: ;
label_0x01f930: ;
    return (DYVal)DYVal();
}

// [0x01f940..0x01f9a0] // Refs: NSThread
DYVal hook_or_fn_0x01f940(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d0 = 0.0;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x01f98c;
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x01f98c;
    *arg1 = ((*arg1) + 1);
    r3 = hook_or_fn_0x01f9a0(arg0, 1, arg2, arg3);
    if (d0 <= 0.5) goto label_0x01f990;
    *(arg1 + 0x8) = (arg1[0x8] + 1);
    goto label_0x01f990;

label_0x01f98c: ;
    return arg0;

label_0x01f990: ;
    return (DYVal)DYVal();
}

// [0x01f9a0..0x01fa68]
DYVal hook_or_fn_0x01f9a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v30, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x0200e0(arg0, arg1, v30, arg3);
    r2 = [(id)arg0 bounds];
    r3 = DY_SDK_CALL(CGRectGetHeight, arg0, arg1, v30, arg3);
    if (v8 > 9218868437227405311) goto label_0x01fa4c;
    if (!r1) goto label_0x01fa4c;
    if (d8 ls 0.0) goto label_0x01fa4c;
    if (!(v8 < 0x7ff0000000000000)) goto label_0x01fa4c;
    r4 = [(id)r1 doubleValue];
    if (d9 ls (d0 + 0.5)) goto label_0x01fa4c;
    r5 = [(id)r1 doubleValue];
    if ((d0 + 0.5) <= 0.5) goto label_0x01fa48;
    if (!arg1) goto label_0x01fa4c;
    if ((d0 + 0.5) > 0.5) goto label_0x01fa4c;

label_0x01fa48: ;
    return v30;

label_0x01fa4c: ;
    return (DYVal)DYVal();
}

// [0x01fb98..0x01fc74]
DYVal hook_or_fn_0x01fb98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [(id)g_data_0x88ca78 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x01fc54;

label_0x01fbe0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x01fbf0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x0200e0((*v8)[0]);
    if (!r4) goto label_0x01fc3c;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, (*v8)[0], 0x88bdc2, 0, 1);
    r6 = DY_SDK_CALL(objc_setAssociatedObject, (*v8)[0], 0x88bdc3, 0, 1);
    r7 = [(*v8)[0] frame];
    r8 = [(id)r4 doubleValue];
    r9 = [(*v8)[0] setFrame:CGRectMake(d0, d1, d2, d3)];
    if ((0 + 1) < r2) goto label_0x01fbe4;
    r10 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x01fbe0;
    r11 = [(id)g_data_0x88ca78 removeAllObjects];
    if ((*stack_chk_guard) != (*v8)) goto label_0x01fc70;
    return r11;

label_0x01fc70: ;

label_0x01fbe4: ;
label_0x01fbf0: ;
label_0x01fc3c: ;
label_0x01fc54: ;
    return (DYVal)DYVal();
}

// [0x01fc74..0x01fcbc]
DYVal hook_or_fn_0x01fc74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v30;
    r1 = hook_or_fn_0x020378(arg0, arg1, v30, arg3);
    r2 = DY_SDK_CALL(CGRectIsNull, r1, arg1, v30, arg3);
    if ((r2 & 1)) goto label_0x01fca4;
    g_data_0x88ca90 = (g_data_0x88ca90 + 1);

label_0x01fca4: ;
    return (g_data_0x88cab0)(arg0, arg1, g_data_0x88cab0);
}

// [0x01fcbc..0x01fd04]
DYVal hook_or_fn_0x01fcbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v30;
    r1 = hook_or_fn_0x020378(arg0, arg1, v30, arg3);
    r2 = DY_SDK_CALL(CGRectIsNull, r1, arg1, v30, arg3);
    if ((r2 & 1)) goto label_0x01fcec;
    g_data_0x88ca90 = (g_data_0x88ca90 + 1);

label_0x01fcec: ;
    return (g_data_0x88cac0)(arg0, arg1, g_data_0x88cac0);
}

// [0x01fd04..0x01fd8c]
DYVal hook_or_fn_0x01fd04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x01fd44;
    r2 = [(id)arg0 tableView];
    r3 = hook_or_fn_0x020318(r2, 0x891fd8, arg2, arg3);

label_0x01fd44: ;
    return (g_data_0x88cad0)(arg0, arg1);
    r4 = hook_or_fn_0x020708(arg0, arg1);
    if (!r4) goto label_0x01fd84;
    r5 = [(id)arg0 tableView];
    r6 = hook_or_fn_0x020318(r5, 0x891fb8);
    return r5;

label_0x01fd84: ;
    return v0;
}

// [0x01fd8c..0x01fe14]
DYVal hook_or_fn_0x01fd8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x01fdcc;
    r2 = [(id)arg0 tableView];
    r3 = hook_or_fn_0x020318(r2, 0x891fe8, arg2, arg3);

label_0x01fdcc: ;
    return (g_data_0x88cae0)(arg0, arg1);
    r4 = hook_or_fn_0x020708(arg0, arg1);
    if (!r4) goto label_0x01fe0c;
    r5 = [(id)arg0 tableView];
    r6 = hook_or_fn_0x020318(r5, 0x891fc8);
    return r5;

label_0x01fe0c: ;
    return v0;
}

// [0x01fe14..0x020054]
DYVal hook_or_fn_0x01fe14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal v30;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = (g_data_0x88caf0)(arg0, arg1, v30, arg3);
    r2 = [(id)arg0 viewIfLoaded];
    if (!r2) goto label_0x01ffc8;
    r3 = hook_or_fn_0x020708(r2, arg1, v30, arg3);
    if (!r3) goto label_0x01fef4;
    r4 = hook_or_fn_0x45a55c(r3, arg1, v30, arg3);
    if (!r4) goto label_0x01fef4;
    r5 = hook_or_fn_0x4509b4(r4, arg1, v30, arg3);
    if ((r5 & 1)) goto label_0x01fef4;
    r6 = [(id)r2 superview];
    if (!r6) goto label_0x01fef4;
    r7 = hook_or_fn_0x020054(r2, arg1, v30, arg3);
    if (!r7) goto label_0x01fef4;
    r8 = [(id)r2 superview];
    r9 = [(id)r8 bounds];
    r10 = DY_SDK_CALL(CGRectGetHeight, r9, arg1, v30, arg3);
    r11 = [(id)r2 window];
    if (!r11) goto label_0x01ffd4;
    r12 = [(id)r2 window];
    r13 = [(id)r12 safeAreaInsets];
    goto label_0x01ffdc;
    r14 = hook_or_fn_0x020708(r2, arg1, v30, arg3);
    if (!(r14 & 1)) goto label_0x01ffc4;
    r15 = hook_or_fn_0x020054(r2, arg1, v30, arg3);
    r16 = hook_or_fn_0x0200e0(r15, arg1, v30, arg3);
    r17 = [(id)r16 doubleValue];
    if (d8 ls 0.0) goto label_0x01ffc8;
    r18 = [(id)r2 frame];
    r19 = hook_or_fn_0x020208(r2, arg1, v30, arg3);
    r20 = DY_SDK_CALL(CGRectGetHeight, r19, arg1, v30, arg3);
    r21 = DY_SDK_CALL(CGRectGetMinY, r20, arg1, v30, arg3);
    if (16 hi 0.5) goto label_0x01ff8c;
    if ((((r19 == 0) ? (16 ls (d8 + 0.5)) : (16 ls 0.5)) & 1)) goto label_0x01ffc8;
    r22 = DY_SDK_CALL(CGRectGetMinX, r21, arg1, v30, arg3);
    r23 = DY_SDK_CALL(CGRectGetWidth, r22, arg1, v30, arg3);
    r24 = [(id)r2 setFrame:CGRectMake(16, 0.0, d2, d3)];
    g_data_0x88ca88 = (g_data_0x88ca88 + 1);
    goto label_0x01ffc8;

label_0x01ffc8: ;
    return r2;

label_0x01ffd4: ;
    r25 = hook_or_fn_0x44d0c8(((r19 == 0) ? (16 ls (d8 + 0.5)) : (16 ls 0.5)));
    if (d9 <= 300) goto label_0x01ffc8;
    r26 = [(id)r2 frame];
    r27 = DY_SDK_CALL(CGRectGetMinY, r26);
    if ((d9 - 34) > 0.5) goto label_0x02002c;
    r28 = [(id)r2 frame];
    r29 = DY_SDK_CALL(CGRectGetHeight, r28);
    if ((d9 - 34) <= 0.5) goto label_0x01ffc8;
    r30 = [(id)r2 frame];
    r31 = DY_SDK_CALL(CGRectGetMinX, r30);
    r32 = [(id)r2 frame];
    r33 = DY_SDK_CALL(CGRectGetWidth, r32);
    r34 = [(id)r2 setFrame:CGRectMake((d9 - 34), 0.0, d2, d3)];
    goto label_0x01ffc8;

label_0x01fef4: ;
label_0x01ff8c: ;
label_0x01ffc4: ;
label_0x01ffdc: ;
label_0x02002c: ;
    return (DYVal)DYVal();
}

// [0x020054..0x0200e0]
DYVal hook_or_fn_0x020054(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x0202a8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x0200bc;
    r2 = [(id)arg0 superview];

label_0x020088: ;
    if (!r2) goto label_0x0200cc;
    if (0 hi 7) goto label_0x0200cc;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r1);
    if ((r3 & 1)) goto label_0x0200c4;
    r4 = [(id)r2 superview];
    goto label_0x020088;

label_0x0200bc: ;
    goto label_0x0200d0;
    return r4;

label_0x0200c4: ;
label_0x0200cc: ;
label_0x0200d0: ;
    return (DYVal)DYVal();
}

// [0x0200e0..0x020208] // Refs: NSNumber, UIDevice
DYVal hook_or_fn_0x0200e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdc2, arg2, arg3);
    if (!r1) goto label_0x0201ec;
    r2 = UIDevice.currentDevice;
    r3 = [(id)r2 userInterfaceIdiom];
    if (r3 != 1) goto label_0x0201ec;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdc3, arg2, arg3);
    r5 = [(id)arg0 superview];
    if (!r5) goto label_0x020184;
    r6 = [(id)arg0 superview];
    goto label_0x020188;

label_0x020184: ;
    r7 = [(id)arg0 bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7);
    if (!r5) goto label_0x02019c;
    r9 = [(id)r4 doubleValue];
    if (!r4) goto label_0x0201e8;
    if (v8 >= -1) goto label_0x0201e8;
    r10 = [NSNumber numberWithDouble:(d8 - d0)];
    goto label_0x0201f4;
    return r1;

label_0x020188: ;
label_0x02019c: ;
label_0x0201e8: ;
label_0x0201ec: ;
label_0x0201f4: ;
    return (DYVal)DYVal();
}

// [0x020208..0x0202a8] // Refs: UIDevice
DYVal hook_or_fn_0x020208(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = UIDevice.currentDevice;
    r2 = [(id)r1 userInterfaceIdiom];
    if (r2 != 1) goto label_0x020254;
    r3 = hook_or_fn_0x020734(r1, arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x02025c;
    goto label_0x020298;

label_0x020254: ;
    goto label_0x020298;

label_0x02025c: ;
    r4 = [(id)arg0 nextResponder];
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, @selector(isCommentVCShowing));
    if (!(r5 & 1)) goto label_0x020290;
    r6 = [(id)r4 isCommentVCShowing];
    goto label_0x020294;

label_0x020290: ;
    return 0;

label_0x020294: ;
label_0x020298: ;
    return (DYVal)DYVal();
}

// [0x0202a8..0x0202f4]
DYVal hook_or_fn_0x0202a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88caa0 != -1) goto label_0x0202dc;

label_0x0202c4: ;
    return g_data_0x88ca98;

label_0x0202dc: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88caa0, __global_block_0x0202f4);
    goto label_0x0202c4;
    return (DYVal)DYVal();
}

// [0x0202f4..0x020318] // GlobalBlock struct @ 0x739a78 | Refs: AWEFeedDataSafeTableView
DYVal __global_block_invoke_0x0202f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88ca98 = DY_SDK_CALL(NSClassFromString, @"AWEFeedDataSafeTableView");
    return DY_SDK_CALL(NSClassFromString, @"AWEFeedDataSafeTableView");
}

// [0x020318..0x020378]
DYVal hook_or_fn_0x020318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    *arg1 = ((*arg1) + 1);
    if (!arg0) goto label_0x02036c;
    r1 = [(id)arg0 frame];
    r2 = hook_or_fn_0x020378(arg0, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGRectIsNull, r2, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x02036c;
    r4 = [(id)arg0 setFrame:CGRectMake(d0, d1, d2, d3)];
    g_data_0x88b910 = (g_data_0x88b910 + 1);
    *(arg1 + 0x8) = (arg1[0x8] + 1);

label_0x02036c: ;
    return arg0;
}

// [0x020378..0x0203d4]
DYVal hook_or_fn_0x020378(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg0 superview];
    r2 = [(id)r1 bounds];
    r3 = DY_SDK_CALL(CGRectGetHeight, r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x0203d4(arg0, arg1, arg2, arg3);
    return r1;
}

// [0x0203d4..0x020520] // Refs: NSNumber, UIDevice
DYVal hook_or_fn_0x0203d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30, v9;
    double d12 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x020708(arg0, v30, arg2, arg3);
    if (!(r1 & 1)) goto label_0x0204ec;
    r2 = DY_SDK_CALL(CGRectGetHeight, r1, v30, arg2, arg3);
    if (v9 > 9218868437227405311) goto label_0x020500;
    if (d8 ls 0.0) goto label_0x020500;
    if (((v9 > 9218868437227405311) & 1)) goto label_0x020500;
    if (d12 > (d8 + -0.5)) goto label_0x020500;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdc2, arg2, arg3);
    if (r3) goto label_0x02050c;
    r4 = [NSNumber numberWithDouble:(d8 + -0.5)];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdc2, r4, 1);
    r6 = [(id)g_data_0x88ca78 addObject:arg0];
    r7 = UIDevice.currentDevice;
    r8 = [(id)r7 userInterfaceIdiom];
    if (r8 != 1) goto label_0x02050c;
    r9 = [NSNumber numberWithDouble:(d8 - d12)];
    r10 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdc3, r9, 1);
    goto label_0x02050c;

label_0x0204ec: ;
    r11 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdc2, 0, 1);
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdc3, 0, 1);
    return arg0;

label_0x020500: ;
label_0x02050c: ;
    return (DYVal)DYVal();
}

// [0x020520..0x0206b0] // Refs: NSThread
DYVal hook_or_fn_0x020520(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x020708(arg1, arg1, v30, arg3);
    if (!r1) goto label_0x0205a4;
    r2 = [NSThread isMainThread];
    if (!arg1) goto label_0x020650;
    if (!r2) goto label_0x020650;
    r3 = hook_or_fn_0x0202a8(r2, arg1, v30, arg3);
    r4 = [(id)arg0 viewIfLoaded];
    if (!r3) goto label_0x0205ac;
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r3, v30, arg3);
    if (!(r5 & 1)) goto label_0x02064c;
    if (!r4) goto label_0x02064c;
    r6 = [(id)arg1 window];
    if (!r6) goto label_0x0205b4;
    goto label_0x0205cc;

label_0x0205a4: ;
    goto label_0x020650;

label_0x0205ac: ;
    goto label_0x02064c;

label_0x0205b4: ;
    r7 = [(id)r4 window];
    if (!r7) goto label_0x0205d8;
    r8 = [(id)r7 windowLevel];
    if (d0 != (*UIWindowLevelNormal)) goto label_0x020644;

label_0x0205d8: ;
    r9 = [(id)arg1 superview];
    if (!r9) goto label_0x0205fc;
    r10 = [(id)arg1 isDescendantOfView:r4];
    if (!r10) goto label_0x020644;

label_0x0205fc: ;
    r11 = [(id)arg1 transform];
    r12 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0x0);
    if (!r12) goto label_0x020644;
    r13 = [(id)arg1 superview];
    if (!r13) goto label_0x020670;
    r14 = [(id)arg1 superview];
    r15 = [(id)r14 bounds];
    r16 = DY_SDK_CALL(CGRectGetHeight, r15);
    goto label_0x02067c;

label_0x020644: ;
    return 0;
    r17 = [(id)r4 bounds];
    r18 = DY_SDK_CALL(CGRectGetHeight, r17, v30);
    r19 = [(id)arg1 frame];
    r20 = hook_or_fn_0x0203d4(arg1, v30);
    r21 = DY_SDK_CALL(CGRectIsNull, r20, v30);
    if ((r21 & 1)) goto label_0x0206a8;
    r22 = [(id)arg1 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0206a8: ;
    goto label_0x020648;

label_0x0205cc: ;
label_0x020648: ;
label_0x02064c: ;
label_0x020650: ;
label_0x020670: ;
label_0x02067c: ;
    return (DYVal)DYVal();
}

// [0x020708..0x020734] // Keys: DYInsVideoFullscreen
DYVal hook_or_fn_0x020708(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DKPrefBool(@"DYInsVideoFullscreen", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x02072c;
    return 1;

label_0x02072c: ;
    return hook_or_fn_0x45f088();
}

// [0x020734..0x020768] // Keys: DYInsCommentGlass
DYVal hook_or_fn_0x020734(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x020fc8(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x02075c;
    r2 = hook_or_fn_0x02b0e4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x02075c;
    return DKPrefBool(@"DYInsCommentGlass", arg1, arg2, arg3);

label_0x02075c: ;
    return 0;
}

// [0x020768..0x020790]
DYVal hook_or_fn_0x020768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88b918 != -1) goto label_0x02077c;
    return arg0;

label_0x02077c: ;
    return DY_SDK_CALL(dispatch_once, 0x88b918, __global_block_0x0208ac);
}

// [0x020790..0x0207e0] // GlobalBlock struct @ 0x739ad8 | Keys: DYInsVideoFullscreenCommentScale
DYVal __global_block_invoke_0x020790(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsVideoFullscreenCommentScale", @"全屏打开评论区行为", @[@"保持视频全屏", @"评论区允许缩放"], arg3);
    r2 = hook_or_fn_0x4c30b8(r1, @"全屏打开评论区行为", @[@"保持视频全屏", @"评论区允许缩放"], arg3);
    return r1;
}

// [0x0207e0..0x020844] // GlobalBlock struct @ 0x739a98 | Keys: DYInsVideoFullscreen
DYVal __global_block_invoke_0x0207e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKMakeSwitchSettingItem(@"DYInsVideoFullscreen", @"全屏播放", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x020844, 0, arg3);
    r3 = hook_or_fn_0x4c31dc(r2, __global_block_0x020844, 0, arg3);
    return r1;
}

// [0x020844..0x0208ac] // GlobalBlock struct @ 0x739ab8
DYVal __global_block_invoke_0x020844(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x020864;
    r2 = hook_or_fn_0x020734(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x020868;

label_0x020864: ;
    r3 = hook_or_fn_0x020768();

label_0x020868: ;
    r4 = hook_or_fn_0x014f74();
    r5 = hook_or_fn_0x015a80(r4);
    r6 = hook_or_fn_0x35c4d0(r5);
    r7 = hook_or_fn_0x01e0a0(r6);
    r8 = hook_or_fn_0x01e470(r7);
    r9 = hook_or_fn_0x4b5278(r8);
    r10 = hook_or_fn_0x020708(r9);
    if (!(r10 & 1)) goto label_0x020890;

label_0x020888: ;
    return v0;

label_0x020894: ;
    if (0 >= g_data_0x88caf8) goto label_0x020888;
    return ((0x891d38 + (0 << 3))[0x300])();
    goto label_0x020894;

label_0x020890: ;
    return (DYVal)DYVal();
}

// [0x0208ac..0x0208f0] // GlobalBlock struct @ 0x739b18 | Refs: UIView
DYVal __global_block_invoke_0x0208ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DY_SDK_CALL(class_getSuperclass, DY_SDK_CALL(objc_getClass, "UIView"), arg1, arg2, arg3);
    return DYins_GatedHookMethod("DKVideoGeometry", DY_SDK_CALL(objc_getClass, "UIView"), @selector(setFrame:), &hook_or_fn_0x0208f0);
}

// [0x0208f0..0x020f7c]
DYVal hook_or_fn_0x0208f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70;
    DYVal v30;
    double d0 = 0.0, d11 = 0.0, d12 = 0.0;
    r1 = [(id)arg0 nextResponder];
    if (!r1) goto label_0x020e84;
    r2 = hook_or_fn_0x020f7c(r1, arg1, v30, arg3);
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x0209d8;
    r4 = hook_or_fn_0x020fc8(r3, r2, v30, arg3);
    if (!r4) goto label_0x020b64;
    r5 = [(id)arg0 superview];
    if (!r5) goto label_0x020b64;
    r6 = [(id)arg0 superview];
    r7 = [(id)r6 bounds];
    r8 = DY_SDK_CALL(CGRectGetWidth, r7, r2, v30, arg3);
    r9 = [(id)arg0 superview];
    r10 = [(id)r9 bounds];
    r11 = DY_SDK_CALL(CGRectGetHeight, r10, r2, v30, arg3);
    if (d12 <= 300) goto label_0x020ae4;
    r12 = DY_SDK_CALL(CGRectGetHeight, r9, r2, v30, arg3);
    if (300 <= 20) goto label_0x020ae4;
    r13 = DY_SDK_CALL(CGRectGetHeight, r12, r2, v30, arg3);
    if (300 <= (d12 * 0.9)) goto label_0x020ae4;
    goto label_0x020b30;

label_0x0209d8: ;
    if (g_data_0x88cb30 != -1) goto label_0x020f64;

label_0x0209e8: ;
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, g_data_0x88cb28);
    if (!(r14 & 1)) goto label_0x020ab0;
    r15 = hook_or_fn_0x020708(arg0, g_data_0x88cb28);
    if (!(r15 & 1)) goto label_0x020b20;
    r16 = hook_or_fn_0x020054(arg0, g_data_0x88cb28);
    if (!r16) goto label_0x020f48;
    r17 = hook_or_fn_0x45a55c(r16, g_data_0x88cb28);
    if (!r17) goto label_0x020bdc;
    r18 = hook_or_fn_0x4509b4(r17, g_data_0x88cb28);
    if ((r18 & 1)) goto label_0x020bdc;
    r19 = [(id)arg0 superview];
    if (!r19) goto label_0x020bdc;
    r20 = [(id)arg0 superview];
    r21 = [(id)r20 bounds];
    r22 = DY_SDK_CALL(CGRectGetHeight, r21, g_data_0x88cb28);
    r23 = [(id)arg0 window];
    if (!r23) goto label_0x020ee0;
    r24 = [(id)arg0 window];
    r25 = [(id)r24 safeAreaInsets];
    goto label_0x020ee4;

label_0x020ab0: ;
    r26 = hook_or_fn_0x020708();
    if (!r26) goto label_0x020e84;
    r27 = [(id)r1 class];
    r28 = DY_SDK_CALL(NSStringFromClass, r27);
    r29 = [(id)r28 containsString:@"RichContentContainerViewController"];
    if (!r29) goto label_0x020c44;
    goto label_0x020c58;
    if (d11 <= 200) goto label_0x020b2c;
    r30 = DY_SDK_CALL(CGRectGetWidth, r28, @"RichContentContainerViewController");
    if (200 <= 20) goto label_0x020b2c;
    r31 = DY_SDK_CALL(CGRectGetWidth, r30, @"RichContentContainerViewController");
    goto label_0x020b30;
    goto label_0x020f54;

label_0x020b2c: ;
    r32 = DY_SDK_CALL(CGRectGetMinX);
    if (d0 > 1) goto label_0x020e84;
    r33 = DY_SDK_CALL(CGRectGetMinY, r32);
    if (((d0 <= 1) ? 0 : (0 + 1)) == 1) goto label_0x020e84;

label_0x020b64: ;
    r34 = hook_or_fn_0x020fec(arg0);
    r35 = DY_SDK_CALL(CGRectIsNull, r34);
    if ((r35 & 1)) goto label_0x020e84;
    r36 = hook_or_fn_0x0211f4(r35);
    if (r36) goto label_0x020e84;
    r37 = DY_SDK_CALL(CGRectGetMinX, r36);
    if (d0 > 0.5) goto label_0x020bc8;
    r38 = DY_SDK_CALL(CGRectGetMinY, r37);
    if (d0 <= 0.5) goto label_0x020e94;

label_0x020bc8: ;
    g_data_0x88cb00 = (g_data_0x88cb00 + 1);
    goto label_0x020e94;

label_0x020bdc: ;
    r39 = hook_or_fn_0x0200e0(0);
    if (!r39) goto label_0x020c38;
    r40 = [(id)r39 doubleValue];
    r41 = hook_or_fn_0x020208(arg0);
    if (!r41) goto label_0x020dc4;
    r42 = DY_SDK_CALL(CGRectGetMinY, r41);
    if (d0 hi 0.5) goto label_0x020de0;
    r43 = DY_SDK_CALL(CGRectGetHeight, r42);
    if (d0 hi 0.5) goto label_0x020de0;
    goto label_0x020dfc;

label_0x020c44: ;
    r44 = [0 containsString:@"RichContentNewListViewController"];
    if (!r44) goto label_0x020e84;

label_0x020c58: ;
    r45 = [(id)arg0 window];
    if (!r45) goto label_0x020c7c;
    r46 = [(id)r45 windowLevel];
    if (d0 != (*UIWindowLevelNormal)) goto label_0x020dac;
    r47 = [(id)arg0 superview];
    if (!r47) goto label_0x020d04;
    r48 = [(id)r47 class];
    r49 = DY_SDK_CALL(NSStringFromClass, r48);
    r50 = [(id)r49 isEqualToString:@"AWEFeedTableView"];
    if ((r50 & 1)) goto label_0x020e04;
    r51 = [(id)r49 isEqualToString:@"AWEAwemeDetailTableView"];
    if ((r51 & 1)) goto label_0x020da0;
    r52 = [(id)r49 isEqualToString:@"AWEAwemeDetailTableViewCell"];
    if ((r52 & 1)) goto label_0x020da4;
    r53 = [(id)r47 superview];
    if (r53) goto label_0x020cb0;

label_0x020d04: ;
    r54 = [(id)arg0 nextResponder];
    if (!r54) goto label_0x020e08;
    r55 = [(id)r54 class];
    r56 = DY_SDK_CALL(NSStringFromClass, r55);
    r57 = [(id)r56 containsString:@"AWEAwemeIMDetail"];
    if ((r57 & 1)) goto label_0x020da0;
    r58 = [(id)r56 containsString:@"AWEAwemeDetailTableViewController"];
    if ((r58 & 1)) goto label_0x020da0;
    r59 = [(id)r56 containsString:@"AWEAwemeDetailCellViewController"];
    if ((r59 & 1)) goto label_0x020da0;
    r60 = [(id)r56 isEqualToString:@"AWEFeedTableViewController"];
    if ((r60 & 1)) goto label_0x020e08;
    r61 = [(id)r54 nextResponder];
    if (!r61) goto label_0x020e08;
    goto label_0x020d34;
    goto label_0x020e94;

label_0x020dc4: ;
    r62 = DY_SDK_CALL(CGRectGetHeight);
    if (d0 ls (d12 + 0.5)) goto label_0x020c38;

label_0x020de0: ;
    g_data_0x88ca80 = (g_data_0x88ca80 + 1);
    goto label_0x020f50;
    r63 = hook_or_fn_0x02ccd0(arg0);
    r64 = DY_SDK_CALL(CGRectGetWidth, r63);
    r65 = DY_SDK_CALL(CGRectGetHeight, r64);
    if (d12 <= 300) goto label_0x020e80;
    if (d0 <= 300) goto label_0x020e80;
    if ((d12 - d0) hi 130) goto label_0x020e80;
    goto label_0x020dbc;
    r66 = DY_SDK_CALL(CGRectIsNull, arg0);
    return (g_data_0x88cb20)(arg0, arg1, g_data_0x88cb20, v30);
    r67 = hook_or_fn_0x44d0c8(r61, arg1, g_data_0x88cb20, v30);
    if (0.0 <= 300) goto label_0x020f48;
    r68 = DY_SDK_CALL(CGRectGetMinY, r67, arg1, g_data_0x88cb20, v30);
    if ((0.0 - 34) > 0.5) goto label_0x020f50;
    r69 = DY_SDK_CALL(CGRectGetHeight, r68, arg1, g_data_0x88cb20, v30);
    if ((0.0 - 34) > 0.5) goto label_0x020f50;
    goto label_0x020e94;

label_0x020f64: ;
    r70 = DY_SDK_CALL(dispatch_once, 0x88cb30, __global_block_0x0212e8);
    goto label_0x0209e8;

label_0x020ae4: ;
label_0x020b20: ;
label_0x020b30: ;
label_0x020c38: ;
label_0x020c7c: ;
label_0x020cb0: ;
label_0x020d34: ;
label_0x020da0: ;
label_0x020da4: ;
label_0x020dac: ;
label_0x020dbc: ;
label_0x020dfc: ;
label_0x020e04: ;
label_0x020e08: ;
label_0x020e80: ;
label_0x020e84: ;
label_0x020e94: ;
label_0x020ee0: ;
label_0x020ee4: ;
label_0x020f48: ;
label_0x020f50: ;
label_0x020f54: ;
    return (DYVal)DYVal();
}

// [0x020f7c..0x020fc8]
DYVal hook_or_fn_0x020f7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88cb10 != -1) goto label_0x020fb0;

label_0x020f98: ;
    return g_data_0x88cb08;

label_0x020fb0: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88cb10, __global_block_0x02130c);
    goto label_0x020f98;
    return (DYVal)DYVal();
}

// [0x020fc8..0x020fec] // Keys: DYInsVideoFullscreenCommentScale
DYVal hook_or_fn_0x020fc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x02c590(@"DYInsVideoFullscreenCommentScale", arg1, arg2, arg3);
    return (r1 == 1);
}

// [0x020fec..0x0211f4]
DYVal hook_or_fn_0x020fec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v30;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x020708(arg0, v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x021018;
    r2 = hook_or_fn_0x020734(r1, v30, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0210ec;

label_0x021018: ;
    r3 = [(id)arg0 window];
    if (!r3) goto label_0x021050;
    r4 = [(id)r3 windowLevel];
    if (d0 == (*UIWindowLevelNormal)) goto label_0x021050;
    goto label_0x02110c;

label_0x021050: ;
    r5 = [(id)arg0 superview];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetWidth, r6);
    r8 = [(id)r5 bounds];
    r9 = DY_SDK_CALL(CGRectGetHeight, r8);
    if (d8 ls 0.0) goto label_0x0210fc;
    if (d0 ls 0.0) goto label_0x0210fc;
    r10 = hook_or_fn_0x020708(r9);
    if (!r10) goto label_0x021108;
    r11 = [(id)arg0 nextResponder];
    r12 = hook_or_fn_0x020f7c(r11);
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12);
    if (!(r13 & 1)) goto label_0x0210e0;
    r14 = [(id)r11 model];
    r15 = [(id)r14 awemeType];
    if (r15 == 0x44) goto label_0x0210dc;
    r16 = [(id)r11 hasInlandscape];
    if (!(r16 & 1)) goto label_0x021138;
    goto label_0x021108;
    goto label_0x021110;
    return v30;

label_0x021138: ;
    r17 = DY_SDK_CALL(objc_opt_respondsToSelector, r11, @selector(isInLandscapeFeedStatus));
    if (!(r17 & 1)) goto label_0x021154;
    r18 = [(id)r11 isInLandscapeFeedStatus];
    if ((r18 & 1)) goto label_0x0210dc;

label_0x021154: ;
    r19 = [(id)r14 video];
    r20 = [(id)r19 width];
    r21 = [(id)r20 doubleValue];
    r22 = [(id)r19 height];
    r23 = [(id)r22 doubleValue];
    if (d10 ls 0.0) goto label_0x0211d4;
    if (d11 ls 0.0) goto label_0x0211d4;
    if ((d11 / d10) < 1.7) goto label_0x021108;
    goto label_0x0211e4;
    r24 = hook_or_fn_0x02ccd0(arg0);
    goto label_0x021108;

label_0x0210dc: ;
label_0x0210e0: ;
label_0x0210ec: ;
label_0x0210fc: ;
label_0x021108: ;
label_0x02110c: ;
label_0x021110: ;
label_0x0211d4: ;
label_0x0211e4: ;
    return (DYVal)DYVal();
}

// [0x0211f4..0x0212e8]
DYVal hook_or_fn_0x0211f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    double d0 = 0.0;
    r1 = DY_SDK_CALL(CGRectGetMinX, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGRectGetMinX, r1, arg1, arg2, arg3);
    if (d0 hi 0.5) goto label_0x0212a4;
    r3 = DY_SDK_CALL(CGRectGetMinY, r2, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGRectGetMinY, r3, arg1, arg2, arg3);
    if (d0 hi 0.5) goto label_0x0212a4;
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, arg1, arg2, arg3);
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, arg1, arg2, arg3);
    if (d0 ls 0.5) goto label_0x0212c0;

label_0x0212a4: ;

label_0x0212a8: ;
    return v0;
    r7 = DY_SDK_CALL(CGRectGetHeight);
    r8 = DY_SDK_CALL(CGRectGetHeight, r7);
    goto label_0x0212a8;

label_0x0212c0: ;
    return (DYVal)DYVal();
}

// [0x0212e8..0x02130c] // GlobalBlock struct @ 0x739b38 | Refs: AWEPlayInteractionViewController
DYVal __global_block_invoke_0x0212e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88cb28 = DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController");
    return DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController");
}

// [0x02130c..0x021330] // GlobalBlock struct @ 0x739af8 | Refs: AWEDPlayerViewController_Merge
DYVal __global_block_invoke_0x02130c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88cb08 = DY_SDK_CALL(NSClassFromString, @"AWEDPlayerViewController_Merge");
    return DY_SDK_CALL(NSClassFromString, @"AWEDPlayerViewController_Merge");
}

// [0x0213c0..0x02155c] // Refs: NSThread
DYVal hook_or_fn_0x0213c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x020708(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x0214fc;
    r2 = [NSThread isMainThread];
    if (!(r2 & 1)) goto label_0x0214fc;
    r3 = [(id)arg0 tableView];
    if (!r3) goto label_0x021524;
    r4 = [(id)r3 transform];
    r5 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0x0, arg1, v30, arg3);
    if (!(r5 & 1)) goto label_0x021524;
    g_data_0x88cb38 = (g_data_0x88cb38 + 1);
    r6 = hook_or_fn_0x020520(arg0, r3, v30, arg3);
    if (!r6) goto label_0x021444;
    g_data_0x88cb40 = (g_data_0x88cb40 + 1);

label_0x021444: ;
    r7 = (g_data_0x88cb58)(arg0, arg1);
    r8 = hook_or_fn_0x0200e0(r3, arg1);
    r9 = [(id)r3 bounds];
    r10 = DY_SDK_CALL(CGRectGetHeight, r9, arg1);
    if (!r8) goto label_0x0214f4;
    if (!(g_data_0x88cb58 < 0x7ff0000000000000)) goto label_0x0214f4;
    if ((g_data_0x88cb58 < 0x7ff0000000000000) > 9218868437227405311) goto label_0x0214f4;
    if (d8 ls 0.0) goto label_0x0214f4;
    r11 = [(id)r8 doubleValue];
    if (d9 ls (d0 + 0.5)) goto label_0x0214f4;
    r12 = [(id)r8 doubleValue];
    if ((((d0 + 0.5) > 0.5) & 1)) goto label_0x0214f4;
    if ((d0 + 0.5) <= 0.5) goto label_0x0214f4;
    g_data_0x88cb48 = (g_data_0x88cb48 + 1);
    goto label_0x021538;

label_0x0214fc: ;
    return (g_data_0x88cb58)(arg0, r8, g_data_0x88cb58);

label_0x021524: ;
    r13 = (g_data_0x88cb58)(arg0, r8);
    return r3;

label_0x0214f4: ;
label_0x021538: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKDetailTableReference

@implementation DKDetailTableReference

// [0x01f160..0x01f174]
- (id)table {
    return self->_table;
}

// [0x01f174..0x01f178]
- (void)setTable:(id)table {
    self->_table = table;
    return;
}

// [0x01f178..0x01f17c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
