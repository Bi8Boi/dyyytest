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
    r1 = [(id)arg2 objectForKeyedSubscript:@"started"];
    r2 = [(id)arg1 objectForKeyedSubscript:@"started"];
    r3 = [(id)r1 compare:r2];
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
    r1 = [NSDateFormatter new];
    r2 = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    r3 = [(id)r1 setLocale:r2];
    r4 = [NSTimeZone timeZoneForSecondsFromGMT:0x7080];
    r5 = [(id)r1 setTimeZone:r4];
    r6 = [(id)r1 setDateFormat:@"yyyy-MM-dd HH:mm:ss"];
    r7 = [(id)r1 stringFromDate:arg0];
    r8 = [(id)r7 stringByAppendingString:@"（北京时间）"];
    goto label_0x245618;

label_0x245610: ;

label_0x245618: ;
    return @"尚未开始";
}

// [0x246598..0x2465d8] // Refs: NSString
DYVal hook_or_fn_0x246598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? arg0 : @"");
}

// [0x2465d8..0x2466bc] // Refs: NSDictionary, NSNull
DYVal hook_or_fn_0x2465d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal w1;
    if (!arg0) goto label_0x2466a0;
    r1 = [NSNull null];
    if (arg0 == r1) goto label_0x2466a0;
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x246644;
    r4 = [(id)arg0 objectForKeyedSubscript:arg1];
    goto label_0x246664;
    r5 = DY_SDK_CALL(NSSelectorFromString, arg1, r2, arg1, arg3);
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r5, arg1, arg3);
    if (!(r6 & 1)) goto label_0x24666c;
    r7 = [(id)arg0 valueForKey:arg1];

label_0x246664: ;
    goto label_0x246670;

label_0x24666c: ;

label_0x246670: ;
    r8 = [NSNull null];
    goto label_0x2466a4;
    if (w1 != 1) goto label_0x2466b8;
    r9 = DY_SDK_CALL(objc_begin_catch, 0);
    r10 = DY_SDK_CALL(objc_end_catch, r9);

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
    r1 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x246724;

label_0x2466e8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2466f8;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg1);

label_0x2466f8: ;
    r3 = hook_or_fn_0x2465d8(arg0, v8[0]);
    if (r3) goto label_0x24672c;
    if ((0 + 1) < r1) goto label_0x2466ec;
    r4 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r4) goto label_0x2466e8;

label_0x246724: ;
    goto label_0x246730;

label_0x24672c: ;
    if ((*stack_chk_guard) != v8) goto label_0x246750;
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
    r1 = [(id)arg0 setValue:arg2 forKey:arg1];
    goto label_0x24678c;
    r2 = DY_SDK_CALL(objc_begin_catch, r1, arg1, arg2, arg1);
    r3 = DY_SDK_CALL(objc_end_catch, r2, arg1, arg2, arg1);

label_0x246788: ;
    return 0;

label_0x24678c: ;
    return (DYVal)DYVal();
}

// [0x2467a4..0x24683c]
DYVal hook_or_fn_0x2467a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = [(id)arg0 methodSignatureForSelector:r1];
    if (!r2) goto label_0x24681c;
    r3 = [(id)r2 numberOfArguments];
    r4 = DY_SDK_CALL(strlen, arg3, arg1, r1, arg3);
    if (r3 != (r4 + 2)) goto label_0x24681c;
    r5 = [(id)r2 methodReturnType];
    r6 = DY_SDK_CALL(strchr, arg2, (*r5), r1, arg3);
    if (!r6) goto label_0x24681c;

