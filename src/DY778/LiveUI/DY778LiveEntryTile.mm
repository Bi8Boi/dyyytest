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
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x88e6c8 = r1;
    r2 = [(id)g_data_0x88e6c8 addObject:arg0];
    r3 = hook_or_fn_0x2cda68(arg1, arg1, arg0, arg3);
    r4 = [(id)arg1 length];
    if (!r4) goto label_0x2ccfa8;
    r5 = [@"liveEntries.icon." stringByAppendingString:arg1];
    r6 = hook_or_fn_0x191bfc(r5, arg1, arg1, arg3);
    goto label_0x2ccfac;

label_0x2ccfa8: ;

label_0x2ccfac: ;
    r7 = hook_or_fn_0x2d1038(0);
    if (!r7) goto label_0x2ccfd0;
    r8 = hook_or_fn_0x2cd4ac(arg1);

label_0x2ccfd0: ;
    r9 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be6d);
    if (!r3) goto label_0x2cd144;
    if (!r9) goto label_0x2cd1d8;
    r10 = [(id)arg0 backgroundColor];
    r11 = [UIColor clearColor];
    r12 = [(id)r10 isEqual:r11];
    if ((r12 & 1)) goto label_0x2cd074;
    r13 = [(id)arg0 backgroundColor];
    if (r13) goto label_0x2cd05c;
    r14 = [NSNull null];

label_0x2cd05c: ;
    r15 = [(id)r9 setObject:r14 forKeyedSubscript:@"background"];
    if (r13) goto label_0x2cd070;

label_0x2cd074: ;
    r16 = [(id)arg0 layer];
    r17 = [(id)r16 borderWidth];
    if (d8 <= 0.0) goto label_0x2cd0d8;
    r18 = [(id)arg0 layer];
    r19 = [(id)r18 borderWidth];
    r20 = [NSNumber numberWithDouble:d0];
    r21 = [(id)r9 setObject:r20 forKeyedSubscript:@"borderWidth"];

label_0x2cd0d8: ;
    r22 = [(id)arg0 layer];
    r23 = [(id)r22 shadowOpacity];
    if (d8 <= 0.0) goto label_0x2cd318;
    r24 = [(id)arg0 layer];
    r25 = [(id)r24 shadowOpacity];
    r26 = [NSNumber numberWithFloat:d0];
    r27 = [(id)r9 setObject:r26 forKeyedSubscript:@"shadowOpacity"];
    goto label_0x2cd318;

label_0x2cd144: ;
    if (!r9) goto label_0x2cd488;
    r28 = [(id)arg0 backgroundColor];
    r29 = [UIColor clearColor];
    r30 = [(id)r28 isEqual:r29];
    if (!r30) goto label_0x2cd388;
    r31 = [(id)r9 objectForKeyedSubscript:@"background"];
    r32 = [NSNull null];
    if (r31 == r32) goto label_0x2cd368;
    r33 = [(id)r9 objectForKeyedSubscript:@"background"];
    goto label_0x2cd36c;

label_0x2cd1d8: ;
    r34 = [(id)arg0 backgroundColor];
    if (r34) goto label_0x2cd210;
    r35 = [NSNull null];

label_0x2cd210: ;
    r36 = [(id)arg0 layer];
    r37 = [(id)r36 borderWidth];
    r38 = [NSNumber numberWithDouble:d0];
    r39 = [(id)arg0 layer];
    r40 = [(id)r39 shadowOpacity];
    r41 = [NSNumber numberWithFloat:d0];
    r42 = [(id)arg0 clipsToBounds];
    r43 = [NSNumber numberWithBool:r42];
    r44 = [NSDictionary dictionaryWithObjects:&local_0x38 forKeys:&local_0x18 count:4];
    r45 = [(id)r44 mutableCopy];
    if (r34) goto label_0x2cd304;
    r46 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be6d, r45, 1);
    r47 = [UIColor clearColor];
    r48 = [(id)arg0 setBackgroundColor:r47];
    r49 = [(id)arg0 layer];
    r50 = [(id)r49 setBorderWidth:0.0];
    r51 = [(id)arg0 layer];
    r52 = [(id)r51 setShadowOpacity:r47];
    r53 = [(id)arg0 setClipsToBounds:0];
    goto label_0x2cd484;

label_0x2cd368: ;
    r54 = [(id)arg0 setBackgroundColor:0];
    if (r34 == r43) goto label_0x2cd380;

label_0x2cd388: ;
    r55 = [(id)arg0 layer];
    r56 = [(id)r55 borderWidth];
    if (d8 != 0.0) goto label_0x2cd3e4;
    r57 = [(id)r45 objectForKeyedSubscript:@"borderWidth"];
    r58 = [(id)r57 doubleValue];
    r59 = [(id)arg0 layer];
    r60 = [(id)r59 setBorderWidth:d0];

