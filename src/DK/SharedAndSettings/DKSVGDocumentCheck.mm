// ============================================================================
//  DKSVGDocumentCheck.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKSVGDocumentCheck : NSObject <NSXMLParserDelegate>
//  Layout    : Binary Class @ 0x8803e0 | Instance Size: 48 bytes
//  Members   : 5 ivars, 9 properties, 15 methods, 17 helper/hook funcs
//  Class Refs: AWEPlayInteractionViewController, NSCharacterSet, NSMutableString, NSRegularExpression, NSSet, NSString, NSUserDefaults, UIColor (+3 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x02be9c..0x02bec4]
DYVal hook_or_fn_0x02be9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg1[0x40];
}

// [0x02bec4..0x02bef0]
DYVal hook_or_fn_0x02bec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x02c300..0x02c48c] // Refs: NSCharacterSet, NSRegularExpression
DYVal hook_or_fn_0x02c300(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 lowercaseString];
    r2 = [(id)arg0 containsString:@"\\"];
    if ((r2 & 1)) goto label_0x02c35c;
    r3 = [(id)r1 containsString:@"@import"];
    if ((r3 & 1)) goto label_0x02c35c;
    r4 = [(id)r1 containsString:@"@font-face"];
    if (!(r4 & 1)) goto label_0x02c37c;

label_0x02c35c: ;
    if ((*stack_chk_guard) != v8) goto label_0x02c488;
    return 0;

label_0x02c37c: ;
    r5 = [NSRegularExpression regularExpressionWithPattern:@"url\\s*\\(\\s*([^)]*)\\)" options:1 error:0];
    r6 = [(id)arg0 length];
    r7 = [(id)r5 matchesInString:arg0 options:0 range:0];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r8) goto label_0x02c47c;

label_0x02c3e8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x02c3f8;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [(*v8)[0] rangeAtIndex:1];
    r11 = [(id)arg0 substringWithRange:r10];
    r12 = [NSCharacterSet characterSetWithCharactersInString:@" \t\r\n\"'"];
    r13 = [(id)r11 stringByTrimmingCharactersInSet:r12];
    r14 = [(id)r13 hasPrefix:@"#"];
    if (!r14) goto label_0x02c474;
    if ((0 + 1) < r8) goto label_0x02c3ec;
    r15 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r15) goto label_0x02c3e8;
    goto label_0x02c478;

label_0x02c474: ;

label_0x02c478: ;
    goto label_0x02c360;

label_0x02c488: ;

label_0x02c360: ;
label_0x02c3ec: ;
label_0x02c3f8: ;
label_0x02c47c: ;
    return (DYVal)DYVal();
}

// [0x02c48c..0x02c4c8] // GlobalBlock struct @ 0x739da8 | Refs: NSSet
DYVal __global_block_invoke_0x02c48c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSSet setWithArray:@[@"svg", @"g", @"defs", @"path", @"rect", @"circle", @"ellipse", @"line", @"polyline", @"polygon", @"linearGradient", @"radialGradient", /* +8 more */]];
    g_data_0x88cec8 = r1;
    return g_data_0x88cec8;
}

// [0x02c4c8..0x02c53c] // GlobalBlock struct @ 0x739d88
DYVal __global_block_invoke_0x02c4c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DY_SDK_CALL(dlopen, "/System/Library/PrivateFrameworks/CoreSVG.framework/CoreSVG", 5, arg2, arg3);
    if (!r1) goto label_0x02c534;
    r2 = DY_SDK_CALL(dlsym, r1, "CGSVGDocumentCreateFromData", arg2, arg3);
    g_data_0x88cea8 = r2;
    r3 = DY_SDK_CALL(dlsym, r1, "CGSVGDocumentGetCanvasSize", arg2, arg3);
    g_data_0x88ceb0 = r3;
    r4 = DY_SDK_CALL(dlsym, r1, "CGContextDrawSVGDocument", arg2, arg3);
    g_data_0x88ceb8 = r4;
    r5 = DY_SDK_CALL(dlsym, r1, "CGSVGDocumentRelease", arg2, arg3);
    g_data_0x88cec0 = r5;

label_0x02c534: ;
    return v0;
}

// [0x02c53c..0x02c590] // Refs: NSUserDefaults
DYVal DKPrefBool(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x02c57c;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 boolForKey:arg0];
    goto label_0x02c580;

label_0x02c57c: ;
    return 0;

label_0x02c580: ;
    return (DYVal)DYVal();
}

// [0x02c590..0x02c5e4] // Refs: NSUserDefaults
DYVal hook_or_fn_0x02c590(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x02c5d0;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 integerForKey:arg0];
    goto label_0x02c5d4;

label_0x02c5d0: ;
    return 0;

label_0x02c5d4: ;
    return (DYVal)DYVal();
}