label_0x246804: ;
    if (!arg3[0]) goto label_0x246834;
    r7 = [(id)r2 getArgumentTypeAtIndex:(0 + 2)];
    if ((*r7) == arg3[0]) goto label_0x246804;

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
    r1 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, v30);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x2469f4;
    r3 = [(id)arg0 methodSignatureForSelector:r1];
    if (!r3) goto label_0x246b64;
    r4 = [(id)r3 numberOfArguments];
    r5 = [(id)arg2 count];
    if (r4 != (r5 + 2)) goto label_0x246b64;
    r6 = [NSInvocation invocationWithMethodSignature:r3];
    r7 = [(id)r6 setTarget:arg0];
    r8 = [(id)r6 setSelector:r1];
    r9 = [(id)arg2 count];
    if (0 >= r9) goto label_0x2469fc;
    r10 = [(id)arg2 objectAtIndexedSubscript:0];
    r11 = [NSNull null];
    if (r10 == r11) goto label_0x246914;
    r12 = [(id)arg2 objectAtIndexedSubscript:0];
    goto label_0x246918;

label_0x246914: ;
    r13 = [(id)r3 getArgumentTypeAtIndex:(0 + 2)];
    if ((*r13) == 35) goto label_0x246990;
    if ((*r13) == 64) goto label_0x246990;
    if ((*r13) == 0x42) goto label_0x246980;
    if ((*r13) == 0x49) goto label_0x2469d8;
    if ((*r13) == 0x51) goto label_0x2469a4;
    if ((*r13) == 0x63) goto label_0x246980;
    if ((*r13) == 0x64) goto label_0x2469b4;
    if ((*r13) == 0x69) goto label_0x2469c4;
    if ((*r13) != 0x71) goto label_0x246b08;
    r14 = [0 longLongValue];
    r15 = [(id)r6 setArgument:&local_0x8 atIndex:(0 + 2)];
    goto label_0x2469e8;
    r16 = [0 boolValue];
    r17 = [(id)r6 setArgument:&local_0x8 atIndex:(0 + 2)];
    goto label_0x2469e8;
    r18 = [(id)r6 setArgument:&local_0x8 atIndex:(0 + 2)];
    goto label_0x2469e8;
    r19 = [0 unsignedLongLongValue];
    r20 = [(id)r6 setArgument:&local_0x8 atIndex:(0 + 2)];
    goto label_0x2469e8;
    r21 = [0 doubleValue];
    r22 = [(id)r6 setArgument:&local_0x8 atIndex:(0 + 2)];
    goto label_0x2469e8;

label_0x2469c4: ;
    r23 = [0 intValue];
    r24 = [(id)r6 setArgument:&local_0x8 atIndex:(0 + 2)];
    goto label_0x2469e8;

label_0x2469d8: ;
    r25 = [0 unsignedIntValue];
    r26 = [(id)r6 setArgument:&local_0x8 atIndex:(0 + 2)];
    goto label_0x2468c4;

label_0x2469f4: ;
    goto label_0x246b6c;

label_0x2469fc: ;
    r27 = [(id)r6 retainArguments];
    r28 = [(id)r6 invoke];
    r29 = [(id)r3 methodReturnType];
    if ((*r29) == 35) goto label_0x246a50;
    if ((*r29) == 0x71) goto label_0x246ac4;
    if ((*r29) == 0x42) goto label_0x246a64;
    if ((*r29) == 0x49) goto label_0x246ae4;
    if ((*r29) == 0x51) goto label_0x246a84;
    if ((*r29) == 0x63) goto label_0x246a64;
    if ((*r29) == 0x69) goto label_0x246aa4;
    if ((*r29) != 64) goto label_0x246b0c;

label_0x246a50: ;
    r30 = [(id)r6 getReturnValue:&local_0x8];
    goto label_0x246b10;

label_0x246a64: ;
    r31 = [(id)r6 getReturnValue:&local_0x8];
    r32 = [NSNumber numberWithBool:0];
    goto label_0x246b00;

label_0x246a84: ;
    r33 = [(id)r6 getReturnValue:&local_0x8];
    r34 = [NSNumber numberWithUnsignedLongLong:0];
    goto label_0x246b00;

label_0x246aa4: ;
    r35 = [(id)r6 getReturnValue:&local_0x8];
    r36 = [NSNumber numberWithInt:0];
    goto label_0x246b00;

