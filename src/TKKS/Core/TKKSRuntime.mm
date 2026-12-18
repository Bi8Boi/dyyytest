// ============================================================================
//  TKKSRuntime.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSRuntime : NSObject
//  Layout    : Binary Class @ 0x8822a8 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 12 methods, 3 helper/hook funcs
//  Class Refs: NSArray, NSAttributedString, NSDate, NSDateFormatter, NSMutableArray, NSNull, NSNumber, NSString (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x04e234..0x04e238]
DYVal hook_or_fn_0x04e234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x04e238..0x04e23c]
DYVal hook_or_fn_0x04e238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x04e23c..0x04e278]
DYVal hook_or_fn_0x04e23c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(g_data_0x88cf58, @selector(componentsJoinedByString:), @"\n");
    *(arg0[0x20][0x8] + 0x28) = r1;
    return arg0[0x20][0x8][0x28];
}

#pragma mark - @implementation TKKSRuntime

@implementation TKKSRuntime

// [0x04d5e0..0x04d644]
+ (void)initialize {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(class));
    if (self == r1) goto label_0x04d60c;
    return;

label_0x04d60c: ;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x88cf58 = r2;
    r3 = DYCallSDK(dispatch_queue_create, "com.tkks.runtime.log", 0);
    g_data_0x88cf60 = r3;
    return;
}

// [0x04d644..0x04d718]
+ (void * *)hookInstanceMethod:(Class)hookInstanceMethod selector:(SEL)selector withBlock:(id)withBlock {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!hookInstanceMethod) goto label_0x04d708;
    if (!selector) goto label_0x04d708;
    if (!withBlock) goto label_0x04d708;
    r1 = DYCallSDK(class_getInstanceMethod, hookInstanceMethod, selector, hookInstanceMethod, selector);
    if (!r1) goto label_0x04d6c4;
    r2 = DYCallSDK(imp_implementationWithBlock, withBlock, selector, hookInstanceMethod, selector);
    r3 = DYCallSDK(method_getTypeEncoding, r1, selector, hookInstanceMethod, selector);
    r4 = DYCallSDK(method_getImplementation, r1, selector, hookInstanceMethod, selector);
    DYCallSDK(class_addMethod, hookInstanceMethod, selector, r2, r3);
    if ((hookInstanceMethod & 1)) goto label_0x04d6b8;
    DYCallSDK(method_setImplementation, r1, r2, r2, r3);

label_0x04d6b8: ;
    goto label_0x04d6d0;

label_0x04d6c4: ;

label_0x04d6d0: ;
    r5 = DYCallSDK(NSStringFromClass, hookInstanceMethod);
    r6 = DYCallSDK(NSStringFromSelector, selector);
    r7 = DYMsg(self, @selector(log:), @"[HookMiss] -[%@ %@] not found");
    return 0;

label_0x04d708: ;
    return (void * *)DYVal();
}

