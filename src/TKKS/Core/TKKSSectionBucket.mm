// ============================================================================
//  TKKSSectionBucket.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSSectionBucket : NSObject
//  Layout    : Binary Class @ 0x880840 | Instance Size: 64 bytes
//  Members   : 8 ivars, 8 properties, 17 methods, 6 helper/hook funcs
//  Class Refs: NSString, TKKSConfigPresetStore
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x04b008..0x04b070] // Refs: NSString
DYVal hook_or_fn_0x04b008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x20], @selector(presets));
    r2 = DYMsg(r1, @selector(count));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"方案 %lu");
    r4 = DYMsg(arg1, @selector(setPlaceholder:), r3);
    return r1;
}

// [0x04b070..0x04b0f8] // Refs: TKKSConfigPresetStore
DYVal hook_or_fn_0x04b070(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("TKKSConfigPresetStore"), @selector(shared));
    r2 = DYMsg(arg0[0x20], @selector(textFields));
    r3 = DYMsg(r2, @selector(firstObject));
    r4 = DYMsg(r3, @selector(text));
    r5 = DYMsg(r1, @selector(saveCurrentAsNewPresetNamed:), ((r4 == 0) ? DYVal(@"" ) : DYVal(r4)));
    return r1;
}

// [0x04b0f8..0x04b16c] // Refs: TKKSConfigPresetStore
DYVal hook_or_fn_0x04b0f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("TKKSConfigPresetStore"), @selector(shared));
    r2 = DYMsg(r1, @selector(allPresets));
    r3 = DYMsg(*(arg0 + 0x20), @selector(setPresets:), r2);
    r4 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r5 = DYMsg(r4, @selector(reloadData));
    return *(arg0 + 0x20);
}

// [0x04b16c..0x04b1c0] // Refs: NSString
DYVal hook_or_fn_0x04b16c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(count));
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"方案 %lu");
    r3 = DYMsg(arg1, @selector(setPlaceholder:), r2);
    return r2;
}

// [0x04b1c0..0x04b230]
DYVal hook_or_fn_0x04b1c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v19;
    r1 = DYMsg(arg0, @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(v19, @selector(saveCurrentAsNewPresetNamed:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)));
    return r1;
}

// [0x04b230..0x04b258] // GlobalBlock struct @ 0x73a0a8 | Refs: TKKSConfigPresetStore
DYVal __global_block_invoke_0x04b230(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSConfigPresetStore"), @selector(alloc)), @selector(init));
    g_data_0x88cf28 = r1;
    return g_data_0x88cf28;
}

#pragma mark - @implementation TKKSSectionBucket

@implementation TKKSSectionBucket

// [0x04b258..0x04b25c]
- (NSInteger)type {
    return self->_type;
}

// [0x04b25c..0x04b260]
- (void)setType:(NSInteger)type {
    self->_type = type;
    return;
}

// [0x04b260..0x04b264]
- (id)sectionId {
    return self->_sectionId;
}

// [0x04b264..0x04b268]
- (void)setSectionId:(id)sectionId {
    self->_sectionId = sectionId;
    return;
}

// [0x04b268..0x04b26c]
- (id)title {
    return self->_title;
}

// [0x04b26c..0x04b270]
- (void)setTitle:(id)title {
    self->_title = title;
    return;
}

// [0x04b270..0x04b274]
- (id)symbolName {
    return self->_symbolName;
}

// [0x04b274..0x04b278]
- (void)setSymbolName:(id)symbolName {
    self->_symbolName = symbolName;
    return;
}

// [0x04b278..0x04b27c]
- (BOOL)expanded {
    return self->_expanded;
}

// [0x04b27c..0x04b280]
- (void)setExpanded:(BOOL)expanded {
    self->_expanded = expanded;
    return;
}

// [0x04b280..0x04b284]
- (NSInteger)totalUnreadCount {
    return self->_totalUnreadCount;
}

// [0x04b284..0x04b288]
- (void)setTotalUnreadCount:(NSInteger)totalUnreadCount {
    self->_totalUnreadCount = totalUnreadCount;
    return;
}

// [0x04b288..0x04b28c]
- (BOOL)hasMutedUnreadDot {
    return self->_hasMutedUnreadDot;
}

// [0x04b28c..0x04b290]
- (void)setHasMutedUnreadDot:(BOOL)hasMutedUnreadDot {
    self->_hasMutedUnreadDot = hasMutedUnreadDot;
    return;
}

// [0x04b290..0x04b294]
- (id)items {
    return self->_items;
}

// [0x04b294..0x04b2b0]
- (void)setItems:(id)items {
    self->_items = items;
    return;
}


@end
