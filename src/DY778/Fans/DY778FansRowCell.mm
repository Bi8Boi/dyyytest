// ============================================================================
//  DY778FansRowCell.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansRowCell : UITableViewCell
//  Layout    : Binary Class @ 0x884508 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 17 methods, 9 helper/hook funcs
//  Class Refs: DAITheme, NSArray, NSDateFormatter, NSDictionary, NSInvocation, NSLayoutConstraint, NSLocale, NSNull (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2454ec..0x24554c] // GlobalBlock struct @ 0x7442c0
DYVal __global_block_invoke_0x2454ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"started");
    r2 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"started");
    r3 = DYMsg(r1, @selector(compare:), r2);
    return r3;
}

// [0x24554c..0x245550] // GlobalBlock struct @ 0x7442a0
DYVal __global_block_invoke_0x24554c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x245550..0x245624] // Refs: NSDateFormatter, NSLocale, NSTimeZone
DYVal hook_or_fn_0x245550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0) goto label_0x245610;
    r1 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    r2 = DYMsg(objc_getClass("NSLocale"), @selector(localeWithLocaleIdentifier:), @"en_US_POSIX");
    r3 = DYMsg(r1, @selector(setLocale:), r2);
    r4 = DYMsg(objc_getClass("NSTimeZone"), @selector(timeZoneForSecondsFromGMT:), 0x7080);
    r5 = DYMsg(r1, @selector(setTimeZone:), r4);
    r6 = DYMsg(r1, @selector(setDateFormat:), @"yyyy-MM-dd HH:mm:ss");
    r7 = DYMsg(r1, @selector(stringFromDate:), arg0);
    r8 = DYMsg(r7, @selector(stringByAppendingString:), @"（北京时间）");
    goto label_0x245618;

label_0x245610: ;

label_0x245618: ;
    return @"尚未开始";
}

// [0x246598..0x2465d8] // Refs: NSString
DYVal hook_or_fn_0x246598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? DYVal(arg0 ) : DYVal(@""));
}

// [0x2465d8..0x2466bc] // Refs: NSDictionary, NSNull
DYVal hook_or_fn_0x2465d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal w1;
    if (!arg0) goto label_0x2466a0;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0 == r1) goto label_0x2466a0;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x246644;
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), arg1);
    goto label_0x246664;
    r5 = DYCallSDK(NSSelectorFromString, arg1, r2, arg1, arg3);
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg0, r5, arg1, arg3);
    if (!(r6 & 1)) goto label_0x24666c;
    r7 = DYMsg(arg0, @selector(valueForKey:), arg1);

label_0x246664: ;
    goto label_0x246670;

label_0x24666c: ;

label_0x246670: ;
    r8 = DYMsg(objc_getClass("NSNull"), @selector(null));
    goto label_0x2466a4;
    if (w1 != 1) goto label_0x2466b8;
    r9 = DYCallSDK(objc_begin_catch, 0);
    r10 = DYCallSDK(objc_end_catch, r9);

label_0x2466a0: ;
    return 0;

label_0x2466b8: ;
    r11 = __Unwind_Resume();

label_0x246644: ;
label_0x2466a4: ;
    return (DYVal)DYVal();
}

// [0x2466bc..0x246754]
DYVal hook_or_fn_0x2466bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x246724;

label_0x2466e8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2466f8;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);

label_0x2466f8: ;
    r3 = hook_or_fn_0x2465d8(arg0, v8[0]);
    if (r3) goto label_0x24672c;
    if ((0 + 1) < r1) goto label_0x2466ec;
    r4 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x2466e8;

label_0x246724: ;
    goto label_0x246730;

label_0x24672c: ;
    if (stack_chk_guard != v8) goto label_0x246750;
    return v0;

label_0x246750: ;

label_0x2466ec: ;
label_0x246730: ;
    return (DYVal)DYVal();
}

// [0x246754..0x2467a4]
DYVal hook_or_fn_0x246754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x246788;
    r1 = DYMsg(arg0, @selector(setValue:forKey:), arg2, arg1);
    goto label_0x24678c;
    r2 = DYCallSDK(objc_begin_catch, r1, arg1, arg2, arg1);
    r3 = DYCallSDK(objc_end_catch, r2, arg1, arg2, arg1);

label_0x246788: ;
    return 0;

label_0x24678c: ;
    return (DYVal)DYVal();
}

