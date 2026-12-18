// ============================================================================
//  DY778LiveEntryTile.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveEntryTile : UIControl
//  Layout    : Binary Class @ 0x885908 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 12 methods, 2 helper/hook funcs
//  Class Refs: DAITheme, NSArray, NSData, NSDictionary, NSHashTable, NSNull, NSNumber, NSString (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2ccf0c..0x2cd4ac] // Refs: NSDictionary, NSHashTable, NSNull, NSNumber
DYVal hook_or_fn_0x2ccf0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70;
    DYVal local_0x18, local_0x38;
    DYVal stack_chk_guard;
    double d0 = 0.0, d8 = 0.0;
    if (g_data_0x88e6c8) goto label_0x2ccf64;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e6c8 = r1;
    r2 = DYMsg(g_data_0x88e6c8, @selector(addObject:), arg0);
    r3 = hook_or_fn_0x2cda68(arg1, arg1, arg0, arg3);
    r4 = DYMsg(arg1, @selector(length));
    if (!r4) goto label_0x2ccfa8;
    r5 = DYMsg(@"liveEntries.icon.", @selector(stringByAppendingString:), arg1);
    r6 = hook_or_fn_0x191bfc(r5, arg1, arg1, arg3);
    goto label_0x2ccfac;

label_0x2ccfa8: ;

label_0x2ccfac: ;
    r7 = hook_or_fn_0x2d1038(0);
    if (!r7) goto label_0x2ccfd0;
    r8 = hook_or_fn_0x2cd4ac(arg1);

label_0x2ccfd0: ;
    r9 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be6d);
    if (!r3) goto label_0x2cd144;
    if (!r9) goto label_0x2cd1d8;
    r10 = DYMsg(arg0, @selector(backgroundColor));
    r11 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r12 = DYMsg(r10, @selector(isEqual:), r11);
    if ((r12 & 1)) goto label_0x2cd074;
    r13 = DYMsg(arg0, @selector(backgroundColor));
    if (r13) goto label_0x2cd05c;
    r14 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2cd05c: ;
    r15 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), r14, @"background");
    if (r13) goto label_0x2cd070;

label_0x2cd074: ;
    r16 = DYMsg(arg0, @selector(layer));
    r17 = DYMsg(r16, @selector(borderWidth));
    if (d8 <= 0.0) goto label_0x2cd0d8;
    r18 = DYMsg(arg0, @selector(layer));
    r19 = DYMsg(r18, @selector(borderWidth));
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r21 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), r20, @"borderWidth");

label_0x2cd0d8: ;
    r22 = DYMsg(arg0, @selector(layer));
    r23 = DYMsg(r22, @selector(shadowOpacity));
    if (d8 <= 0.0) goto label_0x2cd318;
    r24 = DYMsg(arg0, @selector(layer));
    r25 = DYMsg(r24, @selector(shadowOpacity));
    r26 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithFloat:), d0);
    r27 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), r26, @"shadowOpacity");
    goto label_0x2cd318;

label_0x2cd144: ;
    if (!r9) goto label_0x2cd488;
    r28 = DYMsg(arg0, @selector(backgroundColor));
    r29 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r30 = DYMsg(r28, @selector(isEqual:), r29);
    if (!r30) goto label_0x2cd388;
    r31 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"background");
    r32 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r31 == r32) goto label_0x2cd368;
    r33 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"background");
    goto label_0x2cd36c;

label_0x2cd1d8: ;
    r34 = DYMsg(arg0, @selector(backgroundColor));
    if (r34) goto label_0x2cd210;
    r35 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2cd210: ;
    r36 = DYMsg(arg0, @selector(layer));
    r37 = DYMsg(r36, @selector(borderWidth));
    r38 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r39 = DYMsg(arg0, @selector(layer));
    r40 = DYMsg(r39, @selector(shadowOpacity));
    r41 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithFloat:), d0);
    r42 = DYMsg(arg0, @selector(clipsToBounds));
    r43 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r42);
    r44 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x38, &local_0x18, 4);
    r45 = DYMsg(r44, @selector(mutableCopy));
    if (r34) goto label_0x2cd304;
    r46 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be6d, r45, 1);
    r47 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r48 = DYMsg(arg0, @selector(setBackgroundColor:), r47);
    r49 = DYMsg(arg0, @selector(layer));
    r50 = DYMsg(r49, @selector(setBorderWidth:), 0.0);
    r51 = DYMsg(arg0, @selector(layer));
    r52 = DYMsg(r51, @selector(setShadowOpacity:), r47);
    r53 = DYMsg(arg0, @selector(setClipsToBounds:), 0);
    goto label_0x2cd484;

