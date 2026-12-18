// ============================================================================
//  TKKSFullScreenBar.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSFullScreenBar : NSObject
//  Layout    : Binary Class @ 0x881308 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 14 methods, 41 helper/hook funcs
//  Pref Keys : DYInsDYskinDockBlurPercent, DYInsDockCustomIconsEnabled
//  Class Refs: AWEMaskWindow, AWEMaskWindowLongPressGestureRecognizer, CATransaction, NSArray, NSCharacterSet, NSDictionary, NSHashTable, NSMutableParagraphStyle (+17 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0db6a0..0x0db72c]
DYVal hook_or_fn_0x0db6a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x70), arg1[0x70], 8, arg3);
    r2 = __Block_object_assign((arg0 + 0x78), arg1[0x78], 8, arg3);
    return __Block_object_assign((arg0 + 0x80), arg1[0x80], 8, arg3);
}

// [0x0db72c..0x0db78c]
DYVal hook_or_fn_0x0db72c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_dispose(arg0[0x80], 8, arg2, arg3);
    r2 = __Block_object_dispose(arg0[0x78], 8, arg2, arg3);
    r3 = __Block_object_dispose(arg0[0x70], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x0db78c..0x0db808] // Keys: DYInsDYskinDockBlurPercent | Refs: NSUserDefaults, UIGlassEffect
DYVal hook_or_fn_0x0db78c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x0db7fc;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"DYInsDYskinDockBlurPercent"];
    if (!r2) goto label_0x0db7e0;
    r3 = [(id)r2 integerValue];
    goto label_0x0db7e4;

label_0x0db7e0: ;

label_0x0db7fc: ;
    return v0;

label_0x0db7e4: ;
    return (DYVal)DYVal();
}

// [0x0db808..0x0db9ac] // Refs: CATransaction, NSArray
DYVal hook_or_fn_0x0db808(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40, local_0x58;
    DYVal stack_chk_guard, v2, v8;
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    r3 = [arg0[0x20] navigation];
    r4 = [arg0[0x20] selection];
    r5 = [arg0[0x20] publish];
    r6 = [NSArray arrayWithObjects:&local_0x40 count:3];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (!r7) goto label_0x0db920;

label_0x0db8a8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0db8b8;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = [(*v8)[0] overrideUserInterfaceStyle];
    if (r9 == arg0[0x28]) goto label_0x0db8d0;
    r10 = [(*v8)[0] setOverrideUserInterfaceStyle:arg0[0x28]];

label_0x0db8d0: ;
    r11 = [arg0[0x20] selection];
    r12 = [(*v8)[0] setCustomBlurFraction:v2];
    if ((0 + 1) < r7) goto label_0x0db8ac;
    r13 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (r13) goto label_0x0db8a8;
    r14 = [arg0[0x20] idleCollapseGlass];
    if (!r14) goto label_0x0db95c;
    r15 = [arg0[0x20] idleCollapseGlass];
    r16 = [(id)r15 setCustomBlurFraction:&local_0x0];

label_0x0db95c: ;
    r17 = [arg0[0x20] avatarGlass];
    if (!r17) goto label_0x0db994;
    r18 = [arg0[0x20] avatarGlass];
    r19 = [(id)r18 setCustomBlurFraction:v2];
    r20 = [CATransaction commit];
    if ((*stack_chk_guard) != v8) goto label_0x0db9a8;
    return r20;

label_0x0db9a8: ;

label_0x0db8ac: ;
label_0x0db8b8: ;
label_0x0db920: ;
label_0x0db994: ;
    return (DYVal)DYVal();
}

// [0x0db9ac..0x0dbc14] // Refs: TKKSRuntime, UIControl
DYVal hook_or_fn_0x0db9ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v4;
    r1 = [(id)arg0 count];
    if (!r1) goto label_0x0dba34;
    r2 = [(id)arg0 count];
    if (0 >= r2) goto label_0x0dba3c;
    r3 = [(id)arg0 objectAtIndexedSubscript:0];
    r4 = [TKKSRuntime safeIntegerFrom:r3 selectors:@[@"status"] defaultValue:0];
    if (r4 == 2) goto label_0x0dbbe0;
    goto label_0x0db9f4;

label_0x0dba34: ;
    goto label_0x0dbbe4;

label_0x0dba3c: ;
    r5 = [(id)r4 safeObjectFrom:arg2 selectors:@[@"selectedViewController"]];
    if (!r5) goto label_0x0dbab4;

label_0x0dba68: ;
    r6 = [(id)arg0 count];
    if ((-1 + 1) >= r6) goto label_0x0dbab4;
    r7 = [(id)arg0 objectAtIndexedSubscript:(-1 + 1)];
    r8 = [TKKSRuntime safeObjectFrom:r7 selectors:@[@"viewController"]];
    if (r8 != r5) goto label_0x0dba68;
    goto label_0x0dbbdc;

label_0x0dbab4: ;
    r9 = [(id)arg0 count];
    if (0 >= r9) goto label_0x0dbb24;
    r10 = [(id)arg0 objectAtIndexedSubscript:0];
    r11 = [(id)r10 accessibilityTraits];
    if (0 != r9) goto label_0x0dbbd4;
    r12 = [UIControl class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r12, 0);
    if (!(r13 & 1)) goto label_0x0dbb18;
    r14 = [(id)r10 isSelected];
    if ((r14 & 1)) goto label_0x0dbbd8;
    goto label_0x0dbb1c;

label_0x0dbb1c: ;
    goto label_0x0dbac8;

label_0x0dbb24: ;
    r15 = [TKKSRuntime safeIntegerFrom:arg2 selectors:@[@"selectedIndex"] defaultValue:-1];
    if (((r15 >> 63) & 1)) goto label_0x0dbb4c;
    r16 = [(id)arg0 count];
    if (r15 < r16) goto label_0x0dbbd8;

label_0x0dbb4c: ;
    if (!arg3) goto label_0x0dbb64;
    r17 = [(id)arg0 indexOfObjectIdenticalTo:arg3];
    if (r17 != 9223372036854775807) goto label_0x0dbc0c;

label_0x0dbb64: ;
    r18 = [(id)v4 length];
    if (!r18) goto label_0x0dbc04;
    r19 = [(id)arg1 count];
    r20 = [(id)arg0 count];
    if (r19 != r20) goto label_0x0dbc04;
    r21 = [(id)arg1 count];
    if (0 >= r21) goto label_0x0dbc04;
    r22 = [(id)arg1 objectAtIndexedSubscript:0];
    r23 = [(id)r22 objectForKeyedSubscript:@"id"];
    r24 = [(id)r23 isEqualToString:v4];
    if ((r24 & 1)) goto label_0x0dbbdc;
    goto label_0x0dbb88;