// [0x2467a4..0x24683c]
DYVal hook_or_fn_0x2467a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    if (!r2) goto label_0x24681c;
    r3 = DYMsg(r2, @selector(numberOfArguments));
    r4 = DYCallSDK(strlen, arg3, arg1, r1, arg3);
    if (r3 != (r4 + 2)) goto label_0x24681c;
    r5 = DYMsg(r2, @selector(methodReturnType));
    r6 = DYCallSDK(strchr, arg2, (*DYVal(r5)), r1, arg3);
    if (!r6) goto label_0x24681c;

label_0x246804: ;
    if (!arg3[0]) goto label_0x246834;
    r7 = DYMsg(r2, @selector(getArgumentTypeAtIndex:), (0 + 2));
    if ((*DYVal(r7)) == arg3[0]) goto label_0x246804;

label_0x24681c: ;
    return 0;

label_0x246834: ;
    goto label_0x246820;

label_0x246820: ;
    return (DYVal)DYVal();
}

// [0x24683c..0x246b88] // Refs: NSInvocation, NSNull, NSNumber
DYVal hook_or_fn_0x24683c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x8;
    DYVal v30, w1;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, v30);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x2469f4;
    r3 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    if (!r3) goto label_0x246b64;
    r4 = DYMsg(r3, @selector(numberOfArguments));
    r5 = DYMsg(arg2, @selector(count));
    if (r4 != (r5 + 2)) goto label_0x246b64;
    r6 = DYMsg(objc_getClass("NSInvocation"), @selector(invocationWithMethodSignature:), r3);
    r7 = DYMsg(r6, @selector(setTarget:), arg0);
    r8 = DYMsg(r6, @selector(setSelector:), r1);
    r9 = DYMsg(arg2, @selector(count));
    if (0 >= r9) goto label_0x2469fc;
    r10 = DYMsg(arg2, @selector(objectAtIndexedSubscript:), 0);
    r11 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r10 == r11) goto label_0x246914;
    r12 = DYMsg(arg2, @selector(objectAtIndexedSubscript:), 0);
    goto label_0x246918;

label_0x246914: ;
    r13 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), (0 + 2));
    if ((*DYVal(r13)) == 35) goto label_0x246990;
    if ((*DYVal(r13)) == 64) goto label_0x246990;
    if ((*DYVal(r13)) == 0x42) goto label_0x246980;
    if ((*DYVal(r13)) == 0x49) goto label_0x2469d8;
    if ((*DYVal(r13)) == 0x51) goto label_0x2469a4;
    if ((*DYVal(r13)) == 0x63) goto label_0x246980;
    if ((*DYVal(r13)) == 0x64) goto label_0x2469b4;
    if ((*DYVal(r13)) == 0x69) goto label_0x2469c4;
    if ((*DYVal(r13)) != 0x71) goto label_0x246b08;
    r14 = DYMsg(0, @selector(longLongValue));
    r15 = DYMsg(r6, @selector(setArgument:atIndex:), &local_0x8, (0 + 2));
    goto label_0x2469e8;
    r16 = DYMsg(0, @selector(boolValue));
    r17 = DYMsg(r6, @selector(setArgument:atIndex:), &local_0x8, (0 + 2));
    goto label_0x2469e8;
    r18 = DYMsg(r6, @selector(setArgument:atIndex:), &local_0x8, (0 + 2));
    goto label_0x2469e8;
    r19 = DYMsg(0, @selector(unsignedLongLongValue));
    r20 = DYMsg(r6, @selector(setArgument:atIndex:), &local_0x8, (0 + 2));
    goto label_0x2469e8;
    r21 = DYMsg(0, @selector(doubleValue));
    r22 = DYMsg(r6, @selector(setArgument:atIndex:), &local_0x8, (0 + 2));
    goto label_0x2469e8;

label_0x2469c4: ;
    r23 = DYMsg(0, @selector(intValue));
    r24 = DYMsg(r6, @selector(setArgument:atIndex:), &local_0x8, (0 + 2));
    goto label_0x2469e8;

label_0x2469d8: ;
    r25 = DYMsg(0, @selector(unsignedIntValue));
    r26 = DYMsg(r6, @selector(setArgument:atIndex:), &local_0x8, (0 + 2));
    goto label_0x2468c4;

label_0x2469f4: ;
    goto label_0x246b6c;

