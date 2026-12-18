// ============================================================================
//  TKPureCardLayout.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKPureCardLayout : NSObject
//  Layout    : Binary Class @ 0x883040 | Instance Size: 80 bytes
//  Members   : 9 ivars, 0 properties, 17 methods, 10 helper/hook funcs
//  Class Refs: CABasicAnimation, CAGradientLayer, CALayer, CAMediaTimingFunction, CAShapeLayer, CATransaction, IESIMChatSettingsItemInfoViewModel, IESIMChatSettingsListViewModelProviderComponent (+13 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x18f400..0x18f418] // GlobalBlock struct @ 0x73f3c0
DYVal __global_block_invoke_0x18f400(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88d428 = @[@"cornerRadius", @"masksToBounds", @"maskedCorners", @"cornerCurve"];
    return g_data_0x88d428;
}

// [0x18f418..0x18f420]
DYVal hook_or_fn_0x18f418(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] applyCorners];
}

// [0x190488..0x1904b0]
DYVal hook_or_fn_0x190488(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88ba08 != -1) goto label_0x19049c;
    return arg0;

label_0x19049c: ;
    return DY_SDK_CALL(dispatch_once, 0x88ba08, __global_block_0x191938);
}

// [0x1904b0..0x1904c4] // GlobalBlock struct @ 0x73f520
DYVal __global_block_invoke_0x1904b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYins_GatedRunModuleBlock("DISparkBridge", __global_block_0x1904c4, arg2, arg3);
}

// [0x1904c4..0x190520] // GlobalBlock struct @ 0x73f540 | Refs: IESIMChatSettingsListViewModelProviderComponent
DYVal __global_block_invoke_0x1904c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x1979a0(arg0, arg1, arg2, arg3);
    if (!DY_SDK_CALL(NSClassFromString, @"IESIMChatSettingsListViewModelProviderComponent")) goto label_0x190518;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"createSectionViewModels", arg1, arg2, arg3);
    return hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"IESIMChatSettingsListViewModelProviderComponent"), r2, &hook_or_fn_0x190520, 0x88ba10);

label_0x190518: ;
    return v0;
}

// [0x190520..0x190c48] // Refs: IESIMChatSettingsItemInfoViewModel, IESIMChatSettingsSectionViewModel, NSArray, NSMutableArray
DYVal hook_or_fn_0x190520(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71;
    DYVal local_0x108, local_0x110, local_0x150, local_0x1d0, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8, w8;
    double d0 = 0.0;
    if (!g_data_0x88ba10) goto label_0x190564;
    r1 = (g_data_0x88ba10)(arg0, arg1, v30, arg3);
    goto label_0x190568;

label_0x190564: ;

label_0x190568: ;
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r2);
    if (!(r3 & 1)) goto label_0x1907b0;
    r4 = hook_or_fn_0x190cc4(@"spark.enabled", r2);
    if (!(r4 & 1)) goto label_0x1907b0;
    r5 = [0 countByEnumeratingWithState:&local_0x80 objects:&local_0x1d0 count:16];
    if (!r5) goto label_0x1906b4;

label_0x1905c8: ;

label_0x1905cc: ;
    if ((*v8) == (*r5)) goto label_0x1905dc;
    r6 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x1905dc: ;
    r7 = hook_or_fn_0x190d78(v8[0], @"itemViewModels");
    r8 = [NSArray class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8);
    if (!(r9 & 1)) goto label_0x190688;
    r10 = [(id)r7 countByEnumeratingWithState:&local_0x40 objects:&local_0x150 count:16];
    if (!r10) goto label_0x190684;

label_0x190630: ;
    if ((*v8) == (*v8)) goto label_0x190640;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x190640: ;
    r12 = hook_or_fn_0x190d78(v8[0], @"identifier");
    r13 = [(id)r12 isEqual:@"com.dy778.spark-config"];
    if ((r13 & 1)) goto label_0x19079c;
    if ((0 + 1) < r10) goto label_0x190634;
    r14 = [(id)r7 countByEnumeratingWithState:&local_0x40 objects:&local_0x150 count:16];
    if (r14) goto label_0x190630;
    if ((0 + 1) < r5) goto label_0x1905cc;
    r15 = [0 countByEnumeratingWithState:&local_0x80 objects:&local_0x1d0 count:16];
    if (r15) goto label_0x1905c8;
    if (!DY_SDK_CALL(NSClassFromString, @"IESIMChatSettingsSectionViewModel")) goto label_0x1907ac;
    r16 = [NSMutableArray array];
    r17 = hook_or_fn_0x190d78(arg0, @"context", &local_0x80, &local_0x1d0);
    r18 = hook_or_fn_0x1993d4(r17, @"context", &local_0x80, &local_0x1d0);
    r19 = hook_or_fn_0x196c68(r18, @"context", &local_0x80, &local_0x1d0);
    r20 = hook_or_fn_0x194d7c(r18, @"context", &local_0x80, &local_0x1d0);
    r21 = hook_or_fn_0x1995b0(r17, r18, &local_0x80, &local_0x1d0);
    r22 = hook_or_fn_0x199844(r18, r18, &local_0x80, &local_0x1d0);
    r23 = [(id)r19 length];
    r24 = [(id)r20 length];
    if (!r24) goto label_0x1907d8;
    r25 = hook_or_fn_0x191df0(r24, r18, &local_0x80, &local_0x1d0);
    r26 = [(id)r20 isEqual:r25];
    if (!(r22 & 1)) goto label_0x1907e0;