label_0x0dbbd8: ;

label_0x0dbbe0: ;
    return (0 + 1);

label_0x0dbc04: ;
    goto label_0x0dbbdc;

label_0x0dbc0c: ;
    goto label_0x0dbbdc;

label_0x0db9f4: ;
label_0x0dbac8: ;
label_0x0dbb18: ;
label_0x0dbb88: ;
label_0x0dbbd4: ;
label_0x0dbbdc: ;
label_0x0dbbe4: ;
    return (DYVal)DYVal();
}

// [0x0dbc14..0x0dbd14] // Refs: UILabel
DYVal hook_or_fn_0x0dbc14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x0dbcec;
    r1 = [(id)arg0 isHidden];
    if (((arg1 >> 63) & 1)) goto label_0x0dbcf8;
    if ((r1 & 1)) goto label_0x0dbcf8;
    r2 = [UILabel class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x0dbc88;
    r4 = [(id)arg0 text];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x0dbc88;
    r6 = [(id)arg0 text];
    goto label_0x0dbcf8;
    r7 = [(id)arg0 subviews];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r8) goto label_0x0dbce8;

label_0x0dbca8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0dbcb8;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x0dbc14((*v8)[0], (arg1 - 1));
    r11 = [(id)r10 length];
    if (r11) goto label_0x0dbcf4;
    if ((0 + 1) < r8) goto label_0x0dbcac;
    r12 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x0dbca8;

label_0x0dbcec: ;
    goto label_0x0dbcf8;
    if ((*stack_chk_guard) != v8) goto label_0x0dbd10;
    return 0;

label_0x0dbd10: ;

label_0x0dbc88: ;
label_0x0dbcac: ;
label_0x0dbcb8: ;
label_0x0dbce8: ;
label_0x0dbcf4: ;
label_0x0dbcf8: ;
    return (DYVal)DYVal();
}

// [0x0dbd14..0x0dbdc4] // Refs: NSCharacterSet, NSString, NSUserDefaults
DYVal hook_or_fn_0x0dbd14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:arg0];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg0, arg3);
    if (!(r4 & 1)) goto label_0x0dbda8;
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r2 stringByTrimmingCharactersInSet:r5];
    r7 = [(id)r6 length];
    goto label_0x0dbdac;

label_0x0dbda8: ;
    return arg1;

label_0x0dbdac: ;
    return (DYVal)DYVal();
}

// [0x0dbdc4..0x0dbedc]
DYVal hook_or_fn_0x0dbdc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v8, v9;
    r1 = [(id)arg0 isEqualToString:@"home"];
    if (!r1) goto label_0x0dbdf4;
    if ((arg1 - 1) >= 4) goto label_0x0dbe18;
    goto label_0x0dbea4;

label_0x0dbdf4: ;
    r2 = [(id)arg0 isEqualToString:@"friends"];
    if (!r2) goto label_0x0dbe24;
    if ((arg1 - 1) >= 4) goto label_0x0dbe48;
    goto label_0x0dbea4;

label_0x0dbe18: ;
    goto label_0x0dbea8;

label_0x0dbe24: ;
    r3 = [(id)arg0 isEqualToString:@"messages"];
    if (!r3) goto label_0x0dbe54;
    if (0x761a07 >= 4) goto label_0x0dbe78;
    goto label_0x0dbea4;

label_0x0dbe48: ;
    goto label_0x0dbea8;

label_0x0dbe54: ;
    r4 = [(id)arg0 isEqualToString:@"profile"];
    if (!r4) goto label_0x0dbe84;
    if (0x75fa67 >= 4) goto label_0x0dbeb8;
    goto label_0x0dbea4;

label_0x0dbe78: ;
    goto label_0x0dbea8;

label_0x0dbe84: ;
    r5 = [(id)arg0 isEqualToString:@"shop"];
    if (!r5) goto label_0x0dbec4;
    if (0x75f9e7 >= 4) goto label_0x0dbed0;

label_0x0dbea4: ;
    return v9[v8];

label_0x0dbeb8: ;
    goto label_0x0dbea8;

label_0x0dbec4: ;
    goto label_0x0dbea8;

label_0x0dbed0: ;
    goto label_0x0dbea8;

label_0x0dbea8: ;
    return (DYVal)DYVal();
}

// [0x0dbedc..0x0dbf84] // Refs: CATransaction, UIColor
DYVal hook_or_fn_0x0dbedc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    r3 = [(id)r2 setOverrideUserInterfaceStyle:1];
    if (arg0[0x30] != 1) goto label_0x0dbf24;
    r4 = [UIColor blackColor];
    goto label_0x0dbf30;

label_0x0dbf24: ;
    r5 = [(id)v0 whiteColor];
    r6 = [arg0[0x20] setTintColor:r5];
    r7 = [arg0[0x20] tintColor];
    r8 = [(id)r7 colorWithAlphaComponent:r5];
    r9 = [arg0[0x20] setUnselectedItemTintColor:r8];
    return [CATransaction commit];

label_0x0dbf30: ;
    return (DYVal)DYVal();
}

// [0x0dbf84..0x0dc01c] // Refs: CATransaction
DYVal hook_or_fn_0x0dbf84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x10;
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    r3 = [arg0[0x20] enumerateObjectsUsingBlock:&local_0x10];
    r4 = [CATransaction commit];
    return r4;
}

// [0x0dc01c..0x0dc314] // Keys: DYInsDockCustomIconsEnabled | Refs: NSUserDefaults, UIGraphicsImageRenderer, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x0dc01c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x18;
    DYVal v2, v3;
    r1 = [(id)arg0 objectForKeyedSubscript:@"id"];
    r2 = [(id)r1 isEqualToString:@"dockAvatar"];
    if (!(r2 & 1)) goto label_0x0dc07c;
    goto label_0x0dc26c;

label_0x0dc07c: ;
    r3 = [(id)arg0 objectForKeyedSubscript:@"symbol"];
    r4 = [(id)r3 isEqualToString:@"chevron.left"];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 boolForKey:@"DYInsDockCustomIconsEnabled"];
    r7 = [(id)arg0 objectForKeyedSubscript:@"id"];
    if (!r6) goto label_0x0dc138;
    if ((r4 & 1)) goto label_0x0dc138;
    r8 = [((r7 == 0) ? @"" : r7) length];
    if (!r8) goto label_0x0dc134;
    r9 = [@"dock_" stringByAppendingString:((r7 == 0) ? @"" : r7)];
    r10 = hook_or_fn_0x492c50(r9, ((r7 == 0) ? @"" : r7));
    goto label_0x0dc138;

label_0x0dc134: ;
    r11 = [(id)arg0 objectForKeyedSubscript:@"symbol"];
    r12 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    if (!0) goto label_0x0dc288;