label_0x246ac4: ;
    r37 = [(id)r6 getReturnValue:&local_0x8];
    r38 = [NSNumber numberWithLongLong:0];
    goto label_0x246b00;

label_0x246ae4: ;
    r39 = [(id)r6 getReturnValue:&local_0x8];
    r40 = [NSNumber numberWithUnsignedInt:0];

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
    r41 = DY_SDK_CALL(objc_begin_catch);
    r42 = DY_SDK_CALL(objc_end_catch, r41);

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
    r1 = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (!r1) goto label_0x245cc0;
    r2 = [DAITheme cardBg];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIImageView new];
    r1->_portrait = r4;
    r5 = [r1->_portrait setContentMode:2];
    r6 = [r1->_portrait setClipsToBounds:1];
    r7 = [r1->_portrait layer];
    r8 = [(id)r7 setCornerRadius:19];
    r9 = [DAITheme secondaryText];
    r10 = [r1->_portrait setTintColor:r9];
    r11 = [DAITheme monoSoftBg];
    r12 = [r1->_portrait setBackgroundColor:r11];
    r13 = [r1->_portrait setTranslatesAutoresizingMaskIntoConstraints:0];
    r14 = [UILabel new];
    r1->_nameLabel = r14;
    r15 = [UILabel new];
    r1->_handleLabel = r15;
    r16 = [UILabel new];
    r1->_detailLabel = r16;
    r17 = [UILabel new];
    r1->_memberLabel = r17;
    r18 = [UIFont systemFontOfSize:0 weight:reuseIdentifier];
    r19 = [r1->_nameLabel setFont:r18];
    r20 = [DAITheme primaryText];
    r21 = [r1->_nameLabel setTextColor:r20];
    r22 = [r1->_nameLabel setNumberOfLines:1];
    r23 = [r1->_nameLabel setLineBreakMode:4];
    r24 = [NSArray arrayWithObjects:&local_0x1b8 count:3];
    r25 = [(id)r24 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf0) count:16];
    if (!r25) goto label_0x245854;

label_0x2457e0: ;

label_0x2457e4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2457f4;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r24);

