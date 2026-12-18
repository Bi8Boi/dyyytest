// ============================================================================
//  DKPadTimeInsets.mm
//  Subsystem : DK / Features
//  Hierarchy : DKPadTimeInsets : NSObject
//  Layout    : Binary Class @ 0x87ff30 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 15 methods, 48 helper/hook funcs
//  Pref Keys : DYInsDetailHideBottomComment, DYInsHideChatVideoBottomBar, DYInsPlaybackAllBottomBarsMode, DYInsProgressAlwaysVisible, DYInsProgressBaseBottom, DYInsProgressHide, DYInsProgressOffset, DYInsProgressPlayedOnly (+3 more)
//  Class Refs: AFDStoryDiverseDiggCollectionView, AWECommentInputBackgroundView, AWEDPlayerProgressContainerView, AWEDProgressCoreContainer, AWEElementStackView, AWEFeedProgressSlider, AWEStoryProgressContainerView, CALayer (+13 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x004090..0x0040e0] // Keys: DYInsProgressAlwaysVisible, DYInsProgressHide
DYVal hook_or_fn_0x004090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x02c5e4(@"DYInsProgressHide", arg1, arg2, arg3);
    if (!r1) goto label_0x0040b4;

label_0x0040ac: ;
    return v0;

label_0x0040b4: ;
    r2 = DKPrefBool(@"DYInsProgressAlwaysVisible");
    if (!r2) goto label_0x0040cc;
    r3 = hook_or_fn_0x02c5e4(@"DYInsProgressHide");
    if (!r3) goto label_0x0040ac;

label_0x0040cc: ;
    return (g_data_0x88c000)(arg0, arg1, g_data_0x88c000);
}

// [0x0040e0..0x00413c] // Refs: NSHashTable
DYVal hook_or_fn_0x0040e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (g_data_0x88bff0) goto label_0x004124;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x88bff0 = r1;
    r2 = [(id)g_data_0x88bff0 addObject:arg0];
    return (g_data_0x88c010)(arg0, arg1, g_data_0x88c010, arg3);

label_0x004124: ;
    return (DYVal)DYVal();
}

// [0x00413c..0x004190] // GlobalBlock struct @ 0x739268 | Keys: DYInsProgressAlwaysVisible
DYVal __global_block_invoke_0x00413c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsProgressAlwaysVisible", @"进度条常显", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x004190, 0, arg3);
    return r1;
}

// [0x004190..0x004220] // GlobalBlock struct @ 0x739288
DYVal __global_block_invoke_0x004190(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x88bff0 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x004208;

label_0x0041cc: ;
    if ((*v8) == g_data_0x88b000) goto label_0x0041e0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, (*v8)[0], @selector(reapplyCurrentStateAppearance));
    if (!(r4 & 1)) goto label_0x0041f4;
    r5 = [(*v8)[0] reapplyCurrentStateAppearance];
    if ((0 + 1) < r2) goto label_0x0041d4;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x0041cc;
    if ((*stack_chk_guard) != (*v8)) goto label_0x00421c;
    return r1;

label_0x00421c: ;

label_0x0041d4: ;
label_0x0041e0: ;
label_0x0041f4: ;
label_0x004208: ;
    return (DYVal)DYVal();
}

// [0x0042e4..0x004358] // Refs: NSHashTable
DYVal hook_or_fn_0x0042e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x88c020)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x01dce4(arg0, arg1, arg2, arg3);
    if (g_data_0x88c0f8) goto label_0x00433c;
    r3 = [NSHashTable weakObjectsHashTable];
    g_data_0x88c0f8 = r3;
    r4 = [(id)g_data_0x88c0f8 addObject:arg0];
    r5 = hook_or_fn_0x00997c(arg0, arg1, arg0, arg3);
    return hook_or_fn_0x006a9c(arg0, arg1, arg0, arg3);

label_0x00433c: ;
    return (DYVal)DYVal();
}

// [0x004358..0x0043a0]
DYVal hook_or_fn_0x004358(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88c028)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x004398;
    return hook_or_fn_0x006a9c(arg0, arg1, arg2, arg3);

label_0x004398: ;
    return v0;
}

// [0x0043a0..0x0043e8]
DYVal hook_or_fn_0x0043a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88c030)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x0043e0;
    return hook_or_fn_0x006a9c(arg0, arg1, arg2, arg3);

label_0x0043e0: ;
    return v0;
}

// [0x0043e8..0x004468]
DYVal hook_or_fn_0x0043e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v0;
    r1 = (g_data_0x88c038)(arg0, arg1, &local_0x0, arg3);
    if ((g_data_0x88bd68 & 1)) goto label_0x004460;
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x004460;
    r3 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0x0, arg1, &local_0x0, arg3);
    if (!r3) goto label_0x004460;
    g_data_0x88bd68 = 1;
    r4 = hook_or_fn_0x006a9c(arg0, arg1, &local_0x0, arg3);
    g_data_0x88bd68 = 0;

label_0x004460: ;
    return v0;
}

// [0x004468..0x0044e4]
DYVal hook_or_fn_0x004468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    double d8 = 0.0, d9 = 0.0;
    r1 = [(id)arg0 alpha];
    return (g_data_0x88c040)(arg0, arg1, arg2, arg3);
    if ((g_data_0x88bd68 & 1)) goto label_0x0044dc;
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x0044dc;
    if (d8 <= 0.5) goto label_0x0044dc;
    if (d9 <= 0.05) goto label_0x0044dc;
    g_data_0x88bd68 = 1;
    r3 = hook_or_fn_0x006a9c(arg0, arg1, arg2, arg3);
    g_data_0x88bd68 = 0;

label_0x0044dc: ;
    return v0;
}

// [0x004678..0x00470c] // Keys: DYInsProgressOffset | Refs: NSNumber
DYVal hook_or_fn_0x004678(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    double d0 = 0.0;
    r1 = hook_or_fn_0x0283d4(@"DYInsProgressOffset", arg1, v30, arg3);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(edc), v30, arg3);
    if (!(r2 & 1)) goto label_0x0046f0;
    r3 = [(id)arg0 edc];
    if (!r3) goto label_0x0046f0;
    r4 = [NSNumber numberWithDouble:d0];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, r3, g_data_0x88a138, r4, 1);

label_0x0046f0: ;
    r6 = (g_data_0x88c068)(arg0, arg1);
    return r6;
}

// [0x00470c..0x0047c8] // Refs: AWEDPlayerProgressContainerView
DYVal hook_or_fn_0x00470c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v0;
    if (!arg0) goto label_0x004730;
    r1 = [(id)arg0 transform];
    goto label_0x004734;

label_0x004734: ;
    r2 = (g_data_0x88c078)(arg0, arg1, &local_0x0);
    if ((g_data_0x88bd6e & 1)) goto label_0x0047c0;
    if (arg2[0x20] <= 1) goto label_0x0047c0;
    r3 = [(id)arg0 superview];
    if (!r3) goto label_0x0047c0;
    r4 = [(id)arg0 superview];
    if (!DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView")) goto label_0x0047bc;
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView"), &local_0x0);
    if (!(r5 & 1)) goto label_0x0047bc;
    g_data_0x88bd6e = 1;
    r6 = hook_or_fn_0x00500c(r4, DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView"), &local_0x0);
    g_data_0x88bd6e = 0;

label_0x0047c0: ;
    return v0;

label_0x004730: ;
label_0x0047bc: ;
    return (DYVal)DYVal();
}

// [0x0047c8..0x004880] // Refs: AWEDPlayerProgressContainerView
DYVal hook_or_fn_0x0047c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v30;
    double d0 = 0.0;
    r1 = [(id)arg0 frame];
    r2 = DY_SDK_CALL(CGRectGetMinY, r1, arg1, v30, arg3);
    r3 = (g_data_0x88c080)(arg0, arg1, v30, arg3);
    if ((g_data_0x88bd6e & 1)) goto label_0x004878;
    r4 = DY_SDK_CALL(CGRectGetMinY, r3, arg1, v30, arg3);
    if (d0 <= 1) goto label_0x004878;
    r5 = [(id)arg0 superview];
    if (!r5) goto label_0x004878;
    r6 = [(id)arg0 superview];
    if (!DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView")) goto label_0x00486c;
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView"), v30, arg3);
    if (!(r7 & 1)) goto label_0x00486c;
    g_data_0x88bd6e = 1;
    r8 = hook_or_fn_0x00500c(r6, DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView"), v30, arg3);
    g_data_0x88bd6e = 0;

label_0x00486c: ;
    return r6;

label_0x004878: ;
    return v0;
}

// [0x004880..0x00492c] // Refs: AWEDPlayerProgressContainerView
DYVal hook_or_fn_0x004880(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v30;
    double d0 = 0.0;
    r1 = [(id)arg0 center];
    r2 = (g_data_0x88c088)(arg0, arg1, v30, arg3);
    if ((g_data_0x88bd6e & 1)) goto label_0x004924;
    if (d0 <= 1) goto label_0x004924;
    r3 = [(id)arg0 superview];
    if (!r3) goto label_0x004924;
    r4 = [(id)arg0 superview];
    if (!DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView")) goto label_0x004918;
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView"), v30, arg3);
    if (!(r5 & 1)) goto label_0x004918;
    g_data_0x88bd6e = 1;
    r6 = hook_or_fn_0x00500c(r4, DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView"), v30, arg3);
    g_data_0x88bd6e = 0;

label_0x004918: ;
    return r4;

label_0x004924: ;
    return v0;
}

// [0x00492c..0x0049bc] // Refs: AWEDPlayerProgressContainerView
DYVal hook_or_fn_0x00492c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = (g_data_0x88c090)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x0049b4;
    r3 = [(id)arg0 superview];
    if (!r3) goto label_0x0049b4;
    r4 = [(id)arg0 superview];
    if (!DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView")) goto label_0x0049a8;
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView"), arg2, arg3);
    if (!(r5 & 1)) goto label_0x0049a8;
    r6 = hook_or_fn_0x00500c(r4, DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView"), arg2, arg3);

label_0x0049a8: ;
    return r4;

label_0x0049b4: ;
    return v0;
}

// [0x0049bc..0x004a58] // Refs: NSHashTable
DYVal hook_or_fn_0x0049bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    return (g_data_0x88c0a0)(arg0, arg1, arg2, arg3);
    if (g_data_0x88c058) goto label_0x004a04;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x88c058 = r1;

label_0x004a04: ;
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x004a40;
    r3 = [(id)arg0 superview];
    if (!r3) goto label_0x004a40;
    r4 = [(id)g_data_0x88c058 addObject:arg0];
    goto label_0x004a48;

label_0x004a40: ;
    r5 = [(id)g_data_0x88c058 removeObject:arg0];

label_0x004a48: ;
    return hook_or_fn_0x0068c8();
}

// [0x004a58..0x004a74]
DYVal hook_or_fn_0x004a58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c0a8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x0068c8(r1, arg1, arg2, arg3);
}

// [0x004a74..0x004a90]
DYVal hook_or_fn_0x004a74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c0b0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x0068c8(r1, arg1, arg2, arg3);
}

// [0x004a90..0x004ac8]
DYVal hook_or_fn_0x004a90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!g_data_0x88c058) goto label_0x004ab0;
    r1 = [(id)g_data_0x88c058 removeObject:arg0];

label_0x004ab0: ;
    return (g_data_0x88c0b8)(arg0, arg1);
    return hook_or_fn_0x0068c8(arg0, arg1);
}