label_0x190794: ;
    goto label_0x1907ec;
    goto label_0x1907b4;

label_0x1907ac: ;

label_0x1907b4: ;
    if ((*stack_chk_guard) != v8) goto label_0x190c28;
    return 0;

label_0x1907d8: ;
    if ((r22 & 1)) goto label_0x190794;
    r27 = [(id)r21 length];

label_0x1907ec: ;
    r28 = hook_or_fn_0x19213c(@"spark.chatEntry.conversation", (0 != 0));
    r29 = hook_or_fn_0x19213c(@"spark.chatEntry.account", 0);
    r30 = hook_or_fn_0x19213c(@"spark.chatEntry.peer", (r27 != 0));
    r31 = hook_or_fn_0x19213c(@"spark.chatEntry.group", r22);
    r32 = hook_or_fn_0x19213c(@"spark.chatEntry.itemModel", 0);
    r33 = hook_or_fn_0x19213c(@"spark.chatEntry.inserted", 0);
    if (w8 != 1) goto label_0x190a60;
    r34 = [(id)r16 countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xe0) count:16];
    if (!r34) goto label_0x1908dc;

label_0x190888: ;

label_0x19088c: ;
    if ((*v8) == (*v8)) goto label_0x19089c;
    r35 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x19089c: ;
    r36 = hook_or_fn_0x190d78(v8[0], @"identifier");
    r37 = [(id)r36 isEqual:@"com.dy778.spark-settings"];
    if (r37) goto label_0x190a40;
    if ((0 + 1) < r34) goto label_0x19088c;
    r38 = [(id)r16 countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xe0) count:16];
    if (r38) goto label_0x190888;
    r39 = DY_SDK_CALL(NSSelectorFromString, @"initWithIdentifier:", @"identifier", &local_0x110, (v29 - 0xe0));
    r40 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"IESIMChatSettingsItemInfoViewModel"), r39, &local_0x110, (v29 - 0xe0));
    r41 = hook_or_fn_0x194f90(r40, 64, "@", (v29 - 0xe0));
    r42 = hook_or_fn_0x19213c(@"spark.chatEntry.itemModel", r41, "@", (v29 - 0xe0));
    if (!r41) goto label_0x190a60;
    r43 = [[DY_SDK_CALL(NSClassFromString, @"IESIMChatSettingsItemInfoViewModel") alloc] initWithIdentifier:@"com.dy778.spark-settings"];
    *&local_0x108 = /* weak */ arg0;
    if (!r43) goto label_0x190a14;
    r44 = hook_or_fn_0x190f6c(r43, @"title", @"自定义火花", (v29 - 0xe0));
    if (!r44) goto label_0x190a14;
    r45 = hook_or_fn_0x190f6c(r43, @"subtitle", @"天数与点亮状态 · 仅本机显示", (v29 - 0xe0));
    if (!r45) goto label_0x190a14;
    r46 = hook_or_fn_0x190f6c(r43, @"onClicked", &local_0xc0, (v29 - 0xe0));
    if (!r46) goto label_0x190a14;
    r47 = hook_or_fn_0x190f6c(r43, @"disableArrow", kCFBooleanFalse, (v29 - 0xe0));
    r48 = [(id)r16 addObject:r43];
    r49 = hook_or_fn_0x19213c(@"spark.chatEntry.inserted", 1, r43, (v29 - 0xe0));
    goto label_0x190a5c;

label_0x190a40: ;
    r50 = hook_or_fn_0x19213c(@"spark.chatEntry.itemModel", 1);
    r51 = hook_or_fn_0x19213c(@"spark.chatEntry.inserted", 1);
    r52 = [(id)r16 count];
    if (!r52) goto label_0x190aa4;
    r53 = [0 count];
    if (r53 hi 1) goto label_0x190ab0;
    r54 = [0 firstObject];
    goto label_0x190ac4;

label_0x190aa4: ;
    goto label_0x190c1c;

