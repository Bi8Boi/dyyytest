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
    if (DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x0db7fc;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsDYskinDockBlurPercent");
    if (!r2) goto label_0x0db7e0;
    r3 = DYMsg(r2, @selector(integerValue));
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
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r3 = DYMsg(arg0[0x20], @selector(navigation));
    r4 = DYMsg(arg0[0x20], @selector(selection));
    r5 = DYMsg(arg0[0x20], @selector(publish));
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 3);
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (!r7) goto label_0x0db920;

label_0x0db8a8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0db8b8;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg((*DYVal(v8))[0], @selector(overrideUserInterfaceStyle));
    if (r9 == arg0[0x28]) goto label_0x0db8d0;
    r10 = DYMsg((*DYVal(v8))[0], @selector(setOverrideUserInterfaceStyle:), arg0[0x28]);

label_0x0db8d0: ;
    r11 = DYMsg(arg0[0x20], @selector(selection));
    r12 = DYMsg((*DYVal(v8))[0], @selector(setCustomBlurFraction:), v2);
    if ((0 + 1) < r7) goto label_0x0db8ac;
    r13 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (r13) goto label_0x0db8a8;
    r14 = DYMsg(arg0[0x20], @selector(idleCollapseGlass));
    if (!r14) goto label_0x0db95c;
    r15 = DYMsg(arg0[0x20], @selector(idleCollapseGlass));
    r16 = DYMsg(r15, @selector(setCustomBlurFraction:), &local_0x0);

label_0x0db95c: ;
    r17 = DYMsg(arg0[0x20], @selector(avatarGlass));
    if (!r17) goto label_0x0db994;
    r18 = DYMsg(arg0[0x20], @selector(avatarGlass));
    r19 = DYMsg(r18, @selector(setCustomBlurFraction:), v2);
    r20 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    if (stack_chk_guard != v8) goto label_0x0db9a8;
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
    r1 = DYMsg(arg0, @selector(count));
    if (!r1) goto label_0x0dba34;
    r2 = DYMsg(arg0, @selector(count));
    if (0 >= r2) goto label_0x0dba3c;
    r3 = DYMsg(arg0, @selector(objectAtIndexedSubscript:), 0);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r3, @[@"status"], 0);
    if (r4 == 2) goto label_0x0dbbe0;
    goto label_0x0db9f4;

label_0x0dba34: ;
    goto label_0x0dbbe4;

label_0x0dba3c: ;
    r5 = DYMsg(r4, @selector(safeObjectFrom:selectors:), arg2, @[@"selectedViewController"]);
    if (!r5) goto label_0x0dbab4;

label_0x0dba68: ;
    r6 = DYMsg(arg0, @selector(count));
    if ((-1 + 1) >= r6) goto label_0x0dbab4;
    r7 = DYMsg(arg0, @selector(objectAtIndexedSubscript:), (-1 + 1));
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r7, @[@"viewController"]);
    if (r8 != r5) goto label_0x0dba68;
    goto label_0x0dbbdc;

label_0x0dbab4: ;
    r9 = DYMsg(arg0, @selector(count));
    if (0 >= r9) goto label_0x0dbb24;
    r10 = DYMsg(arg0, @selector(objectAtIndexedSubscript:), 0);
    r11 = DYMsg(r10, @selector(accessibilityTraits));
    if (0 != r9) goto label_0x0dbbd4;
    r12 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r10, r12, 0);
    if (!(r13 & 1)) goto label_0x0dbb18;
    r14 = DYMsg(r10, @selector(isSelected));
    if ((r14 & 1)) goto label_0x0dbbd8;
    goto label_0x0dbb1c;

label_0x0dbb1c: ;
    goto label_0x0dbac8;

label_0x0dbb24: ;
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), arg2, @[@"selectedIndex"], -1);
    if (((r15 >> 63) & 1)) goto label_0x0dbb4c;
    r16 = DYMsg(arg0, @selector(count));
    if (r15 < r16) goto label_0x0dbbd8;

label_0x0dbb4c: ;
    if (!arg3) goto label_0x0dbb64;
    r17 = DYMsg(arg0, @selector(indexOfObjectIdenticalTo:), arg3);
    if (r17 != 9223372036854775807) goto label_0x0dbc0c;

label_0x0dbb64: ;
    r18 = DYMsg(v4, @selector(length));
    if (!r18) goto label_0x0dbc04;
    r19 = DYMsg(arg1, @selector(count));
    r20 = DYMsg(arg0, @selector(count));
    if (r19 != r20) goto label_0x0dbc04;
    r21 = DYMsg(arg1, @selector(count));
    if (0 >= r21) goto label_0x0dbc04;
    r22 = DYMsg(arg1, @selector(objectAtIndexedSubscript:), 0);
    r23 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"id");
    r24 = DYMsg(r23, @selector(isEqualToString:), v4);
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
    r1 = DYMsg(arg0, @selector(isHidden));
    if (((arg1 >> 63) & 1)) goto label_0x0dbcf8;
    if ((r1 & 1)) goto label_0x0dbcf8;
    r2 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x0dbc88;
    r4 = DYMsg(arg0, @selector(text));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x0dbc88;
    r6 = DYMsg(arg0, @selector(text));
    goto label_0x0dbcf8;
    r7 = DYMsg(arg0, @selector(subviews));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r8) goto label_0x0dbce8;