// [0x004ac8..0x004b30] // GlobalBlock struct @ 0x7392e8 | Keys: DYInsProgressHide
DYVal __global_block_invoke_0x004ac8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c37e0(@"DYInsProgressHide", @"进度条显示", @[@"显示", @"隐藏", @"移除"], arg3);
    r2 = hook_or_fn_0x4c30b8(r1, @"进度条显示", @[@"显示", @"隐藏", @"移除"], arg3);
    r3 = DKSettingsAttachOnChangeBlock(r2, __global_block_0x004b30, @[@"显示", @"隐藏", @"移除"], arg3);
    return r1;
}

// [0x004b30..0x004b44] // GlobalBlock struct @ 0x739308
DYVal __global_block_invoke_0x004b30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x004b44(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x004b44..0x004df4] // Refs: AWEDPlayerProgressContainerView, AWEFeedProgressSlider, NSHashTable, NSMutableSet
DYVal hook_or_fn_0x004b44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x160, local_0x20, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = [(id)g_data_0x88c048 allObjects];
    r2 = [NSMutableSet setWithArray:((r1 == 0) ? NSArray0__struct : r1)];
    r3 = UIApplication.sharedApplication;
    r4 = [(id)r3 connectedScenes];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xf0) count:16];
    if (!r5) goto label_0x004cc8;

label_0x004bf8: ;

label_0x004c00: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x004c10;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x004c10: ;
    r7 = [UIWindowScene class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r7);
    if (!(r8 & 1)) goto label_0x004cb0;
    r9 = [v8[0] windows];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (!r10) goto label_0x004ca0;

label_0x004c54: ;
    if ((*v8) == (*v8)) goto label_0x004c64;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = [(*v8)[0] isHidden];
    if ((r12 & 1)) goto label_0x004c88;
    r13 = [(*v8)[0] alpha];
    if (d0 <= d8) goto label_0x004c88;
    r14 = hook_or_fn_0x004df4((*v8)[0], DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView"), DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider"), r2);
    if ((0 + 1) < r10) goto label_0x004c58;
    r15 = [(id)r9 countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (r15) goto label_0x004c54;
    if ((0 + 1) < r15) goto label_0x004c00;
    r16 = [(id)r4 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xf0) count:16];
    if (r16) goto label_0x004bf8;
    if (g_data_0x88c048) goto label_0x004cf8;
    r17 = [NSHashTable weakObjectsHashTable];
    g_data_0x88c048 = r17;
    r18 = [(id)r2 countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
    if (!r18) goto label_0x004dd4;

label_0x004d14: ;
    if (@selector(realignDockTools) == (*g_data_0x88c048)) goto label_0x004d2c;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x004d2c: ;
    r20 = [(id)g_data_0x88c048 addObject:v8[0]];
    r21 = hook_or_fn_0x004ee8(v8[0], v8[0]);
    if (r21) goto label_0x004d74;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider")) goto label_0x004d74;
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider"), v8[0]);
    if (!(r22 & 1)) goto label_0x004d70;
    goto label_0x004d74;

label_0x004d70: ;

label_0x004d74: ;
    r23 = hook_or_fn_0x004f80(0);
    r24 = hook_or_fn_0x004fc0(r23);
    r25 = DY_SDK_CALL(objc_opt_respondsToSelector, r24, @selector(reapplyCurrentStateAppearance));
    if (!(r25 & 1)) goto label_0x004dac;
    r26 = [(id)r24 reapplyCurrentStateAppearance];

label_0x004dac: ;
    r27 = hook_or_fn_0x00500c(v8[0]);
    if ((0 + 1) < r18) goto label_0x004d20;
    r28 = [(id)r2 countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
    if (r28) goto label_0x004d14;
    if ((*stack_chk_guard) != v8) goto label_0x004df0;
    return r2;

label_0x004df0: ;

label_0x004c58: ;
label_0x004c64: ;
label_0x004c88: ;
label_0x004ca0: ;
label_0x004cb0: ;
label_0x004cc8: ;
label_0x004cf8: ;
label_0x004d20: ;
label_0x004dd4: ;
    return (DYVal)DYVal();
}

// [0x004df4..0x004ee8]
DYVal hook_or_fn_0x004df4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x004ecc;
    if (!arg1) goto label_0x004e2c;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x004e2c;
    r2 = [(id)arg3 addObject:arg0];
    goto label_0x004ecc;

label_0x004e2c: ;
    if (!arg2) goto label_0x004e5c;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, arg2);
    if (!(r3 & 1)) goto label_0x004e5c;
    r4 = [(id)arg0 superview];
    r5 = [(id)arg3 addObject:((r4 == 0) ? arg0 : r4)];
    goto label_0x004ec8;
    r6 = [(id)arg0 isHidden];
    if ((r6 & 1)) goto label_0x004ecc;
    r7 = [(id)arg0 alpha];
    if (d0 ls 0.01) goto label_0x004ecc;
    r8 = [(id)arg0 subviews];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r9) goto label_0x004ec4;

label_0x004e94: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x004ea4;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = hook_or_fn_0x004df4((*v8)[0], arg1, r4, arg3);
    if ((0 + 1) < r9) goto label_0x004e98;
    r12 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x004e94;

label_0x004ec4: ;

label_0x004ec8: ;
    if ((*stack_chk_guard) != v8) goto label_0x004ee4;
    return arg0;

label_0x004ee4: ;

label_0x004e5c: ;
label_0x004e98: ;
label_0x004ea4: ;
label_0x004ecc: ;
    return (DYVal)DYVal();
}

// [0x004ee8..0x004f80] // Refs: AWEFeedProgressSlider
DYVal hook_or_fn_0x004ee8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x004f54;

label_0x004f24: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x004f34;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider"));
    if ((r4 & 1)) goto label_0x004f5c;
    if ((0 + 1) < r2) goto label_0x004f28;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x004f24;

label_0x004f54: ;
    goto label_0x004f60;
    if ((*stack_chk_guard) != v8) goto label_0x004f7c;
    return 0;

label_0x004f7c: ;

label_0x004f28: ;
label_0x004f34: ;
label_0x004f5c: ;
label_0x004f60: ;
    return (DYVal)DYVal();
}

// [0x004f80..0x004fc0] // Refs: AWEDProgressCoreContainer
DYVal hook_or_fn_0x004f80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = [(id)arg0 progressSliderDelegate];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, DY_SDK_CALL(NSClassFromString, @"AWEDProgressCoreContainer"), arg2, arg3);
    return ((cond != 0) ? r1 : 0);
}

// [0x004fc0..0x00500c]
DYVal hook_or_fn_0x004fc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(stateChangeContainer), arg2, arg3);
    if (!(r1 & 1)) goto label_0x004ff8;
    r2 = [(id)arg0 stateChangeContainer];
    goto label_0x004ffc;

label_0x004ff8: ;
    return 0;

label_0x004ffc: ;
    return (DYVal)DYVal();
}

// [0x00500c..0x005df4] // Keys: DYInsDetailHideBottomComment, DYInsHideChatVideoBottomBar, DYInsProgressHide, DYInsProgressOffset | Refs: AWEFeedProgressSlider, CALayer, NSNumber, NSUserDefaults
DYVal hook_or_fn_0x00500c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r177, r178, r179, r180, r181, r182, r183, r184;
    DYVal local_0x130, local_0x178, local_0x180, local_0x188, local_0x190, local_0x20, local_0x210, local_0x290, local_0x50, local_0x80, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v30, v8, w0, w8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x005d30;
    r1 = hook_or_fn_0x01d768(arg0, v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x005d30;
    if (g_data_0x88bd69 != 1) goto label_0x005060;
    r2 = hook_or_fn_0x44d0c8(r1, v30, arg2, arg3);
    if (!r2) goto label_0x005060;
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd6a, kCFBooleanTrue, 1);
    r4 = [(id)arg0 setAlpha:0.0];
    goto label_0x005d30;

label_0x005060: ;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd6a);
    if (!r5) goto label_0x0050a4;
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd6a, 0, 1);
    r7 = [(id)arg0 alpha];
    if (d0 <= 0.01) goto label_0x0050a4;
    r8 = [(id)arg0 setAlpha:1];

label_0x0050a4: ;
    r9 = hook_or_fn_0x02c5e4(@"DYInsProgressHide");
    if (!r9) goto label_0x0050d8;
    r10 = hook_or_fn_0x02d0ac(arg0);
    r11 = [(id)arg0 setUserInteractionEnabled:(r9 == 1)];
    goto label_0x005d30;
    r12 = hook_or_fn_0x02d0ac(arg0, (r9 == 1));
    r13 = [(id)arg0 setUserInteractionEnabled:1];
    r14 = hook_or_fn_0x44d0c8(r13, 1);
    if (!r14) goto label_0x005134;
    r15 = hook_or_fn_0x4a1940(@"progress", 1);
    r16 = hook_or_fn_0x4a19e0(@"progress", 1);
    r17 = hook_or_fn_0x4a1c1c(@"progress", 1);
    r18 = hook_or_fn_0x4a1cdc(@"progress", 1);
    goto label_0x005160;

