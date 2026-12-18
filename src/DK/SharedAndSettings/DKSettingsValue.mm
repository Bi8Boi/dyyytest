// ============================================================================
//  DKSettingsValue.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKSettingsValue : NSObject
//  Layout    : Binary Class @ 0x88a070 | Instance Size: 104 bytes
//  Members   : 12 ivars, 12 properties, 32 methods, 10 helper/hook funcs
//  Pref Keys : DYInsAvatarScale, DYInsDescriptionScale, DYInsGlassTabBarCapsuleHeight, DYInsGlassTabBarCapsuleLength, DYInsGlassTabBarPlusSize, DYInsInfoOffset, DYInsInteractionOffset, DYInsInteractionScale (+7 more)
//  Class Refs: DKAdjustSpec, DKSVGDocumentCheck, NSArray, NSCharacterSet, NSData, NSDictionary, NSFileManager, NSMutableArray (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0285a8..0x0286fc] // GlobalBlock struct @ 0x739c58 | Keys: DYInsAvatarScale, DYInsDescriptionScale, DYInsGlassTabBarCapsuleHeight, DYInsGlassTabBarCapsuleLength | Refs: NSMutableArray, NSMutableDictionary
DYVal __global_block_invoke_0x0285a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = [NSMutableArray array];
    r2 = [NSMutableDictionary dictionary];
    r3 = hook_or_fn_0x0286fc(r1, r2, @"DYInsInteractionScale", 0);
    r4 = hook_or_fn_0x0286fc(r1, r2, @"DYInsAvatarScale", 0);
    r5 = hook_or_fn_0x0286fc(r1, r2, @"DYInsMusicScale", 0);
    r6 = hook_or_fn_0x0286fc(r1, r2, @"DYInsInteractionOffset", 1);
    r7 = hook_or_fn_0x0286fc(r1, r2, @"DYInsNicknameScale", 0);
    r8 = hook_or_fn_0x0286fc(r1, r2, @"DYInsDescriptionScale", 0);
    r9 = hook_or_fn_0x0286fc(r1, r2, @"DYInsInfoOffset", 1);
    r10 = hook_or_fn_0x0286fc(r1, r2, @"DYInsProgressOffset", 1);
    r11 = hook_or_fn_0x0286fc(r1, r2, @"DYInsRelatedBarOffset", 1);
    r12 = hook_or_fn_0x0286fc(r1, r2, @"DYInsStoryIndicatorOffset", 1);
    r13 = hook_or_fn_0x0286fc(r1, r2, @"DYInsTopBarGlassHeight", 0);
    r14 = hook_or_fn_0x0286fc(r1, r2, @"DYInsTopBarGlassLength", 0);
    r15 = hook_or_fn_0x0286fc(r1, r2, @"DYInsGlassTabBarCapsuleHeight", 0);
    r16 = hook_or_fn_0x0286fc(r1, r2, @"DYInsGlassTabBarCapsuleLength", 0);
    r17 = hook_or_fn_0x0286fc(r1, r2, @"DYInsGlassTabBarPlusSize", 0);
    r18 = [(id)r1 copy];
    g_data_0x88cde8 = r18;
    r19 = [(id)r2 copy];
    g_data_0x88cdf0 = r19;
    return r1;
}

// [0x0286fc..0x028764] // Refs: DKAdjustSpec
DYVal hook_or_fn_0x0286fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v4, v5, v6;
    r1 = [(id)arg0 addObject:arg2];
    r2 = [[DKAdjustSpec alloc] initWithKind:arg3 minimum:v4 maximum:v5 defaultValue:v6];
    r3 = [(id)arg1 setObject:r2 forKeyedSubscript:arg2];
    return r2;
}

// [0x02a080..0x02a114] // Refs: NSString
DYVal hook_or_fn_0x02a080(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x02a0bc;
    r3 = [(id)arg0 length];
    if (!r3) goto label_0x02a0b4;
    r4 = [(id)arg0 length];
    if (r4 ls 0x80) goto label_0x02a0c4;

label_0x02a0b4: ;
    goto label_0x02a0e8;

label_0x02a0bc: ;
    goto label_0x02a0ec;

label_0x02a0c4: ;
    if (g_data_0x88ce08 != -1) goto label_0x02a0fc;

label_0x02a0d4: ;
    r5 = [(id)arg0 rangeOfCharacterFromSet:g_data_0x88ce00];
    return (r5 == 9223372036854775807);

label_0x02a0fc: ;
    r6 = DY_SDK_CALL(dispatch_once, 0x88ce08, __global_block_0x02a114);
    goto label_0x02a0d4;

label_0x02a0e8: ;
label_0x02a0ec: ;
    return (DYVal)DYVal();
}

// [0x02a114..0x02a17c] // GlobalBlock struct @ 0x739ca8 | Refs: NSCharacterSet
DYVal __global_block_invoke_0x02a114(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSCharacterSet controlCharacterSet];
    r2 = [(id)r1 mutableCopy];
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)r2 formUnionWithCharacterSet:r3];
    r5 = [(id)r2 copy];
    g_data_0x88ce00 = r5;
    return r2;
}

// [0x02a17c..0x02a1a8]
DYVal hook_or_fn_0x02a17c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0) goto label_0x02a1a4;
    *arg0 = arg1;

label_0x02a1a4: ;
    return v0;
}