label_0x190ab0: ;
    r55 = [0 objectAtIndexedSubscript:1];
    r56 = [(id)r16 count];
    if (!r56) goto label_0x190bdc;
    r57 = [DY_SDK_CALL(NSClassFromString, @"IESIMChatSettingsSectionViewModel") new];
    if (!r57) goto label_0x190bd0;
    r58 = hook_or_fn_0x190f6c(r57, @"itemViewModels", r16);
    if (!r58) goto label_0x190bd0;
    r59 = hook_or_fn_0x190d78(r55, @"sectionInset", r16);
    r60 = [NSValue class];
    r61 = DY_SDK_CALL(objc_opt_isKindOfClass, r59, r60, r16);
    if (!(r61 & 1)) goto label_0x190b3c;
    r62 = hook_or_fn_0x190f6c(r57, @"sectionInset", r59);

label_0x190b3c: ;
    r63 = hook_or_fn_0x190d78(r55, @"sectionSpace");
    r64 = DY_SDK_CALL(objc_opt_respondsToSelector, r63, @selector(doubleValue));
    if (!(r64 & 1)) goto label_0x190b70;
    r65 = [(id)r63 doubleValue];

label_0x190b70: ;
    r66 = [NSNumber numberWithDouble:d0];
    r67 = hook_or_fn_0x190f6c(r57, @"sectionSpace", r66);
    goto label_0x190bd4;

label_0x190bd0: ;
    goto label_0x190be0;

label_0x190bdc: ;
    if (!0) goto label_0x190c0c;
    r68 = [0 mutableCopy];
    r69 = [(id)r68 count];
    r70 = [(id)r68 insertObject:0 atIndex:(r69 != 0)];
    goto label_0x190c14;

label_0x190c0c: ;
    goto label_0x1907b8;

label_0x190c28: ;
    goto label_0x190c44;
    r71 = __Unwind_Resume(&local_0x108);

label_0x190634: ;
label_0x190684: ;
label_0x190688: ;
label_0x1906b4: ;
label_0x19079c: ;
label_0x1907b0: ;
label_0x1907b8: ;
label_0x1907e0: ;
label_0x1908dc: ;
label_0x190a14: ;
label_0x190a5c: ;
label_0x190a60: ;
label_0x190ac4: ;
label_0x190bd4: ;
label_0x190be0: ;
label_0x190c14: ;
label_0x190c1c: ;
label_0x190c44: ;
    return (DYVal)DYVal();
}

// [0x190c48..0x190cc4]
DYVal hook_or_fn_0x190c48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!arg0) goto label_0x190cbc;
    if (!arg1) goto label_0x190cbc;
    if (!arg2) goto label_0x190cbc;
    if (!arg3) goto label_0x190cbc;
    r1 = DY_SDK_CALL(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x190cbc;
    r2 = DY_SDK_CALL(method_getImplementation, r1, arg1, arg2, arg3);
    if (r2 == arg2) goto label_0x190cb8;
    *arg3 = r2;
    r3 = DY_SDK_CALL(method_getTypeEncoding, r1, arg1, arg2, arg3);
    DY_SDK_CALL(class_addMethod, arg0, arg1, arg2, r3);
    if ((arg0 & 1)) goto label_0x190cb8;
    DY_SDK_CALL(method_setImplementation, r1, arg2, arg2, r3);

label_0x190cb8: ;

label_0x190cbc: ;
    return v0;
}

// [0x190cc4..0x190d78] // Refs: NSUserDefaults
DYVal hook_or_fn_0x190cc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x190d30;
    r2 = [(id)arg0 isEqualToString:@"liveInfo.viewers"];
    if ((r2 & 1)) goto label_0x190d30;
    r3 = [(id)arg0 isEqualToString:@"liveInfo.duration"];
    if ((r3 & 1)) goto label_0x190d30;
    r4 = [(id)arg0 isEqualToString:@"liveInfo.cardDuration"];
    if ((r4 & 1)) goto label_0x190d30;
    r5 = [(id)arg0 isEqualToString:@"liveEntries.collect"];
    if ((r5 & 1)) goto label_0x190d30;
    r6 = [(id)arg0 isEqualToString:@"liveTools.floatingEntry"];
    if (!(r6 & 1)) goto label_0x190d44;

label_0x190d30: ;
    return 0;
    r7 = NSUserDefaults.standardUserDefaults;
    r8 = hook_or_fn_0x190fc4(arg0);
    r9 = [(id)r7 boolForKey:r8];
    goto label_0x190d34;

label_0x190d34: ;
label_0x190d44: ;
    return (DYVal)DYVal();
}