label_0x0dbca8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0dbcb8;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x0dbc14((*DYVal(v8))[0], (arg1 - 1));
    r11 = DYMsg(r10, @selector(length));
    if (r11) goto label_0x0dbcf4;
    if ((0 + 1) < r8) goto label_0x0dbcac;
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x0dbca8;

label_0x0dbcec: ;
    goto label_0x0dbcf8;
    if (stack_chk_guard != v8) goto label_0x0dbd10;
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), arg0);
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg0, arg3);
    if (!(r4 & 1)) goto label_0x0dbda8;
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(r6, @selector(length));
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
    r1 = DYMsg(arg0, @selector(isEqualToString:), @"home");
    if (!r1) goto label_0x0dbdf4;
    if ((arg1 - 1) >= 4) goto label_0x0dbe18;
    goto label_0x0dbea4;

label_0x0dbdf4: ;
    r2 = DYMsg(arg0, @selector(isEqualToString:), @"friends");
    if (!r2) goto label_0x0dbe24;
    if ((arg1 - 1) >= 4) goto label_0x0dbe48;
    goto label_0x0dbea4;

label_0x0dbe18: ;
    goto label_0x0dbea8;

label_0x0dbe24: ;
    r3 = DYMsg(arg0, @selector(isEqualToString:), @"messages");
    if (!r3) goto label_0x0dbe54;
    if (0x761a07 >= 4) goto label_0x0dbe78;
    goto label_0x0dbea4;

label_0x0dbe48: ;
    goto label_0x0dbea8;

label_0x0dbe54: ;
    r4 = DYMsg(arg0, @selector(isEqualToString:), @"profile");
    if (!r4) goto label_0x0dbe84;
    if (0x75fa67 >= 4) goto label_0x0dbeb8;
    goto label_0x0dbea4;

label_0x0dbe78: ;
    goto label_0x0dbea8;

label_0x0dbe84: ;
    r5 = DYMsg(arg0, @selector(isEqualToString:), @"shop");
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
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r3 = DYMsg(r2, @selector(setOverrideUserInterfaceStyle:), 1);
    if (arg0[0x30] != 1) goto label_0x0dbf24;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    goto label_0x0dbf30;

label_0x0dbf24: ;
    r5 = DYMsg(v0, @selector(whiteColor));
    r6 = DYMsg(arg0[0x20], @selector(setTintColor:), r5);
    r7 = DYMsg(arg0[0x20], @selector(tintColor));
    r8 = DYMsg(r7, @selector(colorWithAlphaComponent:), r5);
    r9 = DYMsg(arg0[0x20], @selector(setUnselectedItemTintColor:), r8);
    return DYMsg(objc_getClass("CATransaction"), @selector(commit));

label_0x0dbf30: ;
    return (DYVal)DYVal();
}

// [0x0dbf84..0x0dc01c] // Refs: CATransaction
DYVal hook_or_fn_0x0dbf84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x10;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r3 = DYMsg(arg0[0x20], @selector(enumerateObjectsUsingBlock:), &local_0x10);
    r4 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    return r4;
}

// [0x0dc01c..0x0dc314] // Keys: DYInsDockCustomIconsEnabled | Refs: NSUserDefaults, UIGraphicsImageRenderer, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x0dc01c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x18;
    DYVal v2, v3;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"id");
    r2 = DYMsg(r1, @selector(isEqualToString:), @"dockAvatar");
    if (!(r2 & 1)) goto label_0x0dc07c;
    goto label_0x0dc26c;

label_0x0dc07c: ;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"symbol");
    r4 = DYMsg(r3, @selector(isEqualToString:), @"chevron.left");
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(boolForKey:), @"DYInsDockCustomIconsEnabled");
    r7 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"id");
    if (!r6) goto label_0x0dc138;
    if ((r4 & 1)) goto label_0x0dc138;
    r8 = DYMsg(((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), @selector(length));
    if (!r8) goto label_0x0dc134;
    r9 = DYMsg(@"dock_", @selector(stringByAppendingString:), ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)));
    r10 = hook_or_fn_0x492c50(r9, ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)));
    goto label_0x0dc138;

label_0x0dc134: ;
    r11 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"symbol");
    r12 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    if (!0) goto label_0x0dc288;

label_0x0dc18c: ;
    r13 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:), v2);
    r14 = DYMsg(r13, @selector(imageWithActions:), &local_0x18);
    r15 = DYMsg(r14, @selector(imageWithRenderingMode:), 1);
    return r15;

label_0x0dc288: ;
    if (!r14) goto label_0x0dc2b0;
    r16 = DYMsg(r11, @selector(stringByAppendingString:), @".fill");
    r17 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), r16, r12);
    if (!r17) goto label_0x0dc2d8;
    goto label_0x0dc2f4;

label_0x0dc2d8: ;
    r18 = DYMsg(r17[0xce8], @selector(systemImageNamed:withConfiguration:), r11, r12);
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
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r3 = DYMsg(arg0[0x20], @selector(items));
    r4 = DYMsg(r3, @selector(objectAtIndexedSubscript:), arg0[0x28]);
    r5 = DYMsg(arg0[0x20], @selector(setSelectedItem:), r4);
    return DYMsg(objc_getClass("CATransaction"), @selector(commit));
}