label_0x005134: ;
    r19 = hook_or_fn_0x4509b4();
    if ((r19 & 1)) goto label_0x005160;
    r20 = hook_or_fn_0x45073c(@"progress", &local_0x188, &local_0x180, &local_0x178);

label_0x005160: ;
    r21 = hook_or_fn_0x004ee8(arg0);
    if (r21) goto label_0x005194;
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider"));
    if (!(r22 & 1)) goto label_0x005190;
    goto label_0x005194;

label_0x005190: ;

label_0x005194: ;
    r23 = [(id)arg0 superview];
    if (!r23) goto label_0x0051cc;
    r24 = [(id)arg0 superview];
    r25 = [(id)r24 bounds];
    r26 = DY_SDK_CALL(CGRectGetHeight, r25);
    goto label_0x0051d0;

label_0x0051cc: ;
    r27 = [(id)arg0 center];
    r28 = [(id)arg0 bounds];
    r29 = DY_SDK_CALL(CGRectGetHeight, r28);
    if (0 == arg0) goto label_0x005204;
    if (!0) goto label_0x005204;
    r30 = [0 frame];
    r31 = DY_SDK_CALL(CGRectGetMidY, r30);
    goto label_0x005210;
    r32 = [(id)arg0 bounds];
    r33 = DY_SDK_CALL(CGRectGetHeight, r32);

label_0x005210: ;
    r34 = [(id)arg0 superview];
    if (!r34) goto label_0x005970;
    if (d9 < 200) goto label_0x005970;
    r35 = [(id)arg0 center];
    if (d1 < 100) goto label_0x005970;
    if ((-0.5 + d12) hi (d9 + 32)) goto label_0x005974;
    r36 = [(id)arg0 superview];
    if (!r36) goto label_0x0052a8;
    r37 = [(id)arg0 superview];
    r38 = hook_or_fn_0x005df4(r37);
    goto label_0x0052ac;

label_0x0052a8: ;
    if (!0) goto label_0x0052f0;
    if (-1 <= 100) goto label_0x0052f0;
    r39 = [(id)arg0 center];
    r40 = [(id)arg0 bounds];
    r41 = DY_SDK_CALL(CGRectGetHeight, r40);
    if (0 == arg0) goto label_0x00534c;
    r42 = [0 frame];
    r43 = DY_SDK_CALL(CGRectGetMidY, r42);
    goto label_0x005358;
    r44 = hook_or_fn_0x005ff8(arg0);
    r45 = hook_or_fn_0x44d0c8(r44);
    if (!0) goto label_0x00549c;
    if (!r44) goto label_0x00549c;
    if (!r45) goto label_0x00549c;
    r46 = [0 frame];
    r47 = DY_SDK_CALL(CGRectGetMaxY, r46);
    if (100 <= 120) goto label_0x00549c;
    r48 = hook_or_fn_0x004f80(0);
    r49 = hook_or_fn_0x00685c(r48);
    if (!r49) goto label_0x005478;
    r50 = [(id)r49 doubleValue];
    goto label_0x005480;
    r51 = [(id)arg0 bounds];
    r52 = DY_SDK_CALL(CGRectGetHeight, r51);

label_0x005358: ;
    r53 = [(id)arg0 bounds];
    r54 = DY_SDK_CALL(CGRectGetHeight, r53);
    r55 = [(id)arg0 window];
    r56 = [(id)arg0 superview];
    r57 = [(id)r56 bounds];
    r58 = DY_SDK_CALL(CGRectGetHeight, r57);
    if (!r55) goto label_0x0053f0;
    r59 = [(id)r55 safeAreaInsets];
    r60 = [(id)r55 bounds];
    r61 = DY_SDK_CALL(CGRectGetHeight, r60);
    if ((-6 - d9) hi 40) goto label_0x005400;
    r62 = hook_or_fn_0x005ff8(arg0);
    if ((r62 & 1)) goto label_0x005400;
    goto label_0x005400;

label_0x0053f0: ;

label_0x005400: ;
    r63 = hook_or_fn_0x005ff8(arg0);
    if (!r63) goto label_0x0058e0;
    r64 = hook_or_fn_0x00610c(arg0);
    if ((d10 + 10) <= 120) goto label_0x00543c;

label_0x005430: ;
    goto label_0x0058d8;

label_0x00543c: ;
    if (!r55) goto label_0x0058d8;
    r65 = [(id)r55 bounds];
    r66 = DY_SDK_CALL(CGRectGetHeight, r65);
    if ((d0 - d9) hi 40) goto label_0x0058d8;
    r67 = NSUserDefaults.standardUserDefaults;
    r68 = [(id)r67 boolForKey:@"DYInsDetailHideBottomComment"];
    if (!r68) goto label_0x0058cc;
    goto label_0x0058d8;
    r69 = hook_or_fn_0x0283d4(@"DYInsProgressOffset", @"DYInsDetailHideBottomComment");

label_0x005480: ;

label_0x00549c: ;
    r70 = hook_or_fn_0x44d0c8();
    if (!(r70 & 1)) goto label_0x0054b4;
    goto label_0x0054b8;

label_0x0054b4: ;
    r71 = hook_or_fn_0x4509b4();

label_0x0054b8: ;
    if (!0) goto label_0x0057e0;
    if (!w0) goto label_0x0057e0;
    r72 = [(id)arg0 superview];
    if (!r72) goto label_0x0057e0;
    r73 = [UIControl class];
    r74 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r73);
    if (!(r74 & 1)) goto label_0x005520;
    r75 = [0 isTracking];
    if ((r75 & 1)) goto label_0x005508;
    r76 = [0 isHighlighted];
    if (!(r76 & 1)) goto label_0x00551c;

label_0x005508: ;
    goto label_0x005634;
    r77 = [1 gestureRecognizers];
    r78 = [(id)r77 countByEnumeratingWithState:&local_0x130 objects:&local_0x290 count:16];
    if (!r78) goto label_0x0055a8;

label_0x005550: ;

label_0x005558: ;
    if ((*v8) == (*v8)) goto label_0x005568;
    r79 = DY_SDK_CALL(objc_enumerationMutation, r77);

label_0x005568: ;
    r80 = [v8[0] state];
    if (r80 == 1) goto label_0x005630;
    r81 = [v8[0] state];
    if (r81 == 2) goto label_0x005630;
    if ((0 + 1) < r78) goto label_0x005558;
    r82 = [(id)r77 countByEnumeratingWithState:&local_0x130 objects:&local_0x290 count:16];
    if (r82) goto label_0x005550;
    if (0 == 1) goto label_0x005d54;
    r83 = [0 gestureRecognizers];
    r84 = [(id)r83 countByEnumeratingWithState:&local_0xf0 objects:&local_0x210 count:16];
    if (!r84) goto label_0x005d78;

label_0x0055e4: ;
    if ((*v8) == (*v8)) goto label_0x0055f4;
    r85 = DY_SDK_CALL(objc_enumerationMutation, r83);

label_0x0055f4: ;
    r86 = [v8[0] state];
    if (r86 == 1) goto label_0x005630;
    r87 = [v8[0] state];
    if (r87 == 2) goto label_0x005630;
    if ((0 + 1) < r84) goto label_0x0055e8;
    r88 = [(id)r83 countByEnumeratingWithState:&local_0xf0 objects:&local_0x210 count:16];
    if (r88) goto label_0x0055e4;
    goto label_0x005d7c;

label_0x005630: ;

label_0x005638: ;
    r89 = [1 superview];
    r90 = hook_or_fn_0x0063f4(r89);
    r91 = [1 center];
    r92 = [1 bounds];
    r93 = DY_SDK_CALL(CGRectGetHeight, r92);
    if (0 == 1) goto label_0x005698;
    r94 = [0 frame];
    r95 = DY_SDK_CALL(CGRectGetMidY, r94);
    goto label_0x0056a8;

label_0x005698: ;
    r96 = [1 bounds];
    r97 = DY_SDK_CALL(CGRectGetHeight, r96);
    r98 = [1 bounds];
    r99 = DY_SDK_CALL(CGRectGetHeight, r98);
    if (!1) goto label_0x00572c;
    r100 = DY_SDK_CALL(objc_getAssociatedObject, 1, 0x88bd6c);
    if (!r100) goto label_0x005724;
    r101 = [(id)r100 doubleValue];
    goto label_0x0057d8;

label_0x00572c: ;
    if (!r90) goto label_0x0057cc;
    r102 = [(id)r90 frame];
    r103 = DY_SDK_CALL(CGRectGetMinY, r102);
    r104 = [1 superview];
    r105 = [(id)r104 bounds];
    r106 = DY_SDK_CALL(CGRectGetHeight, r105);
    if (!r55) goto label_0x005774;
    r107 = hook_or_fn_0x00610c(1);

label_0x005774: ;
    if (d9 > d0) goto label_0x005880;
    r108 = DY_SDK_CALL(objc_setAssociatedObject, 1, 0x88bd6c, 0, 1);
    goto label_0x0057dc;
    r109 = DY_SDK_CALL(objc_setAssociatedObject, v0, 0x88bd6c, 0, 1);

label_0x0057d8: ;

label_0x0057e0: ;
    if ((((v0 != 0) ? w8 : (0 + 1)) & 1)) goto label_0x005974;
    r110 = [(id)v0 superview];
    if (!r110) goto label_0x005974;
    r111 = NSUserDefaults.standardUserDefaults;
    r112 = [(id)r111 boolForKey:@"DYInsDetailHideBottomComment"];
    if (!(r112 & 1)) goto label_0x00582c;
    goto label_0x00596c;
    r113 = DKPrefBool(@"DYInsHideChatVideoBottomBar", @"DYInsDetailHideBottomComment");
    if ((r113 & 1)) goto label_0x005974;
    r114 = hook_or_fn_0x00610c(v0, @"DYInsDetailHideBottomComment");
    if (d9 <= 120) goto label_0x005974;
    r115 = [(id)v0 center];
    r116 = [(id)v0 bounds];
    r117 = DY_SDK_CALL(CGRectGetHeight, r116, @"DYInsDetailHideBottomComment");
    if (v0 == v0) goto label_0x005d84;
    r118 = [(id)v0 frame];
    r119 = DY_SDK_CALL(CGRectGetMidY, r118, @"DYInsDetailHideBottomComment");
    goto label_0x005d90;

