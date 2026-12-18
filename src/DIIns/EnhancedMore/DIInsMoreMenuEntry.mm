// ============================================================================
//  DIInsMoreMenuEntry.mm
//  Subsystem : DIIns / EnhancedMore
//  Hierarchy : DIInsMoreMenuEntry : NSObject
//  Layout    : Binary Class @ 0x8885e0 | Instance Size: 88 bytes
//  Members   : 12 ivars, 12 properties, 25 methods, 1 helper/hook funcs
//  Class Refs: UIApplication
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x433280..0x4332e8] // Refs: UIApplication
DYVal hook_or_fn_0x433280(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (*(arg0 + 0x28)) goto label_0x4332c8;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 keyWindow];
    r3 = hook_or_fn_0x432468(arg0[0x20], r2, arg2, arg3);
    if (*(arg0 + 0x28)) goto label_0x4332dc;

label_0x4332dc: ;
    return *(arg0 + 0x28);

label_0x4332c8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsMoreMenuEntry

@implementation DIInsMoreMenuEntry

// [0x4332e8..0x4332ec]
- (id)title {
    return self->_title;
}

// [0x4332ec..0x4332f0]
- (void)setTitle:(id)title {
    self->_title = title;
    return;
}

// [0x4332f0..0x4332f4]
- (id)iconKind {
    return self->_iconKind;
}

// [0x4332f4..0x4332f8]
- (void)setIconKind:(id)iconKind {
    self->_iconKind = iconKind;
    return;
}

// [0x4332f8..0x4332fc]
- (BOOL)destructive {
    return self->_destructive;
}

// [0x4332fc..0x433300]
- (void)setDestructive:(BOOL)destructive {
    self->_destructive = destructive;
    return;
}

// [0x433300..0x433304]
- (BOOL)isSwitch {
    return self->_isSwitch;
}

// [0x433304..0x433308]
- (void)setIsSwitch:(BOOL)isSwitch {
    self->_isSwitch = isSwitch;
    return;
}

// [0x433308..0x43330c]
- (BOOL)switchOn {
    return self->_switchOn;
}

// [0x43330c..0x433310]
- (void)setSwitchOn:(BOOL)switchOn {
    self->_switchOn = switchOn;
    return;
}

// [0x433310..0x433314]
- (NSInteger)sortBucket {
    return self->_sortBucket;
}

// [0x433314..0x433318]
- (void)setSortBucket:(NSInteger)sortBucket {
    self->_sortBucket = sortBucket;
    return;
}

// [0x433318..0x43332c]
- (id)containerCell {
    return self->_containerCell;
}

// [0x43332c..0x433330]
- (void)setContainerCell:(id)containerCell {
    self->_containerCell = containerCell;
    return;
}

// [0x433330..0x433344]
- (id)innerCV {
    return self->_innerCV;
}

// [0x433344..0x433348]
- (void)setInnerCV:(id)innerCV {
    self->_innerCV = innerCV;
    return;
}

// [0x433348..0x43334c]
- (id)indexPath {
    return self->_indexPath;
}

// [0x43334c..0x433368]
- (void)setIndexPath:(id)indexPath {
    self->_indexPath = indexPath;
    return;
}

// [0x433368..0x43337c]
- (id)nativeCell {
    return self->_nativeCell;
}

// [0x43337c..0x433380]
- (void)setNativeCell:(id)nativeCell {
    self->_nativeCell = nativeCell;
    return;
}

// [0x433380..0x433394]
- (id)rawModel {
    return self->_rawModel;
}

// [0x433394..0x433398]
- (void)setRawModel:(id)rawModel {
    self->_rawModel = rawModel;
    return;
}

// [0x433398..0x43339c]
- (id /* block */)customAction {
    return self->_customAction;
}

// [0x43339c..0x4333a0]
- (void)setCustomAction:(id /* block */)customAction {
    self->_customAction = customAction;
    return;
}

// [0x4333a0..0x4333d4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