label_0x2cd368: ;
    r54 = DYMsg(arg0, @selector(setBackgroundColor:), 0);
    if (r34 == r43) goto label_0x2cd380;

label_0x2cd388: ;
    r55 = DYMsg(arg0, @selector(layer));
    r56 = DYMsg(r55, @selector(borderWidth));
    if (d8 != 0.0) goto label_0x2cd3e4;
    r57 = DYMsg(r45, @selector(objectForKeyedSubscript:), @"borderWidth");
    r58 = DYMsg(r57, @selector(doubleValue));
    r59 = DYMsg(arg0, @selector(layer));
    r60 = DYMsg(r59, @selector(setBorderWidth:), d0);

label_0x2cd3e4: ;
    r61 = DYMsg(arg0, @selector(layer));
    r62 = DYMsg(r61, @selector(shadowOpacity));
    if (d8 != 0.0) goto label_0x2cd450;
    r63 = DYMsg(r45, @selector(objectForKeyedSubscript:), @"shadowOpacity");
    r64 = DYMsg(r63, @selector(floatValue));
    r65 = DYMsg(arg0, @selector(layer));
    r66 = DYMsg(r65, @selector(setShadowOpacity:), @"shadowOpacity");

label_0x2cd450: ;
    r67 = DYMsg(r45, @selector(objectForKeyedSubscript:), @"clips");
    r68 = DYMsg(r67, @selector(boolValue));
    r69 = DYMsg(arg0, @selector(setClipsToBounds:), r68);
    r70 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be6d, 0, 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2cd4a8;
    return arg0;

label_0x2cd4a8: ;

label_0x2ccf64: ;
label_0x2cd070: ;
label_0x2cd304: ;
label_0x2cd318: ;
label_0x2cd36c: ;
label_0x2cd380: ;
label_0x2cd484: ;
label_0x2cd488: ;
    return (DYVal)DYVal();
}

// [0x2cd4ac..0x2cd7ac] // Refs: NSData, NSDictionary, UIImage
DYVal hook_or_fn_0x2cd4ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x38, local_0x68;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x2cd540;
    r2 = DYMsg(@"liveEntries.icon.", @selector(stringByAppendingString:), arg0);
    r3 = hook_or_fn_0x191bfc(r2, v30, arg0, arg3);
    if (g_data_0x88e6b0 != -1) goto label_0x2cd778;
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x2cd51c;
    r5 = DYMsg(r3, @selector(length));
    if (r5 <= 0x80000) goto label_0x2cd54c;

label_0x2cd51c: ;
    r6 = DYMsg(g_data_0x88e6b8, @selector(removeObjectForKey:), arg0);
    r7 = DYMsg(g_data_0x88e6c0, @selector(removeObjectForKey:), arg0);

label_0x2cd538: ;
    goto label_0x2cd748;

label_0x2cd540: ;
    goto label_0x2cd74c;

label_0x2cd54c: ;
    r8 = DYMsg(g_data_0x88e6c0, @selector(objectForKeyedSubscript:), arg0);
    r9 = DYMsg(r8, @selector(isEqual:), r3);
    if (!r9) goto label_0x2cd594;
    r10 = DYMsg(g_data_0x88e6b8, @selector(objectForKeyedSubscript:), arg0);
    goto label_0x2cd744;

label_0x2cd594: ;
    r11 = hook_or_fn_0x2d1038(r3);
    if (!r11) goto label_0x2cd654;
    r12 = DYMsg(g_data_0x88e6c0, @selector(setObject:forKeyedSubscript:), r3, arg0);
    r13 = DYMsg(g_data_0x88e6b8, @selector(removeObjectForKey:), arg0);
    if (g_data_0x88e7a8 != -1) goto label_0x2cd790;

label_0x2cd5fc: ;
    r14 = DYCallSDK(dispatch_async, g_data_0x88e7b0, &local_0x38);
    goto label_0x2cd538;

label_0x2cd654: ;
    r15 = DYMsg(DYMsg(objc_getClass("NSData"), @selector(alloc)), @selector(initWithBase64EncodedString:options:), r3, 0);
    r16 = DYMsg(r15, @selector(length));
    if (r16 > 0x60000) goto label_0x2cd708;
    r17 = DYCallSDK(CGImageSourceCreateWithData, r15, 0, r3, 0);
    if (!r17) goto label_0x2cd708;
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x60), &local_0x68, 3);
    r19 = DYCallSDK(CGImageSourceCreateThumbnailAtIndex, r17, 0, r18, &local_0x68);
    r20 = DYCallSDK(CFRelease, r17, 0, r18, &local_0x68);
    if (!r19) goto label_0x2cd708;
    r21 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:scale:orientation:), r19, 0, 3);
    r22 = DYCallSDK(CGImageRelease, r19, 0, r19, 0);
    goto label_0x2cd70c;