// [0x02a1a8..0x02a294] // Refs: NSNumber
DYVal hook_or_fn_0x02a1a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, v8;
    double d0 = 0.0;
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x02a1d4;
    r3 = hook_or_fn_0x02a294(arg0, r1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x02a1e8;

label_0x02a1d4: ;
    return 0;
    r4 = [(id)arg0 objCType];
    if (((*r4) - 0x43) hi 48) goto label_0x02a1d8;
    if (((*r4) - 0x43) == 48) goto label_0x02a22c;
    r5 = [(id)arg0 longLongValue];

label_0x02a220: ;
    *arg1 = v0;
    goto label_0x02a1d8;
    if (((*r4) - 0x43) != 48) goto label_0x02a284;
    if (((*r4) - 0x43) == 48) goto label_0x02a1d8;
    r6 = [(id)arg0 doubleValue];
    if (v8 > 9218868437227405311) goto label_0x02a1d4;
    if (d0 != 9.22337e+18) goto label_0x02a1d4;
    goto label_0x02a220;

label_0x02a284: ;
    r7 = [(id)arg0 unsignedLongLongValue];
    if (((r7 >> 63) & 1)) goto label_0x02a1d4;
    goto label_0x02a21c;

label_0x02a1d8: ;
label_0x02a1e8: ;
label_0x02a21c: ;
label_0x02a22c: ;
    return (DYVal)DYVal();
}

// [0x02a294..0x02a2e0] // Refs: NSNumber
DYVal hook_or_fn_0x02a294(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x02a2cc;
    r3 = DY_SDK_CALL(CFGetTypeID, arg0, r1, arg2, arg3);
    r4 = DY_SDK_CALL(CFBooleanGetTypeID, r3, r1, arg2, arg3);
    goto label_0x02a2d0;

label_0x02a2cc: ;
    return 0;

label_0x02a2d0: ;
    return (DYVal)DYVal();
}

// [0x02a2e0..0x02a334]
DYVal hook_or_fn_0x02a2e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    r1 = [(id)arg1 length];
    if (r1 != 1) goto label_0x02a310;
    r2 = [(id)arg1 characterAtIndex:0];
    goto label_0x02a314;

label_0x02a310: ;

label_0x02a314: ;
    *(arg0[0x20][0x8] + 0x18) = (arg0[0x20][0x8][0x18] + v8);
    return arg1;
}

// [0x02a334..0x02a344]
DYVal hook_or_fn_0x02a334(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x20), arg1[0x20], 8, arg3);
}

// [0x02a344..0x02a350]
DYVal hook_or_fn_0x02a344(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_dispose(arg0[0x20], 8, arg2, arg3);
}

#pragma mark - @implementation DKSettingsValue

@implementation DKSettingsValue

// [0x028764..0x0287c0]
- (id)initWithKind:(NSInteger)kind key:(id)key {
    DYVal r1, r2;
    r1 = [super init];
    if (!r1) goto label_0x0287b0;
    *(r1 + 0x10) = kind;
    r2 = key.copy;
    *(r1 + 0x18) = r2;
    return r1;

label_0x0287b0: ;
    return (id)DYVal();
}

// [0x0287c0..0x028920]
- (id)normalize:(id)normalize reason:(id *)reason {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0;
    r1 = [self kind];
    if (r1 == 2) goto label_0x028820;
    r2 = [self kind];
    if (r2 == 6) goto label_0x028820;
    r3 = [self kind];
    if (r3 == 7) goto label_0x028820;
    if (!normalize) goto label_0x0288fc;
    r4 = [NSNull null];
    if (normalize == r4) goto label_0x0288fc;
    r5 = [self kind];
    if (r5 hi 7) goto label_0x0288f4;
    return ((0x28844 + (0x5c2160[r5] << 2)))(r5, _cmd, normalize, reason);
    r6 = [self normalizeBool:normalize reason:reason];
    goto label_0x02890c;
    r7 = [self normalizeString:normalize reason:reason];
    goto label_0x02890c;
    r8 = [self normalizeIDSet:normalize reason:reason];
    goto label_0x02890c;
    r9 = [self normalizeImage:normalize reason:reason];
    goto label_0x02890c;
    r10 = [self normalizeStringMap:normalize reason:reason];
    goto label_0x02890c;
    r11 = [self normalizeInteger:normalize reason:reason];
    goto label_0x02890c;
    r12 = [self minimumColorCount];
    r13 = hook_or_fn_0x02a81c(normalize, (r12 == 2), reason, reason);
    goto label_0x02890c;
    r14 = [self normalizeIntegerMap:normalize reason:reason];
    goto label_0x02890c;

label_0x0288f4: ;
    goto label_0x028910;

label_0x0288fc: ;
    r15 = [NSNull null];

label_0x02890c: ;
    return v0;

label_0x028820: ;
label_0x028910: ;
    return (id)DYVal();
}

// [0x028920..0x028aa0]
- (id)normalizeString:(id)normalizeString reason:(id *)reason {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x30;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, normalizeString, r1, normalizeString, reason);
    if (!(r2 & 1)) goto label_0x028a3c;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [normalizeString stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x028a4c;
    r6 = [NSCharacterSet controlCharacterSet];
    r7 = [(id)r4 rangeOfCharacterFromSet:r6];
    if (r7 != 9223372036854775807) goto label_0x028a64;
    r8 = [NSCharacterSet newlineCharacterSet];
    r9 = [(id)r4 rangeOfCharacterFromSet:r8];
    if (r9 != 9223372036854775807) goto label_0x028a68;
    r10 = [(id)r4 length];
    r11 = [(id)r4 enumerateSubstringsInRange:0 options:r10 usingBlock:2];
    r12 = __Block_object_dispose(&local_0x30, 8, 0, r10);
    r13 = [self maxWidth];
    if (g_data_0x02a2f8 ls r13) goto label_0x028a8c;
    goto label_0x028a70;
    r14 = hook_or_fn_0x02a17c(reason, @"类型不符", 0, r10);
    goto label_0x028a7c;
    r15 = [NSNull null];
    goto label_0x028a78;

label_0x028a68: ;
    r16 = hook_or_fn_0x02a17c(r15, @"包含换行或控制字符");
    return 0;
    goto label_0x028a78;
    r17 = __Block_object_dispose(&local_0x30, 8);
    r18 = __Unwind_Resume(r4, 8);

label_0x028a3c: ;
label_0x028a4c: ;
label_0x028a64: ;
label_0x028a70: ;
label_0x028a78: ;
label_0x028a7c: ;
label_0x028a8c: ;
    return (id)DYVal();
}

