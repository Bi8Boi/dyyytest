// ============================================================================
//  DKMediaCandidate.mm
//  Subsystem : DK / MediaSave
//  Hierarchy : DKMediaCandidate : NSObject
//  Layout    : Binary Class @ 0x889d28 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 6 methods, 6 helper/hook funcs
//  Class Refs: DKChatLayoutReference, NSHashTable, NSThread
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4e4ca4..0x4e4d50]
DYVal hook_or_fn_0x4e4ca4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 belongingManager];
    r2 = [(id)r1 components];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x4e4d24;

label_0x4e4cf0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4e4d00;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4e4978((*v8)[0], arg1);
    if ((r5 & 1)) goto label_0x4e4d2c;
    if ((0 + 1) < r3) goto label_0x4e4cf4;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4e4cf0;

label_0x4e4d24: ;
    goto label_0x4e4d30;
    if ((*stack_chk_guard) != v8) goto label_0x4e4d4c;
    return 0;

label_0x4e4d4c: ;

label_0x4e4cf4: ;
label_0x4e4d00: ;
label_0x4e4d2c: ;
label_0x4e4d30: ;
    return (DYVal)DYVal();
}

// [0x4e4d50..0x4e4e08] // Refs: DKChatLayoutReference, NSHashTable
DYVal hook_or_fn_0x4e4d50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x4e4a18(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4e4df8;
    if (g_data_0x8916b8) goto label_0x4e4dac;
    r2 = [NSHashTable weakObjectsHashTable];
    g_data_0x8916b8 = r2;
    r3 = [(id)g_data_0x8916b8 addObject:arg0];
    r4 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88bf6b, arg0, arg3);
    if (r4) goto label_0x4e4dec;
    r5 = [DKChatLayoutReference new];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88bf6b, r5, 1);
    r7 = [(id)r5 setLayout:arg0];
    return arg0;

label_0x4e4dac: ;
label_0x4e4dec: ;
label_0x4e4df8: ;
    return (DYVal)DYVal();
}

// [0x4e4e08..0x4e4e58]
DYVal hook_or_fn_0x4e4e08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x4e4e34;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf6b, arg2, arg3);
    goto label_0x4e4e38;

label_0x4e4e34: ;

label_0x4e4e38: ;
    r2 = [0 layout];
    return r2;
}

// [0x4e4e58..0x4e4ed8]
DYVal hook_or_fn_0x4e4e58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x4e4ea8;
    r1 = hook_or_fn_0x4e4978(arg0, @"IESIMInputViewController", arg2, arg3);
    if (r1) goto label_0x4e4eb0;
    r2 = [(id)arg0 nextResponder];
    if (r2) goto label_0x4e4e80;

label_0x4e4ea8: ;
    goto label_0x4e4ec4;

label_0x4e4eb0: ;
    r3 = hook_or_fn_0x4e4e08(r2);
    return r3;

label_0x4e4e80: ;
label_0x4e4ec4: ;
    return (DYVal)DYVal();
}

// [0x4e4ed8..0x4e4fa4] // Refs: NSThread
DYVal hook_or_fn_0x4e4ed8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x4e4f84;
    r2 = [(id)g_data_0x8916b8 allObjects];
    r3 = [((r2 == 0) ? NSArray0__struct : r2) countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x4e4f5c;

label_0x4e4f30: ;
    if ((*v8) == (*NSArray0__struct)) goto label_0x4e4f40;
    r4 = DY_SDK_CALL(objc_enumerationMutation, ((r2 == 0) ? NSArray0__struct : r2));
    r5 = [(*v8)[0] refreshLayout];
    if ((0 + 1) < r3) goto label_0x4e4f34;
    r6 = [((r2 == 0) ? NSArray0__struct : r2) countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4e4f30;
    r7 = hook_or_fn_0x4d51ec(((r2 == 0) ? NSArray0__struct : r2), &local_0x0, &local_0x48);
    r8 = hook_or_fn_0x4ce020(r7, &local_0x0, &local_0x48);
    r9 = hook_or_fn_0x027b74(r8, &local_0x0, &local_0x48);
    r10 = hook_or_fn_0x01c4e8(r9, &local_0x0, &local_0x48);
    r11 = hook_or_fn_0x4866cc(r10, &local_0x0, &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x4e4fa0;
    return r11;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4e4fa0;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4e4fa4, &local_0x0, &local_0x48);

label_0x4e4fa0: ;

label_0x4e4f34: ;
label_0x4e4f40: ;
label_0x4e4f5c: ;
label_0x4e4f84: ;
    return (DYVal)DYVal();
}

// [0x4e4fa4..0x4e4fa8] // GlobalBlock struct @ 0x750e90
DYVal __global_block_invoke_0x4e4fa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4e4ed8(arg0, arg1, arg2, arg3);
}

#pragma mark - @implementation DKMediaCandidate

@implementation DKMediaCandidate

// [0x4e4fa8..0x4e4ff8]
+ (id)candidateWithURLs:(id)uRLs tag:(id)tag {
    DYVal r1, r2, r3;
    r1 = [self new];
    r2 = [(id)r1 setUrls:((uRLs == 0) ? NSArray0__struct : uRLs)];
    r3 = [(id)r1 setTag:((tag == 0) ? @"" : tag)];
    return r1;
}

// [0x4e4ff8..0x4e4ffc]
- (id)urls {
    return self->_urls;
}

// [0x4e4ffc..0x4e5000]
- (void)setUrls:(id)urls {
    self->_urls = urls;
    return;
}

// [0x4e5000..0x4e5004]
- (id)tag {
    return self->_tag;
}

// [0x4e5004..0x4e5008]
- (void)setTag:(id)tag {
    self->_tag = tag;
    return;
}

// [0x4e5008..0x4e5024]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