label_0x0dc18c: ;
    r13 = [[UIGraphicsImageRenderer alloc] initWithSize:v2];
    r14 = [(id)r13 imageWithActions:&local_0x18];
    r15 = [(id)r14 imageWithRenderingMode:1];
    return r15;

label_0x0dc288: ;
    if (!r14) goto label_0x0dc2b0;
    r16 = [(id)r11 stringByAppendingString:@".fill"];
    r17 = [UIImage systemImageNamed:r16 withConfiguration:r12];
    if (!r17) goto label_0x0dc2d8;
    goto label_0x0dc2f4;

label_0x0dc2d8: ;
    r18 = [r17[0xce8] systemImageNamed:r11 withConfiguration:r12];
    if (!r14) goto label_0x0dc300;

label_0x0dc300: ;
    if ((arg1 & 1)) goto label_0x0dc18c;
    if (r18) goto label_0x0dc18c;
    goto label_0x0dc25c;

label_0x0dc138: ;
label_0x0dc25c: ;
label_0x0dc26c: ;
label_0x0dc2b0: ;
label_0x0dc2f4: ;
    return (DYVal)DYVal();
}

// [0x0dc314..0x0dc370] // Refs: CATransaction
DYVal hook_or_fn_0x0dc314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    r3 = [arg0[0x20] items];
    r4 = [(id)r3 objectAtIndexedSubscript:arg0[0x28]];
    r5 = [arg0[0x20] setSelectedItem:r4];
    return [CATransaction commit];
}

// [0x0dc370..0x0dc440]
DYVal hook_or_fn_0x0dc370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg1) goto label_0x0dc424;
    if (((arg2 >> 63) & 1)) goto label_0x0dc424;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, arg1, arg2, v30);
    if (!(r1 & 1)) goto label_0x0dc3ac;
    r2 = [(id)arg0 bounds];
    r3 = DY_SDK_CALL(CGRectIsEmpty, r2, arg1, arg2, v30);
    if (!(r3 & 1)) goto label_0x0dc41c;
    r4 = [(id)arg0 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x0dc408;

label_0x0dc3cc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0dc3dc;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x0dc370((*v8)[0], arg1, (arg2 - 1));
    if (r7) goto label_0x0dc414;
    if ((0 + 1) < r5) goto label_0x0dc3d0;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x0dc3cc;
    goto label_0x0dc424;
    goto label_0x0dc424;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0dc43c;
    return arg0;

label_0x0dc43c: ;

label_0x0dc3ac: ;
label_0x0dc3d0: ;
label_0x0dc3dc: ;
label_0x0dc408: ;
label_0x0dc414: ;
label_0x0dc41c: ;
label_0x0dc424: ;
    return (DYVal)DYVal();
}

// [0x0dc440..0x0dc4ec]
DYVal hook_or_fn_0x0dc440(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [arg0[0x20] objectAtIndexedSubscript:arg2];
    r2 = hook_or_fn_0x0dc01c(r1, arg0[0x30], 0, arg0[0x31]);
    r3 = [(id)arg1 setImage:r2];
    r4 = [arg0[0x20] objectAtIndexedSubscript:arg2];
    r5 = hook_or_fn_0x0dc01c(r4, arg0[0x30], 1, arg0[0x31]);
    r6 = [(id)arg1 setSelectedImage:r5];
    return r4;
}

// [0x0dc4ec..0x0dc518] // Refs: CATransaction
DYVal hook_or_fn_0x0dc4ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    r3 = [(id)r2 setSelectedItem:1];
    return [CATransaction commit];
}

// [0x0dc518..0x0dc540]
DYVal hook_or_fn_0x0dc518(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88b9b0 != -1) goto label_0x0dc52c;
    return arg0;

label_0x0dc52c: ;
    return DY_SDK_CALL(dispatch_once, 0x88b9b0, __global_block_0x0dc540);
}

// [0x0dc540..0x0dc5f0] // GlobalBlock struct @ 0x73d538 | Refs: AWEMaskWindow, AWEMaskWindowLongPressGestureRecognizer, TKKSRuntime
DYVal __global_block_invoke_0x0dc540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x40, local_0x8;
    DYVal v0;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEMaskWindowLongPressGestureRecognizer")) goto label_0x0dc5e0;
    r1 = [DY_SDK_CALL(NSClassFromString, @"AWEMaskWindow") instancesRespondToSelector:@selector(gestureRecognizerShouldBegin:)];
    if (!r1) goto label_0x0dc5e0;
    r2 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEMaskWindow") selector:@selector(gestureRecognizerShouldBegin:) withBlock:&local_0x8];
    *(&local_0x40 + 0x18) = r2;
    r3 = __Block_object_dispose(&local_0x40, 8, DY_SDK_CALL(NSClassFromString, @"AWEMaskWindow"), @selector(gestureRecognizerShouldBegin:));

label_0x0dc5e0: ;
    return v0;
    r4 = __Block_object_dispose(&local_0x40, 8);
    r5 = __Unwind_Resume(v0, 8);
    return (DYVal)DYVal();
}

// [0x0dc5f0..0x0dc7c8] // Refs: TKKSConfig
DYVal hook_or_fn_0x0dc5f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0dc768;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, arg0[0x28], arg2, v30);
    if (!(r3 & 1)) goto label_0x0dc768;
    r4 = [(id)arg2 locationInView:arg1];
    r5 = [(id)arg1 hitTest:0 withEvent:v30];
    if (!r5) goto label_0x0dc69c;

label_0x0dc65c: ;
    if (r5 == arg1) goto label_0x0dc69c;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, r5, g_data_0x88b358);
    if (r6) goto label_0x0dc79c;
    r7 = [(id)r5 superview];
    if (r7) goto label_0x0dc65c;

label_0x0dc69c: ;
    r8 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b368);
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r9) goto label_0x0dc758;

label_0x0dc6d8: ;
    if ((*v8) == g_data_0x88b000) goto label_0x0dc6e8;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x0dc6e8: ;
    r11 = [v8[0] window];
    if (r11 != arg1) goto label_0x0dc70c;
    r12 = [v8[0] isHidden];
    if (!r12) goto label_0x0dc71c;
    if ((0 + 1) < r9) goto label_0x0dc6dc;
    goto label_0x0dc74c;

label_0x0dc71c: ;
    r13 = [v8[0] activePlatter];
    if (!r13) goto label_0x0dc710;
    if (!r5) goto label_0x0dc710;
    r14 = [(id)r5 isDescendantOfView:v8[0]];
    if ((r14 & 1)) goto label_0x0dc7ac;
    goto label_0x0dc710;
    r15 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r15) goto label_0x0dc6d8;
    r16 = ((0 + 1)[0x20][0x8][0x18])(arg1, (0 + 1)[0x30], arg2, &local_0x50);
    if ((*stack_chk_guard) != (0 + 1)[0x20][0x8][0x18]) goto label_0x0dc7c4;
    return r16;
    goto label_0x0dc77c;
    goto label_0x0dc77c;