label_0x2cd708: ;

label_0x2cd70c: ;
    r23 = DYMsg(g_data_0x88e6c0, @selector(setObject:forKeyedSubscript:), r3, arg0);
    if (!0) goto label_0x2cd730;
    r24 = DYMsg(g_data_0x88e6b8, @selector(setObject:forKeyedSubscript:), 0, arg0);
    goto label_0x2cd738;
    r25 = DYMsg(r24, @selector(removeObjectForKey:), arg0);

label_0x2cd744: ;
    if (stack_chk_guard != v8) goto label_0x2cd7a8;
    return 0;

label_0x2cd778: ;
    r26 = DYCallSDK(dispatch_once, 0x88e6b0, __global_block_0x2cdc44);
    goto label_0x2cd508;

label_0x2cd790: ;
    r27 = DYCallSDK(dispatch_once, 0x88e7a8, __global_block_0x2d1f7c);
    goto label_0x2cd5fc;

label_0x2cd7a8: ;

label_0x2cd508: ;
label_0x2cd730: ;
label_0x2cd738: ;
label_0x2cd748: ;
label_0x2cd74c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LiveEntryTile

@implementation DY778LiveEntryTile

// [0x2cc744..0x2cc9a8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x0, local_0x40, local_0x98, local_0xb0;
    DYVal stack_chk_guard, v29, v3, v8;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveEntryTile")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x2cc990;
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), 14);
    r6 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DY778LiveEntryTile *)(id)DYVal(r1))->_symbol = r6;
    r7 = DYMsg(((DY778LiveEntryTile *)(id)DYVal(r1))->_symbol, @selector(setContentMode:), 1);
    r8 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DY778LiveEntryTile *)(id)DYVal(r1))->_nameLabel = r8;
    r9 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r10 = DYMsg(((DY778LiveEntryTile *)(id)DYVal(r1))->_nameLabel, @selector(setFont:), r9);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r12 = DYMsg(((DY778LiveEntryTile *)(id)DYVal(r1))->_nameLabel, @selector(setTextColor:), r11);
    r13 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DY778LiveEntryTile *)(id)DYVal(r1))->_statusLabel = r13;
    r14 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r11, v3);
    r15 = DYMsg(((DY778LiveEntryTile *)(id)DYVal(r1))->_statusLabel, @selector(setFont:), r14);
    r16 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r17 = DYMsg(((DY778LiveEntryTile *)(id)DYVal(r1))->_statusLabel, @selector(setTextColor:), r16);
    r18 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x100), 2);
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (!r19) goto label_0x2cc908;

label_0x2cc8c8: ;
    if ((*DYVal(v8)) == (*((DY778LiveEntryTile *)(id)DYVal(r1))->_statusLabel)) goto label_0x2cc8d8;
    r20 = DYCallSDK(objc_enumerationMutation, r18);
    r21 = DYMsg((*DYVal(v8))[0], @selector(setTextAlignment:), 1);
    r22 = DYMsg((*DYVal(v8))[0], @selector(setAdjustsFontSizeToFitWidth:), 1);
    r23 = DYMsg((*DYVal(v8))[0], @selector(setMinimumScaleFactor:), 1);
    if ((0 + 1) < r19) goto label_0x2cc8cc;
    r24 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (r24) goto label_0x2cc8c8;
    r25 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x98, 3);
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xb0, 16);
    if (!r26) goto label_0x2cc984;

label_0x2cc950: ;
    if ((*DYVal(v8)) == (*((DY778LiveEntryTile *)(id)DYVal(r1))->_statusLabel)) goto label_0x2cc960;
    r27 = DYCallSDK(objc_enumerationMutation, r25);
    r28 = DYMsg((*DYVal(v8))[0], @selector(setUserInteractionEnabled:), 0);
    r29 = DYMsg(r1, @selector(addSubview:), (*DYVal(v8))[0]);
    if ((0 + 1) < r26) goto label_0x2cc954;
    r30 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xb0, 16);
    if (r30) goto label_0x2cc950;
    r31 = DYMsg(r1, @selector(setIsAccessibilityElement:), 1);
    r32 = DYMsg(r1, @selector(setAccessibilityTraits:), DYVal(UIAccessibilityTraitButton));
    if (stack_chk_guard != UIAccessibilityTraitButton) goto label_0x2cc9a4;
    return r1;

label_0x2cc9a4: ;

label_0x2cc8cc: ;
label_0x2cc8d8: ;
label_0x2cc908: ;
label_0x2cc954: ;
label_0x2cc960: ;
label_0x2cc984: ;
label_0x2cc990: ;
    return (id)DYVal();
}

