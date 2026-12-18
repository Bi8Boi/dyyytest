// ============================================================================
//  DKChatTopBlur.mm
//  Subsystem : DK / Chat
//  Hierarchy : DKChatTopBlur : NSObject
//  Layout    : Binary Class @ 0x880368 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 13 methods, 11 helper/hook funcs
//  Class Refs: CAGradientLayer, NSArray, NSCharacterSet, NSLocale, NSString, UIBlurEffect, UIColor, UIView (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x02b800..0x02b87c] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x02b800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x02b868;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)arg0 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 length];
    goto label_0x02b86c;

label_0x02b868: ;
    return 0;

label_0x02b86c: ;
    return (DYVal)DYVal();
}

// [0x02b87c..0x02b964]
DYVal hook_or_fn_0x02b87c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x02b800(arg0, v30, arg2, arg3);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x02b918;
    r3 = [@[@"特别行政区", @"自治区", @"自治州", @"省", @"市"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x02b90c;

label_0x02b8c8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x02b8d8;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@"特别行政区", @"自治区", @"自治州", @"省", @"市"]);
    r5 = [(id)r1 length];
    r6 = [(*v8)[0] length];
    if (r5 ls r6) goto label_0x02b8f8;
    r7 = [(id)r1 hasSuffix:(*v8)[0]];
    if ((r7 & 1)) goto label_0x02b924;
    if ((0 + 1) < r3) goto label_0x02b8cc;
    r8 = [@[@"特别行政区", @"自治区", @"自治州", @"省", @"市"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x02b8c8;
    goto label_0x02b948;

label_0x02b918: ;
    goto label_0x02b948;
    r9 = [(id)r1 length];
    r10 = [(*v8)[0] length];
    r11 = [(id)r1 substringToIndex:(r9 - r10)];
    if ((*stack_chk_guard) != v8) goto label_0x02b960;
    return r11;

label_0x02b960: ;

label_0x02b8cc: ;
label_0x02b8d8: ;
label_0x02b8f8: ;
label_0x02b90c: ;
label_0x02b924: ;
label_0x02b948: ;
    return (DYVal)DYVal();
}

// [0x02b964..0x02b9b8] // GlobalBlock struct @ 0x739d08 | Refs: NSCharacterSet
DYVal __global_block_invoke_0x02b964(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [NSCharacterSet characterSetWithCharactersInString:@"0123456789"];
    r2 = [(id)r1 invertedSet];
    g_data_0x88ce60 = r2;
    return r1;
}

// [0x02b9b8..0x02ba94] // Refs: NSLocale
DYVal hook_or_fn_0x02b9b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x02b800(arg0, arg1, arg2, arg3);
    r2 = [(id)r1 uppercaseString];
    r3 = [(id)r2 length];
    if (r3 != 2) goto label_0x02ba20;
    r4 = [@{@"CN": @"中国", @"HK": @"中国香港", @"MO": @"中国澳门", @"TW": @"中国台湾"} objectForKeyedSubscript:r2];
    if (!r4) goto label_0x02ba28;
    goto label_0x02ba80;

label_0x02ba20: ;
    goto label_0x02ba84;

label_0x02ba28: ;
    r5 = [NSLocale localeWithLocaleIdentifier:@"zh_Hans_CN"];
    r6 = [(id)r5 localizedStringForCountryCode:r2];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x02ba74;
    r8 = [(id)r6 isEqualToString:r2];
    goto label_0x02ba78;

label_0x02ba74: ;
    return 0;

label_0x02ba78: ;
label_0x02ba80: ;
label_0x02ba84: ;
    return (DYVal)DYVal();
}

// [0x02ba94..0x02babc]
DYVal hook_or_fn_0x02ba94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
}

// [0x02babc..0x02bae0]
DYVal hook_or_fn_0x02babc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
}

// [0x02bae0..0x02bb08]
DYVal hook_or_fn_0x02bae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x02bb08..0x02bb20] // GlobalBlock struct @ 0x739d28
DYVal __global_block_invoke_0x02bb08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88ce70 = @{@"11": @"北京", @"12": @"天津", @"13": @"河北", @"14": @"山西", @"15": @"内蒙古", @"21": @"辽宁", @"22": @"吉林", @"23": @"黑龙江", @"31": @"上海", @"32": @"江苏", @"33": @"浙江", @"34": @"安徽", /* +22 more */};
    return g_data_0x88ce70;
}