label_0x0dc7c4: ;

label_0x0dc6dc: ;
label_0x0dc70c: ;
label_0x0dc710: ;
label_0x0dc74c: ;
label_0x0dc758: ;
label_0x0dc768: ;
label_0x0dc77c: ;
label_0x0dc79c: ;
label_0x0dc7ac: ;
    return (DYVal)DYVal();
}

// [0x0dc7c8..0x0dcc54] // Refs: NSDictionary, NSMutableParagraphStyle, UIColor, UIFont
DYVal hook_or_fn_0x0dc7c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x20, local_0x38, local_0x48, local_0x8;
    DYVal stack_chk_guard, v0, v3, v30, v4, w8;
    r1 = [(id)arg1 CGContext];
    r2 = DY_SDK_CALL(CGContextTranslateCTM, r1, arg1, v30, arg3);
    r3 = [(id)arg1 CGContext];
    r4 = DY_SDK_CALL(CGContextScaleCTM, r3, arg1, v30, arg3);
    r5 = [(id)arg1 CGContext];
    r6 = DY_SDK_CALL(CGContextTranslateCTM, r5, arg1, v30, arg3);
    if (arg0[0x50] != 1) goto label_0x0dc98c;
    r7 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:arg3];
    r8 = [UIImage systemImageNamed:@"chevron.left" withConfiguration:r7];
    r9 = [UIFont systemFontOfSize:@"chevron.left" weight:r7];
    r10 = [UIColor whiteColor];
    r11 = [NSDictionary dictionaryWithObjects:&local_0x48 forKeys:&local_0x38 count:2];
    r12 = [arg0[0x20] objectForKeyedSubscript:@"title"];
    r13 = [(id)r12 sizeWithAttributes:r11];
    r14 = [(id)r8 size];
    r15 = [UIColor whiteColor];
    r16 = [(id)r8 imageWithTintColor:r15 renderingMode:1];
    r17 = [(id)r8 size];
    r18 = [(id)r16 drawAtPoint:r15];
    r19 = [(id)r8 size];
    r20 = [(id)r12 drawAtPoint:r11 withAttributes:1];
    goto label_0x0dcc24;

label_0x0dc98c: ;
    if ((arg0[0x51] & 1)) goto label_0x0dc99c;

label_0x0dc99c: ;
    if (!arg0[0x28]) goto label_0x0dca30;
    r21 = [arg0[0x28] size];
    r22 = [arg0[0x28] size];
    r23 = [arg0[0x28] size];
    r24 = [arg0[0x28] size];
    r25 = [arg0[0x28] drawInRect:0 blendMode:v3 alpha:v4];
    goto label_0x0dcb08;

label_0x0dca30: ;
    if (!arg0[0x30]) goto label_0x0dcaa0;
    if (!w8) goto label_0x0dca6c;
    r26 = [arg0[0x30] size];
    r27 = [arg0[0x30] size];
    if (!arg0[0x30]) goto label_0x0dcaa4;
    if ((arg0[0x51] & 1)) goto label_0x0dcaa4;

label_0x0dca6c: ;
    r28 = [(id)v0 size];
    r29 = [arg0[0x30] size];
    goto label_0x0dcaa4;

label_0x0dcaa0: ;

label_0x0dcaa4: ;
    r30 = [(id)v0 size];
    r31 = [arg0[0x30] size];
    r32 = [UIColor whiteColor];
    r33 = [arg0[0x30] imageWithTintColor:r32 renderingMode:1];
    r34 = [(id)r33 drawInRect:r32];

label_0x0dcb08: ;
    if (arg0[0x51] != 1) goto label_0x0dcc30;
    r35 = [[NSMutableParagraphStyle alloc] init];
    r36 = [(id)r35 setAlignment:1];
    r37 = [(id)r35 setLineBreakMode:4];
    if (!arg0[0x28]) goto label_0x0dcb90;
    r38 = [UIColor colorWithWhite:4 alpha:v3];
    goto label_0x0dcb9c;

label_0x0dcb90: ;
    r39 = [(id)v0 whiteColor];
    r40 = [arg0[0x20] objectForKeyedSubscript:@"title"];
    r41 = [UIFont systemFontOfSize:@"title" weight:v3];
    r42 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    r43 = [(id)r40 drawInRect:r42 withAttributes:&local_0x8];

label_0x0dcc30: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0dcc50;
    return v30;

label_0x0dcc50: ;

label_0x0dcb9c: ;
label_0x0dcc24: ;
    return (DYVal)DYVal();
}

// [0x0dcc54..0x0dcd64]
DYVal hook_or_fn_0x0dcc54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if ((arg0[0x38] & 1)) goto label_0x0dccc0;
    r1 = [arg0[0x20] systemTabShowsTitles];
    if (arg0[0x39] != r1) goto label_0x0dccc0;
    r2 = [arg0[0x20] systemTabChoices];
    r3 = [(id)r2 objectAtIndexedSubscript:arg2];
    r4 = [(id)arg1 isEqualToDictionary:r3];
    if ((r4 & 1)) goto label_0x0dcd58;

label_0x0dccc0: ;
    r5 = [arg0[0x28] items];
    r6 = [(id)r5 objectAtIndexedSubscript:arg2];
    r7 = hook_or_fn_0x0dc01c(arg1, arg0[0x39], 0, arg0[0x3a]);
    r8 = [(id)r6 setImage:r7];
    r9 = hook_or_fn_0x0dc01c(arg1, arg0[0x39], 1, arg0[0x3a]);
    r10 = [(id)r6 setSelectedImage:r9];
    r11 = [(id)arg1 objectForKeyedSubscript:@"title"];
    r12 = [(id)r6 setAccessibilityLabel:r11];

label_0x0dcd58: ;
    return arg1;
}

// [0x0dcd64..0x0dcd90] // Refs: CATransaction
DYVal hook_or_fn_0x0dcd64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    r3 = [(id)r2 installClearEffectOnPlatter:1];
    return [CATransaction commit];
}

// [0x0dcd90..0x0dce5c] // Refs: UIView
DYVal hook_or_fn_0x0dcd90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    r1 = [arg0[0x20] systemDock];
    r2 = [(id)r1 window];
    if (!r2) goto label_0x0dcdd0;
    r3 = [(id)r1 layoutIfNeeded];

label_0x0dcdd0: ;
    r4 = [(id)r1 activePlatter];
    r5 = [(id)r4 window];
    if (!r5) goto label_0x0dce40;
    r6 = [(id)r4 isDescendantOfView:r1];
    if (!r6) goto label_0x0dce40;
    r7 = [UIView performWithoutAnimation:&local_0x0];