// [0x04d718..0x04d7a4]
+ (Class)firstExistingClassFromNames:(id)firstExistingClassFromNames {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    r1 = DYMsg(firstExistingClassFromNames, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x04d778;

label_0x04d748: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x04d758;
    r2 = DYCallSDK(objc_enumerationMutation, firstExistingClassFromNames);
    if (DYCallSDK(NSClassFromString, (*DYVal(v8))[0])) goto label_0x04d780;
    if ((0 + 1) < r1) goto label_0x04d74c;
    r3 = DYMsg(firstExistingClassFromNames, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r3) goto label_0x04d748;

label_0x04d778: ;
    goto label_0x04d784;
    if (stack_chk_guard != v8) goto label_0x04d7a0;
    return v0;

label_0x04d7a0: ;

label_0x04d74c: ;
label_0x04d758: ;
label_0x04d780: ;
label_0x04d784: ;
    return (Class)DYVal();
}

// [0x04d7a4..0x04d8f4]
+ (id)safeObjectFrom:(id)safeObjectFrom selectors:(id)selectors {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8, w1;
    if (!safeObjectFrom) goto label_0x04d8c0;
    r1 = DYMsg(selectors, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x04d8b8;

label_0x04d7e0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x04d7f0;
    r2 = DYCallSDK(objc_enumerationMutation, selectors);
    r3 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r4 = DYCallSDK(objc_opt_respondsToSelector, safeObjectFrom, r3);
    if (!(r4 & 1)) goto label_0x04d884;
    r5 = DYMsg(safeObjectFrom, @selector(methodSignatureForSelector:), r3);
    if (!r5) goto label_0x04d880;
    r6 = DYMsg(r5, @selector(numberOfArguments));
    if (r6 != 2) goto label_0x04d880;
    r7 = DYMsg(r5, @selector(methodReturnType));
    if (!r7) goto label_0x04d880;
    if ((*DYVal(r7)) != 64) goto label_0x04d880;
    r8 = DYMsg(safeObjectFrom, r3, r3);
    if (!r8) goto label_0x04d874;
    r9 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (!((r8 == r9) & 1)) goto label_0x04d8c8;
    goto label_0x04d884;
    if ((0 + 1) < r1) goto label_0x04d7e4;
    goto label_0x04d8ac;
    goto label_0x04d898;
    goto label_0x04d898;

label_0x04d898: ;
    if (w1 != 1) goto label_0x04d8f0;
    r10 = DYCallSDK(objc_begin_catch);
    r11 = DYCallSDK(objc_end_catch, r10);
    goto label_0x04d884;
    r12 = DYMsg(selectors, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x04d7e0;

label_0x04d8b8: ;
    goto label_0x04d8cc;

label_0x04d8c0: ;
    goto label_0x04d8d0;
    if (stack_chk_guard != v8) goto label_0x04d8ec;
    return 0;

label_0x04d8ec: ;

label_0x04d8f0: ;
    r13 = __Unwind_Resume();

label_0x04d7e4: ;
label_0x04d7f0: ;
label_0x04d874: ;
label_0x04d880: ;
label_0x04d884: ;
label_0x04d8ac: ;
label_0x04d8c8: ;
label_0x04d8cc: ;
label_0x04d8d0: ;
    return (id)DYVal();
}

// [0x04d8f4..0x04da94]
+ (id)safeStringFrom:(id)safeStringFrom selectors:(id)selectors {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48, local_0x50;
    DYVal stack_chk_guard, v0, v8;
    if (!safeStringFrom) goto label_0x04da70;
    r1 = DYMsg(selectors, @selector(count));
    if (!r1) goto label_0x04da70;
    r2 = DYMsg(selectors, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x50, 16);
    if (!r2) goto label_0x04da64;

label_0x04d934: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x04d944;
    r3 = DYCallSDK(objc_enumerationMutation, selectors);

label_0x04d944: ;
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x48, 1);
    r5 = DYMsg(self, @selector(safeObjectFrom:selectors:), safeStringFrom, r4);
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, safeStringFrom, r4);
    if (!(r7 & 1)) goto label_0x04d9a8;
    goto label_0x04da20;

label_0x04d9a8: ;
    r8 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r5, r8);
    if (!(r9 & 1)) goto label_0x04d9d0;
    r10 = DYMsg(r5, @selector(string));
    goto label_0x04da1c;

label_0x04d9d0: ;
    r11 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r5, r11);
    if (!(r12 & 1)) goto label_0x04d9f8;
    r13 = DYMsg(r5, @selector(absoluteString));
    goto label_0x04da1c;

label_0x04d9f8: ;
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r5, r14);
    if (!(r15 & 1)) goto label_0x04da4c;
    r16 = DYMsg(r5, @selector(stringValue));

label_0x04da1c: ;
    r17 = DYMsg(v0, @selector(length));
    if (!r17) goto label_0x04da34;
    if (r17) goto label_0x04da68;
    if ((0 + 1) < r2) goto label_0x04d938;
    goto label_0x04da54;

label_0x04da4c: ;
    goto label_0x04da20;

label_0x04da54: ;
    r18 = DYMsg(selectors, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x50, 16);
    if (r18) goto label_0x04d934;

label_0x04da64: ;
    goto label_0x04da74;

label_0x04da70: ;
    if (stack_chk_guard != v8) goto label_0x04da90;
    return 0;

label_0x04da90: ;

label_0x04d938: ;
label_0x04da20: ;
label_0x04da34: ;
label_0x04da68: ;
label_0x04da74: ;
    return (id)DYVal();
}