// [0x0dc370..0x0dc440]
DYVal hook_or_fn_0x0dc370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg1) goto label_0x0dc424;
    if (((arg2 >> 63) & 1)) goto label_0x0dc424;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, arg1, arg2, v30);
    if (!(r1 & 1)) goto label_0x0dc3ac;
    r2 = DYMsg(arg0, @selector(bounds));
    r3 = DYCallSDK(CGRectIsEmpty, r2, arg1, arg2, v30);
    if (!(r3 & 1)) goto label_0x0dc41c;
    r4 = DYMsg(arg0, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x0dc408;

label_0x0dc3cc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0dc3dc;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x0dc370((*DYVal(v8))[0], arg1, (arg2 - 1));
    if (r7) goto label_0x0dc414;
    if ((0 + 1) < r5) goto label_0x0dc3d0;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x0dc3cc;
    goto label_0x0dc424;
    goto label_0x0dc424;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0dc43c;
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
    r1 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), arg2);
    r2 = hook_or_fn_0x0dc01c(r1, arg0[0x30], 0, arg0[0x31]);
    r3 = DYMsg(arg1, @selector(setImage:), r2);
    r4 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), arg2);
    r5 = hook_or_fn_0x0dc01c(r4, arg0[0x30], 1, arg0[0x31]);
    r6 = DYMsg(arg1, @selector(setSelectedImage:), r5);
    return r4;
}

// [0x0dc4ec..0x0dc518] // Refs: CATransaction
DYVal hook_or_fn_0x0dc4ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r3 = DYMsg(r2, @selector(setSelectedItem:), 1);
    return DYMsg(objc_getClass("CATransaction"), @selector(commit));
}

// [0x0dc518..0x0dc540]
DYVal hook_or_fn_0x0dc518(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88b9b0 != -1) goto label_0x0dc52c;
    return arg0;

label_0x0dc52c: ;
    return DYCallSDK(dispatch_once, 0x88b9b0, __global_block_0x0dc540);
}

// [0x0dc540..0x0dc5f0] // GlobalBlock struct @ 0x73d538 | Refs: AWEMaskWindow, AWEMaskWindowLongPressGestureRecognizer, TKKSRuntime
DYVal __global_block_invoke_0x0dc540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x40, local_0x8;
    DYVal v0;
    if (!DYCallSDK(NSClassFromString, @"AWEMaskWindowLongPressGestureRecognizer")) goto label_0x0dc5e0;
    r1 = DYMsg(DYCallSDK(NSClassFromString, @"AWEMaskWindow"), @selector(instancesRespondToSelector:), @selector(gestureRecognizerShouldBegin:));
    if (!r1) goto label_0x0dc5e0;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEMaskWindow"), @selector(gestureRecognizerShouldBegin:), &local_0x8);
    *(&local_0x40 + 0x18) = r2;
    r3 = __Block_object_dispose(&local_0x40, 8, DYCallSDK(NSClassFromString, @"AWEMaskWindow"), @selector(gestureRecognizerShouldBegin:));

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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(homeDockEnabled));
    if (!r2) goto label_0x0dc768;
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg2, arg0[0x28], arg2, v30);
    if (!(r3 & 1)) goto label_0x0dc768;
    r4 = DYMsg(arg2, @selector(locationInView:), arg1);
    r5 = DYMsg(arg1, @selector(hitTest:withEvent:), 0, v30);
    if (!r5) goto label_0x0dc69c;

label_0x0dc65c: ;
    if (r5 == arg1) goto label_0x0dc69c;
    r6 = DYCallSDK(objc_getAssociatedObject, r5, g_data_0x88b358);
    if (r6) goto label_0x0dc79c;
    r7 = DYMsg(r5, @selector(superview));
    if (r7) goto label_0x0dc65c;

label_0x0dc69c: ;
    r8 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b368);
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r9) goto label_0x0dc758;

label_0x0dc6d8: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x0dc6e8;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x0dc6e8: ;
    r11 = DYMsg(v8[0], @selector(window));
    if (r11 != arg1) goto label_0x0dc70c;
    r12 = DYMsg(v8[0], @selector(isHidden));
    if (!r12) goto label_0x0dc71c;
    if ((0 + 1) < r9) goto label_0x0dc6dc;
    goto label_0x0dc74c;

label_0x0dc71c: ;
    r13 = DYMsg(v8[0], @selector(activePlatter));
    if (!r13) goto label_0x0dc710;
    if (!r5) goto label_0x0dc710;
    r14 = DYMsg(r5, @selector(isDescendantOfView:), v8[0]);
    if ((r14 & 1)) goto label_0x0dc7ac;
    goto label_0x0dc710;
    r15 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r15) goto label_0x0dc6d8;
    r16 = ((0 + 1)[0x20][0x8][0x18])(arg1, (0 + 1)[0x30], arg2, &local_0x50);
    if (stack_chk_guard != (0 + 1)[0x20][0x8][0x18]) goto label_0x0dc7c4;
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
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYCallSDK(CGContextTranslateCTM, r1, arg1, v30, arg3);
    r3 = DYMsg(arg1, @selector(CGContext));
    r4 = DYCallSDK(CGContextScaleCTM, r3, arg1, v30, arg3);
    r5 = DYMsg(arg1, @selector(CGContext));
    r6 = DYCallSDK(CGContextTranslateCTM, r5, arg1, v30, arg3);
    if (arg0[0x50] != 1) goto label_0x0dc98c;
    r7 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, arg3);
    r8 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"chevron.left", r7);
    r9 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"chevron.left", r7);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x48, &local_0x38, 2);
    r12 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"title");
    r13 = DYMsg(r12, @selector(sizeWithAttributes:), r11);
    r14 = DYMsg(r8, @selector(size));
    r15 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r16 = DYMsg(r8, @selector(imageWithTintColor:renderingMode:), r15, 1);
    r17 = DYMsg(r8, @selector(size));
    r18 = DYMsg(r16, @selector(drawAtPoint:), r15);
    r19 = DYMsg(r8, @selector(size));
    r20 = DYMsg(r12, @selector(drawAtPoint:withAttributes:), r11, 1);
    goto label_0x0dcc24;