label_0x0dce40: ;
    r8 = [arg0[0x20] setPlatterMaterialCheckQueued:0];
    return r1;
}

// [0x0dce5c..0x0dce88] // Refs: CATransaction
DYVal hook_or_fn_0x0dce5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    r3 = [(id)r2 installClearEffectOnPlatter:1];
    return [CATransaction commit];
}

// [0x0dce88..0x0dcf44] // Refs: TKKSRuntime, UIGlassEffect
DYVal hook_or_fn_0x0dce88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = [UIGlassEffect class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0dcef4;
    if (arg2 != 1) goto label_0x0dcefc;
    r3 = [TKKSRuntime safeIntegerFrom:arg0 selectors:@[@"style"] defaultValue:-1];
    if (r3 != 1) goto label_0x0dcf08;
    r4 = [(id)arg0 tintColor];
    if (!r4) goto label_0x0dcf10;
    goto label_0x0dcf28;

label_0x0dcef4: ;
    goto label_0x0dcf30;
    r5 = [(id)v0 isEqual:arg1];
    goto label_0x0dcf30;

label_0x0dcf08: ;
    goto label_0x0dcf2c;

label_0x0dcf10: ;
    r6 = [(id)arg0 isInteractive];
    r7 = [(id)arg1 isInteractive];
    return r6;

label_0x0dcefc: ;
label_0x0dcf28: ;
label_0x0dcf2c: ;
label_0x0dcf30: ;
    return (DYVal)DYVal();
}

// [0x0dcf44..0x0dd12c] // Refs: UIGlassEffect, UIVisualEffectView
DYVal hook_or_fn_0x0dcf44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d1 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg2) goto label_0x0dcf84;
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x0dcf84;
    r2 = [(id)arg0 alpha];
    if (d0 <= 0.05) goto label_0x0dcfa8;

label_0x0dcf84: ;
    if ((*stack_chk_guard) != v8) goto label_0x0dd128;
    return 0;

label_0x0dcfa8: ;
    r3 = [UIVisualEffectView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x0dd080;
    r5 = [(id)arg0 bounds];
    r6 = [(id)arg0 convertRect:arg1 toView:v3];
    r7 = [(id)arg1 bounds];
    r8 = [(id)arg0 effect];
    r9 = [UIGlassEffect class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, arg1);
    if (!(r10 & 1)) goto label_0x0dd078;
    r11 = DY_SDK_CALL(CGRectGetMinX, r10, r9, arg1);
    r12 = DY_SDK_CALL(CGRectGetMinX, r11, r9, arg1);
    if (d1 hi 2) goto label_0x0dd078;
    r13 = DY_SDK_CALL(CGRectGetMaxX, r12, r9, arg1);
    r14 = DY_SDK_CALL(CGRectGetMaxX, r13, r9, arg1);
    if (d1 hi 2) goto label_0x0dd078;
    r15 = DY_SDK_CALL(CGRectGetMinY, r14, r9, arg1);
    r16 = DY_SDK_CALL(CGRectGetMinY, r15, r9, arg1);
    if (d1 ls 2) goto label_0x0dd0fc;
    r17 = [(id)arg0 subviews];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r18) goto label_0x0dd0e8;

label_0x0dd0a8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0dd0b8;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);
    r20 = hook_or_fn_0x0dcf44((*v8)[0], arg1, (arg2 - 1));
    if (r20) goto label_0x0dd0f0;
    if ((0 + 1) < r18) goto label_0x0dd0ac;
    r21 = [(id)r17 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r21) goto label_0x0dd0a8;

label_0x0dd0e8: ;
    goto label_0x0dd0f4;

label_0x0dd0f0: ;
    goto label_0x0dcf88;

label_0x0dd0fc: ;
    r22 = DY_SDK_CALL(CGRectGetMaxY);
    r23 = DY_SDK_CALL(CGRectGetMaxY, r22);
    if (d8 ls d9) goto label_0x0dcf88;
    goto label_0x0dd07c;

label_0x0dd128: ;

label_0x0dcf88: ;
label_0x0dd078: ;
label_0x0dd07c: ;
label_0x0dd080: ;
label_0x0dd0ac: ;
label_0x0dd0b8: ;
label_0x0dd0f4: ;
    return (DYVal)DYVal();
}

// [0x0dd12c..0x0dd34c] // Refs: NSNumber, TKKSRuntime
DYVal hook_or_fn_0x0dd12c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (!r2) goto label_0x0dd294;

label_0x0dd18c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0dd19c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x0dd19c: ;
    r4 = [v8[0] isHidden];
    if ((r4 & 1)) goto label_0x0dd27c;
    r5 = [v8[0] alpha];
    if (d0 > d8) goto label_0x0dd27c;
    r6 = [v8[0] class];
    r7 = DY_SDK_CALL(NSStringFromClass, r6);
    r8 = [(id)r7 isEqualToString:@"AWENormalModeTabBarBadgeContainerView"];
    if (!r8) goto label_0x0dd27c;
    r9 = [v8[0] subviews];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r10) goto label_0x0dd26c;

label_0x0dd200: ;
    if ((*v8) == (*v8)) goto label_0x0dd210;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x0dd210: ;
    r12 = [v8[0] isHidden];
    if ((r12 & 1)) goto label_0x0dd258;
    r13 = [v8[0] alpha];
    if (d0 > d8) goto label_0x0dd258;
    r14 = [v8[0] bounds];
    r15 = DY_SDK_CALL(CGRectIsEmpty, r14);
    if ((r15 & 1)) goto label_0x0dd258;
    r16 = [v8[0] class];
    r17 = DY_SDK_CALL(NSStringFromClass, r16);
    r18 = [(id)r17 isEqualToString:@"DUXBadge"];
    if (r18) goto label_0x0dd29c;
    if ((0 + 1) < r10) goto label_0x0dd204;
    r19 = [(id)r9 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r19) goto label_0x0dd200;
    if ((0 + 1) < r2) goto label_0x0dd190;
    r20 = [(*v8) countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (r20) goto label_0x0dd18c;

label_0x0dd294: ;
    goto label_0x0dd32c;

label_0x0dd29c: ;
    r21 = [TKKSRuntime safeStringFrom:v8[0] selectors:@[@"badgeText"]];
    r22 = [(id)r21 length];
    if (!r22) goto label_0x0dd2d0;
    goto label_0x0dd320;

label_0x0dd2d0: ;
    r23 = [TKKSRuntime safeIntegerFrom:v8[0] selectors:@[@"badgeNumber"] defaultValue:0];
    if (r23 < 1) goto label_0x0dd318;
    r24 = [NSNumber numberWithInteger:r23];
    r25 = [(id)r24 stringValue];
    goto label_0x0dd320;

label_0x0dd318: ;

label_0x0dd320: ;
    if ((*stack_chk_guard) != v8) goto label_0x0dd348;
    return @"";

label_0x0dd348: ;

label_0x0dd190: ;
label_0x0dd204: ;
label_0x0dd258: ;
label_0x0dd26c: ;
label_0x0dd27c: ;
label_0x0dd32c: ;
    return (DYVal)DYVal();
}

