// ============================================================================
//  DY778RadarStore.mm
//  Subsystem : DY778 / Radar
//  Hierarchy : DY778RadarStore : NSObject
//  Layout    : Binary Class @ 0x8865b0 | Instance Size: 8 bytes
//  Members   : 0 ivars, 5 properties, 8 methods, 1 helper/hook funcs
//  Pref Keys : DYInsPro_SFTargets_v1
//  Class Refs: NSArray, NSDictionary, NSUserDefaults
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3158ac..0x3158d0]
DYVal hook_or_fn_0x3158ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(new));
    g_data_0x88eb78 = r1;
    return g_data_0x88eb78;
}

#pragma mark - @implementation DY778RadarStore

@implementation DY778RadarStore

// [0x3158d0..0x315908]
- (id)accountID {
    DYVal r1;
    r1 = hook_or_fn_0x191df0(self);
    return ((r1 == 0) ? DYVal(@"" ) : DYVal(r1));
}

// [0x315908..0x31596c] // Keys: DYInsPro_SFTargets_v1
- (id)targets {
    DYVal r1, r2, r3, r4;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"DYInsPro_SFTargets_v1");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"DYInsPro_SFTargets_v1");
    return ((cond != 0) ? DYVal(r2 ) : DYVal(NSArray0__struct));
}

// [0x31596c..0x315970]
- (id)records {
    return ((DILiveMysteryRosterVC *)(id)DYVal(self))->_records;
}

// [0x315970..0x31597c]
- (id)options {
    return ((DIDYskinPresetPreviewVC *)(id)DYVal(self))->_options;
}

// [0x31597c..0x315988]
- (id)storageError {
    return self->_storageError;
}

// [0x315988..0x31598c]
- (void)activateAccount:(id)activateAccount {
    return;
}

// [0x31598c..0x315a7c]
- (id)target:(id)target {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(target, @selector(length));
    if (!r1) goto label_0x315a4c;
    r2 = DYMsg(self, @selector(targets));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r3) goto label_0x315a44;

label_0x3159d8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3159e8;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x315a30;
    r7 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"uid");
    r8 = hook_or_fn_0x191d50(r7, r5, @"uid");
    r9 = DYMsg(r8, @selector(isEqualToString:), target);
    if ((r9 & 1)) goto label_0x315a54;
    if ((0 + 1) < r3) goto label_0x3159dc;
    r10 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r10) goto label_0x3159d8;

label_0x315a44: ;
    goto label_0x315a5c;

label_0x315a4c: ;
    goto label_0x315a60;
    if (stack_chk_guard != v8) goto label_0x315a78;
    return 0;

label_0x315a78: ;

label_0x3159dc: ;
label_0x3159e8: ;
label_0x315a30: ;
label_0x315a54: ;
label_0x315a5c: ;
label_0x315a60: ;
    return (id)DYVal();
}

// [0x315a7c..0x315ac8]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88eb90 != -1) goto label_0x315ab0;

label_0x315a98: ;
    return g_data_0x88eb88;

label_0x315ab0: ;
    r1 = DYCallSDK(dispatch_once, 0x88eb90, __global_block_0x315ac8);
    goto label_0x315a98;
    return (id)DYVal();
}

@end
