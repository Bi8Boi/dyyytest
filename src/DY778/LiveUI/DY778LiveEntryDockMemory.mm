// ============================================================================
//  DY778LiveEntryDockMemory.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveEntryDockMemory : NSObject
//  Layout    : Binary Class @ 0x885a70 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 4 methods, 5 helper/hook funcs
//  Class Refs: NSFileManager
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2d1e14..0x2d1ee4] // Refs: NSFileManager
DYVal hook_or_fn_0x2d1e14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x2d1038(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2d1ed0;
    r2 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r3 = DYMsg(r2, @selector(URLsForDirectory:inDomains:), 14, 1);
    r4 = DYMsg(r3, @selector(firstObject));
    r5 = DYMsg(r4, @selector(URLByAppendingPathComponent:isDirectory:), @"DY778/LiveEntryIcons", 1);
    r6 = DYMsg(arg0, @selector(substringFromIndex:), 6);
    r7 = DYMsg(r5, @selector(URLByAppendingPathComponent:isDirectory:), r6, 0);
    goto label_0x2d1ed4;

label_0x2d1ed0: ;
    return 0;

label_0x2d1ed4: ;
    return (DYVal)DYVal();
}

// [0x2d1ee4..0x2d1ef0]
DYVal hook_or_fn_0x2d1ee4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x2d1ef0..0x2d1f78]
DYVal hook_or_fn_0x2d1ef0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = hook_or_fn_0x2d1e14(arg0[0x20], arg1, arg2, arg3);
    r2 = hook_or_fn_0x2d11e8(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x2d12cc(r2, arg1, arg2, arg3);
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return r3;
}

// [0x2d1f78..0x2d1f7c]
DYVal hook_or_fn_0x2d1f78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, v8[0x10], arg3);
}

// [0x2d1f7c..0x2d1fa8] // GlobalBlock struct @ 0x745ca0
DYVal __global_block_invoke_0x2d1f7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYCallSDK(dispatch_queue_create, "DY778.entry.icons", 0, arg2, arg3);
    g_data_0x88e7b0 = r1;
    return g_data_0x88e7b0;
}

#pragma mark - @implementation DY778LiveEntryDockMemory

@implementation DY778LiveEntryDockMemory

// [0x2d1fa8..0x2d1fac]
- (BOOL)idle {
    return self->_idle;
}

// [0x2d1fac..0x2d1fb0]
- (void)setIdle:(BOOL)idle {
    self->_idle = idle;
    return;
}

// [0x2d1fb0..0x2d1fb4]
- (NSUInteger)activity {
    return self->_activity;
}

// [0x2d1fb4..0x2d1fb8]
- (void)setActivity:(NSUInteger)activity {
    self->_activity = activity;
    return;
}

@end
