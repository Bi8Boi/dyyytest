// ============================================================================
//  TKKSCardRuntimePool.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSCardRuntimePool : NSObject
//  Layout    : Binary Class @ 0x8815d8 | Instance Size: 49 bytes
//  Members   : 6 ivars, 0 properties, 10 methods, 2 helper/hook funcs
//  Class Refs: CMMotionManager, NSHashTable, NSMutableArray, NSNotificationCenter, NSOperationQueue, WKProcessPool
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0fccb8..0x0fcd80]
DYVal hook_or_fn_0x0fccb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x28;
    DYVal v0;
    if (!arg1) goto label_0x0fcd7c;
    r1 = DYMsg(arg1, @selector(attitude));
    r2 = DYMsg(r1, @selector(roll));
    r3 = DYMsg(arg1, @selector(attitude));
    r4 = DYMsg(r3, @selector(pitch));
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x28, arg2, arg3);

label_0x0fcd7c: ;
    return v0;
}

// [0x0fcd80..0x0fce10]
DYVal hook_or_fn_0x0fcd80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v3, v8;
    if (!*(arg0 + 0x20)) goto label_0x0fcdf8;
    r1 = DYMsg(*(arg0 + 0x20)[0x18], @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x0fcdf4;

label_0x0fcdc4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0fcdd4;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(deliverGyroGamma:beta:), v2, v3);
    if ((0 + 1) < r2) goto label_0x0fcdc8;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x0fcdc4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0fce0c;
    return *(arg0 + 0x20);

label_0x0fce0c: ;

label_0x0fcdc8: ;
label_0x0fcdd4: ;
label_0x0fcdf4: ;
label_0x0fcdf8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSCardRuntimePool

@implementation TKKSCardRuntimePool

// [0x0fc8f8..0x0fc9ec]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardRuntimePool")), @selector(init));
    if (!r1) goto label_0x0fc9e0;
    r2 = DYMsg(DYMsg(objc_getClass("WKProcessPool"), @selector(alloc)), @selector(init));
    *(r1 + 0x8) = r2;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(r1 + 0x10) = r3;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    *(r1 + 0x18) = r4;
    r5 = DYMsg(DYMsg(objc_getClass("NSOperationQueue"), @selector(alloc)), @selector(init));
    *(r1 + 0x28) = r5;
    r6 = DYMsg(r1[0x28], @selector(setMaxConcurrentOperationCount:), 1);
    r7 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r8 = DYMsg(r7, @selector(addObserver:selector:name:object:), r1, @selector(appDidEnterBackground), DYVal(UIApplicationDidEnterBackgroundNotification), 0);
    r9 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r10 = DYMsg(r9, @selector(addObserver:selector:name:object:), r1, @selector(appWillEnterForeground), DYVal(UIApplicationWillEnterForegroundNotification), 0);

label_0x0fc9e0: ;
    return r1;
}

// [0x0fc9ec..0x0fca0c]
- (id)processPool {
    return self[0x8];
}

// [0x0fca0c..0x0fcae4]
- (void)registerActiveSlot:(id)registerActiveSlot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!registerActiveSlot) goto label_0x0fcacc;
    r1 = DYMsg(self[0x10], @selector(removeObject:), registerActiveSlot);
    r2 = DYMsg(self[0x10], @selector(addObject:), registerActiveSlot);