label_0x2457f4: ;
    r27 = [UIFont systemFontOfSize:v2 weight:v3];
    r28 = [v8[0] setFont:r27];
    r29 = [DAITheme secondaryText];
    r30 = [v8[0] setTextColor:r29];
    r31 = [v8[0] setNumberOfLines:0];
    r32 = [v8[0] setLineBreakMode:4];
    if ((0 + 1) < r25) goto label_0x2457e4;
    r33 = [(id)r24 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf0) count:16];
    if (r33) goto label_0x2457e0;
    r34 = [r1[r33] setNumberOfLines:1];
    r35 = [NSArray arrayWithObjects:&local_0x198 count:4];
    r36 = [[UIStackView alloc] initWithArrangedSubviews:r35];
    r37 = [(id)r36 setAxis:1];
    r38 = [(id)r36 setSpacing:1];
    r39 = [(id)r36 setTranslatesAutoresizingMaskIntoConstraints:0];
    r40 = [(id)r1 contentView];
    r41 = [(id)r40 addSubview:r1->_portrait];
    r42 = [(id)r1 contentView];
    r43 = [(id)r42 addSubview:r36];
    r44 = [r1->_portrait leadingAnchor];
    r45 = [(id)r1 contentView];
    r46 = [(id)r45 leadingAnchor];
    r47 = [(id)r44 constraintEqualToAnchor:r46 constant:4];
    r48 = [r1->_portrait centerYAnchor];
    r49 = [(id)r1 contentView];
    r50 = [(id)r49 centerYAnchor];
    r51 = [(id)r48 constraintEqualToAnchor:r50];
    r52 = [r1->_portrait widthAnchor];
    r53 = [(id)r52 constraintEqualToConstant:r50];
    r54 = [r1->_portrait heightAnchor];
    r55 = [(id)r54 constraintEqualToConstant:r50];
    r56 = [r1->_portrait topAnchor];
    r57 = [(id)r1 contentView];
    r58 = [(id)r57 topAnchor];
    r59 = [(id)r56 constraintGreaterThanOrEqualToAnchor:r58 constant:4];
    r60 = [r1->_portrait bottomAnchor];
    r61 = [(id)r1 contentView];
    r62 = [(id)r61 bottomAnchor];
    r63 = [(id)r60 constraintLessThanOrEqualToAnchor:r62 constant:4];
    r64 = [(id)r36 leadingAnchor];
    r65 = [r1->_portrait trailingAnchor];
    r66 = [(id)r64 constraintEqualToAnchor:r65 constant:4];
    r67 = [(id)r36 trailingAnchor];
    r68 = [(id)r1 contentView];
    r69 = [(id)r68 trailingAnchor];
    r70 = [(id)r67 constraintEqualToAnchor:r69 constant:4];
    r71 = [(id)r36 topAnchor];
    r72 = [(id)r1 contentView];
    r73 = [(id)r72 topAnchor];
    r74 = [(id)r71 constraintEqualToAnchor:r73 constant:4];
    r75 = [(id)r36 bottomAnchor];
    r76 = [(id)r1 contentView];
    r77 = [(id)r76 bottomAnchor];
    r78 = [(id)r75 constraintEqualToAnchor:r77 constant:4];
    r79 = [NSArray arrayWithObjects:&local_0x148 count:10];
    r80 = [NSLayoutConstraint activateConstraints:r79];
    if ((*stack_chk_guard) != 0x4043000000000000) goto label_0x245cd8;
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
    r1 = [configureEntry objectForKeyedSubscript:@"id"];
    r2 = hook_or_fn_0x246598(r1, v30, @"id", detail);
    r3 = [self setRepresentedID:r2];
    r4 = [configureEntry objectForKeyedSubscript:@"name"];
    r5 = hook_or_fn_0x246598(r4, v30, @"name", detail);
    r6 = [(id)r5 length];
    if (!r6) goto label_0x245d88;
    r7 = [configureEntry objectForKeyedSubscript:@"name"];
    goto label_0x245d90;

label_0x245d88: ;

label_0x245d90: ;
    r8 = [self nameLabel];
    r9 = [(id)r8 setText:@"主播资料待更新"];
    if (!r6) goto label_0x245db0;
    r10 = [configureEntry objectForKeyedSubscript:@"handle"];
    r11 = hook_or_fn_0x246598(r10, @"handle");
    r12 = [(id)r11 length];
    if (!r12) goto label_0x245e18;
    r13 = [NSString stringWithFormat:@"抖音号：%@"];
    goto label_0x245e20;

label_0x245e18: ;

