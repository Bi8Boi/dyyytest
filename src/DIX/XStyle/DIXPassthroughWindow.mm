// ============================================================================
//  DIXPassthroughWindow.mm
//  Subsystem : DIX / XStyle
//  Hierarchy : DIXPassthroughWindow : UIWindow
//  Layout    : Binary Class @ 0x889008 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 5 methods, 7 helper/hook funcs
//  Class Refs: NSData, NSFileManager, NSString, NSURL, NSUUID
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4a4b78..0x4a4bc8]
DYVal hook_or_fn_0x4a4b78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2;
    r1 = DYMsg(arg0[0x20], @selector(length));
    if (r1 < 17) goto label_0x4a4ba8;
    r2 = hook_or_fn_0x4872b4(r1, arg1, arg2, arg3);
    if (!arg0[0x30]) goto label_0x4a4bc0;
    goto label_0x4a4bb8;

label_0x4a4ba8: ;
    if (!arg0[0x30]) goto label_0x4a4bc0;

label_0x4a4bb8: ;
    return (v2)();

label_0x4a4bc0: ;
    return v0;
}

// [0x4a4bc8..0x4a4c78] // Refs: NSData
DYVal hook_or_fn_0x4a4bc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(startAccessingSecurityScopedResource));
    r2 = hook_or_fn_0x4a4c78(arg0[0x20], arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4a4c08;
    r3 = hook_or_fn_0x4a4794(arg0[0x20], arg1, arg2, arg3);
    goto label_0x4a4c1c;
    r4 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfURL:), arg0[0x20]);

label_0x4a4c1c: ;
    if (!r1) goto label_0x4a4c2c;
    r5 = DYMsg(arg0[0x20], @selector(stopAccessingSecurityScopedResource));
    r6 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return v0;

label_0x4a4c08: ;
label_0x4a4c2c: ;
    return (DYVal)DYVal();
}

// [0x4a4c78..0x4a4d30]
DYVal hook_or_fn_0x4a4c78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg0, @selector(pathExtension));
    r2 = DYMsg(r1, @selector(lowercaseString));
    r3 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(isEqualToString:), @"mp4");
    if ((r3 & 1)) goto label_0x4a4d08;
    r4 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(isEqualToString:), @"mov");
    if ((r4 & 1)) goto label_0x4a4d08;
    r5 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(isEqualToString:), @"m4v");
    if ((r5 & 1)) goto label_0x4a4d08;
    r6 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(isEqualToString:), @"avi");
    if ((r6 & 1)) goto label_0x4a4d08;
    r7 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(isEqualToString:), @"mkv");
    if (!(r7 & 1)) goto label_0x4a4d1c;

label_0x4a4d08: ;
    return 1;

label_0x4a4d1c: ;
    r8 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(isEqualToString:), @"webm");
    goto label_0x4a4d0c;

label_0x4a4d0c: ;
    return (DYVal)DYVal();
}

// [0x4a4d30..0x4a4d80]
DYVal hook_or_fn_0x4a4d30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2;
    r1 = DYMsg(arg0[0x20], @selector(length));
    if (r1 < 17) goto label_0x4a4d60;
    r2 = hook_or_fn_0x4872b4(r1, arg1, arg2, arg3);
    if (!arg0[0x30]) goto label_0x4a4d78;
    goto label_0x4a4d70;

label_0x4a4d60: ;
    if (!arg0[0x30]) goto label_0x4a4d78;

label_0x4a4d70: ;
    return (v2)();

label_0x4a4d78: ;
    return v0;
}

// [0x4a4d80..0x4a4fa0] // Refs: NSData, NSFileManager, NSString, NSURL
DYVal hook_or_fn_0x4a4d80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x20, local_0x58;
    DYVal v30;
    if (!arg1) goto label_0x4a4de8;
    if (arg2) goto label_0x4a4de8;
    if ((arg0[0x30] & 1)) goto label_0x4a4db8;
    r1 = hook_or_fn_0x4a4c78(arg1, arg1, arg2, v30);
    if (!r1) goto label_0x4a4f2c;

label_0x4a4db8: ;
    r2 = DYMsg(arg1, @selector(pathExtension));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x4a4e1c;
    r4 = DYMsg(arg1, @selector(pathExtension));
    goto label_0x4a4e24;
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x58);
    goto label_0x4a4f8c;

label_0x4a4e1c: ;

label_0x4a4e24: ;
    r6 = DYCallSDK(NSTemporaryDirectory, arg0[0x28]);
    r7 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r8 = DYMsg(r7, @selector(UUIDString));
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"dix_icon_%@.%@");
    r10 = DYMsg(r6, @selector(stringByAppendingPathComponent:), r9);
    r11 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r10);
    r12 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r13 = DYMsg(r12, @selector(copyItemAtURL:toURL:error:), arg1, r11, 0);
    r14 = hook_or_fn_0x4a4794(r11, arg1, r11);
    r15 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r16 = DYMsg(r15, @selector(removeItemAtURL:error:), r11, 0);
    goto label_0x4a4f44;
    r17 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfURL:), arg1);
    r18 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x20, arg1, 0);
    return arg1;

label_0x4a4de8: ;
label_0x4a4f2c: ;
label_0x4a4f44: ;
label_0x4a4f8c: ;
    return (DYVal)DYVal();
}

// [0x4a4fa0..0x4a4fb8]
DYVal hook_or_fn_0x4a4fa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x4a4fb4;
    return (arg0[0x20][0x10])(arg0[0x20], 0, arg0[0x20][0x10], arg3);

label_0x4a4fb4: ;
    return v0;
}

// [0x4a4fb8..0x4a5008]
DYVal hook_or_fn_0x4a4fb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2;
    r1 = DYMsg(arg0[0x20], @selector(length));
    if (r1 < 17) goto label_0x4a4fe8;
    r2 = hook_or_fn_0x4872b4(r1, arg1, arg2, arg3);
    if (!arg0[0x30]) goto label_0x4a5000;
    goto label_0x4a4ff8;

label_0x4a4fe8: ;
    if (!arg0[0x30]) goto label_0x4a5000;

label_0x4a4ff8: ;
    return (v2)();

label_0x4a5000: ;
    return v0;
}

#pragma mark - @implementation DIXPassthroughWindow

@implementation DIXPassthroughWindow

// [0x4a5008..0x4a500c]
- (BOOL)canBecomeKeyWindow {
    return 0;
}

// [0x4a500c..0x4a50a8]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(interactiveCardView));
    if (!r1) goto label_0x4a5090;
    r2 = DYMsg(r1, @selector(isHidden));
    if ((r2 & 1)) goto label_0x4a5090;
    r3 = DYMsg(r1, @selector(alpha));
    if (hitTest > 0.01) goto label_0x4a5090;
    r4 = DYMsg(r1, @selector(convertPoint:fromView:), self, withEvent);
    r5 = DYMsg(r1, @selector(bounds));
    r6 = DYCallSDK(CGRectContainsPoint, r5, self, withEvent);
    if (!r6) goto label_0x4a5090;
    r7 = DYMsg(r1, @selector(hitTest:withEvent:), hitTest, withEvent);
    goto label_0x4a5094;

label_0x4a5090: ;
    return 0;

label_0x4a5094: ;
    return (id)DYVal();
}

// [0x4a50a8..0x4a50c4]
- (id)interactiveCardView {
    return self->_interactiveCardView;
}

// [0x4a50c4..0x4a50d4]
- (void)setInteractiveCardView:(id)interactiveCardView {
    self->_interactiveCardView = interactiveCardView;
    return;
}


@end
