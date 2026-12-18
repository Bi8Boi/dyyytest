// ============================================================================
//  DY778EntryIconPicker.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778EntryIconPicker : NSObject <PHPickerViewControllerDelegate, UIDocumentPickerDelegate>
//  Layout    : Binary Class @ 0x8859d0 | Instance Size: 16 bytes
//  Members   : 1 ivars, 5 properties, 6 methods, 12 helper/hook funcs
//  Class Refs: NSArray, NSHashTable, NSNotificationCenter, NSOperationQueue, NSThread, UTType
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2cf97c..0x2cfa9c] // GlobalBlock struct @ 0x745c10 | Refs: NSArray, NSHashTable, NSNotificationCenter, NSOperationQueue
DYVal __global_block_invoke_0x2cf97c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x40, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x88e6d8 = r1;
    r2 = [NSArray arrayWithObjects:&local_0x40 count:4];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x60 count:16];
    if (!r3) goto label_0x2cfa84;

label_0x2cfa14: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2cfa24;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = NSNotificationCenter.defaultCenter;
    r6 = [NSOperationQueue mainQueue];
    r7 = [(id)r5 addObserverForName:(*v8)[0] object:0 queue:r6 usingBlock:__global_block_0x2cfa9c];
    if ((0 + 1) < r3) goto label_0x2cfa18;
    r8 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x60 count:16];
    if (r8) goto label_0x2cfa14;
    if ((*stack_chk_guard) != (*v8)) goto label_0x2cfa98;
    return r2;

label_0x2cfa98: ;

label_0x2cfa18: ;
label_0x2cfa24: ;
label_0x2cfa84: ;
    return (DYVal)DYVal();
}

// [0x2cfa9c..0x2cfb78] // GlobalBlock struct @ 0x745c30
DYVal __global_block_invoke_0x2cfa9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x88e6d8 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x2cfb5c;

label_0x2cfae8: ;
    if ((*v8) == g_data_0x88e000) goto label_0x2cfaf8;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(id)arg1 name];
    r5 = [(id)r4 isEqualToString:(*UIApplicationWillResignActiveNotification)];
    if (!r5) goto label_0x2cfb40;
    r6 = [(*v8)[0] close];
    r7 = [(*v8)[0] button];
    r8 = [(id)r7 setHidden:1];
    goto label_0x2cfb48;

label_0x2cfb40: ;
    r9 = [(id)r7 queueRefresh];
    if ((0 + 1) < r2) goto label_0x2cfaec;
    r10 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x2cfae8;
    if ((*stack_chk_guard) != v8) goto label_0x2cfb74;
    return arg1;

label_0x2cfb74: ;

label_0x2cfaec: ;
label_0x2cfaf8: ;
label_0x2cfb48: ;
label_0x2cfb5c: ;
    return (DYVal)DYVal();
}

// [0x2cfd0c..0x2cfdac]
DYVal hook_or_fn_0x2cfd0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v19, v29;
    r1 = [arg0[0x20] startAccessingSecurityScopedResource];
    r2 = hook_or_fn_0x2d10b0(arg0[0x20], (v29 - 0x28), arg2, arg3);
    if (!r1) goto label_0x2cfd5c;
    r3 = [arg0[0x20] stopAccessingSecurityScopedResource];
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return v19;

label_0x2cfd5c: ;
    return (DYVal)DYVal();
}

// [0x2cfdac..0x2cfdb0]
DYVal hook_or_fn_0x2cfdac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg0[0x20], arg2, v8[0x10]);
}

// [0x2cfdb0..0x2cff9c] // Refs: UTType
DYVal hook_or_fn_0x2cfdb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x18, local_0x40, local_0x80;
    DYVal stack_chk_guard, v8;
    if (!arg0[0x20]) goto label_0x2cfedc;
    r1 = [arg0[0x20] registeredTypeIdentifiers];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r2) goto label_0x2cff04;

label_0x2cfe2c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2cfe3c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x2cfe3c: ;
    r4 = [UTType typeWithIdentifier:v8[0]];
    r5 = [(id)r4 conformsToType:(*UTTypeGIF)];
    if ((r5 & 1)) goto label_0x2cfec4;
    r6 = [(id)r4 conformsToType:(*UTTypePNG)];
    if ((r6 & 1)) goto label_0x2cfec4;
    r7 = [@"public.image" isEqual:@"public.image"];
    if (!r7) goto label_0x2cfea0;
    r8 = [(id)r4 conformsToType:@"public.image"];
    if (!r8) goto label_0x2cfea0;
    if ((0 + 1) < r2) goto label_0x2cfe30;
    r9 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r9) goto label_0x2cfe2c;
    goto label_0x2cff0c;
    goto label_0x2cff0c;