// [0x028aa0..0x028b44]
- (id)normalizeBool:(id)normalizeBool reason:(id *)reason {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = hook_or_fn_0x02a294(normalizeBool, normalizeBool, reason);
    if (!r1) goto label_0x028aec;
    r2 = normalizeBool.boolValue;
    goto label_0x028b38;

label_0x028aec: ;
    r3 = hook_or_fn_0x02a1a8(normalizeBool, &local_0x8);
    if (!r3) goto label_0x028b28;
    if (0 hi 1) goto label_0x028b28;
    goto label_0x028ae4;
    r4 = hook_or_fn_0x02a17c(((0 == 0) ? kCFBooleanFalse : kCFBooleanTrue), @"类型不符");

label_0x028b38: ;
    return 0;

label_0x028ae4: ;
label_0x028b28: ;
    return (id)DYVal();
}

// [0x028b44..0x028cd0]
- (id)normalizeInteger:(id)normalizeInteger reason:(id *)reason {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, normalizeInteger, r1, normalizeInteger, reason);
    if (!(r2 & 1)) goto label_0x028bc4;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [normalizeInteger stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 hasPrefix:@"-"];
    if (!(r5 & 1)) goto label_0x028c00;
    r6 = [(id)r4 substringFromIndex:1];
    goto label_0x028c08;
    r7 = hook_or_fn_0x02a1a8(normalizeInteger, &local_0x8, 1, reason);
    if (!r7) goto label_0x028c28;

label_0x028bd4: ;
    r8 = [self minimum];
    if (0 < r8) goto label_0x028bf4;
    r9 = [self maximum];
    if (0 <= r9) goto label_0x028c98;

label_0x028bf4: ;
    goto label_0x028c2c;
    r10 = [(id)r4 length];
    if (!r10) goto label_0x028c1c;
    r11 = [(id)r4 length];
    if (r11 ls 19) goto label_0x028c44;
    r12 = hook_or_fn_0x02a17c(reason, @"类型不符");
    return 0;

label_0x028c44: ;
    r13 = [(id)r4 length];
    if (0 >= r13) goto label_0x028cb8;
    r14 = [(id)r4 characterAtIndex:0];
    if ((r14 - 0x3a) < -10) goto label_0x028c1c;
    if (0 hi (((0 != 0) ? 0x8000000000000000 : 0x8000000000000000) - (r14 - 0x3a))) goto label_0x028c1c;
    goto label_0x028c5c;

label_0x028c98: ;
    r15 = [NSNumber numberWithLongLong:0];
    goto label_0x028c34;

label_0x028cb8: ;
    goto label_0x028bd4;

label_0x028bc4: ;
label_0x028c00: ;
label_0x028c08: ;
label_0x028c1c: ;
label_0x028c28: ;
label_0x028c2c: ;
label_0x028c34: ;
label_0x028c5c: ;
    return (id)DYVal();
}

// [0x028cd0..0x028e14]
- (id)normalizeIDSet:(id)normalizeIDSet reason:(id *)reason {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!normalizeIDSet) goto label_0x028d3c;
    r1 = [NSNull null];
    if (normalizeIDSet == r1) goto label_0x028d3c;
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, normalizeIDSet, r2, normalizeIDSet, reason);
    if (!(r3 & 1)) goto label_0x028d44;
    r4 = normalizeIDSet.count;
    if (r4 < 0x201) goto label_0x028d54;
    goto label_0x028d48;
    goto label_0x028df8;
    r5 = hook_or_fn_0x02a17c(NSArray0__struct, @"类型不符", normalizeIDSet, reason);
    goto label_0x028df8;

label_0x028d54: ;
    r6 = [NSMutableSet set];
    r7 = [normalizeIDSet countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r7) goto label_0x028db0;

label_0x028d7c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x028d8c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, normalizeIDSet);
    r9 = hook_or_fn_0x02a080((*v8)[0]);
    if (!(r9 & 1)) goto label_0x028de4;
    r10 = [(id)r6 addObject:(*v8)[0]];
    if ((0 + 1) < r7) goto label_0x028d80;
    r11 = [normalizeIDSet countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x028d7c;
    r12 = [(id)r6 allObjects];
    r13 = [(id)r12 sortedArrayUsingSelector:@selector(compare:)];
    goto label_0x028df0;
    r14 = hook_or_fn_0x02a17c(r13, @"包含无效的条目", @selector(compare:), &local_0x48);
    if ((*stack_chk_guard) != @selector(cardActionDisabled)) goto label_0x028e10;
    return 0;

label_0x028e10: ;

label_0x028d3c: ;
label_0x028d44: ;
label_0x028d48: ;
label_0x028d80: ;
label_0x028d8c: ;
label_0x028db0: ;
label_0x028de4: ;
label_0x028df0: ;
label_0x028df8: ;
    return (id)DYVal();
}