label_0x005880: ;
    r120 = [NSNumber numberWithDouble:(d9 + -6)];
    r121 = DY_SDK_CALL(objc_setAssociatedObject, v0, 0x88bd6c, r120, 1);
    goto label_0x0057dc;
    r122 = DKPrefBool(@"DYInsHideChatVideoBottomBar", 0x88bd6c, r120, 1);
    if (!(r122 & 1)) goto label_0x005d60;

label_0x0058d8: ;

label_0x0058e0: ;
    r123 = [(id)v0 superview];
    r124 = hook_or_fn_0x0063f4(r123);
    if (!r124) goto label_0x005934;
    r125 = [(id)r124 frame];
    r126 = DY_SDK_CALL(CGRectGetMinY, r125);

label_0x005934: ;

label_0x00596c: ;

label_0x005974: ;
    if (-140 > 0.5) goto label_0x0059ac;
    goto label_0x0059c4;

label_0x0059c4: ;
    if (d0 > 1.5) goto label_0x005a08;
    r127 = hook_or_fn_0x45b3a4();
    if ((r127 & 1)) goto label_0x005a08;
    r128 = hook_or_fn_0x45a55c(r127);
    if ((r128 & 1)) goto label_0x005a08;
    r129 = hook_or_fn_0x45b354(r128);
    if ((r129 & 1)) goto label_0x005a08;
    r130 = hook_or_fn_0x44d0c8(r129);
    if ((r130 & 1)) goto label_0x005a08;
    r131 = hook_or_fn_0x4509b4(r130);
    if ((r131 & 1)) goto label_0x005a08;
    r132 = DKPrefBool(@"DYInsVideoFullscreen");
    if (!(r132 & 1)) goto label_0x005d48;
    r133 = [(id)v0 bounds];
    r134 = DY_SDK_CALL(CGRectGetWidth, r133);
    r135 = [(id)v0 bounds];
    r136 = DY_SDK_CALL(CGRectGetHeight, r135);
    if (d8 <= 100) goto label_0x005c88;
    r137 = [(id)v0 subviews];
    r138 = [(id)r137 countByEnumeratingWithState:&local_0xb0 objects:&local_0x190 count:16];
    if (!r138) goto label_0x005c7c;

label_0x005a90: ;
    if ((*v8) == (*0x4059000000000000)) goto label_0x005aa0;
    r139 = DY_SDK_CALL(objc_enumerationMutation, r137);

label_0x005aa0: ;
    r140 = [UIView class];
    r141 = [v8[0] isMemberOfClass:r140];
    if (!r141) goto label_0x005bd0;
    r142 = [v8[0] frame];
    r143 = DY_SDK_CALL(CGRectGetWidth, r142, r140);
    r144 = [v8[0] frame];
    r145 = DY_SDK_CALL(CGRectGetHeight, r144, r140);
    r146 = [v8[0] frame];
    r147 = DY_SDK_CALL(CGRectGetMinY, r146, r140);
    if (d8 < d10) goto label_0x005bbc;
    if (d9 <= 0.0) goto label_0x005bbc;

label_0x005af8: ;
    r148 = hook_or_fn_0x02d0ac(v8[0]);
    r149 = [v8[0] setHidden:1];
    r150 = [UIColor clearColor];
    r151 = [v8[0] setBackgroundColor:r150];
    r152 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bd6d, r150);
    if (r152) goto label_0x005b64;
    r153 = CALayer.layer;
    r154 = [(id)r153 setFrame:CGRectMake(0.0, d1, d2, d3)];
    r155 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bd6d, r153, 1);

label_0x005b64: ;
    r156 = [v8[0] layer];
    r157 = [(id)r156 mask];
    if (r157 == r153) goto label_0x005bb0;
    r158 = [v8[0] layer];
    r159 = [(id)r158 setMask:r153];
    goto label_0x005bd0;

label_0x005bbc: ;
    if (d8 >= d10) goto label_0x005bdc;
    if ((0 + 1) < r138) goto label_0x005a94;
    goto label_0x005c68;

label_0x005bdc: ;
    if (1) goto label_0x005af8;
    r160 = DY_SDK_CALL(objc_getAssociatedObject, r158, 0x88bd6d);
    if (!r160) goto label_0x005bb4;
    r161 = [(id)r158 layer];
    r162 = [(id)r161 mask];
    if (r162 != r160) goto label_0x005c48;
    r163 = [(id)r158 layer];
    r164 = [(id)r163 setMask:0];
    r165 = DY_SDK_CALL(objc_setAssociatedObject, r158, 0x88bd6d, 0, 1);
    r166 = [(id)r158 setHidden:0];
    r167 = hook_or_fn_0x02d0ac(r158, 0x88bd6d, 0, 1);
    goto label_0x005bb4;

label_0x005c68: ;
    r168 = [(id)r137 countByEnumeratingWithState:&local_0xb0 objects:&local_0x190 count:16];
    if (r168) goto label_0x005a90;

label_0x005c88: ;
    if (!((-140 + -1) > 0.005)) goto label_0x005cb8;
    r169 = [@selector(iconOnlyMode) transform];
    r170 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0x80);
    if ((r170 & 1)) goto label_0x005d24;
    goto label_0x005d20;
    r171 = [@selector(iconOnlyMode) setClipsToBounds:0];
    r172 = [@selector(iconOnlyMode) superview];
    if (!r172) goto label_0x005cf0;
    r173 = [@selector(iconOnlyMode) superview];
    r174 = [(id)r173 setClipsToBounds:0];

label_0x005cf0: ;
    r175 = DY_SDK_CALL(CGAffineTransformMakeScale);
    r176 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r175);
    r177 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x50, &local_0x20);
    r178 = hook_or_fn_0x02cf4c(@selector(iconOnlyMode), &local_0x50);

label_0x005d24: ;
    r179 = hook_or_fn_0x02cdb8(@selector(iconOnlyMode));
    if ((*stack_chk_guard) != v8) goto label_0x005df0;
    return @selector(iconOnlyMode);

label_0x005d48: ;
    r180 = hook_or_fn_0x45f088();
    goto label_0x005a0c;

label_0x005d54: ;
    goto label_0x005638;

label_0x005d60: ;
    goto label_0x005430;

label_0x005d78: ;

label_0x005d7c: ;
    goto label_0x005634;
    r181 = [0 bounds];
    r182 = DY_SDK_CALL(CGRectGetHeight, r181);
    r183 = [0 bounds];
    r184 = DY_SDK_CALL(CGRectGetHeight, r183);
    if (((d11 + (d0 * 0.5)) + ((d11 + (d0 * 0.5)) + (d0 * (-0.5 + -1)))) <= (d9 + 1)) goto label_0x005974;
    goto label_0x005974;

label_0x005df0: ;

label_0x0050d8: ;
label_0x0051d0: ;
label_0x005204: ;
label_0x0052ac: ;
label_0x0052f0: ;
label_0x00534c: ;
label_0x005478: ;
label_0x00551c: ;
label_0x005520: ;
label_0x0055a8: ;
label_0x0055e8: ;
label_0x005634: ;
label_0x0056a8: ;
label_0x005724: ;
label_0x0057cc: ;
label_0x0057dc: ;
label_0x00582c: ;
label_0x0058cc: ;
label_0x005970: ;
label_0x0059ac: ;
label_0x005a08: ;
label_0x005a0c: ;
label_0x005a94: ;
label_0x005bb0: ;
label_0x005bb4: ;
label_0x005bd0: ;
label_0x005c48: ;
label_0x005c7c: ;
label_0x005cb8: ;
label_0x005d20: ;
label_0x005d30: ;
label_0x005d84: ;
label_0x005d90: ;
    return (DYVal)DYVal();
}

// [0x005df4..0x005ff8] // Refs: DIXFeedBottomOverlay, UIView
DYVal hook_or_fn_0x005df4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v3, v30, v8, w9;
    double d0 = 0.0, d12 = 0.0, d13 = 0.0;
    if (!arg0) goto label_0x005fcc;
    r1 = hook_or_fn_0x44d0c8(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x005fcc;
    r2 = hook_or_fn_0x45bd14(r1, v30, arg2, arg3);
    if (!r2) goto label_0x005fcc;
    if (!DY_SDK_CALL(NSClassFromString, @"DIXFeedBottomOverlay")) goto label_0x005fcc;

label_0x005e60: ;
    if (w9 hi 3) goto label_0x005fc8;
    if (!v0) goto label_0x005fc8;
    r3 = [(id)v0 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r4) goto label_0x005f8c;

label_0x005e9c: ;
    if ((*v8) == (*v8)) goto label_0x005eac;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"DIXFeedBottomOverlay"));
    if (!(r6 & 1)) goto label_0x005f78;
    r7 = [(*v8)[0] isHidden];
    if ((r7 & 1)) goto label_0x005f78;
    r8 = [(*v8)[0] alpha];
    if (d0 <= d12) goto label_0x005f78;
    r9 = DY_SDK_CALL(NSSelectorFromString, @"actionBar", DY_SDK_CALL(NSClassFromString, @"DIXFeedBottomOverlay"));
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, (*v8)[0], r9);
    if (!(r10 & 1)) goto label_0x005f04;
    r11 = [(*v8)[0] valueForKey:@"actionBar"];
    goto label_0x005f08;
    if (r9 != 1) goto label_0x005ff4;
    r12 = DY_SDK_CALL(objc_begin_catch, r11, r9, @"actionBar");
    r13 = DY_SDK_CALL(objc_end_catch, r12, r9, @"actionBar");

label_0x005f04: ;

label_0x005f08: ;
    r14 = [UIView class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r14);
    if (!(r15 & 1)) goto label_0x005f74;
    r16 = [0 isHidden];
    if ((r16 & 1)) goto label_0x005f74;
    r17 = [0 alpha];
    if (d0 <= d12) goto label_0x005f74;
    r18 = [0 bounds];
    r19 = DY_SDK_CALL(CGRectGetHeight, r18, r14);
    if (d0 <= d13) goto label_0x005f74;
    r20 = [0 superview];
    r21 = [0 frame];
    r22 = [(id)r20 convertRect:arg0 toView:v3];
    r23 = DY_SDK_CALL(CGRectGetMaxY, r20, r14, arg0);
    if (d0 > 100) goto label_0x005fb8;
    if ((0 + 1) < r4) goto label_0x005ea0;
    r24 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r24) goto label_0x005e9c;
    r25 = [(id)v0 superview];
    goto label_0x005e60;
    r26 = DY_SDK_CALL(CGRectGetMaxY, r25, r14, &local_0x10, &local_0x50);