// [0x0dd34c..0x0dd384]
DYVal hook_or_fn_0x0dd34c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = [(id)*(arg0 + 0x20) columnHandoffUntil];
    if (d0 != arg0[0x28]) goto label_0x0dd378;
    r2 = [(id)*(arg0 + 0x20) scheduleDock];

label_0x0dd378: ;
    return *(arg0 + 0x20);
}

// [0x0dd384..0x0dd3d8] // Refs: TKKSGlassCardView
DYVal hook_or_fn_0x0dd384(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [[TKKSGlassCardView alloc] initWithCornerRadius:arg2 tintAlpha:arg3];
    r2 = [(id)r1 setPrefersClearGlass:1];
    r3 = [(id)r1 setCapsuleShape:1];
    r4 = [(id)r1 setUserInteractionEnabled:0];
    r5 = [(id)r1 setAccessibilityElementsHidden:1];
    r6 = [(id)r1 setOverrideUserInterfaceStyle:0];
    r7 = hook_or_fn_0x0db78c(r6, arg1, 0, arg3);
    r8 = [(id)r1 setCustomBlurFraction:0];
    return r1;
}

// [0x0dd3d8..0x0dd3fc]
DYVal hook_or_fn_0x0dd3d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] updateDockPresentationMask];
    return [arg0[0x20] sync];
}

// [0x0dd3fc..0x0dd4a0]
DYVal hook_or_fn_0x0dd3fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30;
    double d0 = 0.0;
    r1 = [arg0[0x20] avatarControl];
    r2 = [(id)r1 setCenter:arg2];
    r3 = [arg0[0x20] avatarImage];
    r4 = [(id)r3 setBounds:arg2];
    r5 = DY_SDK_CALL(CGRectGetWidth, r3, v30, arg2, arg3);
    r6 = [arg0[0x20] avatarImage];
    r7 = [(id)r6 layer];
    r8 = [(id)r7 setCornerRadius:d0];
    r9 = [arg0[0x20] avatarGlass];
    r10 = [(id)r9 layoutIfNeeded];
    return r9;
}

// [0x0dd4a0..0x0dd558]
DYVal hook_or_fn_0x0dd4a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v30;
    double d0 = 0.0;
    r1 = [arg0[0x20] avatarControl];
    r2 = [(id)r1 setCenter:arg2];
    r3 = [arg0[0x20] avatarImage];
    r4 = [(id)r3 setBounds:arg2];
    r5 = DY_SDK_CALL(CGRectGetWidth, r3, v30, arg2, arg3);
    r6 = [arg0[0x20] avatarImage];
    r7 = [(id)r6 layer];
    r8 = [(id)r7 setCornerRadius:d0];
    if (arg0[0x70] != 1) goto label_0x0dd550;
    return [arg0[0x20] animateDockExpansionFrom:arg2 duration:arg3];

label_0x0dd550: ;
    return v0;
}

// [0x0dd558..0x0dd5c0]
DYVal hook_or_fn_0x0dd558(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = [arg0[0x20] avatarAnimation];
    if (r1 != arg0[0x28]) goto label_0x0dd5b8;
    r2 = [arg0[0x20] setAvatarMoving:0];
    r3 = [arg0[0x20] avatarCollapsed];
    if ((r3 & 1)) goto label_0x0dd598;
    r4 = [arg0[0x20] avatarStandalone];

label_0x0dd598: ;
    r5 = [arg0[0x20] avatarGlass];
    r6 = [(id)r5 setHidden:0];
    return r5;

label_0x0dd5b8: ;
    return v0;
}

// [0x0dd5c0..0x0dd6e4]
DYVal hook_or_fn_0x0dd5c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x30, local_0x90, local_0xd8;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] countByEnumeratingWithState:&local_0x90 objects:&local_0xd8 count:16];
    if (!r1) goto label_0x0dd67c;

label_0x0dd614: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0dd624;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);

label_0x0dd624: ;
    r3 = [v8[0] center];
    r4 = [v8[0] setAlpha:0.0];
    r5 = DY_SDK_CALL(CGAffineTransformMakeScale, r4);
    r6 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r5);
    r7 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x30, &local_0x0);
    r8 = [v8[0] setTransform:&local_0x30];
    if ((0 + 1) < r1) goto label_0x0dd618;
    r9 = [arg0[0x20] countByEnumeratingWithState:&local_0x90 objects:&local_0xd8 count:16];
    if (r9) goto label_0x0dd614;
    r10 = [arg0[0x28] idleCollapseBtn];
    r11 = [(id)r10 setAlpha:1];
    r12 = [arg0[0x28] idleCollapseBtn];
    r13 = [(id)r12 setTransform:&local_0x30];
    if ((*stack_chk_guard) != CGAffineTransformIdentity) goto label_0x0dd6e0;
    return r12;

label_0x0dd6e0: ;

label_0x0dd618: ;
label_0x0dd67c: ;
    return (DYVal)DYVal();
}

// [0x0dd6e4..0x0dd760]
DYVal hook_or_fn_0x0dd6e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] idleCollapsed];
    if (!r1) goto label_0x0dd74c;
    r2 = [arg0[0x28] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x0dd748;

label_0x0dd71c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0dd72c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x28]);
    r4 = [(*v8)[0] setHidden:1];
    if ((0 + 1) < r2) goto label_0x0dd720;
    r5 = [arg0[0x28] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x0dd71c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0dd75c;
    return arg0[0x28];

label_0x0dd75c: ;

label_0x0dd720: ;
label_0x0dd72c: ;
label_0x0dd748: ;
label_0x0dd74c: ;
    return (DYVal)DYVal();
}

// [0x0dd760..0x0dd868]
DYVal hook_or_fn_0x0dd760(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x30, local_0x60, local_0xa8;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] countByEnumeratingWithState:&local_0x60 objects:&local_0xa8 count:16];
    if (!r1) goto label_0x0dd808;

label_0x0dd79c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0dd7ac;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);