// [0x04da94..0x04dc48]
+ (BOOL)safeBoolFrom:(id)safeBoolFrom selectors:(id)selectors defaultValue:(BOOL)defaultValue {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v2, v8, w1;
    if (!safeBoolFrom) goto label_0x04dc18;
    r1 = DYMsg(selectors, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r1) goto label_0x04dc14;

label_0x04dad4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x04daec;
    r2 = DYCallSDK(objc_enumerationMutation, selectors);
    r3 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r4 = DYCallSDK(objc_opt_respondsToSelector, safeBoolFrom, r3);
    if (!(r4 & 1)) goto label_0x04dbbc;
    r5 = DYMsg(safeBoolFrom, @selector(methodSignatureForSelector:), r3);
    if (!r5) goto label_0x04dbb8;
    r6 = DYMsg(r5, @selector(numberOfArguments));
    if (r6 != 2) goto label_0x04dbb8;
    r7 = DYMsg(r5, @selector(methodReturnType));
    if (!r7) goto label_0x04dbb8;
    if (((*DYVal(r7)) - 0x40) > 51) goto label_0x04dbb8;
    if (((*DYVal(r7)) - 0x40) == 51) goto label_0x04db68;
    r8 = DYMsg(safeBoolFrom, r3, r3);
    goto label_0x04dc00;

label_0x04db68: ;
    if (((*DYVal(r7)) - 0x40) == 51) goto label_0x04db88;
    r9 = DYMsg(safeBoolFrom, r3, v2);
    goto label_0x04dc0c;

label_0x04db88: ;
    if (v8) goto label_0x04dbb8;
    r10 = DYMsg(safeBoolFrom, r3, v2);
    r11 = DYCallSDK(objc_opt_respondsToSelector, r10, v8[0x8d8]);
    if (!(r11 & 1)) goto label_0x04dbb4;
    r12 = DYMsg(r10, @selector(boolValue));
    goto label_0x04dc34;
    if ((0 + 1) < r1) goto label_0x04dae0;
    goto label_0x04dbec;
    goto label_0x04dbd8;
    goto label_0x04dbd8;
    goto label_0x04dbd8;
    goto label_0x04dbd8;

label_0x04dbd8: ;
    if (w1 != 1) goto label_0x04dc44;
    r13 = DYCallSDK(objc_begin_catch);
    r14 = DYCallSDK(objc_end_catch, r13);
    goto label_0x04dbbc;
    r15 = DYMsg(selectors, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r15) goto label_0x04dad4;
    goto label_0x04dc14;

label_0x04dc00: ;
    goto label_0x04dc10;

label_0x04dc0c: ;
    if (stack_chk_guard != v8) goto label_0x04dc40;
    return v0;
    goto label_0x04dc10;

label_0x04dc40: ;

label_0x04dc44: ;
    r16 = __Unwind_Resume();

label_0x04dae0: ;
label_0x04daec: ;
label_0x04dbb4: ;
label_0x04dbb8: ;
label_0x04dbbc: ;
label_0x04dbec: ;
label_0x04dc10: ;
label_0x04dc14: ;
label_0x04dc18: ;
label_0x04dc34: ;
    return (BOOL)DYVal();
}

