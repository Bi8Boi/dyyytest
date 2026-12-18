// ============================================================================
//  DICommentSortOrder.mm
//  Subsystem : DI / Comment
//  Hierarchy : DICommentSortOrder : NSObject
//  Layout    : Binary Class @ 0x881e98 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 8 methods, 1 helper/hook funcs
//  Class Refs: NSMutableDictionary, NSNumber
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x14bdc4..0x14be28]
DYVal hook_or_fn_0x14bdc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(photoDeck));
    r2 = DYMsg(arg0[0x20], @selector(photoIdx));
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), r2);
    r4 = DYMsg(arg0[0x20], @selector(photoThumbView));
    r5 = DYMsg(r4, @selector(setImage:), r3);
    return r1;
}

#pragma mark - @implementation DICommentSortOrder

@implementation DICommentSortOrder

// [0x14be28..0x14be80]
- (id)init {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DICommentSortOrder")), @selector(init));
    if (!r1) goto label_0x14be74;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *(r1 + 0x8) = r2;
    *(r1 + 0x10) = 0;

label_0x14be74: ;
    return r1;
}

// [0x14be80..0x14bf3c]
- (NSUInteger)orderForKey:(id)orderForKey {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(orderForKey, @selector(length));
    if (!r1) goto label_0x14bed4;
    r2 = DYMsg(self, @selector(indexByKey));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), orderForKey);
    if (!r3) goto label_0x14bedc;
    r4 = DYMsg(r3, @selector(unsignedIntegerValue));
    goto label_0x14bf28;

label_0x14bed4: ;
    goto label_0x14bf2c;

label_0x14bedc: ;
    r5 = DYMsg(self, @selector(nextIndex));
    r6 = DYMsg(self, @selector(setNextIndex:), (r5 + 1));
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r5);
    r8 = DYMsg(self, @selector(indexByKey));
    r9 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), r7, orderForKey);
    return r5;

label_0x14bf28: ;
label_0x14bf2c: ;
    return (NSUInteger)DYVal();
}

// [0x14bf3c..0x14bf70]
- (void)reset {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(indexByKey));
    r2 = DYMsg(r1, @selector(removeAllObjects));
    DYMsg(self, @selector(setNextIndex:), 0);
    return;
}

// [0x14bf70..0x14bf74]
- (id)indexByKey {
    return self->_indexByKey;
}

// [0x14bf74..0x14bf90]
- (void)setIndexByKey:(id)indexByKey {
    self->_indexByKey = indexByKey;
    return;
}

// [0x14bf90..0x14bf94]
- (NSUInteger)nextIndex {
    return self->_nextIndex;
}

// [0x14bf94..0x14bf98]
- (void)setNextIndex:(NSUInteger)nextIndex {
    self->_nextIndex = nextIndex;
    return;
}


@end