label_0x005fc8: ;
    if ((*stack_chk_guard) != v8) goto label_0x005ff0;
    return v30;

label_0x005ff0: ;

label_0x005ff4: ;
    r27 = __Unwind_Resume();

label_0x005ea0: ;
label_0x005eac: ;
label_0x005f74: ;
label_0x005f78: ;
label_0x005f8c: ;
label_0x005fb8: ;
label_0x005fcc: ;
    return (DYVal)DYVal();
}

// [0x005ff8..0x00610c] // Refs: UIViewController
DYVal hook_or_fn_0x005ff8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [(id)arg0 nextResponder];
    if (!r1) goto label_0x0060e0;

label_0x006054: ;
    r2 = [UIViewController class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2);
    if (!(r3 & 1)) goto label_0x0060c4;
    r4 = [(id)r1 class];
    r5 = DY_SDK_CALL(NSStringFromClass, r4, r2);
    r6 = [(id)r5 containsString:@"AwemeDetail"];
    if ((r6 & 1)) goto label_0x0060e8;
    r7 = [(id)r5 containsString:@"IMDetail"];
    if ((r7 & 1)) goto label_0x0060e8;
    r8 = [(id)r5 containsString:@"DetailTableViewController"];
    if ((r8 & 1)) goto label_0x0060e8;
    r9 = [(id)r5 containsString:@"SearchDetail"];
    if ((r9 & 1)) goto label_0x0060e8;
    r10 = [(id)r5 isEqualToString:@"AWEFeedTableViewController"];
    if (r10) goto label_0x006104;
    r11 = [(id)r5 isEqualToString:@"AWENormalModeTabBarController"];
    if ((r11 & 1)) goto label_0x0060e0;

label_0x0060c4: ;
    r12 = [(id)r1 nextResponder];
    if (r12) goto label_0x006054;

label_0x0060e0: ;
    goto label_0x0060f0;

label_0x0060e8: ;
    return 1;

label_0x006104: ;
    goto label_0x0060ec;

label_0x0060ec: ;
label_0x0060f0: ;
    return (DYVal)DYVal();
}

// [0x00610c..0x0063f4] // Refs: AWECommentInputBackgroundView
DYVal hook_or_fn_0x00610c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v0, v3, v30, v8, w9;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d14 = 0.0, d15 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [(id)arg0 superview];
    if (!r1) goto label_0x0063a8;
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x0061a0;
    r3 = [(id)arg0 superview];
    r4 = [(id)arg0 superview];
    r5 = [(id)r4 bounds];
    r6 = [(id)r3 convertRect:r2 toView:arg3];
    r7 = DY_SDK_CALL(CGRectGetMinY, r3, v30, r2, arg3);
    if (d0 > 2.5) goto label_0x0063bc;

label_0x0061a0: ;
    r8 = [(id)arg0 superview];
    r9 = [(id)r8 bounds];
    r10 = DY_SDK_CALL(CGRectGetHeight, r9);
    r11 = [(id)arg0 superview];

label_0x006224: ;
    if (w9 hi 11) goto label_0x0063b4;
    if (!v0) goto label_0x0063b4;
    r12 = [(id)v0 subviews];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r13) goto label_0x006378;

label_0x00625c: ;
    if ((*v8) == (*v8)) goto label_0x00626c;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);
    if (!DY_SDK_CALL(NSClassFromString, @"AWECommentInputBackgroundView")) goto label_0x006288;
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"AWECommentInputBackgroundView"));
    if (!(r15 & 1)) goto label_0x006288;
    goto label_0x0062a8;
    r16 = [(*v8)[0] class];
    r17 = DY_SDK_CALL(NSStringFromClass, r16, DY_SDK_CALL(NSClassFromString, @"AWECommentInputBackgroundView"));
    r18 = [(id)r17 containsString:@"CommentInputBackground"];
    if (!r18) goto label_0x006354;
    r19 = [(*v8)[0] isHidden];
    if ((r19 & 1)) goto label_0x006350;
    r20 = [(*v8)[0] alpha];
    if (d0 <= d15) goto label_0x006350;
    r21 = [(*v8)[0] bounds];
    r22 = DY_SDK_CALL(CGRectGetHeight, r21, DY_SDK_CALL(NSClassFromString, @"AWECommentInputBackgroundView"), @"CommentInputBackground");
    if (!(1 & 1)) goto label_0x0062d0;

label_0x0062d0: ;
    if (d10 <= d9) goto label_0x006358;
    r23 = [(*v8)[0] bounds];
    r24 = [(id)arg0 superview];
    r25 = [(*v8)[0] convertRect:r24 toView:v3];
    r26 = DY_SDK_CALL(CGRectGetMinY, r24, r24);
    if (d0 < d14) goto label_0x006358;
    if (d1 > 200) goto label_0x006334;
    r27 = DY_SDK_CALL(CGRectGetMinY, r26, r24);
    if (200 hi d1) goto label_0x006358;
    r28 = DY_SDK_CALL(CGRectGetMinY, r27, r24);
    if (d8 <= 0.0) goto label_0x006364;
    goto label_0x006358;

label_0x006350: ;
    if (!r24) goto label_0x006358;
    if ((0 + 1) < r13) goto label_0x006260;
    goto label_0x00636c;

label_0x006364: ;
    goto label_0x006358;
    r29 = [(id)r12 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r29) goto label_0x00625c;
    if (d8 > 0.0) goto label_0x0063b0;
    r30 = [(id)v0 superview];
    goto label_0x006224;

label_0x0063a8: ;
    goto label_0x0063c0;

label_0x0063b0: ;

label_0x0063b4: ;
    if ((*stack_chk_guard) != v8) goto label_0x0063f0;
    return v30;

label_0x0063f0: ;

label_0x006260: ;
label_0x00626c: ;
label_0x006288: ;
label_0x0062a8: ;
label_0x006334: ;
label_0x006354: ;
label_0x006358: ;
label_0x00636c: ;
label_0x006378: ;
label_0x0063bc: ;
label_0x0063c0: ;
    return (DYVal)DYVal();
}

// [0x0063f4..0x00685c] // Keys: DYInsPlaybackAllBottomBarsMode | Refs: AWEElementStackView
DYVal hook_or_fn_0x0063f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x120, local_0x160, local_0x1e0, local_0x260, local_0x2e0, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x006810;
    r1 = [(id)arg0 bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30, arg2, arg3);
    r3 = [(id)arg0 bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, v30, arg2, arg3);
    r5 = [(id)arg0 subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x120 objects:&local_0x2e0 count:16];
    if (!r6) goto label_0x006834;

label_0x0064a0: ;

label_0x0064a4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0064b4;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x0064b4: ;
    r8 = [v8[0] isHidden];
    if ((r8 & 1)) goto label_0x0065b8;
    r9 = [v8[0] alpha];
    if (d0 > d12) goto label_0x0065b8;
    r10 = hook_or_fn_0x02d268(v8[0]);
    if (d0 > d12) goto label_0x0065b8;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEElementStackView")) goto label_0x0064e8;
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWEElementStackView"));
    if (!(r11 & 1)) goto label_0x0065b8;

label_0x0064e8: ;
    r12 = [v8[0] accessibilityLabel];
    r13 = [(id)r12 isEqualToString:@"bottom"];
    r14 = [v8[0] accessibilityLabel];
    r15 = [(id)r14 length];
    if (r15) goto label_0x006578;
    if (d8 <= 200) goto label_0x006578;
    if (d9 <= d13) goto label_0x006578;
    r16 = [v8[0] frame];
    r17 = DY_SDK_CALL(CGRectGetMinX, r16, @"bottom");
    if (200 hi d14) goto label_0x006574;
    r18 = [v8[0] frame];
    r19 = DY_SDK_CALL(CGRectGetWidth, r18, @"bottom");
    if (200 < d10) goto label_0x006574;
    r20 = [v8[0] frame];
    r21 = DY_SDK_CALL(CGRectGetHeight, r20, @"bottom");
    if (200 < d15) goto label_0x006574;
    r22 = [v8[0] frame];
    r23 = DY_SDK_CALL(CGRectGetHeight, r22, @"bottom");
    if (200 ls 120) goto label_0x0067e0;

label_0x006574: ;
    if (!(v8 & 1)) goto label_0x0065b8;
    r24 = [v8[0] frame];
    r25 = DY_SDK_CALL(CGRectGetHeight, r24);
    if (d0 > d15) goto label_0x0065b8;
    r26 = [v8[0] frame];
    r27 = DY_SDK_CALL(CGRectGetWidth, r26);
    if (d0 > 80) goto label_0x0065b8;
    r28 = hook_or_fn_0x02c5e4(@"DYInsPlaybackAllBottomBarsMode");
    if (!r28) goto label_0x0065c4;
    if ((0 + 1) < r6) goto label_0x0064a4;
    goto label_0x0067f4;
    r29 = [v8[0] subviews];
    r30 = [(id)r29 countByEnumeratingWithState:&local_0xe0 objects:&local_0x260 count:16];
    if (!r30) goto label_0x0067d8;

label_0x0065f8: ;
    if ((*v8) == (*0x4054000000000000)) goto label_0x00660c;
    r31 = DY_SDK_CALL(objc_enumerationMutation, r29);

label_0x00660c: ;
    r32 = [v8[0] isHidden];
    if ((r32 & 1)) goto label_0x0067b8;
    r33 = [v8[0] alpha];
    if (d0 > d12) goto label_0x0067b8;
    r34 = hook_or_fn_0x02d268(v8[0]);
    if (d0 > d12) goto label_0x0067b8;
    r35 = [v8[0] frame];
    r36 = DY_SDK_CALL(CGRectGetHeight, r35);
    if (d0 > d11) goto label_0x0067b8;
    r37 = [v8[0] frame];
    r38 = DY_SDK_CALL(CGRectGetWidth, r37);
    if (d0 > 24) goto label_0x0067b8;
    r39 = [v8[0] subviews];
    r40 = [(id)r39 count];
    if (!r40) goto label_0x006824;
    r41 = [v8[0] subviews];
    r42 = [(id)r41 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e0 count:16];
    if (!r42) goto label_0x0067b0;