// [0x190d78..0x190f6c] // Refs: NSDictionary, NSNull, NSNumber
DYVal hook_or_fn_0x190d78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x8;
    DYVal stack_chk_guard, v2, v30, w1, w8;
    double d0 = 0.0;
    if (!arg0) goto label_0x190f44;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x190f44;
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x190df0;
    r4 = [(id)arg0 objectForKeyedSubscript:arg1];
    r5 = [NSNull null];
    goto label_0x190f48;
    r6 = DY_SDK_CALL(NSSelectorFromString, arg1, r2, arg1, arg3);
    if (!r6) goto label_0x190f1c;
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r6, arg1, arg3);
    if (!(r7 & 1)) goto label_0x190f1c;
    r8 = DY_SDK_CALL(object_getClass, arg0, r6, arg1, arg3);
    r9 = DY_SDK_CALL(class_getInstanceMethod, r8, r6, arg1, arg3);
    if (!r9) goto label_0x190f1c;
    r10 = DY_SDK_CALL(method_getReturnType, r9, &local_0x8, 16, arg3);
    if (0x877f9d hi 14) goto label_0x190e58;
    return ((0x190e3c + (0x5c2282[0x877f9d] << 2)))(r10, &local_0x8, 16, arg3);
    r11 = objc_msgSend(arg0, r6, 16);
    r12 = [NSNumber numberWithLongLong:r11];
    goto label_0x190f2c;

label_0x190e58: ;
    if (w8 == 0x51) goto label_0x190e94;
    if (w8 == 0x42) goto label_0x190eb0;
    if (w8 == 0x49) goto label_0x190e94;
    if (w8 == 0x4c) goto label_0x190e94;
    if (w8 != 64) goto label_0x190f1c;
    r13 = objc_msgSend(arg0, r6, v2);
    goto label_0x190f2c;
    r14 = objc_msgSend(arg0, r6, v2);
    r15 = [NSNumber numberWithUnsignedLongLong:r14];
    goto label_0x190f2c;
    r16 = objc_msgSend(arg0, r6, r14);
    r17 = [NSNumber numberWithBool:r16];
    goto label_0x190f2c;
    r18 = objc_msgSend(arg0, r6, r16);
    r19 = [NSNumber numberWithFloat:d0];
    goto label_0x190f2c;
    r20 = objc_msgSend(arg0, r6, r16);
    r21 = [NSNumber numberWithDouble:d0];
    goto label_0x190f2c;
    if (r6 != 1) goto label_0x190f68;
    r22 = DY_SDK_CALL(objc_begin_catch, r21, r6, r16);
    r23 = DY_SDK_CALL(objc_end_catch, r22, r6, r16);
    r24 = [(id)arg0 valueForKey:arg1];

label_0x190f2c: ;
    goto label_0x190f48;
    if (w1 != 1) goto label_0x190f68;
    r25 = DY_SDK_CALL(objc_begin_catch);
    r26 = DY_SDK_CALL(objc_end_catch, r25);

label_0x190f44: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x190f64;
    return 0;

label_0x190f64: ;

label_0x190f68: ;
    r27 = __Unwind_Resume();

label_0x190df0: ;
label_0x190e94: ;
label_0x190eb0: ;
label_0x190f1c: ;
label_0x190f48: ;
    return (DYVal)DYVal();
}

// [0x190f6c..0x190fc4]
DYVal hook_or_fn_0x190f6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x190fa8;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x190fa8;
    r2 = [(id)arg0 setValue:arg2 forKey:arg1];
    goto label_0x190fac;
    r3 = DY_SDK_CALL(objc_begin_catch, r2, arg1, arg2, arg1);
    r4 = DY_SDK_CALL(objc_end_catch, r3, arg1, arg2, arg1);

label_0x190fa8: ;
    return 0;

label_0x190fac: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKPureCardLayout

@implementation TKPureCardLayout

// [0x18f420..0x18f474]
- (id)init {
    DYVal r1, r2;
    r1 = [super init];
    if (!r1) goto label_0x18f468;
    r2 = [NSMutableArray array];
    *(r1 + 0x8) = r2;

label_0x18f468: ;
    return r1;
}

// [0x18f474..0x18f52c]
- (id)stateForView:(id)stateForView {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self[0x8] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x18f4e4;

label_0x18f4a4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x18f4b4;
    r2 = DY_SDK_CALL(objc_enumerationMutation, self[0x8]);
    r3 = [(*v8)[0] view];
    if (r3 == stateForView) goto label_0x18f508;
    if ((0 + 1) < r1) goto label_0x18f4a8;
    r4 = [self[0x8] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r4) goto label_0x18f4a4;
    r5 = [TKPureCardViewState new];
    r6 = [(id)r5 setView:stateForView];
    r7 = [self[0x8] addObject:r5];
    goto label_0x18f510;
    if ((*stack_chk_guard) != TKKSChatBackingState) goto label_0x18f528;
    return r5;

label_0x18f528: ;

label_0x18f4a8: ;
label_0x18f4b4: ;
label_0x18f4e4: ;
label_0x18f508: ;
label_0x18f510: ;
    return (id)DYVal();
}