label_0x0dc98c: ;
    if ((arg0[0x51] & 1)) goto label_0x0dc99c;

label_0x0dc99c: ;
    if (!arg0[0x28]) goto label_0x0dca30;
    r21 = DYMsg(arg0[0x28], @selector(size));
    r22 = DYMsg(arg0[0x28], @selector(size));
    r23 = DYMsg(arg0[0x28], @selector(size));
    r24 = DYMsg(arg0[0x28], @selector(size));
    r25 = DYMsg(arg0[0x28], @selector(drawInRect:blendMode:alpha:), 0, v3, v4);
    goto label_0x0dcb08;

label_0x0dca30: ;
    if (!arg0[0x30]) goto label_0x0dcaa0;
    if (!w8) goto label_0x0dca6c;
    r26 = DYMsg(arg0[0x30], @selector(size));
    r27 = DYMsg(arg0[0x30], @selector(size));
    if (!arg0[0x30]) goto label_0x0dcaa4;
    if ((arg0[0x51] & 1)) goto label_0x0dcaa4;

label_0x0dca6c: ;
    r28 = DYMsg(v0, @selector(size));
    r29 = DYMsg(arg0[0x30], @selector(size));
    goto label_0x0dcaa4;

label_0x0dcaa0: ;

label_0x0dcaa4: ;
    r30 = DYMsg(v0, @selector(size));
    r31 = DYMsg(arg0[0x30], @selector(size));
    r32 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r33 = DYMsg(arg0[0x30], @selector(imageWithTintColor:renderingMode:), r32, 1);
    r34 = DYMsg(r33, @selector(drawInRect:), r32);

label_0x0dcb08: ;
    if (arg0[0x51] != 1) goto label_0x0dcc30;
    r35 = DYMsg(DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(alloc)), @selector(init));
    r36 = DYMsg(r35, @selector(setAlignment:), 1);
    r37 = DYMsg(r35, @selector(setLineBreakMode:), 4);
    if (!arg0[0x28]) goto label_0x0dcb90;
    r38 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 4, v3);
    goto label_0x0dcb9c;

label_0x0dcb90: ;
    r39 = DYMsg(v0, @selector(whiteColor));
    r40 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"title");
    r41 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"title", v3);
    r42 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    r43 = DYMsg(r40, @selector(drawInRect:withAttributes:), r42, &local_0x8);

label_0x0dcc30: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x0dcc50;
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
    r1 = DYMsg(arg0[0x20], @selector(systemTabShowsTitles));
    if (arg0[0x39] != r1) goto label_0x0dccc0;
    r2 = DYMsg(arg0[0x20], @selector(systemTabChoices));
    r3 = DYMsg(r2, @selector(objectAtIndexedSubscript:), arg2);
    r4 = DYMsg(arg1, @selector(isEqualToDictionary:), r3);
    if ((r4 & 1)) goto label_0x0dcd58;

label_0x0dccc0: ;
    r5 = DYMsg(arg0[0x28], @selector(items));
    r6 = DYMsg(r5, @selector(objectAtIndexedSubscript:), arg2);
    r7 = hook_or_fn_0x0dc01c(arg1, arg0[0x39], 0, arg0[0x3a]);
    r8 = DYMsg(r6, @selector(setImage:), r7);
    r9 = hook_or_fn_0x0dc01c(arg1, arg0[0x39], 1, arg0[0x3a]);
    r10 = DYMsg(r6, @selector(setSelectedImage:), r9);
    r11 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"title");
    r12 = DYMsg(r6, @selector(setAccessibilityLabel:), r11);

label_0x0dcd58: ;
    return arg1;
}

// [0x0dcd64..0x0dcd90] // Refs: CATransaction
DYVal hook_or_fn_0x0dcd64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r3 = DYMsg(r2, @selector(installClearEffectOnPlatter:), 1);
    return DYMsg(objc_getClass("CATransaction"), @selector(commit));
}

// [0x0dcd90..0x0dce5c] // Refs: UIView
DYVal hook_or_fn_0x0dcd90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(systemDock));
    r2 = DYMsg(r1, @selector(window));
    if (!r2) goto label_0x0dcdd0;
    r3 = DYMsg(r1, @selector(layoutIfNeeded));

label_0x0dcdd0: ;
    r4 = DYMsg(r1, @selector(activePlatter));
    r5 = DYMsg(r4, @selector(window));
    if (!r5) goto label_0x0dce40;
    r6 = DYMsg(r4, @selector(isDescendantOfView:), r1);
    if (!r6) goto label_0x0dce40;
    r7 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);

label_0x0dce40: ;
    r8 = DYMsg(arg0[0x20], @selector(setPlatterMaterialCheckQueued:), 0);
    return r1;
}

// [0x0dce5c..0x0dce88] // Refs: CATransaction
DYVal hook_or_fn_0x0dce5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r3 = DYMsg(r2, @selector(installClearEffectOnPlatter:), 1);
    return DYMsg(objc_getClass("CATransaction"), @selector(commit));
}