label_0x2cd3e4: ;
    r61 = [(id)arg0 layer];
    r62 = [(id)r61 shadowOpacity];
    if (d8 != 0.0) goto label_0x2cd450;
    r63 = [(id)r45 objectForKeyedSubscript:@"shadowOpacity"];
    r64 = [(id)r63 floatValue];
    r65 = [(id)arg0 layer];
    r66 = [(id)r65 setShadowOpacity:@"shadowOpacity"];

label_0x2cd450: ;
    r67 = [(id)r45 objectForKeyedSubscript:@"clips"];
    r68 = [(id)r67 boolValue];
    r69 = [(id)arg0 setClipsToBounds:r68];
    r70 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be6d, 0, 1);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2cd4a8;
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x2cd540;
    r2 = [@"liveEntries.icon." stringByAppendingString:arg0];
    r3 = hook_or_fn_0x191bfc(r2, v30, arg0, arg3);
    if (g_data_0x88e6b0 != -1) goto label_0x2cd778;
    r4 = [(id)r3 length];
    if (!r4) goto label_0x2cd51c;
    r5 = [(id)r3 length];
    if (r5 ls 0x80000) goto label_0x2cd54c;

label_0x2cd51c: ;
    r6 = [(id)g_data_0x88e6b8 removeObjectForKey:arg0];
    r7 = [(id)g_data_0x88e6c0 removeObjectForKey:arg0];

label_0x2cd538: ;
    goto label_0x2cd748;

label_0x2cd540: ;
    goto label_0x2cd74c;

label_0x2cd54c: ;
    r8 = [(id)g_data_0x88e6c0 objectForKeyedSubscript:arg0];
    r9 = [(id)r8 isEqual:r3];
    if (!r9) goto label_0x2cd594;
    r10 = [(id)g_data_0x88e6b8 objectForKeyedSubscript:arg0];
    goto label_0x2cd744;

label_0x2cd594: ;
    r11 = hook_or_fn_0x2d1038(r3);
    if (!r11) goto label_0x2cd654;
    r12 = [(id)g_data_0x88e6c0 setObject:r3 forKeyedSubscript:arg0];
    r13 = [(id)g_data_0x88e6b8 removeObjectForKey:arg0];
    if (g_data_0x88e7a8 != -1) goto label_0x2cd790;

label_0x2cd5fc: ;
    r14 = DY_SDK_CALL(dispatch_async, g_data_0x88e7b0, &local_0x38);
    goto label_0x2cd538;

label_0x2cd654: ;
    r15 = [[NSData alloc] initWithBase64EncodedString:r3 options:0];
    r16 = [(id)r15 length];
    if (r16 hi 0x60000) goto label_0x2cd708;
    r17 = DY_SDK_CALL(CGImageSourceCreateWithData, r15, 0, r3, 0);
    if (!r17) goto label_0x2cd708;
    r18 = [NSDictionary dictionaryWithObjects:(v29 - 0x60) forKeys:&local_0x68 count:3];
    r19 = DY_SDK_CALL(CGImageSourceCreateThumbnailAtIndex, r17, 0, r18, &local_0x68);
    r20 = DY_SDK_CALL(CFRelease, r17, 0, r18, &local_0x68);
    if (!r19) goto label_0x2cd708;
    r21 = [UIImage imageWithCGImage:r19 scale:0 orientation:3];
    r22 = DY_SDK_CALL(CGImageRelease, r19, 0, r19, 0);
    goto label_0x2cd70c;

label_0x2cd708: ;

label_0x2cd70c: ;
    r23 = [(id)g_data_0x88e6c0 setObject:r3 forKeyedSubscript:arg0];
    if (!0) goto label_0x2cd730;
    r24 = [(id)g_data_0x88e6b8 setObject:0 forKeyedSubscript:arg0];
    goto label_0x2cd738;
    r25 = [(id)r24 removeObjectForKey:arg0];

label_0x2cd744: ;
    if ((*stack_chk_guard) != v8) goto label_0x2cd7a8;
    return 0;

label_0x2cd778: ;
    r26 = DY_SDK_CALL(dispatch_once, 0x88e6b0, __global_block_0x2cdc44);
    goto label_0x2cd508;

label_0x2cd790: ;
    r27 = DY_SDK_CALL(dispatch_once, 0x88e7a8, __global_block_0x2d1f7c);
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x2cc990;
    r2 = [DAITheme cardBg];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerRadius:14];
    r6 = [UIImageView new];
    r1->_symbol = r6;
    r7 = [r1->_symbol setContentMode:1];
    r8 = [UILabel new];
    r1->_nameLabel = r8;
    r9 = [UIFont systemFontOfSize:1 weight:v3];
    r10 = [r1->_nameLabel setFont:r9];
    r11 = [UIColor labelColor];
    r12 = [r1->_nameLabel setTextColor:r11];
    r13 = [UILabel new];
    r1->_statusLabel = r13;
    r14 = [UIFont monospacedDigitSystemFontOfSize:r11 weight:v3];
    r15 = [r1->_statusLabel setFont:r14];
    r16 = [UIColor secondaryLabelColor];
    r17 = [r1->_statusLabel setTextColor:r16];
    r18 = [NSArray arrayWithObjects:(v29 - 0x100) count:2];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (!r19) goto label_0x2cc908;