// [0x18f52c..0x18f5b4]
- (void)beginLayout {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self[0x8] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x18f59c;

label_0x18f558: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x18f568;
    r2 = DY_SDK_CALL(objc_enumerationMutation, self[0x8]);

label_0x18f568: ;
    r3 = [v8[0] setRounding:0];
    r4 = [v8[0] setColoring:0];
    r5 = [v8[0] setPositioning:0];
    if ((0 + 1) < r1) goto label_0x18f55c;
    r6 = [self[0x8] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x18f558;
    if ((*stack_chk_guard) != v8) goto label_0x18f5b0;
    return;

label_0x18f5b0: ;

label_0x18f55c: ;
label_0x18f59c: ;
    return;
}

// [0x18f5b4..0x18f5e8]
- (void)roundView:(id)roundView radius:(double)radius {
    DYVal r1, r2;
    r1 = [self stateForView:roundView];
    r2 = [(id)r1 roundWithRadius:roundView];
    return;
}

// [0x18f5e8..0x18f6d0]
- (BOOL)hasAppliedBackgroundForView:(id)hasAppliedBackgroundForView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self[0x8] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x18f6b0;

label_0x18f61c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x18f62c;
    r2 = DY_SDK_CALL(objc_enumerationMutation, self[0x8]);
    r3 = [(*v8)[0] view];
    if (r3 == hasAppliedBackgroundForView) goto label_0x18f660;
    if ((0 + 1) < r1) goto label_0x18f620;
    r4 = [self[0x8] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r4) goto label_0x18f61c;
    goto label_0x18f6b0;

label_0x18f660: ;
    r5 = [(*v8)[0] appliedColor];
    if (!r5) goto label_0x18f6a8;
    r6 = [(*v8)[0] appliedColor];
    r7 = [hasAppliedBackgroundForView backgroundColor];
    r8 = [(id)r6 isEqual:r7];
    goto label_0x18f6ac;

label_0x18f6a8: ;
    if ((*stack_chk_guard) != v8) goto label_0x18f6cc;
    return 0;

label_0x18f6cc: ;

label_0x18f620: ;
label_0x18f62c: ;
label_0x18f6ac: ;
label_0x18f6b0: ;
    return (BOOL)DYVal();
}

// [0x18f6d0..0x18f7a8]
- (void)setBackground:(id)background forView:(id)forView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [self stateForView:forView];
    r2 = [(id)r1 appliedColor];
    if (!r2) goto label_0x18f744;
    r3 = [forView backgroundColor];
    r4 = [(id)r1 appliedColor];
    r5 = [(id)r3 isEqual:r4];
    if ((r5 & 1)) goto label_0x18f760;

label_0x18f744: ;
    r6 = [forView backgroundColor];
    r7 = [(id)r1 setOriginalColor:r6];
    r8 = [(id)r1 setColoring:1];
    r9 = [(id)r1 setAppliedColor:background];
    r10 = [forView backgroundColor];
    r11 = [(id)r10 isEqual:background];
    if ((r11 & 1)) goto label_0x18f794;
    r12 = [forView setBackgroundColor:background];
    return;

label_0x18f760: ;
label_0x18f794: ;
    return;
}

// [0x18f7a8..0x18f84c]
- (void)setFrame:(CGRect)frame forView:(id)forView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    double d2 = 0.0, d3 = 0.0;
    r1 = [self stateForView:frame];
    r2 = [(id)r1 moved];
    if (!r2) goto label_0x18f800;
    r3 = frame.frame;
    r4 = [(id)r1 appliedFrame];
    r5 = DY_SDK_CALL(CGRectEqualToRect, r4, v30, frame, forView);
    if ((r5 & 1)) goto label_0x18f80c;
    r6 = frame.frame;
    r7 = [(id)r1 setOriginalFrame:frame];
    r8 = frame.frame;
    r9 = DY_SDK_CALL(CGRectEqualToRect, r8, v30, frame, forView);
    if ((r9 & 1)) goto label_0x18f820;
    r10 = [frame setFrame:CGRectMake(frame, forView, d2, d3)];
    r11 = frame.frame;
    r12 = [(id)r1 setAppliedFrame:frame];
    r13 = [(id)r1 setMoved:1];
    r14 = [(id)r1 setPositioning:1];
    return;

label_0x18f800: ;
label_0x18f80c: ;
label_0x18f820: ;
    return;
}

// [0x18f84c..0x18f854]
- (void)offsetView:(id)offsetView by:(double)by {
    DYVal v4;
    [self offsetView:offsetView dx:by dy:v4];
    return;
}