label_0x2469fc: ;
    r27 = DYMsg(r6, @selector(retainArguments));
    r28 = DYMsg(r6, @selector(invoke));
    r29 = DYMsg(r3, @selector(methodReturnType));
    if ((*DYVal(r29)) == 35) goto label_0x246a50;
    if ((*DYVal(r29)) == 0x71) goto label_0x246ac4;
    if ((*DYVal(r29)) == 0x42) goto label_0x246a64;
    if ((*DYVal(r29)) == 0x49) goto label_0x246ae4;
    if ((*DYVal(r29)) == 0x51) goto label_0x246a84;
    if ((*DYVal(r29)) == 0x63) goto label_0x246a64;
    if ((*DYVal(r29)) == 0x69) goto label_0x246aa4;
    if ((*DYVal(r29)) != 64) goto label_0x246b0c;

label_0x246a50: ;
    r30 = DYMsg(r6, @selector(getReturnValue:), &local_0x8);
    goto label_0x246b10;

label_0x246a64: ;
    r31 = DYMsg(r6, @selector(getReturnValue:), &local_0x8);
    r32 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 0);
    goto label_0x246b00;

label_0x246a84: ;
    r33 = DYMsg(r6, @selector(getReturnValue:), &local_0x8);
    r34 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), 0);
    goto label_0x246b00;

label_0x246aa4: ;
    r35 = DYMsg(r6, @selector(getReturnValue:), &local_0x8);
    r36 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), 0);
    goto label_0x246b00;

label_0x246ac4: ;
    r37 = DYMsg(r6, @selector(getReturnValue:), &local_0x8);
    r38 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), 0);
    goto label_0x246b00;

label_0x246ae4: ;
    r39 = DYMsg(r6, @selector(getReturnValue:), &local_0x8);
    r40 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInt:), 0);

label_0x246b00: ;
    goto label_0x246b10;

label_0x246b0c: ;
    goto label_0x246b68;
    goto label_0x246b54;
    goto label_0x246b54;
    goto label_0x246b54;
    goto label_0x246b54;
    goto label_0x246b54;
    goto label_0x246b54;
    goto label_0x246b54;
    goto label_0x246b54;
    goto label_0x246b54;
    goto label_0x246b54;
    goto label_0x246b54;
    goto label_0x246b54;
    goto label_0x246b54;
    goto label_0x246b54;
    goto label_0x246b54;

label_0x246b54: ;
    if (w1 != 1) goto label_0x246b84;
    r41 = DYCallSDK(objc_begin_catch);
    r42 = DYCallSDK(objc_end_catch, r41);

label_0x246b64: ;
    return 0;

label_0x246b84: ;
    r43 = __Unwind_Resume();

label_0x2468c4: ;
label_0x246918: ;
label_0x246980: ;
label_0x246990: ;
label_0x2469a4: ;
label_0x2469b4: ;
label_0x2469e8: ;
label_0x246b08: ;
label_0x246b10: ;
label_0x246b68: ;
label_0x246b6c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778FansRowCell

@implementation DY778FansRowCell

// [0x245624..0x245cdc]
- (id)initWithStyle:(NSInteger)style reuseIdentifier:(id)reuseIdentifier {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal local_0x148, local_0x198, local_0x1b8, local_0xf0;
    DYVal stack_chk_guard, v2, v29, v3, v8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansRowCell")), @selector(initWithStyle:reuseIdentifier:), style, reuseIdentifier);
    if (!r1) goto label_0x245cc0;
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DY778FansRowCell *)(id)DYVal(r1))->_portrait = r4;
    r5 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_portrait, @selector(setContentMode:), 2);
    r6 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_portrait, @selector(setClipsToBounds:), 1);
    r7 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_portrait, @selector(layer));
    r8 = DYMsg(r7, @selector(setCornerRadius:), 19);
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r10 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_portrait, @selector(setTintColor:), r9);
    r11 = DYMsg(objc_getClass("DAITheme"), @selector(monoSoftBg));
    r12 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_portrait, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_portrait, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r14 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DY778FansRowCell *)(id)DYVal(r1))->_nameLabel = r14;
    r15 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DY778FansRowCell *)(id)DYVal(r1))->_handleLabel = r15;
    r16 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DY778FansRowCell *)(id)DYVal(r1))->_detailLabel = r16;
    r17 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DY778FansRowCell *)(id)DYVal(r1))->_memberLabel = r17;
    r18 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, reuseIdentifier);
    r19 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_nameLabel, @selector(setFont:), r18);
    r20 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r21 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_nameLabel, @selector(setTextColor:), r20);
    r22 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_nameLabel, @selector(setNumberOfLines:), 1);
    r23 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_nameLabel, @selector(setLineBreakMode:), 4);
    r24 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1b8, 3);
    r25 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf0), 16);
    if (!r25) goto label_0x245854;