// [0x02c5e4..0x02c624]
DYVal hook_or_fn_0x02c5e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x02c610;
    r2 = hook_or_fn_0x02c590(arg0, arg1, arg2, arg3);
    goto label_0x02c614;

label_0x02c610: ;
    return 0;

label_0x02c614: ;
    return (DYVal)DYVal();
}

// [0x02c624..0x02c6b4] // Refs: NSUserDefaults
DYVal hook_or_fn_0x02c624(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x02c684;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 objectForKey:arg0];
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, @selector(integerValue), arg0, arg3);
    if (!(r4 & 1)) goto label_0x02c68c;
    r5 = [(id)r3 integerValue];
    goto label_0x02c690;
    goto label_0x02c6a0;

label_0x02c68c: ;
    return arg0;

label_0x02c684: ;
label_0x02c690: ;
label_0x02c6a0: ;
    return (DYVal)DYVal();
}

// [0x02c6b4..0x02c760]
DYVal hook_or_fn_0x02c6b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (g_data_0x88cee0 != -1) goto label_0x02c748;

label_0x02c6d8: ;
    if (!g_data_0x88ced8) goto label_0x02c728;
    r1 = [(id)arg0 nextResponder];
    if (!r1) goto label_0x02c734;

label_0x02c6fc: ;
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, g_data_0x88ced8);
    if ((r2 & 1)) goto label_0x02c730;
    r3 = [(id)r1 nextResponder];
    if (!r3) goto label_0x02c734;
    goto label_0x02c6fc;

label_0x02c728: ;
    goto label_0x02c738;
    return 0;

label_0x02c748: ;
    r4 = DY_SDK_CALL(dispatch_once, 0x88cee0, __global_block_0x02c760);
    goto label_0x02c6d8;

label_0x02c730: ;
label_0x02c734: ;
label_0x02c738: ;
    return (DYVal)DYVal();
}

// [0x02c760..0x02c784] // GlobalBlock struct @ 0x739dc8 | Refs: AWEPlayInteractionViewController
DYVal __global_block_invoke_0x02c760(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88ced8 = DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController");
    return DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController");
}

// [0x02c784..0x02c78c]
DYVal hook_or_fn_0x02c784(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x02c78c(arg0, arg1, 0, arg3);
}

// [0x02c78c..0x02c874]
DYVal hook_or_fn_0x02c78c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v0, v8;
    if (!arg0) goto label_0x02c854;
    if (arg2 hi 12) goto label_0x02c854;
    r1 = [(id)arg0 childViewControllers];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r2) goto label_0x02c83c;

label_0x02c7dc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x02c7ec;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] class];
    r5 = DY_SDK_CALL(NSStringFromClass, r4);
    r6 = [(id)r5 isEqualToString:arg1];
    if (r6) goto label_0x02c844;
    r7 = hook_or_fn_0x02c78c((*v8)[0], arg1, (arg2 + 1));
    if (r7) goto label_0x02c84c;
    if ((0 + 1) < r2) goto label_0x02c7e0;
    r8 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r8) goto label_0x02c7dc;

label_0x02c83c: ;
    goto label_0x02c850;
    goto label_0x02c850;

label_0x02c84c: ;
    if ((*stack_chk_guard) != v8) goto label_0x02c870;
    return v0;

label_0x02c870: ;

label_0x02c7e0: ;
label_0x02c7ec: ;
label_0x02c844: ;
label_0x02c850: ;
label_0x02c854: ;
    return (DYVal)DYVal();
}

// [0x02c874..0x02c8b0] // Refs: UIColor
DYVal hook_or_fn_0x02c874(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (arg0 != 2) goto label_0x02c8ac;
    r1 = [UIColor colorWithWhite:arg2 alpha:arg3];
    return r1;
    return 0;

label_0x02c8ac: ;
    return (DYVal)DYVal();
}

// [0x02c8b0..0x02c8fc]
DYVal hook_or_fn_0x02c8b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = hook_or_fn_0x02cadc(arg0, 0, &local_0x0, arg3);
    return r1;
}

// [0x02c8fc..0x02cadc] // Refs: UIColor, UITraitCollection
DYVal hook_or_fn_0x02c8fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x18, local_0x20, local_0x28, local_0x8;
    DYVal v2, v3, v30;
    double d0 = 0.0, d1 = 0.0, d8 = 0.0;
    r1 = [(id)arg1 textColor];
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg1, 0x88bdd4, v30, arg3);
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg1, 0x88bdd5, v30, arg3);
    if (!r2) goto label_0x02c970;
    r4 = [(id)r1 isEqual:r2];
    if ((r4 & 1)) goto label_0x02c988;
    r5 = [(id)r1 isEqual:r3];
    if ((r5 & 1)) goto label_0x02c988;
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg1, 0x88bdd4, r1, 1);