label_0x0066b0: ;

label_0x0066b4: ;
    if ((*v8) == (*v8)) goto label_0x0066c4;
    r43 = DY_SDK_CALL(objc_enumerationMutation, r41);

label_0x0066c4: ;
    r44 = [v8[0] isHidden];
    if ((r44 & 1)) goto label_0x006794;
    r45 = [v8[0] alpha];
    if (d0 > d12) goto label_0x006794;
    r46 = hook_or_fn_0x02d268(v8[0]);
    if (d0 > d12) goto label_0x006794;
    r47 = [v8[0] subviews];
    r48 = [(id)r47 count];
    if (!r48) goto label_0x006820;
    r49 = [v8[0] subviews];
    r50 = [(id)r49 countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (!r50) goto label_0x006780;

label_0x006730: ;
    if ((*v8) == (*v8)) goto label_0x006740;
    r51 = DY_SDK_CALL(objc_enumerationMutation, r49);

label_0x006740: ;
    r52 = [v8[0] isHidden];
    if ((r52 & 1)) goto label_0x006768;
    r53 = [v8[0] alpha];
    if (d0 < d12) goto label_0x006768;
    r54 = hook_or_fn_0x02d268(v8[0]);
    if (d0 >= d12) goto label_0x006818;
    if ((0 + 1) < r50) goto label_0x006734;
    r55 = [(id)r49 countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (r55) goto label_0x006730;

label_0x006794: ;
    if ((r49 + 1) < v8) goto label_0x0066b4;
    r56 = [(id)r55 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e0 count:16];
    if (r56) goto label_0x0066b0;

label_0x0067b8: ;
    if ((0 + 1) < r30) goto label_0x0065fc;
    r57 = [(0 + 1) countByEnumeratingWithState:&local_0xe0 objects:&local_0x260 count:16];
    if (r57) goto label_0x0065f8;
    goto label_0x0065b8;
    r58 = [v8[0] frame];
    r59 = DY_SDK_CALL(CGRectGetMinY, r58, &local_0xe0, &local_0x260);
    goto label_0x006578;
    r60 = [(id)r5 countByEnumeratingWithState:&local_0x120 objects:&local_0x2e0 count:16];
    if (r60) goto label_0x0064a0;
    goto label_0x006838;

label_0x006810: ;
    goto label_0x00683c;
    goto label_0x006838;

label_0x006834: ;
    if ((*stack_chk_guard) != v8) goto label_0x006858;
    return 0;

label_0x006858: ;

label_0x006578: ;
label_0x0065b8: ;
label_0x0065c4: ;
label_0x0065fc: ;
label_0x006734: ;
label_0x006768: ;
label_0x006780: ;
label_0x0067b0: ;
label_0x0067d8: ;
label_0x0067e0: ;
label_0x0067f4: ;
label_0x006818: ;
label_0x006820: ;
label_0x006824: ;
label_0x006838: ;
label_0x00683c: ;
    return (DYVal)DYVal();
}

// [0x00685c..0x0068c8]
DYVal hook_or_fn_0x00685c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(edc), arg2, arg3);
    if (!(r1 & 1)) goto label_0x0068b4;
    r2 = [(id)arg0 edc];
    if (!r2) goto label_0x0068b4;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, r2, g_data_0x88a138, arg2, arg3);
    goto label_0x0068b8;

label_0x0068b4: ;
    return 0;

label_0x0068b8: ;
    return (DYVal)DYVal();
}

// [0x0068c8..0x006a9c]
DYVal hook_or_fn_0x0068c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    double d8 = 0.0, d9 = 0.0;
    if (!g_data_0x88c058) goto label_0x0069ac;
    r1 = [(id)g_data_0x88c058 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (!r2) goto label_0x0069a4;

label_0x006920: ;
    if ((*v8) == g_data_0x88c000) goto label_0x006930;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    if (!(*v8)[0]) goto label_0x00698c;
    r4 = [(*v8)[0] window];
    if (!r4) goto label_0x00698c;
    r5 = [(*v8)[0] superview];
    if (!r5) goto label_0x00696c;
    r6 = [(*v8)[0] isHidden];
    if (!(r6 & 1)) goto label_0x006978;
    goto label_0x00698c;
    r7 = [(*v8)[0] alpha];
    if (d8 > d9) goto label_0x0069b4;
    if ((0 + 1) < r2) goto label_0x006924;
    r8 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (r8) goto label_0x006920;

label_0x0069a4: ;
    goto label_0x0069b8;

label_0x0069ac: ;
    goto label_0x0069bc;

label_0x0069b4: ;
    r9 = [(id)g_data_0x88c048 allObjects];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r10) goto label_0x006a80;

label_0x0069f8: ;
    if ((*v8) == g_data_0x88c000) goto label_0x006a08;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x004ee8((*v8)[0]);
    if (!r12) goto label_0x006a64;
    if (!(1 & 1)) goto label_0x006a30;
    goto label_0x006a50;
    r13 = DY_SDK_CALL(objc_getAssociatedObject, r12, 0x88bd6f, kCFBooleanTrue);
    if (!r13) goto label_0x006a64;
    r14 = DY_SDK_CALL(objc_setAssociatedObject, r12, 0x88bd6f, 0, 1);
    r15 = hook_or_fn_0x02d0ac(r12, 0x88bd6f, 0, 1);
    if ((0 + 1) < r10) goto label_0x0069fc;
    r16 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r16) goto label_0x0069f8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x006a98;
    return r9;

label_0x006a98: ;

label_0x006924: ;
label_0x006930: ;
label_0x00696c: ;
label_0x006978: ;
label_0x00698c: ;
label_0x0069b8: ;
label_0x0069bc: ;
label_0x0069fc: ;
label_0x006a08: ;
label_0x006a30: ;
label_0x006a50: ;
label_0x006a64: ;
label_0x006a80: ;
    return (DYVal)DYVal();
}

// [0x006a9c..0x006c28] // Keys: DYInsProgressBaseBottom | Refs: AWEFeedProgressSlider, NSHashTable
DYVal hook_or_fn_0x006a9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30;
    if (!arg0) goto label_0x006c1c;
    r1 = hook_or_fn_0x004ee8(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x006b7c;

label_0x006ad0: ;
    if (g_data_0x88c048) goto label_0x006afc;
    r2 = [NSHashTable weakObjectsHashTable];
    g_data_0x88c048 = r2;
    r3 = [(id)g_data_0x88c048 addObject:arg0];
    r4 = hook_or_fn_0x004ee8(arg0, arg0);
    r5 = hook_or_fn_0x004f80(r4, arg0);
    r6 = [(id)arg0 superview];
    r7 = hook_or_fn_0x00685c(r5, arg0);
    r8 = hook_or_fn_0x004fc0(r5, arg0);
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, @selector(currentState), arg0);
    if (!(r9 & 1)) goto label_0x006b90;
    r10 = [(id)r8 currentState];
    goto label_0x006b94;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider")) goto label_0x006c1c;
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider"), arg0);
    if ((r11 & 1)) goto label_0x006ad0;
    goto label_0x006c1c;

label_0x006b90: ;
    if (r8 != 1) goto label_0x006bec;
    r12 = [(id)arg0 center];
    r13 = [(id)arg0 bounds];
    r14 = DY_SDK_CALL(CGRectGetHeight, r13);
    r15 = [(id)r6 bounds];
    r16 = DY_SDK_CALL(CGRectGetHeight, r15);
    r17 = [(id)r4 frame];
    r18 = DY_SDK_CALL(CGRectGetMaxY, r17);
    r19 = [(id)r7 doubleValue];
    if (!r8) goto label_0x006c14;
    r20 = hook_or_fn_0x006c28(@"DYInsProgressBaseBottom");

label_0x006c14: ;
    r21 = hook_or_fn_0x00500c(arg0);

label_0x006c1c: ;
    return arg0;

label_0x006afc: ;
label_0x006b7c: ;
label_0x006b94: ;
label_0x006bec: ;
    return (DYVal)DYVal();
}

// [0x006c28..0x006cd4] // Refs: NSNumber, NSUserDefaults
DYVal hook_or_fn_0x006c28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v3;
    double d0 = 0.0;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:arg0];
    r3 = [NSNumber class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg0, arg3);
    if (!(r4 & 1)) goto label_0x006ca8;
    r5 = [(id)r2 doubleValue];
    if (d0 <= 0.01) goto label_0x006cac;
    goto label_0x006cc8;

label_0x006cac: ;
    r6 = NSUserDefaults.standardUserDefaults;
    r7 = [(id)r6 setDouble:arg0 forKey:v3];

label_0x006cc8: ;
    return arg0;

label_0x006ca8: ;
    return (DYVal)DYVal();
}

// [0x006cd4..0x006df8]
DYVal hook_or_fn_0x006cd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (g_data_0x88bd69 == arg0[0x20]) goto label_0x006de4;
    r1 = [(id)g_data_0x88c049 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x006dc4;

label_0x006d40: ;
    if ((*v8) == (*arg0[0x20])) goto label_0x006d50;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    if (!(*v8)[0]) goto label_0x006db0;
    if (arg0[0x20] != 1) goto label_0x006d84;
    r4 = hook_or_fn_0x44d0c8(r3);
    if (!r4) goto label_0x006d7c;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, (*v8)[0], 0x88bd6a, kCFBooleanTrue, 1);
    r6 = [(*v8)[0] setAlpha:0.0];
    goto label_0x006db0;

label_0x006d7c: ;
    if ((arg0[0x20] & 1)) goto label_0x006db0;
    r7 = DY_SDK_CALL(objc_getAssociatedObject, (*v8)[0], 0x88bd6a);
    if (!r7) goto label_0x006da8;
    r8 = DY_SDK_CALL(objc_setAssociatedObject, (*v8)[0], 0x88bd6a, 0, 1);
    r9 = [(*v8)[0] setAlpha:1];

label_0x006da8: ;
    r10 = hook_or_fn_0x00500c((*v8)[0]);
    if ((0 + 1) < r2) goto label_0x006d44;
    r11 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x006d40;
    if ((arg0[0x20] & 1)) goto label_0x006de4;
    r12 = DY_SDK_CALL(dispatch_time, 0, 0x7270e00, &local_0x0, &local_0x48);
    r13 = DY_SDK_CALL(dispatch_after, r12, dispatch_main_q, __global_block_0x006df8, &local_0x48);
    if ((*stack_chk_guard) != arg0[0x20]) goto label_0x006df4;
    return r13;