label_0x0dd7ac: ;
    r3 = [v8[0] setAlpha:1];
    r4 = [arg0[0x28] systemDock];
    if (v8[0] == r4) goto label_0x0dd7ec;
    r5 = [v8[0] setTransform:&local_0x30];
    if ((0 + 1) < r1) goto label_0x0dd7a0;
    r6 = [arg0[0x20] countByEnumeratingWithState:&local_0x60 objects:&local_0xa8 count:16];
    if (r6) goto label_0x0dd79c;
    r7 = [arg0[0x28] idleCollapseBtn];
    r8 = [(id)r7 setAlpha:0.0];
    r9 = DY_SDK_CALL(CGAffineTransformMakeScale, r7, &local_0x60, &local_0xa8);
    r10 = [arg0[0x28] idleCollapseBtn];
    r11 = [(id)r10 setTransform:&local_0x30];
    if ((*stack_chk_guard) != &local_0x0) goto label_0x0dd864;
    return r10;

label_0x0dd864: ;

label_0x0dd7a0: ;
label_0x0dd7ec: ;
label_0x0dd808: ;
    return (DYVal)DYVal();
}

// [0x0dd868..0x0dd8c8]
DYVal hook_or_fn_0x0dd868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v0;
    r1 = [arg0[0x20] idleCollapsed];
    if ((r1 & 1)) goto label_0x0dd8c0;
    r2 = [arg0[0x20] idleCollapseBtn];
    r3 = [(id)r2 setHidden:1];
    r4 = [arg0[0x20] idleCollapseBtn];
    r5 = [(id)r4 setTransform:&local_0x0];
    r6 = [arg0[0x20] scheduleDock];

label_0x0dd8c0: ;
    return v0;
}

// [0x0dd8c8..0x0dd9b0] // Refs: TKKSConfig
DYVal hook_or_fn_0x0dd8c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d8 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x0dd93c;
    r1 = [(id)*(arg0 + 0x20) applied];
    if (!r1) goto label_0x0dd93c;
    r2 = [(id)*(arg0 + 0x20) bar];
    r3 = [(id)r2 window];
    if (!r3) goto label_0x0dd938;
    r4 = [(id)*(arg0 + 0x20) bar];
    r5 = [(id)r4 isHidden];
    if (!(r5 & 1)) goto label_0x0dd948;

label_0x0dd93c: ;
    return *(arg0 + 0x20);

label_0x0dd948: ;
    r6 = [(id)*(arg0 + 0x20) bar];
    r7 = [(id)r6 alpha];
    if (d8 > 0.05) goto label_0x0dd93c;
    r8 = [TKKSConfig shared];
    r9 = [(id)r8 dockAutoCollapseSeconds];
    if (r9 < 1) goto label_0x0dd93c;
    r10 = [(id)*(arg0 + 0x20) setIdleDockCollapsed:1 animated:1];
    goto label_0x0dd93c;

label_0x0dd938: ;
    return (DYVal)DYVal();
}

// [0x0dd9b0..0x0ddaec] // Refs: UIView
DYVal hook_or_fn_0x0dd9b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    DYVal v5, v6, v7, w0;
    double d8 = 0.0;
    if (!arg1) goto label_0x0ddacc;
    if (!*(arg0 + 0x20)) goto label_0x0ddacc;
    r1 = [(id)arg1 gravity];
    r2 = [(id)*(arg0 + 0x20) gyroRightSide];
    if (d8 <= 0.18) goto label_0x0dda04;
    goto label_0x0dda14;

label_0x0dda04: ;

label_0x0dda14: ;
    r3 = [(id)*(arg0 + 0x20) gyroRightSide];
    if (((d8 <= -0.18) ? w0 : 0) == r3) goto label_0x0ddacc;
    r4 = [(id)*(arg0 + 0x20) setGyroRightSide:((d8 <= -0.18) ? w0 : 0)];
    r5 = [(id)*(arg0 + 0x20) idleCollapsed];
    if (!r5) goto label_0x0ddacc;
    r6 = [(id)*(arg0 + 0x20) bar];
    if (!r6) goto label_0x0ddacc;
    r7 = [(id)*(arg0 + 0x20) idleCollapseBtn];
    if (!r7) goto label_0x0ddacc;
    r8 = [(id)*(arg0 + 0x20) bar];
    r9 = [(id)*(arg0 + 0x20) idleCollapsePillFrameInBar:r8];
    r10 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return arg1;

label_0x0ddacc: ;
    return (DYVal)DYVal();
}

// [0x0ddaec..0x0ddb24]
DYVal hook_or_fn_0x0ddaec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] idleCollapseBtn];
    r2 = [(id)r1 setFrame:CGRectMake(d0, d1, d2, d3)];
    return r1;
}

// [0x0ddb24..0x0ddb88]
DYVal hook_or_fn_0x0ddb24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    if (arg0[0x30] != 1) goto label_0x0ddb80;
    r2 = [arg0[0x28] publish];
    r3 = [(id)r2 setTransform:&local_0x0];

label_0x0ddb80: ;
    return v0;
}

// [0x0ddb88..0x0ddbcc]
DYVal hook_or_fn_0x0ddb88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    if (arg0[0x28] != 1) goto label_0x0ddbb0;
    goto label_0x0ddbb8;

label_0x0ddbb0: ;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale);
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;

label_0x0ddbb8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSFullScreenBar

@implementation TKKSFullScreenBar

// [0x0ddbcc..0x0ddc44]
- (id)init {
    DYVal r1, r2, r3, r4;
    r1 = [super init];
    if (!r1) goto label_0x0ddc38;
    r2 = [NSHashTable weakObjectsHashTable];
    *(r1 + 0x20) = r2;
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [(id)r3 addObserver:r1 selector:@selector(changed:) name:@"TKKSConfigDidChangeNotification" object:0];

label_0x0ddc38: ;
    return r1;
}

// [0x0ddc44..0x0ddc4c]
- (void)changed:(id)changed {
    [self update:0];
    return;
}

// [0x0ddc4c..0x0de0d4]
- (void)update:(id)update {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x170, local_0x20, local_0x60, local_0xa0, local_0xe8, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v29, v8;
    r1 = [self bar];
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 homeVideoFullScreen];
    if (!r3) goto label_0x0ddfc4;
    r4 = [(id)r2 homeDockEnabled];
    if ((r4 & 1)) goto label_0x0ddfc4;
    r5 = [(id)r2 floatingTabBarEnabled];
    if ((r5 & 1)) goto label_0x0ddfc4;
    r6 = [self tabs];
    r7 = [TKKSRuntime safeIntegerFrom:r6 selectors:@[@"selectedIndex"] defaultValue:-1];
    if (!update) goto label_0x0dded0;

label_0x0ddcf4: ;
    r8 = hook_or_fn_0x0d89c4(update);
    r9 = [(id)r8 objectForKeyedSubscript:@"id"];
    r10 = [(id)r9 isEqual:@"home"];
    if (!(r10 & 1)) goto label_0x0ddfc4;

