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
    r1 = [arg0[0x20] photoDeck];
    r2 = [arg0[0x20] photoIdx];
    r3 = [(id)r1 objectAtIndexedSubscript:r2];
    r4 = [arg0[0x20] photoThumbView];
    r5 = [(id)r4 setImage:r3];
    return r1;
}

#pragma mark - @implementation DICommentSortOrder

@implementation DICommentSortOrder

// [0x14be28..0x14be80]
- (id)init {
    DYVal r1, r2;
    r1 = [super init];
    if (!r1) goto label_0x14be74;
    r2 = [NSMutableDictionary dictionary];
    *(r1 + 0x8) = r2;
    *(r1 + 0x10) = 0;

label_0x14be74: ;
    return r1;
}

// [0x14be80..0x14bf3c]
- (NSUInteger)orderForKey:(id)orderForKey {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = orderForKey.length;
    if (!r1) goto label_0x14bed4;
    r2 = [self indexByKey];
    r3 = [(id)r2 objectForKeyedSubscript:orderForKey];
    if (!r3) goto label_0x14bedc;
    r4 = [(id)r3 unsignedIntegerValue];
    goto label_0x14bf28;

label_0x14bed4: ;
    goto label_0x14bf2c;

label_0x14bedc: ;
    r5 = [self nextIndex];
    r6 = [self setNextIndex:(r5 + 1)];
    r7 = [NSNumber numberWithUnsignedInteger:r5];
    r8 = [self indexByKey];
    r9 = [(id)r8 setObject:r7 forKeyedSubscript:orderForKey];
    return r5;

label_0x14bf28: ;
label_0x14bf2c: ;
    return (NSUInteger)DYVal();
}

// [0x14bf3c..0x14bf70]
- (void)reset {
    DYVal r1, r2;
    r1 = [self indexByKey];
    r2 = [(id)r1 removeAllObjects];
    [self setNextIndex:0];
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

// [0x14bf98..0x14bf9c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