// [0x028e14..0x028f54]
- (id)normalizeIntegerMap:(id)normalizeIntegerMap reason:(id *)reason {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!normalizeIntegerMap) goto label_0x028e74;
    r1 = [NSNull null];
    if (normalizeIntegerMap == r1) goto label_0x028e74;
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, normalizeIntegerMap, r2, normalizeIntegerMap, reason);
    if (!(r3 & 1)) goto label_0x028e7c;
    r4 = normalizeIntegerMap.count;
    if (r4 < 0x201) goto label_0x028e8c;
    goto label_0x028e80;
    goto label_0x028f38;
    r5 = hook_or_fn_0x02a17c(NSDictionary0__struct, @"类型不符", normalizeIntegerMap, reason);
    goto label_0x028f38;
    r6 = [NSMutableDictionary dictionary];
    r7 = [normalizeIntegerMap countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r7) goto label_0x028f18;

label_0x028eb0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x028ec0;
    r8 = DY_SDK_CALL(objc_enumerationMutation, normalizeIntegerMap);
    r9 = hook_or_fn_0x02a080((*v8)[0]);
    if (!(r9 & 1)) goto label_0x028f28;
    r10 = [normalizeIntegerMap objectForKeyedSubscript:(*v8)[0]];
    r11 = [self normalizeInteger:r10 reason:0];
    if (!r11) goto label_0x028f2c;
    r12 = [(id)r6 setObject:r11 forKeyedSubscript:(*v8)[0]];
    if ((0 + 1) < r7) goto label_0x028eb4;
    r13 = [normalizeIntegerMap countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r13) goto label_0x028eb0;
    goto label_0x028f34;
    r14 = hook_or_fn_0x02a17c(r6, @"包含无效的条目", &local_0x0, &local_0x40);
    if ((*stack_chk_guard) != (*v8)) goto label_0x028f50;
    return 0;

label_0x028f50: ;

label_0x028e74: ;
label_0x028e7c: ;
label_0x028e80: ;
label_0x028e8c: ;
label_0x028eb4: ;
label_0x028ec0: ;
label_0x028f18: ;
label_0x028f28: ;
label_0x028f2c: ;
label_0x028f34: ;
label_0x028f38: ;
    return (id)DYVal();
}

// [0x028f54..0x0290b4]
- (id)normalizeStringMap:(id)normalizeStringMap reason:(id *)reason {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!normalizeStringMap) goto label_0x028fb4;
    r1 = [NSNull null];
    if (normalizeStringMap == r1) goto label_0x028fb4;
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, normalizeStringMap, r2, normalizeStringMap, reason);
    if (!(r3 & 1)) goto label_0x028fbc;
    r4 = normalizeStringMap.count;
    if (r4 < 0x201) goto label_0x028fcc;
    goto label_0x028fc0;
    goto label_0x029098;
    r5 = hook_or_fn_0x02a17c(NSDictionary0__struct, @"类型不符", normalizeStringMap, reason);
    goto label_0x029098;
    r6 = [NSMutableDictionary dictionary];
    r7 = [normalizeStringMap countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r7) goto label_0x029078;

label_0x028ff0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x029000;
    r8 = DY_SDK_CALL(objc_enumerationMutation, normalizeStringMap);

label_0x029000: ;
    r9 = hook_or_fn_0x02a080(v8[0]);
    if (!(r9 & 1)) goto label_0x029088;
    r10 = [normalizeStringMap objectForKeyedSubscript:v8[0]];
    r11 = [self normalizeString:r10 reason:0];
    if (!r11) goto label_0x02908c;
    r12 = [NSNull null];
    if (r11 == r12) goto label_0x029060;
    r13 = [(id)r6 setObject:r11 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r7) goto label_0x028ff4;
    r14 = [normalizeStringMap countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r14) goto label_0x028ff0;
    goto label_0x029094;
    r15 = hook_or_fn_0x02a17c(r6, @"包含无效的条目", &local_0x0, &local_0x40);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x0290b0;
    return 0;

label_0x0290b0: ;

label_0x028fb4: ;
label_0x028fbc: ;
label_0x028fc0: ;
label_0x028fcc: ;
label_0x028ff4: ;
label_0x029060: ;
label_0x029078: ;
label_0x029088: ;
label_0x02908c: ;
label_0x029094: ;
label_0x029098: ;
    return (id)DYVal();
}