label_0x0ddd30: ;
    r11 = [self active];
    if (!r11) goto label_0x0ddd70;
    r12 = [(id)r1 backgroundColor];
    r13 = [UIColor clearColor];
    r14 = [(id)r12 isEqual:r13];
    if ((r14 & 1)) goto label_0x0ddd8c;

label_0x0ddd70: ;
    r15 = [(id)r1 backgroundColor];
    r16 = [self setNativeColor:r15];

label_0x0ddd8c: ;
    r17 = [self setActive:1];
    r18 = [(id)r1 backgroundColor];
    r19 = [UIColor clearColor];
    r20 = [(id)r18 isEqual:r19];
    if ((r20 & 1)) goto label_0x0ddde8;
    r21 = [UIColor clearColor];
    r22 = [(id)r1 setBackgroundColor:r21];
    r23 = [@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"] countByEnumeratingWithState:&local_0x20 objects:&local_0xf0 count:16];
    if (!r23) goto label_0x0ddec8;

label_0x0dde10: ;
    if ((*v8) == (*v8)) goto label_0x0dde20;
    r24 = DY_SDK_CALL(objc_enumerationMutation, @[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"]);

label_0x0dde20: ;
    r25 = [NSArray arrayWithObjects:&local_0xe8 count:1];
    r26 = [TKKSRuntime safeObjectFrom:r1 selectors:r25];
    r27 = [UIView class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r26, r27, r1, r25);
    if (!(r28 & 1)) goto label_0x0ddea8;
    if (r26 == r1) goto label_0x0ddea8;
    r29 = [(id)r26 isHidden];
    if ((r29 & 1)) goto label_0x0ddea8;
    r30 = [(id)r26 isDescendantOfView:r1];
    if (!r30) goto label_0x0ddea8;
    r31 = [self hiddenViews];
    r32 = [(id)r31 addObject:r26];
    r33 = [(id)r26 setHidden:1];
    if ((0 + 1) < r23) goto label_0x0dde14;
    r34 = [@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"] countByEnumeratingWithState:&local_0x20 objects:&local_0xf0 count:16];
    if (r34) goto label_0x0dde10;

label_0x0ddec8: ;
    goto label_0x0de0b0;

label_0x0dded0: ;
    r35 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"tabBarButtons"]];
    r36 = [NSArray class];
    r37 = DY_SDK_CALL(objc_opt_isKindOfClass, r35, r36, r1, @[@"tabBarButtons"]);
    if (!(r37 & 1)) goto label_0x0ddfa0;
    r38 = [(id)r35 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (!r38) goto label_0x0ddf98;

label_0x0ddf20: ;

label_0x0ddf24: ;
    if ((*v8) == (*v8)) goto label_0x0ddf34;
    r39 = DY_SDK_CALL(objc_enumerationMutation, r35);

label_0x0ddf34: ;
    r40 = [UIView class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r40);
    if (!(r41 & 1)) goto label_0x0ddf80;
    if (((@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"] >> 63) & 1)) goto label_0x0ddf6c;
    r42 = [TKKSRuntime safeIntegerFrom:v8[0] selectors:@[@"validIndex"] defaultValue:-1];
    if (r42 == @[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"]) goto label_0x0ddfa8;
    goto label_0x0ddf80;

label_0x0ddf6c: ;
    r43 = [(id)v0 safeIntegerFrom:v2 selectors:@[@"status"] defaultValue:0];
    if (r43 == 2) goto label_0x0ddfa8;
    if ((0 + 1) < r38) goto label_0x0ddf24;
    r44 = [(id)r35 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (r44) goto label_0x0ddf20;

label_0x0ddf98: ;
    goto label_0x0ddfac;
    goto label_0x0ddfbc;
    if (0) goto label_0x0ddcf4;

label_0x0ddfbc: ;
    if (!@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"]) goto label_0x0ddd30;
    r45 = [(0 + 1) active];
    if (!r45) goto label_0x0de0b0;
    r46 = [(id)r1 backgroundColor];
    r47 = [UIColor clearColor];
    r48 = [(id)r46 isEqual:r47];
    if (!r48) goto label_0x0de01c;
    r49 = [(0 + 1) nativeColor];
    r50 = [(id)r1 setBackgroundColor:r49];
    r51 = [(0 + 1) hiddenViews];
    r52 = [(id)r51 countByEnumeratingWithState:&local_0x60 objects:&local_0x170 count:16];
    if (!r52) goto label_0x0de088;

label_0x0de048: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0de058;
    r53 = DY_SDK_CALL(objc_enumerationMutation, r51);

label_0x0de058: ;
    r54 = [v8[0] isHidden];
    if (!r54) goto label_0x0de06c;
    r55 = [v8[0] setHidden:0];
    if ((0 + 1) < r52) goto label_0x0de04c;
    r56 = [(id)r51 countByEnumeratingWithState:&local_0x60 objects:&local_0x170 count:16];
    if (r56) goto label_0x0de048;
    r57 = [(0 + 1) hiddenViews];
    r58 = [(id)r57 removeAllObjects];
    r59 = [(0 + 1) setActive:0];
    if ((*stack_chk_guard) != v8) goto label_0x0de0d0;
    return;

label_0x0de0d0: ;

label_0x0ddde8: ;
label_0x0dde14: ;
label_0x0ddea8: ;
label_0x0ddf80: ;
label_0x0ddfa0: ;
label_0x0ddfa8: ;
label_0x0ddfac: ;
label_0x0ddfc4: ;
label_0x0de01c: ;
label_0x0de04c: ;
label_0x0de06c: ;
label_0x0de088: ;
label_0x0de0b0: ;
    return;
}

// [0x0de0d4..0x0de0e8]
- (id)bar {
    return self->_bar;
}

// [0x0de0e8..0x0de0ec]
- (void)setBar:(id)bar {
    self->_bar = bar;
    return;
}

// [0x0de0ec..0x0de100]
- (id)tabs {
    return self->_tabs;
}

// [0x0de100..0x0de104]
- (void)setTabs:(id)tabs {
    self->_tabs = tabs;
    return;
}

// [0x0de104..0x0de108]
- (id)hiddenViews {
    return self->_hiddenViews;
}

// [0x0de108..0x0de124]
- (void)setHiddenViews:(id)hiddenViews {
    self->_hiddenViews = hiddenViews;
    return;
}

// [0x0de124..0x0de128]
- (id)nativeColor {
    return self->_nativeColor;
}

// [0x0de128..0x0de144]
- (void)setNativeColor:(id)nativeColor {
    self->_nativeColor = nativeColor;
    return;
}

// [0x0de144..0x0de148]
- (BOOL)active {
    return self->_active;
}

// [0x0de148..0x0de14c]
- (void)setActive:(BOOL)active {
    self->_active = active;
    return;
}

// [0x0de14c..0x0de170]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