label_0x02c988: ;
    if (!r1) goto label_0x02c9e0;
    r7 = [UITraitCollection traitCollectionWithUserInterfaceStyle:arg0[0x20]];
    r8 = [(id)r1 resolvedColorWithTraitCollection:r7];
    if (!r8) goto label_0x02c9e8;
    r9 = [(id)r8 getHue:&local_0x28 saturation:&local_0x20 brightness:&local_0x18 alpha:&local_0x10];
    if (!r9) goto label_0x02c9f0;
    goto label_0x02ca08;

label_0x02c9e0: ;
    goto label_0x02ca88;

label_0x02c9e8: ;
    goto label_0x02ca74;
    r10 = [(id)r8 getWhite:&local_0x8 alpha:&local_0x10];
    if (!r10) goto label_0x02ca70;

label_0x02ca08: ;
    if (d1 < 0.5) goto label_0x02ca70;
    if (d0 hi 0.35) goto label_0x02ca70;
    if (d8 hi 0.5) goto label_0x02ca78;
    if (0 == 2) goto label_0x02ca40;
    if (!(arg0[0x28] & 1)) goto label_0x02ca78;

label_0x02ca40: ;
    r11 = [(id)r8 CGColor];
    r12 = DY_SDK_CALL(CGColorGetAlpha, r11);
    r13 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x02ca80;

label_0x02ca70: ;

label_0x02ca74: ;
    if (!r1) goto label_0x02caa0;
    r14 = [(id)r1 isEqual:r1];
    if ((r14 & 1)) goto label_0x02caa0;
    r15 = [(id)arg1 setTextColor:r1];

label_0x02caa0: ;
    r16 = DY_SDK_CALL(objc_setAssociatedObject, arg1, 0x88bdd5, r1, 1);
    return arg1;

label_0x02c970: ;
label_0x02c9f0: ;
label_0x02ca78: ;
label_0x02ca80: ;
label_0x02ca88: ;
    return (DYVal)DYVal();
}