label_0x2457e0: ;

label_0x2457e4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2457f4;
    r26 = DYCallSDK(objc_enumerationMutation, r24);

label_0x2457f4: ;
    r27 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r28 = DYMsg(v8[0], @selector(setFont:), r27);
    r29 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r30 = DYMsg(v8[0], @selector(setTextColor:), r29);
    r31 = DYMsg(v8[0], @selector(setNumberOfLines:), 0);
    r32 = DYMsg(v8[0], @selector(setLineBreakMode:), 4);
    if ((0 + 1) < r25) goto label_0x2457e4;
    r33 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf0), 16);
    if (r33) goto label_0x2457e0;
    r34 = DYMsg(r1[r33], @selector(setNumberOfLines:), 1);
    r35 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x198, 4);
    r36 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(initWithArrangedSubviews:), r35);
    r37 = DYMsg(r36, @selector(setAxis:), 1);
    r38 = DYMsg(r36, @selector(setSpacing:), 1);
    r39 = DYMsg(r36, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r40 = DYMsg(r1, @selector(contentView));
    r41 = DYMsg(r40, @selector(addSubview:), ((DY778FansRowCell *)(id)DYVal(r1))->_portrait);
    r42 = DYMsg(r1, @selector(contentView));
    r43 = DYMsg(r42, @selector(addSubview:), r36);
    r44 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_portrait, @selector(leadingAnchor));
    r45 = DYMsg(r1, @selector(contentView));
    r46 = DYMsg(r45, @selector(leadingAnchor));
    r47 = DYMsg(r44, @selector(constraintEqualToAnchor:constant:), r46, 4);
    r48 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_portrait, @selector(centerYAnchor));
    r49 = DYMsg(r1, @selector(contentView));
    r50 = DYMsg(r49, @selector(centerYAnchor));
    r51 = DYMsg(r48, @selector(constraintEqualToAnchor:), r50);
    r52 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_portrait, @selector(widthAnchor));
    r53 = DYMsg(r52, @selector(constraintEqualToConstant:), r50);
    r54 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_portrait, @selector(heightAnchor));
    r55 = DYMsg(r54, @selector(constraintEqualToConstant:), r50);
    r56 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_portrait, @selector(topAnchor));
    r57 = DYMsg(r1, @selector(contentView));
    r58 = DYMsg(r57, @selector(topAnchor));
    r59 = DYMsg(r56, @selector(constraintGreaterThanOrEqualToAnchor:constant:), r58, 4);
    r60 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_portrait, @selector(bottomAnchor));
    r61 = DYMsg(r1, @selector(contentView));
    r62 = DYMsg(r61, @selector(bottomAnchor));
    r63 = DYMsg(r60, @selector(constraintLessThanOrEqualToAnchor:constant:), r62, 4);
    r64 = DYMsg(r36, @selector(leadingAnchor));
    r65 = DYMsg(((DY778FansRowCell *)(id)DYVal(r1))->_portrait, @selector(trailingAnchor));
    r66 = DYMsg(r64, @selector(constraintEqualToAnchor:constant:), r65, 4);
    r67 = DYMsg(r36, @selector(trailingAnchor));
    r68 = DYMsg(r1, @selector(contentView));
    r69 = DYMsg(r68, @selector(trailingAnchor));
    r70 = DYMsg(r67, @selector(constraintEqualToAnchor:constant:), r69, 4);
    r71 = DYMsg(r36, @selector(topAnchor));
    r72 = DYMsg(r1, @selector(contentView));
    r73 = DYMsg(r72, @selector(topAnchor));
    r74 = DYMsg(r71, @selector(constraintEqualToAnchor:constant:), r73, 4);
    r75 = DYMsg(r36, @selector(bottomAnchor));
    r76 = DYMsg(r1, @selector(contentView));
    r77 = DYMsg(r76, @selector(bottomAnchor));
    r78 = DYMsg(r75, @selector(constraintEqualToAnchor:constant:), r77, 4);
    r79 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x148, 10);
    r80 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r79);
    if (stack_chk_guard != 0x4043000000000000) goto label_0x245cd8;
    return r1;

label_0x245cd8: ;

label_0x245854: ;
label_0x245cc0: ;
    return (id)DYVal();
}