label_0x006df4: ;

label_0x006d44: ;
label_0x006d50: ;
label_0x006d84: ;
label_0x006db0: ;
label_0x006dc4: ;
label_0x006de4: ;
    return (DYVal)DYVal();
}

// [0x006df8..0x006e90] // GlobalBlock struct @ 0x7392a8
DYVal __global_block_invoke_0x006df8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x88c048 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x006e78;

label_0x006e2c: ;
    if ((*v8) == g_data_0x88c000) goto label_0x006e3c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    if (!(*v8)[0]) goto label_0x006e64;
    r4 = [(*v8)[0] window];
    if (!r4) goto label_0x006e64;
    r5 = hook_or_fn_0x00500c((*v8)[0]);
    if ((0 + 1) < r2) goto label_0x006e30;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x006e2c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x006e8c;
    return r1;

label_0x006e8c: ;

label_0x006e30: ;
label_0x006e3c: ;
label_0x006e64: ;
label_0x006e78: ;
    return (DYVal)DYVal();
}

// [0x006e90..0x006eec] // Refs: NSThread
DYVal hook_or_fn_0x006e90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v29;
    if (!arg0) goto label_0x006ee0;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x006eb8;
    r2 = hook_or_fn_0x006eec(arg0, arg1, arg2, arg3);
    *(v29 - 0x18) = /* weak */ arg0;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;

label_0x006eb8: ;
label_0x006ee0: ;
    return (DYVal)DYVal();
}

// [0x006eec..0x00710c] // Refs: AWEDPlayerProgressContainerView, AWEElementStackView, AWEFeedProgressSlider, AWEStoryProgressContainerView
DYVal hook_or_fn_0x006eec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x0070f0;
    r1 = [(id)arg0 window];
    if (!r1) goto label_0x0070f0;
    r2 = [(id)arg0 subviews];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (!r3) goto label_0x006fe0;

label_0x006f70: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x006f80;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x006f80: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView")) goto label_0x006f98;
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView"));
    if ((r5 & 1)) goto label_0x006fa4;

label_0x006f98: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider")) goto label_0x006fb0;
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider"));
    if (!(r6 & 1)) goto label_0x006fb0;

label_0x006fa4: ;
    r7 = hook_or_fn_0x00500c(v8[0]);
    goto label_0x006fc8;

label_0x006fb0: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEStoryProgressContainerView")) goto label_0x006fc8;
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWEStoryProgressContainerView"));
    if (!(r8 & 1)) goto label_0x006fc8;
    r9 = hook_or_fn_0x007144(v8[0], DY_SDK_CALL(NSClassFromString, @"AWEStoryProgressContainerView"));
    if ((0 + 1) < r3) goto label_0x006f74;
    r10 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (r10) goto label_0x006f70;
    r11 = hook_or_fn_0x4509b4(r2, DY_SDK_CALL(NSClassFromString, @"AWEStoryProgressContainerView"), &local_0x50, (v29 - 0xf0));
    if (!r11) goto label_0x0070f0;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEElementStackView")) goto label_0x0070f0;
    r12 = [(id)arg0 subviews];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r13) goto label_0x0070e8;

label_0x007038: ;
    if ((*v8) == (*v8)) goto label_0x007048;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x007048: ;
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWEElementStackView"));
    if (!(r15 & 1)) goto label_0x0070d0;
    r16 = [v8[0] frame];
    r17 = DY_SDK_CALL(CGRectGetMinX, r16, DY_SDK_CALL(NSClassFromString, @"AWEElementStackView"));
    if (d0 <= 40) goto label_0x007080;
    r18 = [v8[0] bounds];
    r19 = DY_SDK_CALL(CGRectGetWidth, r18, DY_SDK_CALL(NSClassFromString, @"AWEElementStackView"));
    goto label_0x007084;

label_0x007080: ;
    r20 = [v8[0] frame];
    r21 = DY_SDK_CALL(CGRectGetMinX, r20);
    if (d0 <= 200) goto label_0x0070a8;
    r22 = [v8[0] bounds];
    r23 = DY_SDK_CALL(CGRectGetWidth, r22);
    if (d0 >= 50) goto label_0x0070b0;

label_0x0070a8: ;
    goto label_0x0070c0;
    r24 = [v8[0] bounds];
    r25 = DY_SDK_CALL(CGRectGetWidth, r24);

label_0x0070c0: ;
    if (!(v8 & 1)) goto label_0x0070d0;
    r26 = hook_or_fn_0x3dc4e4(v8[0]);
    if ((0 + 1) < r13) goto label_0x00703c;
    r27 = [(id)r12 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r27) goto label_0x007038;
    if ((*stack_chk_guard) != v8) goto label_0x007108;
    return arg0;

label_0x007108: ;

label_0x006f74: ;
label_0x006fc8: ;
label_0x006fe0: ;
label_0x00703c: ;
label_0x007084: ;
label_0x0070b0: ;
label_0x0070d0: ;
label_0x0070e8: ;
label_0x0070f0: ;
    return (DYVal)DYVal();
}

// [0x00710c..0x007130]
DYVal hook_or_fn_0x00710c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x006eec(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x007130..0x00713c]
DYVal hook_or_fn_0x007130(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x20), (arg1 + 0x20), arg2, arg3);
}

// [0x00713c..0x007144]
DYVal hook_or_fn_0x00713c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(objc_destroyWeak, (arg0 + 0x20), arg1, arg2, arg3);
}

// [0x007144..0x007810] // Keys: DYInsDetailHideBottomComment, DYInsStoryIndicatorBaseBottom, DYInsStoryIndicatorOffset | Refs: AFDStoryDiverseDiggCollectionView, AWEElementStackView, NSHashTable, NSMutableArray
DYVal hook_or_fn_0x007144(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v0, v30, v8;
    double d10 = 0.0, d11 = 0.0, d12 = 0.0, d8 = 0.0;
    if ((g_data_0x88bd6b & 1)) goto label_0x0077b0;
    r1 = hook_or_fn_0x02c6b4(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x0077b0;
    r2 = hook_or_fn_0x01d768(arg0, v30, arg2, arg3);
    if ((r2 & 1)) goto label_0x0077b0;
    if (g_data_0x88c050) goto label_0x0071b8;
    r3 = [NSHashTable weakObjectsHashTable];
    g_data_0x88c050 = r3;
    r4 = [(id)g_data_0x88c050 addObject:arg0];
    g_data_0x88bd6b = 1;
    r5 = hook_or_fn_0x0283d4(@"DYInsStoryIndicatorOffset", v30, arg0, arg3);
    r6 = hook_or_fn_0x4509b4(r5, v30, arg0, arg3);
    if ((r6 & 1)) goto label_0x0071ec;
    r7 = hook_or_fn_0x44d0c8(r6, v30, arg0, arg3);
    if (!r7) goto label_0x00763c;

label_0x0071ec: ;
    r8 = [(id)arg0 superview];
    if (!r8) goto label_0x00763c;
    if (!arg0) goto label_0x00743c;
    r9 = hook_or_fn_0x02c6b4(arg0);
    if (!r9) goto label_0x0072c8;

label_0x007254: ;
    if (0 hi 7) goto label_0x0072c8;
    r10 = [(id)r9 class];
    r11 = DY_SDK_CALL(NSStringFromClass, r10);
    r12 = [(id)r11 containsString:@"Story25Feed"];
    if ((r12 & 1)) goto label_0x0073f8;
    r13 = [(id)r11 containsString:@"AWEStoryPlay"];
    if ((r13 & 1)) goto label_0x0073f8;
    r14 = [(id)r11 containsString:@"AFDStory"];
    if ((r14 & 1)) goto label_0x0073f8;
    r15 = [(id)r11 containsString:@"AFDMoment"];
    if ((r15 & 1)) goto label_0x0073f8;
    r16 = [(id)r11 containsString:@"StoryFeed"];
    if ((r16 & 1)) goto label_0x0073f8;
    r17 = [(id)r9 parentViewController];
    if (r17) goto label_0x007254;

label_0x0072c8: ;
    r18 = [(id)r9 viewIfLoaded];
    if (r18) goto label_0x0072f0;
    r19 = [(id)arg0 superview];
    if (!r19) goto label_0x00742c;

label_0x0072f0: ;
    r20 = [NSMutableArray arrayWithObject:v0];
    r21 = [(id)r20 count];
    if (!r21) goto label_0x007424;
    if (0 hi 0x9f) goto label_0x007424;
    r22 = [(id)r20 firstObject];
    r23 = [(id)r20 removeObjectAtIndex:0];
    if (!DY_SDK_CALL(NSClassFromString, @"AFDStoryDiverseDiggCollectionView")) goto label_0x007364;
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, DY_SDK_CALL(NSClassFromString, @"AFDStoryDiverseDiggCollectionView"), 0);
    if ((r24 & 1)) goto label_0x007414;
    r25 = [(id)r22 class];
    r26 = DY_SDK_CALL(NSStringFromClass, r25, DY_SDK_CALL(NSClassFromString, @"AFDStoryDiverseDiggCollectionView"), 0);
    r27 = [(id)r26 containsString:@"AFDStoryDiverseDigg"];
    if ((r27 & 1)) goto label_0x007414;
    r28 = [(id)r22 subviews];
    r29 = [(id)r28 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r29) goto label_0x0073e8;

label_0x0073b4: ;
    if ((*v8) == (*DY_SDK_CALL(NSClassFromString, @"AFDStoryDiverseDiggCollectionView"))) goto label_0x0073c4;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r28);

label_0x0073c4: ;
    r31 = [(id)r20 addObject:v8[0]];
    if ((0 + 1) < r29) goto label_0x0073b8;
    r32 = [(id)r28 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r32) goto label_0x0073b4;

label_0x0073e8: ;
    goto label_0x007328;

label_0x0073f8: ;

label_0x0073fc: ;
    goto label_0x007638;
    goto label_0x0073fc;
    r33 = [(id)arg0 superview];
    r34 = [(id)r33 bounds];
    r35 = DY_SDK_CALL(CGRectGetHeight, r34);
    r36 = [(id)arg0 window];
    if (!r36) goto label_0x007490;
    r37 = [(id)r36 bounds];
    r38 = DY_SDK_CALL(CGRectGetHeight, r37);
    r39 = [(id)r36 safeAreaInsets];
    goto label_0x00749c;

