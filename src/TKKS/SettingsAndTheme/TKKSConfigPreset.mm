// ============================================================================
//  TKKSConfigPreset.mm
//  Subsystem : TKKS / SettingsAndTheme
//  Hierarchy : TKKSConfigPreset : NSObject
//  Layout    : Binary Class @ 0x880778 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 11 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation TKKSConfigPreset

@implementation TKKSConfigPreset

// [0x0489d4..0x0489d8]
- (id)presetId {
    return self->_presetId;
}

// [0x0489d8..0x0489dc]
- (void)setPresetId:(id)presetId {
    self->_presetId = presetId;
    return;
}

// [0x0489dc..0x0489e0]
- (id)name {
    return self->_name;
}

// [0x0489e0..0x0489e4]
- (void)setName:(id)name {
    self->_name = name;
    return;
}

// [0x0489e4..0x0489e8]
- (id)summary {
    return self->_summary;
}

// [0x0489e8..0x0489ec]
- (void)setSummary:(id)summary {
    self->_summary = summary;
    return;
}

// [0x0489ec..0x0489f0]
- (double)updatedAt {
    return self->_updatedAt;
}

// [0x0489f0..0x0489f4]
- (void)setUpdatedAt:(double)updatedAt {
    self->_updatedAt = updatedAt;
    return;
}

// [0x0489f4..0x0489f8]
- (id)snapshot {
    return self->_snapshot;
}

// [0x0489f8..0x0489fc]
- (void)setSnapshot:(id)snapshot {
    self->_snapshot = snapshot;
    return;
}

// [0x0489fc..0x048a20]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