// [0x04dc48..0x04ddd8]
+ (BOOL)strictBoolFrom:(id)strictBoolFrom selectors:(id)selectors defaultValue:(BOOL)defaultValue {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v0, v8, w1;
    if (!strictBoolFrom) goto label_0x04dda8;
    r1 = DYMsg(selectors, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x04dda4;

label_0x04dc8c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x04dc9c;
    r2 = DYCallSDK(objc_enumerationMutation, selectors);
    r3 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r4 = DYCallSDK(objc_opt_respondsToSelector, strictBoolFrom, r3);
    if (!(r4 & 1)) goto label_0x04dd5c;
    r5 = DYMsg(strictBoolFrom, @selector(methodSignatureForSelector:), r3);
    if (!r5) goto label_0x04dd58;
    r6 = DYMsg(r5, @selector(numberOfArguments));
    if (r6 != 2) goto label_0x04dd58;
    r7 = DYMsg(r5, @selector(methodReturnType));
    if (!r7) goto label_0x04dd58;
    if (((*DYVal(r7)) - 0x42) < 2) goto label_0x04dcf8;
    if ((*DYVal(r7)) == 64) goto label_0x04dd04;
    if ((*DYVal(r7)) != 0x63) goto label_0x04dd58;
    r8 = DYMsg(strictBoolFrom, r3, r3);
    goto label_0x04dd9c;
    r9 = DYMsg(strictBoolFrom, r3, r3);
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, r3);
    if (!(r11 & 1)) goto label_0x04dd54;
    r12 = DYMsg(r9, @selector(objCType));
    if (!r12) goto label_0x04dd54;
    if ((*DYVal(r12)) == 0x63) goto label_0x04dd4c;
    if ((*DYVal(r12)) != 0x42) goto label_0x04dd54;
    r13 = DYMsg(r9, @selector(boolValue));
    goto label_0x04ddc4;
    if ((0 + 1) < r1) goto label_0x04dc90;
    goto label_0x04dd8c;
    goto label_0x04dd78;
    goto label_0x04dd78;
    goto label_0x04dd78;
    goto label_0x04dd78;

label_0x04dd78: ;
    if (w1 != 1) goto label_0x04ddd4;
    r14 = DYCallSDK(objc_begin_catch);
    r15 = DYCallSDK(objc_end_catch, r14);
    goto label_0x04dd5c;
    r16 = DYMsg(selectors, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r16) goto label_0x04dc8c;
    goto label_0x04dda4;

label_0x04dd9c: ;
    if (stack_chk_guard != v8) goto label_0x04ddd0;
    return v0;
    goto label_0x04dda0;

label_0x04ddd0: ;

label_0x04ddd4: ;
    r17 = __Unwind_Resume();

label_0x04dc90: ;
label_0x04dc9c: ;
label_0x04dcf8: ;
label_0x04dd04: ;
label_0x04dd4c: ;
label_0x04dd54: ;
label_0x04dd58: ;
label_0x04dd5c: ;
label_0x04dd8c: ;
label_0x04dda0: ;
label_0x04dda4: ;
label_0x04dda8: ;
label_0x04ddc4: ;
    return (BOOL)DYVal();
}

// [0x04ddd8..0x04df5c]
+ (NSInteger)safeIntegerFrom:(id)safeIntegerFrom selectors:(id)selectors defaultValue:(NSInteger)defaultValue {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v2, v8, w1;
    if (!safeIntegerFrom) goto label_0x04df2c;
    r1 = DYMsg(selectors, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r1) goto label_0x04df28;

label_0x04de18: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x04de30;
    r2 = DYCallSDK(objc_enumerationMutation, selectors);
    r3 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r4 = DYCallSDK(objc_opt_respondsToSelector, safeIntegerFrom, r3);
    if (!(r4 & 1)) goto label_0x04dee0;
    r5 = DYMsg(safeIntegerFrom, @selector(methodSignatureForSelector:), r3);
    if (!r5) goto label_0x04dedc;
    r6 = DYMsg(r5, @selector(numberOfArguments));
    if (r6 != 2) goto label_0x04dedc;
    r7 = DYMsg(r5, @selector(methodReturnType));
    if (!r7) goto label_0x04dedc;
    if (((*DYVal(r7)) - 0x40) > 51) goto label_0x04dedc;
    if (((*DYVal(r7)) - 0x40) == 51) goto label_0x04deac;
    r8 = DYMsg(safeIntegerFrom, r3, r3);
    goto label_0x04df20;

label_0x04deac: ;
    if (v8) goto label_0x04dedc;
    r9 = DYMsg(safeIntegerFrom, r3, v2);
    r10 = DYCallSDK(objc_opt_respondsToSelector, r9, v8[0x30]);
    if (!(r10 & 1)) goto label_0x04ded8;
    r11 = DYMsg(r9, @selector(integerValue));
    goto label_0x04df48;
    if ((0 + 1) < r1) goto label_0x04de24;
    goto label_0x04df0c;
    goto label_0x04def8;
    goto label_0x04def8;
    goto label_0x04def8;

label_0x04def8: ;
    if (w1 != 1) goto label_0x04df58;
    r12 = DYCallSDK(objc_begin_catch);
    r13 = DYCallSDK(objc_end_catch, r12);
    goto label_0x04dee0;
    r14 = DYMsg(selectors, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r14) goto label_0x04de18;
    goto label_0x04df28;

label_0x04df20: ;
    if (stack_chk_guard != v8) goto label_0x04df54;
    return v0;
    goto label_0x04df24;

label_0x04df54: ;

label_0x04df58: ;
    r15 = __Unwind_Resume();

label_0x04de24: ;
label_0x04de30: ;
label_0x04ded8: ;
label_0x04dedc: ;
label_0x04dee0: ;
label_0x04df0c: ;
label_0x04df24: ;
label_0x04df28: ;
label_0x04df2c: ;
label_0x04df48: ;
    return (NSInteger)DYVal();
}