// [0x0dce88..0x0dcf44] // Refs: TKKSRuntime, UIGlassEffect
DYVal hook_or_fn_0x0dce88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = DYMsg(objc_getClass("UIGlassEffect"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0dcef4;
    if (arg2 != 1) goto label_0x0dcefc;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), arg0, @[@"style"], -1);
    if (r3 != 1) goto label_0x0dcf08;
    r4 = DYMsg(arg0, @selector(tintColor));
    if (!r4) goto label_0x0dcf10;
    goto label_0x0dcf28;

label_0x0dcef4: ;
    goto label_0x0dcf30;
    r5 = DYMsg(v0, @selector(isEqual:), arg1);
    goto label_0x0dcf30;

label_0x0dcf08: ;
    goto label_0x0dcf2c;

label_0x0dcf10: ;
    r6 = DYMsg(arg0, @selector(isInteractive));
    r7 = DYMsg(arg1, @selector(isInteractive));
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
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x0dcf84;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x0dcfa8;

label_0x0dcf84: ;
    if (stack_chk_guard != v8) goto label_0x0dd128;
    return 0;

label_0x0dcfa8: ;
    r3 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x0dd080;
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = DYMsg(arg0, @selector(convertRect:toView:), arg1, v3);
    r7 = DYMsg(arg1, @selector(bounds));
    r8 = DYMsg(arg0, @selector(effect));
    r9 = DYMsg(objc_getClass("UIGlassEffect"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, arg1);
    if (!(r10 & 1)) goto label_0x0dd078;
    r11 = DYCallSDK(CGRectGetMinX, r10, r9, arg1);
    r12 = DYCallSDK(CGRectGetMinX, r11, r9, arg1);
    if (d1 > 2) goto label_0x0dd078;
    r13 = DYCallSDK(CGRectGetMaxX, r12, r9, arg1);
    r14 = DYCallSDK(CGRectGetMaxX, r13, r9, arg1);
    if (d1 > 2) goto label_0x0dd078;
    r15 = DYCallSDK(CGRectGetMinY, r14, r9, arg1);
    r16 = DYCallSDK(CGRectGetMinY, r15, r9, arg1);
    if (d1 <= 2) goto label_0x0dd0fc;
    r17 = DYMsg(arg0, @selector(subviews));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r18) goto label_0x0dd0e8;

label_0x0dd0a8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0dd0b8;
    r19 = DYCallSDK(objc_enumerationMutation, r17);
    r20 = hook_or_fn_0x0dcf44((*DYVal(v8))[0], arg1, (arg2 - 1));
    if (r20) goto label_0x0dd0f0;
    if ((0 + 1) < r18) goto label_0x0dd0ac;
    r21 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r21) goto label_0x0dd0a8;

label_0x0dd0e8: ;
    goto label_0x0dd0f4;

label_0x0dd0f0: ;
    goto label_0x0dcf88;

label_0x0dd0fc: ;
    r22 = DYCallSDK(CGRectGetMaxY);
    r23 = DYCallSDK(CGRectGetMaxY, r22);
    if (d8 <= d9) goto label_0x0dcf88;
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
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (!r2) goto label_0x0dd294;

label_0x0dd18c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0dd19c;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x0dd19c: ;
    r4 = DYMsg(v8[0], @selector(isHidden));
    if ((r4 & 1)) goto label_0x0dd27c;
    r5 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d8) goto label_0x0dd27c;
    r6 = DYMsg(v8[0], @selector(class));
    r7 = DYCallSDK(NSStringFromClass, r6);
    r8 = DYMsg(r7, @selector(isEqualToString:), @"AWENormalModeTabBarBadgeContainerView");
    if (!r8) goto label_0x0dd27c;
    r9 = DYMsg(v8[0], @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r10) goto label_0x0dd26c;

label_0x0dd200: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0dd210;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x0dd210: ;
    r12 = DYMsg(v8[0], @selector(isHidden));
    if ((r12 & 1)) goto label_0x0dd258;
    r13 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d8) goto label_0x0dd258;
    r14 = DYMsg(v8[0], @selector(bounds));
    r15 = DYCallSDK(CGRectIsEmpty, r14);
    if ((r15 & 1)) goto label_0x0dd258;
    r16 = DYMsg(v8[0], @selector(class));
    r17 = DYCallSDK(NSStringFromClass, r16);
    r18 = DYMsg(r17, @selector(isEqualToString:), @"DUXBadge");
    if (r18) goto label_0x0dd29c;
    if ((0 + 1) < r10) goto label_0x0dd204;
    r19 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r19) goto label_0x0dd200;
    if ((0 + 1) < r2) goto label_0x0dd190;
    r20 = DYMsg((*DYVal(v8)), @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (r20) goto label_0x0dd18c;

label_0x0dd294: ;
    goto label_0x0dd32c;

label_0x0dd29c: ;
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), v8[0], @[@"badgeText"]);
    r22 = DYMsg(r21, @selector(length));
    if (!r22) goto label_0x0dd2d0;
    goto label_0x0dd320;

label_0x0dd2d0: ;
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), v8[0], @[@"badgeNumber"], 0);
    if (r23 < 1) goto label_0x0dd318;
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r23);
    r25 = DYMsg(r24, @selector(stringValue));
    goto label_0x0dd320;

label_0x0dd318: ;

label_0x0dd320: ;
    if (stack_chk_guard != v8) goto label_0x0dd348;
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(columnHandoffUntil));
    if (d0 != arg0[0x28]) goto label_0x0dd378;
    r2 = DYMsg(*(arg0 + 0x20), @selector(scheduleDock));

label_0x0dd378: ;
    return *(arg0 + 0x20);
}