// [0x0290b4..0x0295f4]
- (id)normalizeImage:(id)normalizeImage reason:(id *)reason {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard, v9;
    double d8 = 0.0, d9 = 0.0;
    r1 = [NSData class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, normalizeImage, r1, normalizeImage, reason);
    if (!(r2 & 1)) goto label_0x02911c;
    r3 = normalizeImage.length;
    if (!r3) goto label_0x029104;
    r4 = normalizeImage.length;
    r5 = [self maxBytes];
    if (r4 ls r5) goto label_0x029140;

label_0x029104: ;
    r6 = hook_or_fn_0x02a17c(reason, @"图片大小不符");
    goto label_0x029128;
    r7 = hook_or_fn_0x02a17c(0, @"类型不符");
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0295f0;
    return 0;

label_0x029140: ;
    r8 = [self imageTypes];
    r9 = [(id)r8 containsObject:@"public.svg-image"];
    if (!r9) goto label_0x029194;
    r10 = normalizeImage.length;
    if (r10 hi 0x80000) goto label_0x02919c;
    r11 = [[NSString alloc] initWithData:normalizeImage encoding:4];
    goto label_0x0291a0;
    goto label_0x02930c;

label_0x02919c: ;

label_0x0291a0: ;
    r12 = [0 lowercaseString];
    r13 = [0 length];
    if (!r13) goto label_0x02920c;
    r14 = [(id)r12 containsString:@"<!doctype"];
    if ((r14 & 1)) goto label_0x02920c;
    r15 = [(id)r12 containsString:@"<!entity"];
    if ((r15 & 1)) goto label_0x02920c;
    r16 = [(id)r12 containsString:@"<?xml-stylesheet"];
    if ((r16 & 1)) goto label_0x02920c;
    r17 = [(id)r12 containsString:@"@import"];
    if ((r17 & 1)) goto label_0x02920c;
    r18 = [(id)r12 containsString:@"@font-face"];
    if (!r18) goto label_0x029530;

label_0x02920c: ;

label_0x029218: ;
    r19 = hook_or_fn_0x02c300(((0 == 0) ? @"" : 0));
    if (!0) goto label_0x0292c8;
    if (!r19) goto label_0x0292c8;
    r20 = [[NSXMLParser alloc] initWithData:normalizeImage];
    r21 = [(id)r20 setShouldProcessNamespaces:1];
    r22 = [(id)r20 setShouldResolveExternalEntities:0];
    r23 = [[DKSVGDocumentCheck alloc] init];
    r24 = [(id)r20 setDelegate:r23];
    r25 = [(id)r20 parse];
    if (!r25) goto label_0x02929c;
    r26 = [(id)r23 root];
    if (!(r26 & 1)) goto label_0x02929c;
    goto label_0x0292c0;

label_0x02929c: ;
    r27 = [(id)r23 failure];
    if (!((r27 == 0) ? @"SVG 文档无效" : r27)) goto label_0x02945c;

label_0x0292dc: ;
    if (!0) goto label_0x02930c;
    r28 = [self square];
    if (!r28) goto label_0x0294d8;
    if (d9 == d8) goto label_0x0294d8;
    goto label_0x02910c;
    r29 = DY_SDK_CALL(CGImageSourceCreateWithData, normalizeImage, 0);
    if (!r29) goto label_0x029450;
    r30 = DY_SDK_CALL(CGImageSourceGetType, r29, 0);
    r31 = DY_SDK_CALL(CGImageSourceGetCount, r29, 0);
    r32 = [(id)r30 isEqualToString:@"com.compuserve.gif"];
    if (!r30) goto label_0x02942c;
    r33 = [self imageTypes];
    r34 = [(id)r33 containsObject:r30];
    if (!r34) goto label_0x02942c;
    if (!r31) goto label_0x029434;
    if (!((r31 != 1) ? r32 : (0 + 1))) goto label_0x029434;
    r35 = DY_SDK_CALL(CGImageSourceCopyPropertiesAtIndex, r29, 0, 0);
    r36 = [(id)r35 objectForKeyedSubscript:(*kCGImagePropertyPixelWidth)];
    r37 = [(id)r36 integerValue];
    r38 = [(id)r35 objectForKeyedSubscript:(*kCGImagePropertyPixelHeight)];
    r39 = [(id)r38 integerValue];
    if (r37 < 1) goto label_0x02941c;
    r40 = [self square];
    if (!r40) goto label_0x0293ec;
    if (r37 != r39) goto label_0x02941c;

label_0x0293ec: ;
    r41 = [self minSide];
    if (((r37 < r39) ? r37 : r39) < r41) goto label_0x02941c;
    r42 = [self maxSide];
    if (((r37 hi r39) ? r37 : r39) ls r42) goto label_0x02953c;

label_0x02941c: ;
    goto label_0x029434;

label_0x02942c: ;

label_0x029434: ;
    r43 = DY_SDK_CALL(CFRelease, r29);
    if (!@"图片格式不受支持") goto label_0x0294c8;
    r44 = hook_or_fn_0x02a17c(0, @"图片格式不受支持");
    goto label_0x0294d0;

label_0x029450: ;
    goto label_0x02910c;

label_0x02945c: ;
    if (g_data_0x88cea0 != -1) goto label_0x0295d8;

label_0x02946c: ;
    if (!g_data_0x88cea8) goto label_0x0292e0;
    if (!g_data_0x88ceb0) goto label_0x0292e0;
    if (!g_data_0x88ceb8) goto label_0x0292e0;
    if (!g_data_0x88cec0) goto label_0x0292e0;
    r45 = (g_data_0x88cea8)(normalizeImage, 0);
    if (!r45) goto label_0x0294e4;
    r46 = (g_data_0x88ceb0)(r45, 0);
    return (g_data_0x88cec0)(r45, 0);
    goto label_0x0294ec;
    goto label_0x029114;
    goto label_0x029114;

label_0x0294ec: ;
    if (v9 > 9218868437227405311) goto label_0x0292dc;
    if (v9 > 9218868437227405311) goto label_0x0292e0;
    if (d9 ls 0.0) goto label_0x0292e0;
    if (d8 > 0.0) goto label_0x0292e0;
    goto label_0x0292e0;

label_0x029530: ;
    goto label_0x029218;

label_0x02953c: ;
    r47 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r48 = DY_SDK_CALL(CGImageSourceCreateImageAtIndex, 1, 0, r47, &local_0x8);
    if (!r48) goto label_0x029590;
    r49 = DY_SDK_CALL(CGImageGetDataProvider, r48, 0, r47, &local_0x8);
    r50 = DY_SDK_CALL(CGDataProviderCopyData, r49, 0, r47, &local_0x8);
    goto label_0x029594;

label_0x029590: ;
    r51 = DY_SDK_CALL(CGImageSourceGetStatusAtIndex, 1, 0);
    if (!0) goto label_0x0295c8;
    r52 = DY_SDK_CALL(CFDataGetLength, 0, 0);
    r53 = DY_SDK_CALL(CFRelease, 0, 0);

label_0x0295c8: ;
    if (!r48) goto label_0x0295d0;
    r54 = DY_SDK_CALL(CGImageRelease, r48);
    goto label_0x029424;

label_0x0295d8: ;
    r55 = DY_SDK_CALL(dispatch_once, 0x88cea0, __global_block_0x02c4c8);
    goto label_0x02946c;

label_0x0295f0: ;

label_0x02910c: ;
label_0x029114: ;
label_0x02911c: ;
label_0x029128: ;
label_0x029194: ;
label_0x0292c0: ;
label_0x0292c8: ;
label_0x0292e0: ;
label_0x02930c: ;
label_0x029424: ;
label_0x0294c8: ;
label_0x0294d0: ;
label_0x0294d8: ;
label_0x0294e4: ;
label_0x029594: ;
label_0x0295d0: ;
    return (id)DYVal();
}