// [0x04df5c..0x04dffc]
+ (BOOL)safePerformVoid:(id)safePerformVoid selectorName:(id)selectorName {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal w1;
    if (!safePerformVoid) goto label_0x04dfe0;
    r1 = DYMsg(selectorName, @selector(length));
    if (!r1) goto label_0x04dfe0;
    r2 = DYCallSDK(NSSelectorFromString, selectorName, safePerformVoid, selectorName);
    r3 = DYCallSDK(objc_opt_respondsToSelector, safePerformVoid, r2, safePerformVoid, selectorName);
    if (!(r3 & 1)) goto label_0x04dfe0;
    r4 = DYMsg(safePerformVoid, @selector(methodSignatureForSelector:), r2);
    if (!r4) goto label_0x04dfc0;
    r5 = DYMsg(r4, @selector(numberOfArguments));
    if (r5 != 2) goto label_0x04dfc0;
    r6 = DYMsg(safePerformVoid, r2, r2);
    goto label_0x04dfc4;

label_0x04dfc0: ;
    goto label_0x04dfe4;
    goto label_0x04dfd0;

label_0x04dfd0: ;
    if (w1 != 1) goto label_0x04dff8;
    r7 = DYCallSDK(objc_begin_catch);
    r8 = DYCallSDK(objc_end_catch, r7);

label_0x04dfe0: ;
    return 0;

label_0x04dff8: ;
    r9 = __Unwind_Resume();

label_0x04dfc4: ;
label_0x04dfe4: ;
    return (BOOL)DYVal();
}

// [0x04dffc..0x04e0ac]
+ (BOOL)safePerform:(id)safePerform selectorName:(id)selectorName withObject:(id)withObject {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal w1;
    if (!safePerform) goto label_0x04e08c;
    r1 = DYMsg(selectorName, @selector(length));
    if (!r1) goto label_0x04e08c;
    r2 = DYCallSDK(NSSelectorFromString, selectorName, safePerform, selectorName);
    r3 = DYCallSDK(objc_opt_respondsToSelector, safePerform, r2, safePerform, selectorName);
    if (!(r3 & 1)) goto label_0x04e08c;
    r4 = DYMsg(safePerform, @selector(methodSignatureForSelector:), r2);
    if (!r4) goto label_0x04e06c;
    r5 = DYMsg(r4, @selector(numberOfArguments));
    if (r5 != 3) goto label_0x04e06c;
    r6 = DYMsg(safePerform, r2, withObject);
    goto label_0x04e070;

label_0x04e06c: ;
    goto label_0x04e090;
    goto label_0x04e07c;

label_0x04e07c: ;
    if (w1 != 1) goto label_0x04e0a8;
    r7 = DYCallSDK(objc_begin_catch);
    r8 = DYCallSDK(objc_end_catch, r7);

label_0x04e08c: ;
    return 0;

label_0x04e0a8: ;
    r9 = __Unwind_Resume();

label_0x04e070: ;
label_0x04e090: ;
    return (BOOL)DYVal();
}

// [0x04e0ac..0x04e1ac]
+ (void)log:(id)log {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x10;
    DYVal v29;
    r1 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithFormat:arguments:), log, (v29 + 16));
    r2 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    r3 = DYMsg(r2, @selector(setDateFormat:), @"HH:mm:ss");
    r4 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r5 = DYMsg(r2, @selector(stringFromDate:), r4);
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"[%@] %@");
    r7 = DYCallSDK(dispatch_async, g_data_0x88cf60, &local_0x10, @"[%@] %@", (v29 + 16));
    return;
}

// [0x04e1ac..0x04e234]
+ (id)diagnosticLogText {
    DYVal r1, r2;
    DYVal local_0x30, local_0x8;
    r1 = DYCallSDK(dispatch_sync, g_data_0x88cf60, &local_0x8);
    r2 = __Block_object_dispose(&local_0x30, 8);
    return &local_0x30[0x28];
}

@end