// [0x0dd384..0x0dd3d8] // Refs: TKKSGlassCardView
DYVal hook_or_fn_0x0dd384(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), arg2, arg3);
    r2 = DYMsg(r1, @selector(setPrefersClearGlass:), 1);
    r3 = DYMsg(r1, @selector(setCapsuleShape:), 1);
    r4 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r5 = DYMsg(r1, @selector(setAccessibilityElementsHidden:), 1);
    r6 = DYMsg(r1, @selector(setOverrideUserInterfaceStyle:), 0);
    r7 = hook_or_fn_0x0db78c(r6, arg1, 0, arg3);
    r8 = DYMsg(r1, @selector(setCustomBlurFraction:), 0);
    return r1;
}

// [0x0dd3d8..0x0dd3fc]
DYVal hook_or_fn_0x0dd3d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(updateDockPresentationMask));
    return DYMsg(arg0[0x20], @selector(sync));
}

// [0x0dd3fc..0x0dd4a0]
DYVal hook_or_fn_0x0dd3fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30;
    double d0 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(avatarControl));
    r2 = DYMsg(r1, @selector(setCenter:), arg2);
    r3 = DYMsg(arg0[0x20], @selector(avatarImage));
    r4 = DYMsg(r3, @selector(setBounds:), arg2);
    r5 = DYCallSDK(CGRectGetWidth, r3, v30, arg2, arg3);
    r6 = DYMsg(arg0[0x20], @selector(avatarImage));
    r7 = DYMsg(r6, @selector(layer));
    r8 = DYMsg(r7, @selector(setCornerRadius:), d0);
    r9 = DYMsg(arg0[0x20], @selector(avatarGlass));
    r10 = DYMsg(r9, @selector(layoutIfNeeded));
    return r9;
}

// [0x0dd4a0..0x0dd558]
DYVal hook_or_fn_0x0dd4a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v30;
    double d0 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(avatarControl));
    r2 = DYMsg(r1, @selector(setCenter:), arg2);
    r3 = DYMsg(arg0[0x20], @selector(avatarImage));
    r4 = DYMsg(r3, @selector(setBounds:), arg2);
    r5 = DYCallSDK(CGRectGetWidth, r3, v30, arg2, arg3);
    r6 = DYMsg(arg0[0x20], @selector(avatarImage));
    r7 = DYMsg(r6, @selector(layer));
    r8 = DYMsg(r7, @selector(setCornerRadius:), d0);
    if (arg0[0x70] != 1) goto label_0x0dd550;
    return DYMsg(arg0[0x20], @selector(animateDockExpansionFrom:duration:), arg2, arg3);

label_0x0dd550: ;
    return v0;
}

// [0x0dd558..0x0dd5c0]
DYVal hook_or_fn_0x0dd558(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(avatarAnimation));
    if (r1 != arg0[0x28]) goto label_0x0dd5b8;
    r2 = DYMsg(arg0[0x20], @selector(setAvatarMoving:), 0);
    r3 = DYMsg(arg0[0x20], @selector(avatarCollapsed));
    if ((r3 & 1)) goto label_0x0dd598;
    r4 = DYMsg(arg0[0x20], @selector(avatarStandalone));

label_0x0dd598: ;
    r5 = DYMsg(arg0[0x20], @selector(avatarGlass));
    r6 = DYMsg(r5, @selector(setHidden:), 0);
    return r5;

label_0x0dd5b8: ;
    return v0;
}

// [0x0dd5c0..0x0dd6e4]
DYVal hook_or_fn_0x0dd5c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x30, local_0x90, local_0xd8;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xd8, 16);
    if (!r1) goto label_0x0dd67c;

label_0x0dd614: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0dd624;
    r2 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);

label_0x0dd624: ;
    r3 = DYMsg(v8[0], @selector(center));
    r4 = DYMsg(v8[0], @selector(setAlpha:), 0.0);
    r5 = DYCallSDK(CGAffineTransformMakeScale, r4);
    r6 = DYCallSDK(CGAffineTransformMakeTranslation, r5);
    r7 = DYCallSDK(CGAffineTransformConcat, &local_0x30, &local_0x0);
    r8 = DYMsg(v8[0], @selector(setTransform:), &local_0x30);
    if ((0 + 1) < r1) goto label_0x0dd618;
    r9 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xd8, 16);
    if (r9) goto label_0x0dd614;
    r10 = DYMsg(arg0[0x28], @selector(idleCollapseBtn));
    r11 = DYMsg(r10, @selector(setAlpha:), 1);
    r12 = DYMsg(arg0[0x28], @selector(idleCollapseBtn));
    r13 = DYMsg(r12, @selector(setTransform:), &local_0x30);
    if (stack_chk_guard != CGAffineTransformIdentity) goto label_0x0dd6e0;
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
    r1 = DYMsg(arg0[0x20], @selector(idleCollapsed));
    if (!r1) goto label_0x0dd74c;
    r2 = DYMsg(arg0[0x28], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x0dd748;

label_0x0dd71c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0dd72c;
    r3 = DYCallSDK(objc_enumerationMutation, arg0[0x28]);
    r4 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), 1);
    if ((0 + 1) < r2) goto label_0x0dd720;
    r5 = DYMsg(arg0[0x28], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x0dd71c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0dd75c;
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
    r1 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa8, 16);
    if (!r1) goto label_0x0dd808;

label_0x0dd79c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0dd7ac;
    r2 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);