label_0x2cfedc: ;
    if ((*stack_chk_guard) != v8) goto label_0x2cff98;
    return ((0 + 1)[0x28][0x10])((0 + 1)[0x28], 0, 0, (0 + 1)[0x28][0x10]);

label_0x2cff04: ;
    r10 = [(0 + 1)[0x20] hasItemConformingToTypeIdentifier:@"public.image"];
    if (!(r10 & 1)) goto label_0x2cff6c;
    r11 = [(id)r1 loadFileRepresentationForTypeIdentifier:@"public.image" completionHandler:&local_0x18];
    goto label_0x2cff84;

label_0x2cff6c: ;
    r12 = ((0 + 1)[0x28][0x10])((0 + 1)[0x28], 0, @"请选择可读取的图片");
    if ((*stack_chk_guard) != (0 + 1)[0x28][0x10]) goto label_0x2cff98;
    return @"public.image";

label_0x2cff98: ;

label_0x2cfe30: ;
label_0x2cfea0: ;
label_0x2cfec4: ;
label_0x2cff0c: ;
label_0x2cff84: ;
    return (DYVal)DYVal();
}

// [0x2cff9c..0x2d005c]
DYVal hook_or_fn_0x2cff9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x38;
    r1 = [(id)arg2 localizedDescription];
    if (!arg2) goto label_0x2cffd8;
    goto label_0x2d0004;

label_0x2cffd8: ;
    r2 = hook_or_fn_0x2d10b0(arg1, &local_0x38);
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0);
    return arg1;

label_0x2d0004: ;
    return (DYVal)DYVal();
}

// [0x2d005c..0x2d0060]
DYVal hook_or_fn_0x2d005c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg0[0x20], arg2, v8[0x10]);
}

// [0x2d0060..0x2d0078] // GlobalBlock struct @ 0x745c50
DYVal __global_block_invoke_0x2d0060(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88e6e0 = @[@{@"icon": @"eye.slash", @"key": @"liveTools.identityPosition", @"name": @"直播身份"}, @{@"icon": @"chart.bar", @"key": @"liveAnalysis.entryPosition", @"name": @"直播数据"}, @{@"icon": @"envelope", @"key": @"redEnvelope.entryPosition", @"name": @"红包助手"}, @{@"icon": @"bag", @"key": @"lucky.entry", @"name": @"福袋助手"}, @{@"icon": @"gift.fill", @"key": @"superLucky.entryPosition", @"name": @"超级福袋"}, @{@"icon": @"text.bubble", @"key": @"liveTools.schedulerPosition", @"name": @"定时弹幕"}, @{@"icon": @"square.grid.2x2.fill", @"key": @"liveEntries.collectionPosition", @"name": @"合并入口"}, @{@"icon": @"clock.fill", @"key": @"liveInfo.duration", @"name": @"收纳菜单 · 开播时长"}, @{@"icon": @"person.crop.circle.badge.checkmark", @"key": @"liveTools.cardIdentity", @"name": @"收纳菜单 · 卡片身份"}];
    return g_data_0x88e6e0;
}