// [0x245cdc..0x245fc8]
- (void)configureEntry:(id)configureEntry detail:(id)detail {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal v30;
    r1 = DYMsg(configureEntry, @selector(objectForKeyedSubscript:), @"id");
    r2 = hook_or_fn_0x246598(r1, v30, @"id", detail);
    r3 = DYMsg(self, @selector(setRepresentedID:), r2);
    r4 = DYMsg(configureEntry, @selector(objectForKeyedSubscript:), @"name");
    r5 = hook_or_fn_0x246598(r4, v30, @"name", detail);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x245d88;
    r7 = DYMsg(configureEntry, @selector(objectForKeyedSubscript:), @"name");
    goto label_0x245d90;

label_0x245d88: ;

label_0x245d90: ;
    r8 = DYMsg(self, @selector(nameLabel));
    r9 = DYMsg(r8, @selector(setText:), @"主播资料待更新");
    if (!r6) goto label_0x245db0;
    r10 = DYMsg(configureEntry, @selector(objectForKeyedSubscript:), @"handle");
    r11 = hook_or_fn_0x246598(r10, @"handle");
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x245e18;
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"抖音号：%@");
    goto label_0x245e20;

label_0x245e18: ;

label_0x245e20: ;
    r14 = DYMsg(self, @selector(handleLabel));
    r15 = DYMsg(r14, @selector(setText:), @"");
    if (!r12) goto label_0x245e40;
    r16 = DYMsg(r11, @selector(length));
    r17 = DYMsg(self, @selector(handleLabel));
    r18 = DYMsg(r17, @selector(setHidden:), (r16 == 0));
    r19 = DYMsg(self, @selector(detailLabel));
    r20 = DYMsg(r19, @selector(setText:), detail);
    r21 = DYMsg(detail, @selector(length));
    r22 = DYMsg(self, @selector(detailLabel));
    r23 = DYMsg(r22, @selector(setHidden:), (r21 == 0));
    r24 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r25 = DYMsg(self, @selector(detailLabel));
    r26 = DYMsg(r25, @selector(setTextColor:), r24);
    r27 = DYMsg(self, @selector(memberLabel));
    r28 = DYMsg(r27, @selector(setHidden:), 1);
    r29 = DYMsg(self, @selector(memberLabel));
    r30 = DYMsg(r29, @selector(setText:), 0);
    r31 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r32 = DYMsg(self, @selector(setBackgroundColor:), r31);
    r33 = DYMsg(self, @selector(setAccessoryType:), 1);
    r34 = DYMsg(self, @selector(setSelectionStyle:), 3);
    r35 = DYMsg(self, @selector(portrait));
    r36 = DYMsg(configureEntry, @selector(objectForKeyedSubscript:), @"avatarURL");
    r37 = hook_or_fn_0x246598(r36, @"avatarURL");
    r38 = DYMsg(self, @selector(representedID));
    r39 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"fans/%@");
    r40 = hook_or_fn_0x2147c0(r35, r37, r39);
    return;

label_0x245db0: ;
label_0x245e40: ;
    return;
}

// [0x245fc8..0x2461d4]
- (void)configureCheckinRow:(id)configureCheckinRow account:(id)account selected:(BOOL)selected {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    r1 = DYMsg(configureCheckinRow, @selector(objectForKeyedSubscript:), @"key");
    r2 = DYMsg(self, @selector(setRepresentedID:), r1);
    r3 = DYMsg(configureCheckinRow, @selector(objectForKeyedSubscript:), @"title");
    r4 = DYMsg(self, @selector(nameLabel));
    r5 = DYMsg(r4, @selector(setText:), r3);
    r6 = DYMsg(configureCheckinRow, @selector(objectForKeyedSubscript:), @"subtitle");
    r7 = DYMsg(self, @selector(detailLabel));
    r8 = DYMsg(r7, @selector(setText:), r6);
    r9 = DYMsg(self, @selector(detailLabel));
    r10 = DYMsg(r9, @selector(text));
    r11 = DYMsg(r10, @selector(length));
    r12 = DYMsg(self, @selector(detailLabel));
    r13 = DYMsg(r12, @selector(setHidden:), (r11 == 0));
    r14 = DYMsg(self, @selector(handleLabel));
    r15 = DYMsg(r14, @selector(setHidden:), 1);
    r16 = DYMsg(self, @selector(memberLabel));
    r17 = DYMsg(r16, @selector(setHidden:), 1);
    r18 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r19 = DYMsg(self, @selector(setTintColor:), r18);
    r20 = DYMsg(self, @selector(setAccessoryType:), ((selected != 0) ? DYVal(3 ) : DYVal(0)));
    r21 = DYMsg(self, @selector(accessibilityTraits));
    r22 = DYMsg(self, @selector(setAccessibilityTraits:), ((selected != 0) ? DYVal(3 ) : DYVal(0)));
    r23 = DYMsg(self, @selector(representedID));
    r24 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"checkin/%@/%@");
    r25 = DYMsg(self, @selector(portrait));
    r26 = DYMsg(configureCheckinRow, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r27 = hook_or_fn_0x214234(r25, r26, r24, account);
    return;
}