label_0x0fca38: ;
    r3 = DYMsg(self[0x10], @selector(count));
    if (r3 < 9) goto label_0x0fcacc;
    r4 = DYMsg(self[0x10], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x0fcac8;

label_0x0fca60: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0fca70;
    r5 = DYCallSDK(objc_enumerationMutation, self[0x10]);
    if ((*DYVal(v8))[0] == registerActiveSlot) goto label_0x0fca88;
    r6 = DYMsg((*DYVal(v8))[0], @selector(visibleOnScreen));
    if (!r6) goto label_0x0fcaa0;
    if ((0 + 1) < r4) goto label_0x0fca64;
    r7 = DYMsg(self[0x10], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x0fca60;
    goto label_0x0fcac8;
    if (!(*DYVal(v8))[0]) goto label_0x0fcacc;
    r8 = DYMsg(self[0x10], @selector(removeObject:), (*DYVal(v8))[0]);
    r9 = DYMsg((*DYVal(v8))[0], @selector(hibernateToSnapshot));
    goto label_0x0fca38;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0fcae0;
    return;

label_0x0fcae0: ;

label_0x0fca64: ;
label_0x0fca70: ;
label_0x0fca88: ;
label_0x0fcaa0: ;
label_0x0fcac8: ;
label_0x0fcacc: ;
    return;
}

// [0x0fcae4..0x0fcb30]
- (void)unregisterSlot:(id)unregisterSlot {
    DYVal r1, r2;
    if (!unregisterSlot) goto label_0x0fcb2c;
    r1 = DYMsg(self[0x10], @selector(removeObject:), unregisterSlot);
    r2 = DYMsg(self[0x18], @selector(removeObject:), unregisterSlot);
    DYMsg(self, @selector(syncGyroRunningState));
    return;

label_0x0fcb2c: ;
    return;
}

// [0x0fcb30..0x0fcb78]
- (void)registerGyroSlot:(id)registerGyroSlot active:(BOOL)active {
    DYVal r1, r2, r3;
    DYVal v0, v2;
    if (!registerGyroSlot) goto label_0x0fcb6c;
    if (!active) goto label_0x0fcb60;
    r1 = DYMsg(self[0x18], @selector(addObject:), registerGyroSlot);
    goto label_0x0fcb64;

label_0x0fcb60: ;
    r2 = DYMsg(v0, @selector(removeObject:), v2);

label_0x0fcb64: ;
    r3 = DYMsg(self, @selector(syncGyroRunningState));

label_0x0fcb6c: ;
    return;
}

// [0x0fcb78..0x0fcbac]
- (void)appDidEnterBackground {
    DYVal r1;
    if (self[0x30] != 1) goto label_0x0fcba8;
    if (!self[0x20]) goto label_0x0fcba0;
    r1 = DYMsg(self[0x20], @selector(stopDeviceMotionUpdates));
    *(self + 0x30) = 0;

label_0x0fcba0: ;

label_0x0fcba8: ;
    return;
}

// [0x0fcbac..0x0fcbb0]
- (void)appWillEnterForeground {
    DYMsg(self, @selector(syncGyroRunningState));
    return;
}

// [0x0fcbb0..0x0fcc90]
- (void)syncGyroRunningState {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28;
    DYVal v0, v2, w8;
    r1 = DYMsg(self[0x18], @selector(allObjects));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x0fcc6c;
    if ((self[0x30] & 1)) goto label_0x0fcc7c;
    if (self[0x20]) goto label_0x0fcc04;
    r3 = DYMsg(DYMsg(objc_getClass("CMMotionManager"), @selector(alloc)), @selector(init));
    *(self + 0x20) = r3;

label_0x0fcc04: ;
    r4 = DYMsg(v0, @selector(isDeviceMotionAvailable));
    if (!r4) goto label_0x0fcc7c;
    r5 = DYMsg(self[0x20], @selector(setDeviceMotionUpdateInterval:), v2);
    *(self + 0x30) = 1;
    *&local_0x28 = /* weak */ self;
    r6 = DYMsg(r1, @selector(startDeviceMotionUpdatesToQueue:withHandler:), self, &local_0x0);
    goto label_0x0fcc7c;

label_0x0fcc6c: ;
    if (!w8) goto label_0x0fcc7c;
    r7 = DYMsg(self[0x20], @selector(stopDeviceMotionUpdates));
    *(self + 0x30) = 0;

label_0x0fcc7c: ;
    return;
    r8 = __Unwind_Resume(v0);
    return;
}


// [0x0fce10..0x0fce5c]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d1d0 != -1) goto label_0x0fce44;

label_0x0fce2c: ;
    return g_data_0x88d1c8;

label_0x0fce44: ;
    r1 = DYCallSDK(dispatch_once, 0x88d1d0, __global_block_0x0fce5c);
    goto label_0x0fce2c;
    return (id)DYVal();
}

@end