// [0x0295f4..0x029a9c]
- (id)currentValueInStore:(id)currentValueInStore {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x0, local_0x140, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = [self kind];
    if (r1 hi 7) goto label_0x029a24;
    return ((0x29634 + (0x5c2168[r1] << 2)))(r1, v30, currentValueInStore);
    r2 = [self key];
    r3 = [currentValueInStore objectForKey:r2];
    r4 = [self normalize:r3 reason:0];
    if (!r4) goto label_0x02967c;
    goto label_0x029690;
    r5 = [NSNull null];

label_0x029698: ;
    goto label_0x029a08;
    r6 = [NSMutableArray array];
    r7 = [(id)r4 key];
    r8 = [currentValueInStore dk_keysWithPrefix:r7];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (!r9) goto label_0x029790;

label_0x0296f4: ;

label_0x0296f8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x029708;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = [(id)r4 key];
    r12 = [(id)r11 length];
    r13 = [(*v8)[0] substringFromIndex:r12];
    r14 = [currentValueInStore objectForKey:(*v8)[0]];
    r15 = [(id)r4 normalizeBool:r14 reason:0];
    r16 = [(id)r13 length];
    if (!r16) goto label_0x029770;
    r17 = [(id)r15 boolValue];
    if (!r17) goto label_0x029770;
    r18 = [(id)r6 addObject:r13];
    if ((0 + 1) < r9) goto label_0x0296f8;
    r19 = [(id)r8 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (r19) goto label_0x0296f4;
    r20 = [(id)r6 sortedArrayUsingSelector:@selector(compare:)];
    goto label_0x029914;
    r21 = [NSMutableDictionary dictionary];
    r22 = [(id)r4 key];
    r23 = [currentValueInStore dk_keysWithPrefix:r22];
    r24 = [(id)r23 countByEnumeratingWithState:&local_0x0 objects:&local_0xc0 count:16];
    if (!r24) goto label_0x029a08;

label_0x0297f8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x029808;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r23);
    r26 = [(id)r4 key];
    r27 = [(id)r26 length];
    r28 = [(*v8)[0] substringFromIndex:r27];
    r29 = [currentValueInStore objectForKey:(*v8)[0]];
    r30 = [(id)r4 normalizeString:r29 reason:0];
    r31 = hook_or_fn_0x02a080(r28, r29, 0);
    if (!r31) goto label_0x029878;
    r32 = [NSString class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, r30, r32, r29, 0);
    if (!(r33 & 1)) goto label_0x029878;
    r34 = [(id)r21 setObject:r30 forKeyedSubscript:r28];
    if ((0 + 1) < r24) goto label_0x0297fc;
    r35 = [(id)r23 countByEnumeratingWithState:&local_0x0 objects:&local_0xc0 count:16];
    if (!r35) goto label_0x029a08;
    goto label_0x0297f8;
    r36 = [NSFileManager defaultManager];
    r37 = [(id)r4 path];
    r38 = [(id)r36 attributesOfItemAtPath:r37 error:0];
    if (!r38) goto label_0x029904;
    r39 = [(id)r38 fileSize];
    if (!r39) goto label_0x029904;
    r40 = [(id)r38 fileSize];
    r41 = [(id)r4 maxBytes];
    if (r40 ls r41) goto label_0x029a3c;
    r42 = [NSNull null];

label_0x029914: ;
    goto label_0x029a08;
    r43 = [NSMutableDictionary dictionary];
    r44 = [(id)r4 key];
    r45 = [currentValueInStore dk_keysWithPrefix:r44];
    r46 = [(id)r45 countByEnumeratingWithState:&local_0x40 objects:&local_0x140 count:16];
    if (!r46) goto label_0x029a08;

label_0x02996c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x02997c;
    r47 = DY_SDK_CALL(objc_enumerationMutation, r45);

label_0x02997c: ;
    r48 = [(id)r4 key];
    r49 = [(id)r48 length];
    r50 = [v8[0] substringFromIndex:r49];
    r51 = [currentValueInStore objectForKey:v8[0]];
    r52 = [(id)r4 normalizeInteger:r51 reason:0];
    r53 = hook_or_fn_0x02a080(r50, r51, 0);
    if (!r53) goto label_0x0299e8;
    if (!r52) goto label_0x0299e8;
    r54 = [(id)r43 setObject:r52 forKeyedSubscript:r50];
    if ((0 + 1) < r46) goto label_0x029970;
    r55 = [(id)r45 countByEnumeratingWithState:&local_0x40 objects:&local_0x140 count:16];
    if (r55) goto label_0x02996c;
    if ((*stack_chk_guard) != v8) goto label_0x029a98;
    return r43;
    r56 = [NSNull null];
    goto label_0x029a0c;

label_0x029a3c: ;
    r57 = [(id)r4 path];
    r58 = [NSData dataWithContentsOfFile:r57];
    if (!r58) goto label_0x029a78;
    goto label_0x029a8c;
    r59 = [NSNull null];
    goto label_0x029698;

label_0x029a98: ;

label_0x02967c: ;
label_0x029690: ;
label_0x029708: ;
label_0x029770: ;
label_0x029790: ;
label_0x0297fc: ;
label_0x029808: ;
label_0x029878: ;
label_0x029904: ;
label_0x029970: ;
label_0x0299e8: ;
label_0x029a08: ;
label_0x029a0c: ;
label_0x029a24: ;
label_0x029a78: ;
label_0x029a8c: ;
    return (id)DYVal();
}