// [0x18f854..0x18f8dc]
- (void)offsetView:(id)offsetView dx:(double)dx dy:(double)dy {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = [self stateForView:offsetView];
    r2 = [(id)r1 moved];
    if (!r2) goto label_0x18f8b8;
    r3 = offsetView.frame;
    r4 = [(id)r1 appliedFrame];
    r5 = DY_SDK_CALL(CGRectEqualToRect, r4, v30, offsetView, dx);
    if (!r5) goto label_0x18f8b8;
    r6 = [(id)r1 originalFrame];
    goto label_0x18f8bc;
    r7 = offsetView.frame;
    r8 = DY_SDK_CALL(CGRectOffset, r7, v30, offsetView, dx);
    r9 = [self setFrame:offsetView forView:dx];
    return;

label_0x18f8b8: ;
label_0x18f8bc: ;
    return;
}

// [0x18f8dc..0x18fb08]
- (void)insetOverlayView:(id)insetOverlayView insideBounds:(CGRect)insideBounds by:(double)by {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v3, v30;
    double d0 = 0.0, d14 = 0.0, d6 = 0.0, d8 = 0.0;
    if (!insetOverlayView) goto label_0x18faa4;
    if (d8 ls 0.0) goto label_0x18faa4;
    r1 = DY_SDK_CALL(CGRectIsEmpty, insetOverlayView, v30, insetOverlayView, insideBounds);
    if ((r1 & 1)) goto label_0x18faa4;
    r2 = [self stateForView:insetOverlayView];
    r3 = [(id)r2 moved];
    if (!r3) goto label_0x18f960;
    r4 = insetOverlayView.frame;
    r5 = [(id)r2 appliedFrame];
    r6 = DY_SDK_CALL(CGRectEqualToRect, r5, v30, insetOverlayView, insideBounds);
    if (!r6) goto label_0x18f960;
    r7 = [(id)r2 originalFrame];
    goto label_0x18f964;
    r8 = insetOverlayView.frame;
    r9 = DY_SDK_CALL(CGRectIsEmpty, r8, v30, insetOverlayView, insideBounds);
    if ((r9 & 1)) goto label_0x18faa0;
    r10 = DY_SDK_CALL(CGRectGetWidth, r9, v30, insetOverlayView, insideBounds);
    r11 = DY_SDK_CALL(CGRectGetWidth, r10, v30, insetOverlayView, insideBounds);
    if (d14 <= (insetOverlayView * 0.72)) goto label_0x18fa00;
    r12 = DY_SDK_CALL(CGRectGetMinX, r11, v30, insetOverlayView, insideBounds);
    if (0.0 > (d8 + 8)) goto label_0x18fa00;
    r13 = DY_SDK_CALL(CGRectGetMaxX, r12, v30, insetOverlayView, insideBounds);
    r14 = DY_SDK_CALL(CGRectGetWidth, r13, v30, insetOverlayView, insideBounds);
    if (d14 <= ((0.0 - d8) + -8)) goto label_0x18fa00;

label_0x18fa00: ;
    r15 = DY_SDK_CALL(CGRectGetHeight);
    r16 = DY_SDK_CALL(CGRectGetHeight, r15);
    if (d14 <= (d0 * 0.5)) goto label_0x18fa60;
    r17 = DY_SDK_CALL(CGRectGetMinY, r16);
    if ((d0 * 0.5) <= (d8 + 8)) goto label_0x18fac8;
    goto label_0x18fa6c;

label_0x18fa60: ;

label_0x18fa6c: ;
    if (d6 <= 0.1) goto label_0x18fa8c;
    if (d6 > 0.1) goto label_0x18faa0;

label_0x18fa8c: ;
    r18 = DY_SDK_CALL(CGRectOffset);
    r19 = [self setFrame:insetOverlayView forView:v3];

label_0x18faa4: ;
    return;

label_0x18fac8: ;
    r20 = DY_SDK_CALL(CGRectGetMaxY);
    r21 = DY_SDK_CALL(CGRectGetHeight, r20);
    if (d14 <= ((d0 - d8) + -14)) goto label_0x18fa6c;
    goto label_0x18fa6c;

label_0x18f960: ;
label_0x18f964: ;
label_0x18faa0: ;
    return;
}

// [0x18fb08..0x18fb90]
- (void)finishLayout {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self[0x8] count];

label_0x18fb28: ;
    if (r1 <= 0) goto label_0x18fb88;
    r2 = [self[0x8] objectAtIndexedSubscript:(r1 - 1)];
    r3 = [(id)r2 restoreUnusedProperties];
    r4 = [(id)r2 rounding];
    if ((r4 & 1)) goto label_0x18fb80;
    r5 = [(id)r2 coloring];
    if ((r5 & 1)) goto label_0x18fb80;
    r6 = [(id)r2 positioning];
    if ((r6 & 1)) goto label_0x18fb80;
    r7 = [self[0x8] removeObjectAtIndex:(r1 - 1)];
    goto label_0x18fb28;

label_0x18fb88: ;
    return;

label_0x18fb80: ;
    return;
}