label_0x007490: ;
    r40 = hook_or_fn_0x00610c(arg0);
    r41 = [(id)arg0 center];
    if (d10 <= 200) goto label_0x007638;
    r42 = [(id)arg0 superview];
    r43 = hook_or_fn_0x005df4(r42);
    if (d8 <= 100) goto label_0x007508;
    if (d11 <= 120) goto label_0x00751c;
    goto label_0x007580;
    if (d11 <= 120) goto label_0x007534;
    goto label_0x0075d8;
    if ((d12 - d10) <= 40) goto label_0x007578;
    goto label_0x007580;
    r44 = hook_or_fn_0x005ff8(arg0);
    if (!r44) goto label_0x007560;
    r45 = NSUserDefaults.standardUserDefaults;
    r46 = [(id)r45 boolForKey:@"DYInsDetailHideBottomComment"];
    if (!(r46 & 1)) goto label_0x0075bc;
    if ((d12 - d10) <= 40) goto label_0x007590;
    goto label_0x0075d8;

label_0x007578: ;

label_0x007580: ;
    goto label_0x0075dc;

label_0x007590: ;
    r47 = hook_or_fn_0x45b3a4();
    goto label_0x0075dc;

label_0x0075bc: ;

label_0x0075d8: ;
    if (d8 hi 100) goto label_0x007634;
    r48 = [(id)arg0 superview];
    r49 = hook_or_fn_0x0063f4(r48);
    if (!r49) goto label_0x007630;
    r50 = [(id)r49 frame];
    r51 = DY_SDK_CALL(CGRectGetMinY, r50);

label_0x007634: ;

label_0x00763c: ;
    r52 = DY_SDK_CALL(CGAffineTransformMakeTranslation);
    r53 = hook_or_fn_0x02cf4c(arg0, &local_0x60);
    g_data_0x88bd6b = 0;
    r54 = [(id)arg0 window];
    if (!r54) goto label_0x0077b0;
    r55 = [(id)arg0 superview];
    if (!r55) goto label_0x00778c;
    r56 = [(id)arg0 isHidden];
    if ((r56 & 1)) goto label_0x00778c;
    r57 = [(id)arg0 alpha];
    if (0.0 > 0.01) goto label_0x00778c;
    r58 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(currentProgressViewFrame));
    if (!(r58 & 1)) goto label_0x00778c;
    r59 = [(id)arg0 currentProgressViewFrame];
    r60 = DY_SDK_CALL(CGRectIsEmpty, r59, @selector(currentProgressViewFrame));
    if ((r60 & 1)) goto label_0x007804;
    r61 = [(id)arg0 center];
    r62 = [(id)arg0 bounds];
    r63 = DY_SDK_CALL(CGRectGetHeight, r62, @selector(currentProgressViewFrame));
    r64 = [(id)r55 subviews];
    r65 = [(id)r64 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r65) goto label_0x0077d0;

label_0x007724: ;
    if ((*v8) == @selector(creationRequestForAsset)) goto label_0x007734;
    r66 = DY_SDK_CALL(objc_enumerationMutation, r64);

label_0x007734: ;
    r67 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWEElementStackView"));
    if (!(r67 & 1)) goto label_0x007770;
    r68 = [v8[0] accessibilityLabel];
    r69 = [(id)r68 isEqualToString:@"bottom"];
    if ((r69 & 1)) goto label_0x0077c4;
    if ((0 + 1) < r65) goto label_0x007728;
    r70 = [(id)r64 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r70) goto label_0x007724;
    goto label_0x0077c8;

label_0x00778c: ;
    if (!0) goto label_0x0077b0;
    r71 = hook_or_fn_0x006c28(@"DYInsStoryIndicatorBaseBottom");
    if ((*stack_chk_guard) != v8) goto label_0x00780c;
    return arg0;

label_0x0077c8: ;
    goto label_0x0077d4;

label_0x0077d0: ;
    r72 = [0 bounds];
    r73 = DY_SDK_CALL(CGRectGetHeight, r72);
    r74 = [(id)r55 bounds];
    r75 = DY_SDK_CALL(CGRectGetHeight, r74);
    r76 = DY_SDK_CALL(CGRectGetMaxY, r75);

label_0x007804: ;
    goto label_0x007790;

label_0x00780c: ;

label_0x0071b8: ;
label_0x007328: ;
label_0x007364: ;
label_0x0073b8: ;
label_0x007414: ;
label_0x007424: ;
label_0x00742c: ;
label_0x00743c: ;
label_0x00749c: ;
label_0x007508: ;
label_0x00751c: ;
label_0x007534: ;
label_0x007560: ;
label_0x0075dc: ;
label_0x007630: ;
label_0x007638: ;
label_0x007728: ;
label_0x007770: ;
label_0x007790: ;
label_0x0077b0: ;
label_0x0077c4: ;
label_0x0077d4: ;
    return (DYVal)DYVal();
}

// [0x007810..0x00783c] // Refs: NSThread
DYVal hook_or_fn_0x007810(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x007828;
    return __global_block_invoke_0x00783c(r1, arg1, arg2, arg3);
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x00783c, arg2, arg3);

label_0x007828: ;
    return (DYVal)DYVal();
}

// [0x00783c..0x0078c0] // GlobalBlock struct @ 0x7392c8
DYVal __global_block_invoke_0x00783c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x004b44(v30, arg1, arg2, arg3);
    r2 = [(id)g_data_0x88c050 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x0078a8;

label_0x00787c: ;
    if ((*v8) == g_data_0x88c000) goto label_0x00788c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x007144((*v8)[0]);
    if ((0 + 1) < r3) goto label_0x007880;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x00787c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0078bc;
    return r2;

label_0x0078bc: ;

label_0x007880: ;
label_0x00788c: ;
label_0x0078a8: ;
    return (DYVal)DYVal();
}

// [0x0079e0..0x007b18]
DYVal hook_or_fn_0x0079e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30;
    double d0 = 0.0, d9 = 0.0;
    r1 = [(id)arg0 progressSlider];
    r2 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88bd70, v30, arg3);
    r3 = [(id)r2 left];
    r4 = [(id)r3 isActive];
    if (!(r4 & 1)) goto label_0x007ad0;
    r5 = [(id)r2 right];
    r6 = [(id)r5 isActive];
    if (!r6) goto label_0x007ad8;
    r7 = [(id)r1 superview];
    r8 = [(id)r7 bounds];
    r9 = DY_SDK_CALL(CGRectGetWidth, r8, 0x88bd70, v30, arg3);
    r10 = [(id)r2 left];
    r11 = [(id)r10 constant];
    r12 = [(id)r2 right];
    r13 = [(id)r12 constant];
    if (((d9 - d0) + d0) <= 0.0) goto label_0x007ad8;
    goto label_0x007ad8;
    if (0.0 <= 0.0) goto label_0x007af8;
    return r1;

label_0x007af8: ;
    return (g_data_0x88c0c8)(arg0, arg1, g_data_0x88c0c8, v30);

label_0x007ad0: ;
label_0x007ad8: ;
    return (DYVal)DYVal();
}

// [0x007b7c..0x007bdc] // Refs: NSHashTable
DYVal hook_or_fn_0x007b7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x88c0e0)(arg0, arg1, arg2, arg3);
    if (g_data_0x88c0d0) goto label_0x007bc8;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x88c0d0 = r1;
    r2 = [(id)g_data_0x88c0d0 addObject:arg0];
    return hook_or_fn_0x007cb0(arg0, arg1, arg0, arg3);

label_0x007bc8: ;
    return (DYVal)DYVal();
}

// [0x007bdc..0x007c30] // GlobalBlock struct @ 0x739328 | Keys: DYInsProgressPlayedOnly
DYVal __global_block_invoke_0x007bdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsProgressPlayedOnly", @"进度条只显示已播时长", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x007c30, 0, arg3);
    return r1;
}

// [0x007c30..0x007cb0] // GlobalBlock struct @ 0x739348
DYVal __global_block_invoke_0x007c30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x88c0d0 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x007c94;

label_0x007c68: ;
    if ((*v8) == g_data_0x88c000) goto label_0x007c78;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x007cb0((*v8)[0]);
    if ((0 + 1) < r2) goto label_0x007c6c;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x007c68;
    r6 = hook_or_fn_0x0098fc(r1, &local_0x0, &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x007cac;
    return r6;

label_0x007cac: ;

label_0x007c6c: ;
label_0x007c78: ;
label_0x007c94: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKPadTimeInsets

@implementation DKPadTimeInsets

// [0x0078c0..0x0078d4]
- (id)left {
    return self->_left;
}

// [0x0078d4..0x0078d8]
- (void)setLeft:(id)left {
    self->_left = left;
    return;
}

// [0x0078d8..0x0078ec]
- (id)right {
    return self->_right;
}

// [0x0078ec..0x0078f0]
- (void)setRight:(id)right {
    self->_right = right;
    return;
}

// [0x0078f0..0x0078f4]
- (double)baseLeft {
    return self->_baseLeft;
}

// [0x0078f4..0x0078f8]
- (void)setBaseLeft:(double)baseLeft {
    self->_baseLeft = baseLeft;
    return;
}

// [0x0078f8..0x0078fc]
- (double)baseRight {
    return self->_baseRight;
}

// [0x0078fc..0x007900]
- (void)setBaseRight:(double)baseRight {
    self->_baseRight = baseRight;
    return;
}

// [0x007900..0x007904]
- (double)lastLeft {
    return self->_lastLeft;
}

// [0x007904..0x007908]
- (void)setLastLeft:(double)lastLeft {
    self->_lastLeft = lastLeft;
    return;
}

// [0x007908..0x00790c]
- (double)lastRight {
    return self->_lastRight;
}

// [0x00790c..0x007910]
- (void)setLastRight:(double)lastRight {
    self->_lastRight = lastRight;
    return;
}

// [0x007910..0x007914]
- (double)inset {
    return self->_inset;
}

// [0x007914..0x007918]
- (void)setInset:(double)inset {
    self->_inset = inset;
    return;
}

// [0x007918..0x00793c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