// [0x029a9c..0x02a030]
- (void)writeValue:(id)writeValue toStore:(id)toStore {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal local_0x10, local_0x110, local_0x150, local_0x190, local_0x210, local_0x290, local_0x310, local_0x390, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = [self kind];
    if (r1 hi 7) goto label_0x02a010;
    ((0x29ae4 + (0x5c2170[r1] << 2)))(r1, v30, writeValue, toStore);
    return;
    r2 = [NSNull null];
    r3 = [self key];
    if (writeValue == r2) goto label_0x029b24;
    r4 = [toStore setObject:writeValue forKey:r3];
    goto label_0x029b2c;

label_0x029b24: ;
    r5 = [toStore removeObjectForKey:r3];

label_0x029b2c: ;
    goto label_0x02a00c;
    r6 = [(id)r3 key];
    r7 = [toStore dk_keysWithPrefix:r6];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0xd0 objects:&local_0x310 count:16];
    if (!r8) goto label_0x029bf8;

label_0x029b78: ;

label_0x029b7c: ;
    if ((*v8) == (*v8)) goto label_0x029b8c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x029b8c: ;
    r10 = [(id)r3 key];
    r11 = [(id)r10 length];
    r12 = [v8[0] substringFromIndex:r11];
    r13 = [writeValue objectForKeyedSubscript:r12];
    if (r13) goto label_0x029be0;
    r14 = [toStore removeObjectForKey:v8[0]];
    if ((0 + 1) < r8) goto label_0x029b7c;
    r15 = [(id)r7 countByEnumeratingWithState:&local_0xd0 objects:&local_0x310 count:16];
    if (r15) goto label_0x029b78;
    r16 = [writeValue countByEnumeratingWithState:&local_0x90 objects:&local_0x290 count:16];
    if (!r16) goto label_0x029e64;

label_0x029c1c: ;

label_0x029c20: ;
    if ((*v8) == (*v8)) goto label_0x029c30;
    r17 = DY_SDK_CALL(objc_enumerationMutation, writeValue);

label_0x029c30: ;
    r18 = [(id)r3 key];
    r19 = [(id)r18 stringByAppendingString:v8[0]];
    r20 = [toStore objectForKey:r19];
    r21 = [writeValue objectForKeyedSubscript:v8[0]];
    r22 = [(id)r20 isEqual:r21];
    if ((r22 & 1)) goto label_0x029cb0;
    r23 = [writeValue objectForKeyedSubscript:v8[0]];
    r24 = [toStore setObject:r23 forKey:r19];
    if ((0 + 1) < r16) goto label_0x029c20;
    r25 = [writeValue countByEnumeratingWithState:&local_0x90 objects:&local_0x290 count:16];
    if (r25) goto label_0x029c1c;
    goto label_0x029e64;
    r26 = [(id)r3 key];
    r27 = [toStore dk_keysWithPrefix:r26];
    r28 = [(id)r27 countByEnumeratingWithState:&local_0x50 objects:&local_0x210 count:16];
    if (!r28) goto label_0x029d94;

label_0x029d18: ;
    if ((*v8) == (*v8)) goto label_0x029d28;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r27);

label_0x029d28: ;
    r30 = [(id)r3 key];
    r31 = [(id)r30 length];
    r32 = [v8[0] substringFromIndex:r31];
    r33 = [writeValue objectForKeyedSubscript:r32];
    if (r33) goto label_0x029d7c;
    r34 = [toStore removeObjectForKey:v8[0]];
    if ((0 + 1) < r28) goto label_0x029d1c;
    r35 = [(id)r27 countByEnumeratingWithState:&local_0x50 objects:&local_0x210 count:16];
    if (r35) goto label_0x029d18;
    r36 = [writeValue countByEnumeratingWithState:&local_0x10 objects:&local_0x190 count:16];
    if (!r36) goto label_0x029e64;

label_0x029db8: ;
    if ((*v8) == (*v8)) goto label_0x029dc8;
    r37 = DY_SDK_CALL(objc_enumerationMutation, writeValue);
    r38 = [(id)r3 key];
    r39 = [(id)r38 stringByAppendingString:(*v8)[0]];
    r40 = [toStore objectForKey:r39];
    r41 = [writeValue objectForKeyedSubscript:(*v8)[0]];
    r42 = [(id)r40 isEqual:r41];
    if ((r42 & 1)) goto label_0x029e44;
    r43 = [writeValue objectForKeyedSubscript:(*v8)[0]];
    r44 = [toStore setObject:r43 forKey:r39];
    if ((0 + 1) < r36) goto label_0x029dbc;
    r45 = [writeValue countByEnumeratingWithState:&local_0x10 objects:&local_0x190 count:16];
    if (r45) goto label_0x029db8;
    goto label_0x02a00c;
    r46 = [NSSet setWithArray:writeValue];
    r47 = [(id)r3 key];
    r48 = [toStore dk_keysWithPrefix:r47];
    r49 = [(id)r48 countByEnumeratingWithState:&local_0x150 objects:(v29 - 0xe0) count:16];
    if (!r49) goto label_0x029f44;

label_0x029ed0: ;

label_0x029ed4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x029ee4;
    r50 = DY_SDK_CALL(objc_enumerationMutation, r48);