label_0x0dd7ac: ;
    r3 = DYMsg(v8[0], @selector(setAlpha:), 1);
    r4 = DYMsg(arg0[0x28], @selector(systemDock));
    if (v8[0] == r4) goto label_0x0dd7ec;
    r5 = DYMsg(v8[0], @selector(setTransform:), &local_0x30);
    if ((0 + 1) < r1) goto label_0x0dd7a0;
    r6 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa8, 16);
    if (r6) goto label_0x0dd79c;
    r7 = DYMsg(arg0[0x28], @selector(idleCollapseBtn));
    r8 = DYMsg(r7, @selector(setAlpha:), 0.0);
    r9 = DYCallSDK(CGAffineTransformMakeScale, r7, &local_0x60, &local_0xa8);
    r10 = DYMsg(arg0[0x28], @selector(idleCollapseBtn));
    r11 = DYMsg(r10, @selector(setTransform:), &local_0x30);
    if (stack_chk_guard != &local_0x0) goto label_0x0dd864;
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
    r1 = DYMsg(arg0[0x20], @selector(idleCollapsed));
    if ((r1 & 1)) goto label_0x0dd8c0;
    r2 = DYMsg(arg0[0x20], @selector(idleCollapseBtn));
    r3 = DYMsg(r2, @selector(setHidden:), 1);
    r4 = DYMsg(arg0[0x20], @selector(idleCollapseBtn));
    r5 = DYMsg(r4, @selector(setTransform:), &local_0x0);
    r6 = DYMsg(arg0[0x20], @selector(scheduleDock));

label_0x0dd8c0: ;
    return v0;
}

// [0x0dd8c8..0x0dd9b0] // Refs: TKKSConfig
DYVal hook_or_fn_0x0dd8c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d8 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x0dd93c;
    r1 = DYMsg(*(arg0 + 0x20), @selector(applied));
    if (!r1) goto label_0x0dd93c;
    r2 = DYMsg(*(arg0 + 0x20), @selector(bar));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x0dd938;
    r4 = DYMsg(*(arg0 + 0x20), @selector(bar));
    r5 = DYMsg(r4, @selector(isHidden));
    if (!(r5 & 1)) goto label_0x0dd948;

label_0x0dd93c: ;
    return *(arg0 + 0x20);

label_0x0dd948: ;
    r6 = DYMsg(*(arg0 + 0x20), @selector(bar));
    r7 = DYMsg(r6, @selector(alpha));
    if (d8 > 0.05) goto label_0x0dd93c;
    r8 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r9 = DYMsg(r8, @selector(dockAutoCollapseSeconds));
    if (r9 < 1) goto label_0x0dd93c;
    r10 = DYMsg(*(arg0 + 0x20), @selector(setIdleDockCollapsed:animated:), 1, 1);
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
    r1 = DYMsg(arg1, @selector(gravity));
    r2 = DYMsg(*(arg0 + 0x20), @selector(gyroRightSide));
    if (d8 <= 0.18) goto label_0x0dda04;
    goto label_0x0dda14;

label_0x0dda04: ;

label_0x0dda14: ;
    r3 = DYMsg(*(arg0 + 0x20), @selector(gyroRightSide));
    if (((d8 <= -0.18) ? DYVal(w0 ) : DYVal(0)) == r3) goto label_0x0ddacc;
    r4 = DYMsg(*(arg0 + 0x20), @selector(setGyroRightSide:), ((d8 <= -0.18) ? DYVal(w0 ) : DYVal(0)));
    r5 = DYMsg(*(arg0 + 0x20), @selector(idleCollapsed));
    if (!r5) goto label_0x0ddacc;
    r6 = DYMsg(*(arg0 + 0x20), @selector(bar));
    if (!r6) goto label_0x0ddacc;
    r7 = DYMsg(*(arg0 + 0x20), @selector(idleCollapseBtn));
    if (!r7) goto label_0x0ddacc;
    r8 = DYMsg(*(arg0 + 0x20), @selector(bar));
    r9 = DYMsg(*(arg0 + 0x20), @selector(idleCollapsePillFrameInBar:), r8);
    r10 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return arg1;

label_0x0ddacc: ;
    return (DYVal)DYVal();
}

// [0x0ddaec..0x0ddb24]
DYVal hook_or_fn_0x0ddaec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(idleCollapseBtn));
    r2 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    return r1;
}

// [0x0ddb24..0x0ddb88]
DYVal hook_or_fn_0x0ddb24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    if (arg0[0x30] != 1) goto label_0x0ddb80;
    r2 = DYMsg(arg0[0x28], @selector(publish));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);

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
    r1 = DYCallSDK(CGAffineTransformMakeScale);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;

label_0x0ddbb8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSFullScreenBar

@implementation TKKSFullScreenBar

// [0x0ddbcc..0x0ddc44]
- (id)init {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSFullScreenBar")), @selector(init));
    if (!r1) goto label_0x0ddc38;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    *(r1 + 0x20) = r2;
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(addObserver:selector:name:object:), r1, @selector(changed:), @"TKKSConfigDidChangeNotification", 0);

label_0x0ddc38: ;
    return r1;
}

// [0x0ddc44..0x0ddc4c]
- (void)changed:(id)changed {
    DYMsg(self, @selector(update:), 0);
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
    r1 = DYMsg(self, @selector(bar));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(homeVideoFullScreen));
    if (!r3) goto label_0x0ddfc4;
    r4 = DYMsg(r2, @selector(homeDockEnabled));
    if ((r4 & 1)) goto label_0x0ddfc4;
    r5 = DYMsg(r2, @selector(floatingTabBarEnabled));
    if ((r5 & 1)) goto label_0x0ddfc4;
    r6 = DYMsg(self, @selector(tabs));
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r6, @[@"selectedIndex"], -1);
    if (!update) goto label_0x0dded0;