// [0x2cc9a8..0x2ccbe8]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v30;
    r1 = hook_or_fn_0x192208(self, v30);
    r2 = DYMsg(self, @selector(setOverrideUserInterfaceStyle:), r1);
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r4 = DYMsg(self, @selector(symbol));
    r5 = DYMsg(r4, @selector(setTintColor:), r3);
    r6 = DYMsg(self, @selector(record));
    r7 = DYMsg(r6, @selector(identifier));
    r8 = hook_or_fn_0x2ccf0c(self, r7, r3);
    r9 = DYMsg(self, @selector(record));
    r10 = DYMsg(r9, @selector(icon));
    r11 = DYMsg(self, @selector(symbol));
    r12 = DYMsg(r11, @selector(setImage:), r10);
    r13 = DYMsg(self, @selector(record));
    r14 = DYMsg(r13, @selector(title));
    r15 = DYMsg(self, @selector(nameLabel));
    r16 = DYMsg(r15, @selector(setText:), r14);
    r17 = DYMsg(self, @selector(record));
    r18 = DYMsg(r17, @selector(detail));
    r19 = DYMsg(self, @selector(statusLabel));
    r20 = DYMsg(r19, @selector(setText:), r18);
    r21 = DYMsg(self, @selector(record));
    r22 = DYMsg(r21, @selector(title));
    r23 = DYMsg(self, @selector(record));
    r24 = DYMsg(r23, @selector(detail));
    r25 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@");
    r26 = DYMsg(self, @selector(setAccessibilityLabel:), r25);
    r27 = DYMsg(self, @selector(record));
    r28 = DYMsg(r27, @selector(synthetic));
    if (!(r28 & 1)) goto label_0x2ccba0;
    goto label_0x2ccbc8;

label_0x2ccba0: ;
    r29 = DYMsg(self, @selector(record));
    r30 = DYMsg(r29, @selector(control));
    r31 = DYMsg(r30, @selector(isEnabled));
    r32 = DYMsg(self, @selector(setEnabled:), r31);
    if ((r28 & 1)) goto label_0x2ccbd8;
    DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x2ccbc8: ;
label_0x2ccbd8: ;
    return;
}

// [0x2ccbe8..0x2ccdfc]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    double d11 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveEntryTile")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(record));
    r4 = DYMsg(r3, @selector(identifier));
    r5 = hook_or_fn_0x2ccf0c(self, r4);
    r6 = DYMsg(self, @selector(record));
    r7 = DYMsg(r6, @selector(identifier));
    r8 = hook_or_fn_0x2cd4ac(r7, r4);
    r9 = DYMsg(self, @selector(record));
    r10 = DYMsg(r9, @selector(identifier));
    r11 = hook_or_fn_0x2cd7ac(r10, r4);
    r12 = DYMsg(self, @selector(record));
    r13 = DYMsg(r12, @selector(identifier));
    r14 = hook_or_fn_0x2cd8c8(r13, r4);
    r15 = DYMsg(self, @selector(bounds));
    r16 = DYMsg(self, @selector(symbol));
    r17 = hook_or_fn_0x2cd978(r16, r8, 0);
    r18 = DYMsg(self, @selector(nameLabel));
    r19 = DYMsg(r18, @selector(setHidden:), r11);
    r20 = DYMsg(self, @selector(statusLabel));
    r21 = DYMsg(r20, @selector(setHidden:), r11);
    r22 = DYMsg(self, @selector(nameLabel));
    r23 = DYMsg(r22, @selector(setFrame:), CGRectMake(4, (d11 * 0.5), 0.5, 18));
    r24 = DYMsg(self, @selector(statusLabel));
    r25 = DYMsg(r24, @selector(setFrame:), CGRectMake(4, (d11 * 0.5), 0.5, 14));
    return;
}

// [0x2ccdfc..0x2cce08]
- (id)record {
    return self->_record;
}

// [0x2cce08..0x2cce34]
- (void)setRecord:(id)record {
    self->_record = record;
    return;
}

// [0x2cce34..0x2cce40]
- (id)symbol {
    return self->_symbol;
}

// [0x2cce40..0x2cce6c]
- (void)setSymbol:(id)symbol {
    self->_symbol = symbol;
    return;
}

// [0x2cce6c..0x2cce78]
- (id)nameLabel {
    return self->_nameLabel;
}

// [0x2cce78..0x2ccea4]
- (void)setNameLabel:(id)nameLabel {
    self->_nameLabel = nameLabel;
    return;
}

// [0x2ccea4..0x2cceb0]
- (id)statusLabel {
    return self->_statusLabel;
}

// [0x2cceb0..0x2ccedc]
- (void)setStatusLabel:(id)statusLabel {
    self->_statusLabel = statusLabel;
    return;
}


@end