label_0x029ee4: ;
    r51 = [(id)r3 key];
    r52 = [(id)r51 length];
    r53 = [v8[0] substringFromIndex:r52];
    r54 = [(id)r46 containsObject:r53];
    if ((r54 & 1)) goto label_0x029f2c;
    r55 = [toStore removeObjectForKey:v8[0]];
    if ((0 + 1) < r49) goto label_0x029ed4;
    r56 = [(id)r48 countByEnumeratingWithState:&local_0x150 objects:(v29 - 0xe0) count:16];
    if (r56) goto label_0x029ed0;
    r57 = [(id)r46 countByEnumeratingWithState:&local_0x110 objects:&local_0x390 count:16];
    if (!r57) goto label_0x02a004;

label_0x029f68: ;

label_0x029f6c: ;
    if ((*v8) == (*v8)) goto label_0x029f7c;
    r58 = DY_SDK_CALL(objc_enumerationMutation, r46);

label_0x029f7c: ;
    r59 = [(id)r3 key];
    r60 = [(id)r59 stringByAppendingString:v8[0]];
    r61 = [toStore objectForKey:r60];
    r62 = [(id)r3 normalizeBool:r61 reason:0];
    r63 = [(id)r62 boolValue];
    if ((r63 & 1)) goto label_0x029fe8;
    r64 = [toStore setObject:kCFBooleanTrue forKey:r60];
    if ((0 + 1) < r57) goto label_0x029f6c;
    r65 = [(id)r46 countByEnumeratingWithState:&local_0x110 objects:&local_0x390 count:16];
    if (r65) goto label_0x029f68;

label_0x02a00c: ;
    if ((*stack_chk_guard) != v8) goto label_0x02a02c;
    return;

label_0x02a02c: ;

label_0x029be0: ;
label_0x029bf8: ;
label_0x029cb0: ;
label_0x029d1c: ;
label_0x029d7c: ;
label_0x029d94: ;
label_0x029dbc: ;
label_0x029dc8: ;
label_0x029e44: ;
label_0x029e64: ;
label_0x029f2c: ;
label_0x029f44: ;
label_0x029fe8: ;
label_0x02a004: ;
label_0x02a010: ;
    return;
}

// [0x02a030..0x02a034]
- (NSInteger)kind {
    return self->_kind;
}

// [0x02a034..0x02a038]
- (id)key {
    return self->_key;
}

// [0x02a038..0x02a03c]
- (NSInteger)minimum {
    return self->_minimum;
}

// [0x02a03c..0x02a040]
- (NSInteger)maximum {
    return self->_maximum;
}

// [0x02a040..0x02a044]
- (id)path {
    return self->_path;
}

// [0x02a044..0x02a048]
- (id)imageTypes {
    return self->_imageTypes;
}

// [0x02a048..0x02a04c]
- (NSUInteger)maxBytes {
    return self->_maxBytes;
}

// [0x02a04c..0x02a050]
- (NSUInteger)minSide {
    return self->_minSide;
}

// [0x02a050..0x02a054]
- (NSUInteger)maxSide {
    return self->_maxSide;
}

// [0x02a054..0x02a058]
- (BOOL)square {
    return self->_square;
}

// [0x02a058..0x02a05c]
- (NSUInteger)minimumColorCount {
    return self->_minimumColorCount;
}

// [0x02a05c..0x02a060]
- (NSUInteger)maxWidth {
    return self->_maxWidth;
}

// [0x02a060..0x02a080]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x02a350..0x02a37c]
+ (id)boolWithKey:(id)key {
    DYVal r1;
    r1 = [[self alloc] initWithKind:0 key:key];
    return r1;
}

// [0x02a37c..0x02a3b8]
+ (id)integerWithKey:(id)key minimum:(NSInteger)minimum maximum:(NSInteger)maximum {
    DYVal r1;
    r1 = [[self alloc] initWithKind:1 key:key];
    return r1;
}

// [0x02a3b8..0x02a3e8]
+ (id)idSetWithPrefix:(id)prefix {
    DYVal r1;
    r1 = [[self alloc] initWithKind:2 key:prefix];
    return r1;
}

// [0x02a3e8..0x02a424]
+ (id)integerMapWithPrefix:(id)prefix minimum:(NSInteger)minimum maximum:(NSInteger)maximum {
    DYVal r1;
    r1 = [[self alloc] initWithKind:6 key:prefix];
    return r1;
}

// [0x02a424..0x02a458]
+ (id)stringWithKey:(id)key maxWidth:(NSUInteger)maxWidth {
    DYVal r1;
    r1 = [[self alloc] initWithKind:4 key:key];
    *(r1 + 0x60) = maxWidth;
    return r1;
}

// [0x02a458..0x02a48c]
+ (id)stringMapWithPrefix:(id)prefix maxWidth:(NSUInteger)maxWidth {
    DYVal r1;
    r1 = [[self alloc] initWithKind:7 key:prefix];
    *(r1 + 0x60) = maxWidth;
    return r1;
}

// [0x02a48c..0x02a4d0]
+ (id)colorWithKey:(id)key gradient:(BOOL)gradient {
    DYVal r1;
    r1 = [[self alloc] initWithKind:5 key:key];
    *(r1 + 0x58) = ((gradient == 0) ? 1 : (1 + 1));
    return r1;
}

// [0x02a4d0..0x02a55c]
+ (id)imageWithName:(id)name path:(id)path types:(id)types maxBytes:(NSUInteger)maxBytes minSide:(NSUInteger)minSide maxSide:(NSUInteger)maxSide square:(BOOL)square {
    DYVal r1, r2, r3;
    DYVal v29;
    r1 = [[self alloc] initWithKind:3 key:name];
    r2 = path.copy;
    *(r1 + 0x30) = r2;
    r3 = types.copy;
    *(r1 + 0x38) = r3;
    *(r1 + 0x50) = maxSide;
    *(r1 + 0x8) = v29[0x10];
    return r1;
}

@end