// [0x2461d4..0x246430]
- (void)configureRelation:(id)configureRelation {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v0, v3, v4, v5;
    r1 = DYMsg(configureRelation, @selector(objectForKeyedSubscript:), @"entry");
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, @"entry");
    if (!(r3 & 1)) goto label_0x246240;
    r4 = DYMsg(configureRelation, @selector(objectForKeyedSubscript:), @"entry");
    goto label_0x246244;
    r5 = NSDictionary0__struct.mutableCopy;
    if (!(r3 & 1)) goto label_0x246254;
    r6 = hook_or_fn_0x242f7c(configureRelation, r2, @"entry");
    r7 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r6, @"id");
    r8 = hook_or_fn_0x24341c(configureRelation, r2, r6, @"id");
    r9 = DYMsg(self, @selector(configureEntry:detail:), r5, r8);
    r10 = DYMsg(configureRelation, @selector(objectForKeyedSubscript:), @"light");
    r11 = DYMsg(r10, @selector(isEqual:), @"lit");
    if (!r11) goto label_0x2462e4;
    r12 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    goto label_0x2462f0;

label_0x2462e4: ;
    r13 = DYMsg(v0, @selector(secondaryText));
    r14 = DYMsg(self, @selector(detailLabel));
    r15 = DYMsg(r14, @selector(setTextColor:), r13);
    r16 = hook_or_fn_0x2435e0(configureRelation, r13);
    r17 = DYMsg(self, @selector(memberLabel));
    r18 = DYMsg(r17, @selector(setText:), r16);
    r19 = DYMsg(self, @selector(memberLabel));
    r20 = DYMsg(r19, @selector(text));
    r21 = DYMsg(r20, @selector(length));
    r22 = DYMsg(self, @selector(memberLabel));
    r23 = DYMsg(r22, @selector(setHidden:), (r21 == 0));
    r24 = DYMsg(configureRelation, @selector(objectForKeyedSubscript:), @"memberState");
    r25 = DYMsg(r24, @selector(isEqual:), @"member");
    if (!r25) goto label_0x2463e4;
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"member", v3, v4, v5);
    goto label_0x2463f4;

label_0x2463e4: ;
    r27 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r28 = DYMsg(self, @selector(memberLabel));
    r29 = DYMsg(r28, @selector(setTextColor:), r27);
    r30 = DYMsg(self, @selector(setAccessoryType:), 0);
    r31 = DYMsg(self, @selector(setSelectionStyle:), 0);
    return;

label_0x246240: ;
label_0x246244: ;
label_0x246254: ;
label_0x2462f0: ;
label_0x2463f4: ;
    return;
}

// [0x246430..0x24643c]
- (id)representedID {
    return self->_representedID;
}

// [0x24643c..0x246448]
- (void)setRepresentedID:(id)representedID {
    self->_representedID = representedID;
    return;
}

// [0x246448..0x246454]
- (id)portrait {
    return self->_portrait;
}

// [0x246454..0x246480]
- (void)setPortrait:(id)portrait {
    self->_portrait = portrait;
    return;
}

// [0x246480..0x24648c]
- (id)nameLabel {
    return self->_nameLabel;
}

// [0x24648c..0x2464b8]
- (void)setNameLabel:(id)nameLabel {
    self->_nameLabel = nameLabel;
    return;
}

// [0x2464b8..0x2464c4]
- (id)handleLabel {
    return self->_handleLabel;
}

// [0x2464c4..0x2464f0]
- (void)setHandleLabel:(id)handleLabel {
    self->_handleLabel = handleLabel;
    return;
}

// [0x2464f0..0x2464fc]
- (id)detailLabel {
    return self->_detailLabel;
}

// [0x2464fc..0x246528]
- (void)setDetailLabel:(id)detailLabel {
    self->_detailLabel = detailLabel;
    return;
}

// [0x246528..0x246534]
- (id)memberLabel {
    return self->_memberLabel;
}

// [0x246534..0x246560]
- (void)setMemberLabel:(id)memberLabel {
    self->_memberLabel = memberLabel;
    return;
}


@end