// [0x18fb90..0x18fbd8]
- (void)removeCardRim {
    DYVal r1, r2;
    r1 = [self[0x38] removeAnimationForKey:@"tk.card.rim.spin"];
    r2 = [self[0x18] removeFromSuperlayer];
    *(self + 0x18) = 0;
    *(self + 0x28) = 0;
    *(self + 0x30) = 0;
    *(self + 0x38) = 0;
    *(self + 0x20) = 0;
    *(self + 0x40) = 0;
    return;
}

// [0x18fbd8..0x18fdac]
- (void)createCardRim {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v3;
    r1 = CALayer.layer;
    *(self + 0x18) = r1;
    r2 = [self[0x18] setName:@"tk.card.rim"];
    r3 = [self[0x18] setZPosition:@"tk.card.rim"];
    r4 = CAShapeLayer.layer;
    *(self + 0x20) = r4;
    r5 = [UIColor clearColor];
    r6 = [(id)r5 CGColor];
    r7 = [self[0x20] setFillColor:r6];
    r8 = [self[0x20] setLineWidth:r6];
    r9 = [UIColor colorWithWhite:r6 alpha:v3];
    r10 = [(id)r9 CGColor];
    r11 = [self[0x20] setStrokeColor:r10];
    r12 = [(id)r9 addSublayer:r10];
    r13 = CALayer.layer;
    *(self + 0x28) = r13;
    r14 = CAShapeLayer.layer;
    *(self + 0x30) = r14;
    r15 = [self[0x30] setLineWidth:r10];
    r16 = [UIColor clearColor];
    r17 = [(id)r16 CGColor];
    r18 = [self[0x30] setFillColor:r17];
    r19 = [UIColor whiteColor];
    r20 = [(id)r19 CGColor];
    r21 = [self[0x30] setStrokeColor:r20];
    r22 = [(id)r19 setMask:r20];
    r23 = CAGradientLayer.layer;
    *(self + 0x38) = r23;
    r24 = [self[0x38] setType:(*kCAGradientLayerConic)];
    r25 = [self[0x38] setStartPoint:(*kCAGradientLayerConic)];
    r26 = [self[0x38] setEndPoint:(*kCAGradientLayerConic)];
    r27 = [self[0x38] setLocations:@[0x800f70, @(0.16), @(0.31), @(0.36), @(0.4), @(0.47), @(0.73), @(0.82), @(0.87), @(9007199261256542)]];
    r28 = [self[0x28] addSublayer:self[0x38]];
    [self[0x18] addSublayer:self[0x28]];
    return;
}