// [0x2d02a8..0x2d032c]
DYVal hook_or_fn_0x2d02a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x2ac118(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2d02ec;
    r2 = hook_or_fn_0x2abd80(arg0, arg2, arg2, arg3);
    return (g_data_0x88e6f8)(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x2abff4(arg0, arg1, arg2, arg3);
    if (!0) goto label_0x2d02f8;
    r4 = DY_SDK_CALL(objc_exception_rethrow, r3, arg1, arg2, arg3);

label_0x2d02ec: ;
    return (g_data_0x88e6f8)(arg0, 0, arg2);

label_0x2d02f8: ;
    return arg2;
    goto label_0x2d0314;
    if (!0) goto label_0x2d0318;

label_0x2d0314: ;
    r5 = DY_SDK_CALL(objc_end_catch);
    r6 = __Unwind_Resume(arg2);
    r7 = hook_or_fn_0x53d99c(r6);
    r8 = DY_SDK_CALL(objc_begin_catch, r7);
    goto label_0x2d02dc;

label_0x2d02dc: ;
label_0x2d0318: ;
    return (DYVal)DYVal();
}

// [0x2d032c..0x2d03b0]
DYVal hook_or_fn_0x2d032c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x2ac118(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2d0360;
    r2 = hook_or_fn_0x2abe58(arg0, 0, arg2, arg3);
    return (g_data_0x88e700)(arg0, arg1, arg2, arg3);
    goto label_0x2d037c;

label_0x2d0360: ;
    return (g_data_0x88e700)(arg0, 0, g_data_0x88e700);
    r3 = DY_SDK_CALL(objc_begin_catch, arg0, 0, g_data_0x88e700);
    r4 = hook_or_fn_0x2abff4(arg0, 0, g_data_0x88e700);
    if (1) goto label_0x2d038c;
    return r4;

label_0x2d038c: ;
    r5 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x2d03a4;
    if (!1) goto label_0x2d03a8;

label_0x2d03a4: ;
    r6 = DY_SDK_CALL(objc_end_catch);
    r7 = __Unwind_Resume(r5);
    r8 = hook_or_fn_0x53d99c(r7);

label_0x2d037c: ;
label_0x2d03a8: ;
    return (DYVal)DYVal();
}

// [0x2d03b0..0x2d04b0] // Refs: NSThread
DYVal hook_or_fn_0x2d03b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = hook_or_fn_0x2ac118(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2d049c;
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x2d0498;
    r3 = [(id)arg0 contentLabel];
    r4 = hook_or_fn_0x2ab380(arg0, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(objc_setAssociatedObject, r3, 0x88be68, 0, 1);
    r6 = hook_or_fn_0x2ab30c(arg0, 0x88be68, 0, 1);
    r7 = [(id)r6 diggNumLabel];
    r8 = DY_SDK_CALL(objc_setAssociatedObject, r7, 0x88be68, 0, 1);
    r9 = hook_or_fn_0x2ab30c(arg0, 0x88be68, 0, 1);
    r10 = [(id)r9 diggImageView];
    r11 = DY_SDK_CALL(objc_setAssociatedObject, r10, 0x88be69, 0, 1);
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be67, 0, 1);
    r13 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be66, 0, 1);
    r14 = hook_or_fn_0x2abf74(r13, 0x88be66, 0, 1);
    r15 = [(id)r14 removeObject:arg0];

label_0x2d049c: ;
    return (g_data_0x88e708)(arg0, arg1, g_data_0x88e708);

label_0x2d0498: ;
    return (DYVal)DYVal();
}

// [0x2d04b0..0x2d052c] // Refs: NSThread
DYVal hook_or_fn_0x2d04b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = (g_data_0x88e710)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2ac118(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x2d0524;
    r3 = [NSThread isMainThread];
    if (!r3) goto label_0x2d0518;
    r4 = hook_or_fn_0x2abf74(r3, arg1, arg2, arg3);
    r5 = [(id)r4 addObject:arg0];
    r6 = [(id)arg0 window];
    if (!r6) goto label_0x2d0518;
    r7 = hook_or_fn_0x2aa710(arg0, 0, arg0, arg3);

label_0x2d0518: ;
    return arg0;

label_0x2d0524: ;
    return v0;
}

#pragma mark - @implementation DY778EntryIconPicker

@implementation DY778EntryIconPicker

// [0x2cfb78..0x2cfc24]
- (void)picker:(id)picker didFinishPicking:(id)didFinishPicking {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = [self completion];
    r2 = [self setCompletion:0];
    if (!r1) goto label_0x2cfc10;
    r3 = didFinishPicking.firstObject;
    r4 = [(id)r3 itemProvider];
    r5 = [picker dismissViewControllerAnimated:1 completion:&local_0x0];
    return;

label_0x2cfc10: ;
    return;
}

// [0x2cfc24..0x2cfc60]
- (void)documentPickerWasCancelled:(id)documentPickerWasCancelled {
    DYVal r1, r2;
    r1 = [self completion];
    r2 = [self setCompletion:0];
    if (!r1) goto label_0x2cfc54;
    (r1[0x10])(r1, 0, 0);
    return;

label_0x2cfc54: ;
    return;
}

// [0x2cfc60..0x2cfd00]
- (void)documentPicker:(id)documentPicker didPickDocumentsAtURLs:(id)didPickDocumentsAtURLs {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = [self completion];
    r2 = [self setCompletion:0];
    if (!r1) goto label_0x2cfcf0;
    r3 = didPickDocumentsAtURLs.firstObject;
    r4 = DY_SDK_CALL(dispatch_get_global_queue, 17, 0, 0, didPickDocumentsAtURLs);
    r5 = DY_SDK_CALL(dispatch_async, r4, &local_0x0, 0, didPickDocumentsAtURLs);
    return;

label_0x2cfcf0: ;
    return;
}

// [0x2cfd00..0x2cfd04]
- (id /* block */)completion {
    return self->_completion;
}

// [0x2cfd04..0x2cfd08]
- (void)setCompletion:(id /* block */)completion {
    self->_completion = completion;
    return;
}

// [0x2cfd08..0x2cfd0c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
