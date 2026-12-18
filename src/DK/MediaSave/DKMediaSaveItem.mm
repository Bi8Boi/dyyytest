// ============================================================================
//  DKMediaSaveItem.mm
//  Subsystem : DK / MediaSave
//  Hierarchy : DKMediaSaveItem : NSObject
//  Layout    : Binary Class @ 0x889d50 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 12 methods, 4 helper/hook funcs
//  Class Refs: NSMethodSignature, UIViewController
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4e50c4..0x4e5190] // Refs: NSMethodSignature
DYVal hook_or_fn_0x4e50c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x4e5178;
    r1 = DY_SDK_CALL(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!arg2) goto label_0x4e517c;
    if (!r1) goto label_0x4e517c;
    if (!(*arg2)) goto label_0x4e5178;
    r2 = DY_SDK_CALL(method_getTypeEncoding, r1, arg1, arg2, arg3);
    r3 = [NSMethodSignature signatureWithObjCTypes:r2];
    r4 = [(id)r3 numberOfArguments];
    r5 = DY_SDK_CALL(strlen, arg2, arg1, r2, arg3);
    if (r4 != (r5 + 1)) goto label_0x4e516c;
    r6 = [(id)r3 methodReturnType];
    r7 = hook_or_fn_0x4e5190(r6, arg1, r2, arg3);
    if (r4 != (r5 + 1)) goto label_0x4e516c;

label_0x4e5144: ;
    if (!arg2[1]) goto label_0x4e5188;
    r8 = [(id)r3 getArgumentTypeAtIndex:(1 + 1)];
    r9 = hook_or_fn_0x4e5190(r8, (1 + 1));
    if (r4 == (r5 + 1)) goto label_0x4e5144;

label_0x4e516c: ;
    goto label_0x4e517c;

label_0x4e5178: ;

label_0x4e517c: ;
    return 0;

label_0x4e5188: ;
    goto label_0x4e5170;

label_0x4e5170: ;
    return (DYVal)DYVal();
}

// [0x4e5190..0x4e51d4]
DYVal hook_or_fn_0x4e5190(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;

label_0x4e51a4: ;
    if (!(*arg0)) goto label_0x4e51c4;
    r1 = DY_SDK_CALL(memchr, "rnNoORV", (*arg0), 8);
    if (r1) goto label_0x4e51a4;
    goto label_0x4e51c8;

label_0x4e51c4: ;

label_0x4e51c8: ;
    return v0;
}

// [0x4e51d4..0x4e522c]
DYVal hook_or_fn_0x4e51d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x4e5214;
    r2 = [(id)arg0 class];
    r3 = DY_SDK_CALL(NSStringFromClass, r2, arg1, arg2, arg3);
    r4 = [(id)r3 hasPrefix:arg1];
    goto label_0x4e5218;

label_0x4e5214: ;
    return 0;

label_0x4e5218: ;
    return (DYVal)DYVal();
}

// [0x4e522c..0x4e52b0] // Refs: UIViewController
DYVal hook_or_fn_0x4e522c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x4e5298;

label_0x4e5258: ;
    r1 = [UIViewController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1);
    if (!(r2 & 1)) goto label_0x4e5274;
    r3 = hook_or_fn_0x4e51d4(arg0, arg1);
    if (r3) goto label_0x4e5294;

label_0x4e5274: ;
    r4 = [(id)arg0 nextResponder];
    if (!r4) goto label_0x4e5298;
    goto label_0x4e5258;
    return r4;

label_0x4e5294: ;
label_0x4e5298: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKMediaSaveItem

@implementation DKMediaSaveItem

// [0x4e5024..0x4e5078]
+ (id)itemWithKind:(NSInteger)kind primary:(id)primary {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self new];
    r2 = [(id)r1 setKind:kind];
    r3 = [(id)r1 setPrimary:((primary == 0) ? NSArray0__struct : primary)];
    r4 = [(id)r1 setPaired:NSArray0__struct];
    r5 = [(id)r1 setMusic:NSArray0__struct];
    return r1;
}

// [0x4e5078..0x4e507c]
- (NSInteger)kind {
    return self->_kind;
}

// [0x4e507c..0x4e5080]
- (void)setKind:(NSInteger)kind {
    self->_kind = kind;
    return;
}

// [0x4e5080..0x4e5084]
- (id)primary {
    return self->_primary;
}

// [0x4e5084..0x4e5088]
- (void)setPrimary:(id)primary {
    self->_primary = primary;
    return;
}

// [0x4e5088..0x4e508c]
- (id)paired {
    return self->_paired;
}

// [0x4e508c..0x4e5090]
- (void)setPaired:(id)paired {
    self->_paired = paired;
    return;
}

// [0x4e5090..0x4e5094]
- (id)music {
    return self->_music;
}

// [0x4e5094..0x4e5098]
- (void)setMusic:(id)music {
    self->_music = music;
    return;
}

// [0x4e5098..0x4e509c]
- (id)suggestedName {
    return self->_suggestedName;
}

// [0x4e509c..0x4e50a0]
- (void)setSuggestedName:(id)suggestedName {
    self->_suggestedName = suggestedName;
    return;
}

// [0x4e50a0..0x4e50c4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