label_0x245e20: ;
    r14 = [self handleLabel];
    r15 = [(id)r14 setText:@""];
    if (!r12) goto label_0x245e40;
    r16 = [(id)r11 length];
    r17 = [self handleLabel];
    r18 = [(id)r17 setHidden:(r16 == 0)];
    r19 = [self detailLabel];
    r20 = [(id)r19 setText:detail];
    r21 = detail.length;
    r22 = [self detailLabel];
    r23 = [(id)r22 setHidden:(r21 == 0)];
    r24 = [DAITheme secondaryText];
    r25 = [self detailLabel];
    r26 = [(id)r25 setTextColor:r24];
    r27 = [self memberLabel];
    r28 = [(id)r27 setHidden:1];
    r29 = [self memberLabel];
    r30 = [(id)r29 setText:0];
    r31 = [DAITheme cardBg];
    r32 = [self setBackgroundColor:r31];
    r33 = [self setAccessoryType:1];
    r34 = [self setSelectionStyle:3];
    r35 = [self portrait];
    r36 = [configureEntry objectForKeyedSubscript:@"avatarURL"];
    r37 = hook_or_fn_0x246598(r36, @"avatarURL");
    r38 = [self representedID];
    r39 = [NSString stringWithFormat:@"fans/%@"];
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
    r1 = [configureCheckinRow objectForKeyedSubscript:@"key"];
    r2 = [self setRepresentedID:r1];
    r3 = [configureCheckinRow objectForKeyedSubscript:@"title"];
    r4 = [self nameLabel];
    r5 = [(id)r4 setText:r3];
    r6 = [configureCheckinRow objectForKeyedSubscript:@"subtitle"];
    r7 = [self detailLabel];
    r8 = [(id)r7 setText:r6];
    r9 = [self detailLabel];
    r10 = [(id)r9 text];
    r11 = [(id)r10 length];
    r12 = [self detailLabel];
    r13 = [(id)r12 setHidden:(r11 == 0)];
    r14 = [self handleLabel];
    r15 = [(id)r14 setHidden:1];
    r16 = [self memberLabel];
    r17 = [(id)r16 setHidden:1];
    r18 = [DAITheme monoAccentBg];
    r19 = [self setTintColor:r18];
    r20 = [self setAccessoryType:((selected != 0) ? 3 : 0)];
    r21 = [self accessibilityTraits];
    r22 = [self setAccessibilityTraits:((selected != 0) ? 3 : 0)];
    r23 = [self representedID];
    r24 = [NSString stringWithFormat:@"checkin/%@/%@"];
    r25 = [self portrait];
    r26 = [configureCheckinRow objectForKeyedSubscript:@"avatarURLs"];
    r27 = hook_or_fn_0x214234(r25, r26, r24, account);
    return;
}

// [0x2461d4..0x246430]
- (void)configureRelation:(id)configureRelation {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v0, v3, v4, v5;
    r1 = [configureRelation objectForKeyedSubscript:@"entry"];
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, @"entry");
    if (!(r3 & 1)) goto label_0x246240;
    r4 = [configureRelation objectForKeyedSubscript:@"entry"];
    goto label_0x246244;
    r5 = NSDictionary0__struct.mutableCopy;
    if (!(r3 & 1)) goto label_0x246254;
    r6 = hook_or_fn_0x242f7c(configureRelation, r2, @"entry");
    r7 = [(id)r5 setObject:r6 forKeyedSubscript:@"id"];
    r8 = hook_or_fn_0x24341c(configureRelation, r2, r6, @"id");
    r9 = [self configureEntry:r5 detail:r8];
    r10 = [configureRelation objectForKeyedSubscript:@"light"];
    r11 = [(id)r10 isEqual:@"lit"];
    if (!r11) goto label_0x2462e4;
    r12 = [DAITheme primaryText];
    goto label_0x2462f0;

label_0x2462e4: ;
    r13 = [(id)v0 secondaryText];
    r14 = [self detailLabel];
    r15 = [(id)r14 setTextColor:r13];
    r16 = hook_or_fn_0x2435e0(configureRelation, r13);
    r17 = [self memberLabel];
    r18 = [(id)r17 setText:r16];
    r19 = [self memberLabel];
    r20 = [(id)r19 text];
    r21 = [(id)r20 length];
    r22 = [self memberLabel];
    r23 = [(id)r22 setHidden:(r21 == 0)];
    r24 = [configureRelation objectForKeyedSubscript:@"memberState"];
    r25 = [(id)r24 isEqual:@"member"];
    if (!r25) goto label_0x2463e4;
    r26 = [UIColor colorWithRed:@"member" green:v3 blue:v4 alpha:v5];
    goto label_0x2463f4;

label_0x2463e4: ;
    r27 = [DAITheme secondaryText];
    r28 = [self memberLabel];
    r29 = [(id)r28 setTextColor:r27];
    r30 = [self setAccessoryType:0];
    r31 = [self setSelectionStyle:0];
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

// [0x246560..0x246598]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