// [0x02bb20..0x02bb38] // GlobalBlock struct @ 0x739d48
DYVal __global_block_invoke_0x02bb20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88ce80 = @{@"1301": @"石家庄", @"1302": @"唐山", @"1303": @"秦皇岛", @"1304": @"邯郸", @"1305": @"邢台", @"1306": @"保定", @"1307": @"张家口", @"1308": @"承德", @"1309": @"沧州", @"1310": @"廊坊", @"1311": @"衡水", @"1401": @"太原", /* +346 more */};
    return g_data_0x88ce80;
}

// [0x02bb38..0x02bb50] // GlobalBlock struct @ 0x739d68
DYVal __global_block_invoke_0x02bb38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88ce90 = @{@"419001": @"济源", @"429004": @"仙桃", @"429005": @"潜江", @"429006": @"天门", @"429021": @"神农架", @"469001": @"五指山", @"469002": @"琼海", @"469005": @"文昌", @"469006": @"万宁", @"469007": @"东方", @"469021": @"定安", @"469022": @"屯昌", /* +16 more */};
    return g_data_0x88ce90;
}

// [0x02bdc8..0x02be9c]
DYVal hook_or_fn_0x02bdc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    if (!arg0) goto label_0x02be8c;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88b922, v30, arg3);
    r2 = [(id)arg0 superview];

label_0x02be1c: ;
    r3 = [(id)arg1 superview];
    if (!r3) goto label_0x02be6c;
    r4 = [(id)arg1 superview];
    if (r4 == r2) goto label_0x02be6c;
    r5 = [(id)arg1 superview];
    goto label_0x02be1c;

label_0x02be6c: ;
    r6 = [(id)r1 restore];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88b922, 0, 1);
    return arg0;

label_0x02be8c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKChatTopBlur

@implementation DKChatTopBlur

// [0x02bb50..0x02bc9c]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x18;
    DYVal stack_chk_guard;
    r1 = [super init];
    if (!r1) goto label_0x02bc84;
    r2 = [UIBlurEffect effectWithStyle:4];
    r3 = [[UIVisualEffectView alloc] initWithEffect:r2];
    *(r1 + 0x10) = r3;
    r4 = [r1[0x10] setUserInteractionEnabled:0];
    r5 = [UIView new];
    *(r1 + 0x18) = r5;
    r6 = CAGradientLayer.layer;
    *(r1 + 0x20) = r6;
    r7 = [UIColor blackColor];
    r8 = [(id)r7 CGColor];
    r9 = [UIColor clearColor];
    r10 = [(id)r9 CGColor];
    r11 = [NSArray arrayWithObjects:&local_0x18 count:2];
    r12 = [r1[0x20] setColors:r11];
    r13 = [r1[0x20] setStartPoint:r11];
    r14 = [r1[0x20] setEndPoint:r11];
    r15 = [r1[0x18] layer];
    r16 = [(id)r15 addSublayer:r1[0x20]];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x02bc98;
    return r1;

label_0x02bc98: ;

label_0x02bc84: ;
    return (id)DYVal();
}

// [0x02bc9c..0x02bd24]
- (void)restore {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self table];
    if (!r1) goto label_0x02bcfc;
    r2 = [self nativeHidden];
    r3 = [self table];
    r4 = [(id)r3 topEdgeEffect];
    r5 = [(id)r4 setHidden:r2];
    r6 = [self setTable:0];
    r7 = [self view];
    r8 = [(id)r7 removeFromSuperview];
    return;

label_0x02bcfc: ;
    return;
}

// [0x02bd24..0x02bd28]
- (id)view {
    return self->_view;
}

// [0x02bd28..0x02bd44]
- (void)setView:(id)view {
    self->_view = view;
    return;
}

// [0x02bd44..0x02bd48]
- (id)mask {
    return self->_mask;
}

// [0x02bd48..0x02bd64]
- (void)setMask:(id)mask {
    self->_mask = mask;
    return;
}

// [0x02bd64..0x02bd68]
- (id)gradient {
    return self->_gradient;
}

// [0x02bd68..0x02bd84]
- (void)setGradient:(id)gradient {
    self->_gradient = gradient;
    return;
}

// [0x02bd84..0x02bd98]
- (id)table {
    return self->_table;
}

// [0x02bd98..0x02bd9c]
- (void)setTable:(id)table {
    self->_table = table;
    return;
}

// [0x02bd9c..0x02bda0]
- (BOOL)nativeHidden {
    return self->_nativeHidden;
}

// [0x02bda0..0x02bda4]
- (void)setNativeHidden:(BOOL)nativeHidden {
    self->_nativeHidden = nativeHidden;
    return;
}

// [0x02bda4..0x02bdc8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