// [0x18fdac..0x190330]
- (void)updateCardRimInRect:(CGRect)updateCardRimInRect radius:(double)radius colors:(id)colors {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73;
    DYVal local_0x20;
    DYVal stack_chk_guard, v0, v2, v3;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [(id)*(self + 16) window];
    if (!r1) goto label_0x18fe54;
    r2 = updateCardRimInRect.count;
    if (!r2) goto label_0x18fe54;
    if (d10 > 20) goto label_0x18fe54;
    if (d9 > 20) goto label_0x18fe58;
    r3 = [(id)*(self + 16) superview];
    r4 = [UICollectionViewCell class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, updateCardRimInRect, radius);
    if (!(r5 & 1)) goto label_0x18fe6c;
    r6 = [(id)*(self + 16) superview];
    goto label_0x18fe74;

label_0x18fe58: ;
    if (!self[0x18]) goto label_0x190300;
    r7 = [self removeCardRim];
    goto label_0x190300;
    r8 = [(id)*(self + 16) convertRect:*(self + 16) toView:v3];
    r9 = [CATransaction begin];
    r10 = [CATransaction setDisableActions:1];
    if (self[0x18]) goto label_0x18feb0;
    r11 = [self createCardRim];

label_0x18feb0: ;
    r12 = [(id)v0 superlayer];
    r13 = [(id)*(self + 16) layer];
    if (r12 == r13) goto label_0x18fefc;
    r14 = [(id)*(self + 16) layer];
    r15 = [(id)r14 addSublayer:self[0x18]];

label_0x18fefc: ;
    r16 = [self[0x28] superlayer];
    if (r16 == self[0x18]) goto label_0x18ff2c;
    r17 = [self[0x18] addSublayer:self[0x28]];

label_0x18ff2c: ;
    r18 = [self[0x28] mask];
    if (r18 == self[0x30]) goto label_0x18ff58;
    r19 = [(id)r18 setMask:v2];

label_0x18ff58: ;
    r20 = [self[0x38] superlayer];
    if (r20 == self[0x28]) goto label_0x18ff88;
    r21 = [self[0x28] addSublayer:self[0x38]];

label_0x18ff88: ;
    r22 = [self[0x18] setHidden:0];
    r23 = [self[0x18] setOpacity:0];
    r24 = [self[0x18] frame];
    r25 = DY_SDK_CALL(CGRectEqualToRect, r24, 0);
    if (!r25) goto label_0x18ffb4;
    if (self[0x48] == d8) goto label_0x19031c;

label_0x18ffb4: ;
    r26 = [self[0x18] setFrame:CGRectMake(d0, d1, d2, d3)];
    *(self + 0x48) = d8;
    r27 = [self[0x18] bounds];
    r28 = DY_SDK_CALL(CGRectInset, r27);
    r29 = [UIBezierPath bezierPathWithRoundedRect:v2 cornerRadius:v3];
    r30 = [self[0x30] setFrame:CGRectMake(d0, d1, d2, d3)];
    r31 = [self[0x28] setFrame:CGRectMake(d0, d1, d2, d3)];
    r32 = [self[0x20] setFrame:CGRectMake(d0, d1, d2, d3)];
    r33 = [(id)r29 CGPath];
    r34 = [self[0x30] setPath:r33];
    r35 = [self[0x20] setPath:r33];
    r36 = DY_SDK_CALL(hypot, r35, r33);
    r37 = [self[0x38] setBounds:r33];
    r38 = DY_SDK_CALL(CGRectGetMidX, r37, r33);
    r39 = DY_SDK_CALL(CGRectGetMidY, r38, r33);
    r40 = [self[0x38] setPosition:r33];

label_0x190084: ;
    r41 = [self[0x40] isEqualToArray:updateCardRimInRect];
    if ((r41 & 1)) goto label_0x19024c;
    r42 = updateCardRimInRect.copy;
    *(self + 0x40) = r42;
    r43 = updateCardRimInRect.firstObject;
    r44 = updateCardRimInRect.count;
    r45 = [updateCardRimInRect objectAtIndexedSubscript:updateCardRimInRect];
    r46 = updateCardRimInRect.lastObject;
    r47 = [(id)r43 colorWithAlphaComponent:updateCardRimInRect];
    r48 = [(id)r47 CGColor];
    r49 = [(id)r46 colorWithAlphaComponent:updateCardRimInRect];
    r50 = [(id)r49 CGColor];
    r51 = [(id)r45 CGColor];
    r52 = [(id)r43 CGColor];
    r53 = [UIColor whiteColor];
    r54 = [(id)r53 CGColor];
    r55 = [(id)r45 colorWithAlphaComponent:updateCardRimInRect];
    r56 = [(id)r55 CGColor];
    r57 = [(id)r46 CGColor];
    r58 = [UIColor whiteColor];
    r59 = [(id)r58 colorWithAlphaComponent:updateCardRimInRect];
    r60 = [(id)r59 CGColor];
    r61 = [NSArray arrayWithObjects:&local_0x20 count:10];
    r62 = [self[0x38] setColors:r61];

label_0x19024c: ;
    r63 = [self[0x38] animationForKey:@"tk.card.rim.spin"];
    if (r63) goto label_0x1902f4;
    r64 = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
    r65 = [(id)r64 setFromValue:0x800f70];
    r66 = [(id)r64 setToValue:@(6.283185307179586)];
    r67 = [(id)r64 setDuration:@(6.283185307179586)];
    r68 = [(id)r64 setRepeatCount:@(6.283185307179586)];
    r69 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionLinear)];
    r70 = [(id)r64 setTimingFunction:r69];
    r71 = [self[0x38] addAnimation:r64 forKey:@"tk.card.rim.spin"];

label_0x1902f4: ;
    r72 = [CATransaction commit];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x19032c;
    return;

label_0x19031c: ;
    r73 = [self[0x30] path];
    if (!r73) goto label_0x18ffb4;
    goto label_0x190084;

label_0x19032c: ;

label_0x18fe54: ;
label_0x18fe6c: ;
label_0x18fe74: ;
label_0x190300: ;
    return;
}

// [0x190330..0x190398]
- (void)restoreCardLayout {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self removeCardRim];
    r2 = [self beginLayout];
    r3 = [self finishLayout];
    if (!*(self + 16)) goto label_0x19038c;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, *(self + 16), 0x88ba00);
    if (r4 != self) goto label_0x19038c;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, *(self + 16), 0x88ba00, 0, 1);

label_0x19038c: ;
    return;
}

// [0x190398..0x1903cc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x1903cc..0x190430]
+ (id)claimCardView:(id)claimCardView {
    DYVal r1, r2, r3;
    if (!claimCardView) goto label_0x190400;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, claimCardView, 0x88ba00, claimCardView);
    if (!r1) goto label_0x190408;

label_0x190400: ;
    goto label_0x190420;
    r2 = [0 new];
    *(r2 + 16) = /* weak */ claimCardView;
    r3 = DY_SDK_CALL(objc_setAssociatedObject, claimCardView, 0x88ba00, r2, 1);
    return r2;

label_0x190408: ;
label_0x190420: ;
    return (id)DYVal();
}

@end
