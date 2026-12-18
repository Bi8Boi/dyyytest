// ============================================================================
//  DIDYskinImagePickerHelper.mm
//  Subsystem : TKKS / Core
//  Hierarchy : DIDYskinImagePickerHelper : NSObject <UIImagePickerControllerDelegate, UINavigationControllerDelegate, PHPickerViewControllerDelegate>
//  Layout    : Binary Class @ 0x8808e0 | Instance Size: 16 bytes
//  Members   : 1 ivars, 5 properties, 6 methods, 5 helper/hook funcs
//  Class Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat, UIImage
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x04e278..0x04e2cc]
DYVal hook_or_fn_0x04e278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(g_data_0x88cf58, @selector(addObject:), arg0[0x20]);
    r2 = DYMsg(g_data_0x88cf58, @selector(count));
    if (r2 < 0x1f5) goto label_0x04e2c4;
    r3 = DYMsg(g_data_0x88cf58, @selector(count));
    return DYMsg(g_data_0x88cf58, @selector(removeObjectsInRange:), 0);

label_0x04e2c4: ;
    return v0;
}

// [0x04e508..0x04e50c] // GlobalBlock struct @ 0x73a158
DYVal __global_block_invoke_0x04e508(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88b938 = 0;
    return g_data_0x88b938;
}

// [0x04e50c..0x04e594]
DYVal hook_or_fn_0x04e50c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal v0;
    g_data_0x88b938 = 0;
    if (!arg0[0x28]) goto label_0x04e58c;
    r1 = DYCallSDK(dispatch_get_global_queue, 0, 0, arg2, arg3);
    r2 = DYCallSDK(dispatch_async, r1, &local_0x0, arg2, arg3);

label_0x04e58c: ;
    return v0;
}

// [0x04e594..0x04e5f0]
DYVal hook_or_fn_0x04e594(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = hook_or_fn_0x04e5f0(arg0[0x20], arg1, arg2, arg3);
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return r1;
}

// [0x04e5f0..0x04e6d4] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x04e5f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    double d2 = 0.0;
    if (!arg0) goto label_0x04e6b4;
    r1 = DYMsg(arg0, @selector(size));
    if (d2 <= 1600) goto label_0x04e6bc;
    if (d2 <= 0.0) goto label_0x04e6bc;
    r2 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(defaultFormat));
    r3 = DYMsg(r2, @selector(setScale:), arg2);
    r4 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r2, arg3);
    r5 = DYMsg(r4, @selector(imageWithActions:), &local_0x8);
    goto label_0x04e6c4;

label_0x04e6b4: ;
    goto label_0x04e6c4;
    return arg0;

label_0x04e6bc: ;
label_0x04e6c4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIDYskinImagePickerHelper

@implementation DIDYskinImagePickerHelper

// [0x04e2cc..0x04e41c]
- (void)picker:(id)picker didFinishPicking:(id)didFinishPicking {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(handler));
    r2 = DYMsg(didFinishPicking, @selector(firstObject));
    r3 = DYMsg(picker, @selector(dismissViewControllerAnimated:completion:), 1, __global_block_0x04e81c);
    if (!r2) goto label_0x04e40c;
    if (!r1) goto label_0x04e40c;
    r4 = DYMsg(r2, @selector(itemProvider));
    r5 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r6 = DYMsg(r4, @selector(canLoadObjectOfClass:), r5);
    if (!r6) goto label_0x04e3a8;
    r7 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r8 = DYMsg(r4, @selector(loadObjectOfClass:completionHandler:), r7, &local_0x28);
    goto label_0x04e404;

label_0x04e3a8: ;
    r9 = DYMsg(r4, @selector(hasItemConformingToTypeIdentifier:), @"public.image");
    if (!r9) goto label_0x04e408;
    r10 = DYMsg(r4, @selector(loadDataRepresentationForTypeIdentifier:completionHandler:), @"public.image", &local_0x0);

label_0x04e404: ;
    return;

label_0x04e408: ;
label_0x04e40c: ;
    return;
}

// [0x04e41c..0x04e4e8]
- (void)imagePickerController:(id)imagePickerController didFinishPickingMediaWithInfo:(id)didFinishPickingMediaWithInfo {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(didFinishPickingMediaWithInfo, @selector(objectForKeyedSubscript:), DYVal(UIImagePickerControllerEditedImage));
    if (!r1) goto label_0x04e46c;
    goto label_0x04e484;
    r2 = DYMsg(didFinishPickingMediaWithInfo, @selector(objectForKeyedSubscript:), DYVal(UIImagePickerControllerOriginalImage));
    r3 = DYMsg(self, @selector(handler));
    r4 = DYMsg(imagePickerController, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x0);
    return;

label_0x04e46c: ;
label_0x04e484: ;
    return;
}

// [0x04e4e8..0x04e4fc]
- (void)imagePickerControllerDidCancel:(id)imagePickerControllerDidCancel {
    DYMsg(imagePickerControllerDidCancel, @selector(dismissViewControllerAnimated:completion:), 1, __global_block_0x04e508);
    return;
}

// [0x04e4fc..0x04e500]
- (id /* block */)handler {
    return self->_handler;
}

// [0x04e500..0x04e504]
- (void)setHandler:(id /* block */)handler {
    self->_handler = handler;
    return;
}


@end