label_0x0ddcf4: ;
    r8 = hook_or_fn_0x0d89c4(update);
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"id");
    r10 = DYMsg(r9, @selector(isEqual:), @"home");
    if (!(r10 & 1)) goto label_0x0ddfc4;

label_0x0ddd30: ;
    r11 = DYMsg(self, @selector(active));
    if (!r11) goto label_0x0ddd70;
    r12 = DYMsg(r1, @selector(backgroundColor));
    r13 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r14 = DYMsg(r12, @selector(isEqual:), r13);
    if ((r14 & 1)) goto label_0x0ddd8c;

label_0x0ddd70: ;
    r15 = DYMsg(r1, @selector(backgroundColor));
    r16 = DYMsg(self, @selector(setNativeColor:), r15);

label_0x0ddd8c: ;
    r17 = DYMsg(self, @selector(setActive:), 1);
    r18 = DYMsg(r1, @selector(backgroundColor));
    r19 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r20 = DYMsg(r18, @selector(isEqual:), r19);
    if ((r20 & 1)) goto label_0x0ddde8;
    r21 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r22 = DYMsg(r1, @selector(setBackgroundColor:), r21);
    r23 = DYMsg(@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xf0, 16);
    if (!r23) goto label_0x0ddec8;

label_0x0dde10: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0dde20;
    r24 = DYCallSDK(objc_enumerationMutation, @[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"]);

label_0x0dde20: ;
    r25 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xe8, 1);
    r26 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, r25);
    r27 = DYMsg(objc_getClass("UIView"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r26, r27, r1, r25);
    if (!(r28 & 1)) goto label_0x0ddea8;
    if (r26 == r1) goto label_0x0ddea8;
    r29 = DYMsg(r26, @selector(isHidden));
    if ((r29 & 1)) goto label_0x0ddea8;
    r30 = DYMsg(r26, @selector(isDescendantOfView:), r1);
    if (!r30) goto label_0x0ddea8;
    r31 = DYMsg(self, @selector(hiddenViews));
    r32 = DYMsg(r31, @selector(addObject:), r26);
    r33 = DYMsg(r26, @selector(setHidden:), 1);
    if ((0 + 1) < r23) goto label_0x0dde14;
    r34 = DYMsg(@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xf0, 16);
    if (r34) goto label_0x0dde10;

label_0x0ddec8: ;
    goto label_0x0de0b0;

label_0x0dded0: ;
    r35 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"tabBarButtons"]);
    r36 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, r35, r36, r1, @[@"tabBarButtons"]);
    if (!(r37 & 1)) goto label_0x0ddfa0;
    r38 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (!r38) goto label_0x0ddf98;

label_0x0ddf20: ;

label_0x0ddf24: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0ddf34;
    r39 = DYCallSDK(objc_enumerationMutation, r35);

label_0x0ddf34: ;
    r40 = DYMsg(objc_getClass("UIView"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r40);
    if (!(r41 & 1)) goto label_0x0ddf80;
    if (((@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"] >> 63) & 1)) goto label_0x0ddf6c;
    r42 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), v8[0], @[@"validIndex"], -1);
    if (r42 == @[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"]) goto label_0x0ddfa8;
    goto label_0x0ddf80;

label_0x0ddf6c: ;
    r43 = DYMsg(v0, @selector(safeIntegerFrom:selectors:defaultValue:), v2, @[@"status"], 0);
    if (r43 == 2) goto label_0x0ddfa8;
    if ((0 + 1) < r38) goto label_0x0ddf24;
    r44 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (r44) goto label_0x0ddf20;

label_0x0ddf98: ;
    goto label_0x0ddfac;
    goto label_0x0ddfbc;
    if (0) goto label_0x0ddcf4;

label_0x0ddfbc: ;
    if (!@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"]) goto label_0x0ddd30;
    r45 = DYMsg((0 + 1), @selector(active));
    if (!r45) goto label_0x0de0b0;
    r46 = DYMsg(r1, @selector(backgroundColor));
    r47 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r48 = DYMsg(r46, @selector(isEqual:), r47);
    if (!r48) goto label_0x0de01c;
    r49 = DYMsg((0 + 1), @selector(nativeColor));
    r50 = DYMsg(r1, @selector(setBackgroundColor:), r49);
    r51 = DYMsg((0 + 1), @selector(hiddenViews));
    r52 = DYMsg(r51, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x170, 16);
    if (!r52) goto label_0x0de088;

label_0x0de048: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0de058;
    r53 = DYCallSDK(objc_enumerationMutation, r51);

label_0x0de058: ;
    r54 = DYMsg(v8[0], @selector(isHidden));
    if (!r54) goto label_0x0de06c;
    r55 = DYMsg(v8[0], @selector(setHidden:), 0);
    if ((0 + 1) < r52) goto label_0x0de04c;
    r56 = DYMsg(r51, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x170, 16);
    if (r56) goto label_0x0de048;
    r57 = DYMsg((0 + 1), @selector(hiddenViews));
    r58 = DYMsg(r57, @selector(removeAllObjects));
    r59 = DYMsg((0 + 1), @selector(setActive:), 0);
    if (stack_chk_guard != v8) goto label_0x0de0d0;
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


@end