// [0x02cadc..0x02cba4] // Refs: UIControl, UILabel
DYVal hook_or_fn_0x02cadc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x02cb88;
    if (arg1 hi 10) goto label_0x02cb88;
    r1 = [UIControl class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, v30);
    if ((r2 & 1)) goto label_0x02cb88;
    r3 = [UILabel class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x02cb34;
    return (arg2[0x10])(arg2, arg0, arg2, v30);
    r5 = [(id)arg0 subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x02cb84;

label_0x02cb50: ;
    if ((*v8) == (*arg2[0x10])) goto label_0x02cb60;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x02cadc((*v8)[0], (arg1 + 1), arg2);
    if ((0 + 1) < r6) goto label_0x02cb54;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x02cb50;
    if ((*stack_chk_guard) != (*v8)) goto label_0x02cba0;
    return arg0;

label_0x02cba0: ;

label_0x02cb34: ;
label_0x02cb54: ;
label_0x02cb60: ;
label_0x02cb84: ;
label_0x02cb88: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKSVGDocumentCheck

@implementation DKSVGDocumentCheck

// [0x02bef0..0x02c170]
- (void)parser:(id)parser didStartElement:(id)didStartElement namespaceURI:(id)namespaceURI qualifiedName:(id)qualifiedName attributes:(id)attributes {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v8, w3;
    if (g_data_0x88ced0 != -1) goto label_0x02c154;

label_0x02bf34: ;
    r1 = [self depth];
    r2 = [self setDepth:(r1 + 1)];
    r3 = [self nodes];
    r4 = [self setNodes:(r3 + 1)];
    r5 = [self root];
    if ((r5 & 1)) goto label_0x02bf70;
    r6 = [didStartElement isEqualToString:@"svg"];
    if (!r6) goto label_0x02bfb8;

label_0x02bf70: ;
    r7 = [(id)g_data_0x88cec8 containsObject:didStartElement];
    if (!r7) goto label_0x02bfb8;
    r8 = namespaceURI.length;
    if (!r8) goto label_0x02bf98;
    r9 = [namespaceURI isEqualToString:@"http://www.w3.org/2000/svg"];
    if (!r9) goto label_0x02bfb8;

label_0x02bf98: ;
    r10 = [self depth];
    if (r10 hi 64) goto label_0x02bfb8;
    r11 = [self nodes];
    if (r11 ls 0x1000) goto label_0x02bfc8;

label_0x02bfb8: ;
    r12 = [self setFailure:@"SVG 包含不支持的元素或结构过于复杂"];

label_0x02bfc8: ;
    r13 = [self setRoot:1];
    r14 = [didStartElement isEqualToString:@"style"];
    if (!r14) goto label_0x02c010;
    r15 = [NSMutableString string];
    r16 = [self setStyleText:r15];
    r17 = [attributes countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r17) goto label_0x02c108;

label_0x02c03c: ;

label_0x02c040: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x02c050;
    r18 = DY_SDK_CALL(objc_enumerationMutation, attributes);

label_0x02c050: ;
    r19 = [v8[0] lowercaseString];
    r20 = [(id)r19 hasPrefix:@"on"];
    if ((r20 & 1)) goto label_0x02c0d4;
    r21 = [attributes objectForKeyedSubscript:v8[0]];
    r22 = hook_or_fn_0x02c300(r21, v8[0]);
    if (!(r22 & 1)) goto label_0x02c0d0;
    r23 = [(id)r19 hasSuffix:@"href"];
    if (!r23) goto label_0x02c0f0;
    r24 = [attributes objectForKeyedSubscript:v8[0]];
    r25 = [(id)r24 hasPrefix:@"#"];
    if (!(r25 & 1)) goto label_0x02c0d4;
    goto label_0x02c0e0;

label_0x02c0d4: ;
    r26 = [self setFailure:@"SVG 只支持静态图形和文档内引用"];
    if ((0 + 1) < r17) goto label_0x02c040;
    goto label_0x02c0f8;
    goto label_0x02c0e0;
    r27 = [attributes countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r27) goto label_0x02c03c;
    r28 = [self failure];
    if (!r28) goto label_0x02c130;
    r29 = [parser abortParsing];
    if ((*stack_chk_guard) != v8) goto label_0x02c16c;
    return;

label_0x02c154: ;
    r30 = DY_SDK_CALL(dispatch_once, 0x88ced0, __global_block_0x02c48c);
    goto label_0x02bf34;

label_0x02c16c: ;

label_0x02c010: ;
label_0x02c0d0: ;
label_0x02c0e0: ;
label_0x02c0f0: ;
label_0x02c0f8: ;
label_0x02c108: ;
label_0x02c130: ;
    return;
}

// [0x02c170..0x02c20c]
- (void)parser:(id)parser didEndElement:(id)didEndElement namespaceURI:(id)namespaceURI qualifiedName:(id)qualifiedName {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [didEndElement isEqualToString:@"style"];
    if (!r1) goto label_0x02c1e4;
    r2 = [self styleText];
    r3 = hook_or_fn_0x02c300(((r2 == 0) ? @"" : r2), @"style", didEndElement);
    if ((r3 & 1)) goto label_0x02c1dc;
    r4 = [self setFailure:@"SVG 不支持外部样式资源"];
    r5 = [parser abortParsing];
    r6 = [self setStyleText:0];

label_0x02c1e4: ;
    r7 = [self depth];
    if (!r7) goto label_0x02c200;
    r8 = [self depth];
    r9 = [self setDepth:(r8 - 1)];

label_0x02c200: ;
    return;

label_0x02c1dc: ;
    return;
}

// [0x02c20c..0x02c244]
- (void)parser:(id)parser foundCharacters:(id)foundCharacters {
    DYVal r1, r2;
    r1 = [self styleText];
    r2 = [(id)r1 appendString:foundCharacters];
    return;
}

// [0x02c244..0x02c2a4]
- (void)parser:(id)parser foundCDATA:(id)foundCDATA {
    DYVal r1, r2, r3;
    r1 = [[NSString alloc] initWithData:foundCDATA encoding:4];
    if (!r1) goto label_0x02c298;
    r2 = [self styleText];
    r3 = [(id)r2 appendString:r1];

label_0x02c298: ;
    return;
}

// [0x02c2a4..0x02c2a8]
- (NSUInteger)depth {
    return self->_depth;
}

// [0x02c2a8..0x02c2ac]
- (void)setDepth:(NSUInteger)depth {
    self->_depth = depth;
    return;
}

// [0x02c2ac..0x02c2b0]
- (NSUInteger)nodes {
    return self->_nodes;
}

// [0x02c2b0..0x02c2b4]
- (void)setNodes:(NSUInteger)nodes {
    self->_nodes = nodes;
    return;
}

// [0x02c2b4..0x02c2b8]
- (BOOL)root {
    return self->_root;
}

// [0x02c2b8..0x02c2bc]
- (void)setRoot:(BOOL)root {
    self->_root = root;
    return;
}

// [0x02c2bc..0x02c2c0]
- (id)failure {
    return self->_failure;
}

// [0x02c2c0..0x02c2c4]
- (void)setFailure:(id)failure {
    self->_failure = failure;
    return;
}

// [0x02c2c4..0x02c2c8]
- (id)styleText {
    return self->_styleText;
}

// [0x02c2c8..0x02c2e4]
- (void)setStyleText:(id)styleText {
    self->_styleText = styleText;
    return;
}

// [0x02c2e4..0x02c300]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