label_0x2cc8c8: ;
    if ((*v8) == (*r1->_statusLabel)) goto label_0x2cc8d8;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);
    r21 = [(*v8)[0] setTextAlignment:1];
    r22 = [(*v8)[0] setAdjustsFontSizeToFitWidth:1];
    r23 = [(*v8)[0] setMinimumScaleFactor:1];
    if ((0 + 1) < r19) goto label_0x2cc8cc;
    r24 = [(id)r18 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (r24) goto label_0x2cc8c8;
    r25 = [NSArray arrayWithObjects:&local_0x98 count:3];
    r26 = [(id)r25 countByEnumeratingWithState:&local_0x0 objects:&local_0xb0 count:16];
    if (!r26) goto label_0x2cc984;

label_0x2cc950: ;
    if ((*v8) == (*r1->_statusLabel)) goto label_0x2cc960;
    r27 = DY_SDK_CALL(objc_enumerationMutation, r25);
    r28 = [(*v8)[0] setUserInteractionEnabled:0];
    r29 = [(id)r1 addSubview:(*v8)[0]];
    if ((0 + 1) < r26) goto label_0x2cc954;
    r30 = [(id)r25 countByEnumeratingWithState:&local_0x0 objects:&local_0xb0 count:16];
    if (r30) goto label_0x2cc950;
    r31 = [(id)r1 setIsAccessibilityElement:1];
    r32 = [(id)r1 setAccessibilityTraits:(*UIAccessibilityTraitButton)];
    if ((*stack_chk_guard) != UIAccessibilityTraitButton) goto label_0x2cc9a4;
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
    r2 = [self setOverrideUserInterfaceStyle:r1];
    r3 = [DAITheme monoAccentBg];
    r4 = [self symbol];
    r5 = [(id)r4 setTintColor:r3];
    r6 = [self record];
    r7 = [(id)r6 identifier];
    r8 = hook_or_fn_0x2ccf0c(self, r7, r3);
    r9 = [self record];
    r10 = [(id)r9 icon];
    r11 = [self symbol];
    r12 = [(id)r11 setImage:r10];
    r13 = [self record];
    r14 = [(id)r13 title];
    r15 = [self nameLabel];
    r16 = [(id)r15 setText:r14];
    r17 = [self record];
    r18 = [(id)r17 detail];
    r19 = [self statusLabel];
    r20 = [(id)r19 setText:r18];
    r21 = [self record];
    r22 = [(id)r21 title];
    r23 = [self record];
    r24 = [(id)r23 detail];
    r25 = [NSString stringWithFormat:@"%@ %@"];
    r26 = [self setAccessibilityLabel:r25];
    r27 = [self record];
    r28 = [(id)r27 synthetic];
    if (!(r28 & 1)) goto label_0x2ccba0;
    goto label_0x2ccbc8;

label_0x2ccba0: ;
    r29 = [self record];
    r30 = [(id)r29 control];
    r31 = [(id)r30 isEnabled];
    r32 = [self setEnabled:r31];
    if ((r28 & 1)) goto label_0x2ccbd8;
    [self setNeedsLayout];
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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self record];
    r4 = [(id)r3 identifier];
    r5 = hook_or_fn_0x2ccf0c(self, r4);
    r6 = [self record];
    r7 = [(id)r6 identifier];
    r8 = hook_or_fn_0x2cd4ac(r7, r4);
    r9 = [self record];
    r10 = [(id)r9 identifier];
    r11 = hook_or_fn_0x2cd7ac(r10, r4);
    r12 = [self record];
    r13 = [(id)r12 identifier];
    r14 = hook_or_fn_0x2cd8c8(r13, r4);
    r15 = [self bounds];
    r16 = [self symbol];
    r17 = hook_or_fn_0x2cd978(r16, r8, 0);
    r18 = [self nameLabel];
    r19 = [(id)r18 setHidden:r11];
    r20 = [self statusLabel];
    r21 = [(id)r20 setHidden:r11];
    r22 = [self nameLabel];
    r23 = [(id)r22 setFrame:CGRectMake(4, (d11 * 0.5), 0.5, 18)];
    r24 = [self statusLabel];
    r25 = [(id)r24 setFrame:CGRectMake(4, (d11 * 0.5), 0.5, 14)];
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

// [0x2ccedc..0x2ccf0c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
