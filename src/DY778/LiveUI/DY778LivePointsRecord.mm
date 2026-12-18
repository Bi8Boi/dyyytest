// ============================================================================
//  DY778LivePointsRecord.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LivePointsRecord : NSObject
//  Layout    : Binary Class @ 0x885f20 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 9 methods, 5 helper/hook funcs
//  Class Refs: NSCharacterSet, NSDictionary, NSNumber, NSString
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2e79d8..0x2e7b10] // Refs: NSCharacterSet
DYVal hook_or_fn_0x2e79d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r9, r10, r11, r12, tmp8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x2e7a2c;
    r2 = [(id)arg0 hasPrefix:((arg1 != 0) ? @"对方PK值" : @"己方PK值")];
    if (!(r2 & 1)) goto label_0x2e7a20;
    goto label_0x2e7af4;
    r3 = [(id)arg0 length];
    if (r3 ls 0x60) goto label_0x2e7a34;

label_0x2e7a2c: ;
    goto label_0x2e7af4;

label_0x2e7a34: ;
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)arg0 componentsSeparatedByCharactersInSet:r4];
    r6 = [(id)r5 componentsJoinedByString:@""];
    r7 = [(id)r6 uppercaseString];
    tmp8 = ((0 != 0) ? @[@"对方PK值", @"对方队伍PK值", @"对方战队PK值", @"对方PK总值"] : @[@"己方PK值", @"己方队伍PK值", @"己方战队PK值", @"己方PK总值", @"我方PK值"]);
    r9 = [(id)tmp8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r9) goto label_0x2e7ae4;

label_0x2e7ab4: ;
    if ((*v8) == g_data_0x7fcb48) goto label_0x2e7ac4;
    r10 = DY_SDK_CALL(objc_enumerationMutation, tmp8);
    r11 = [(id)r7 hasPrefix:(*v8)[0]];
    if ((r11 & 1)) goto label_0x2e7aec;
    if ((0 + 1) < r9) goto label_0x2e7ab8;
    r12 = [(id)tmp8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x2e7ab4;

label_0x2e7ae4: ;
    goto label_0x2e7af0;

label_0x2e7aec: ;
    if ((*stack_chk_guard) != v8) goto label_0x2e7b0c;
    return 1;

label_0x2e7b0c: ;

label_0x2e7a20: ;
label_0x2e7ab8: ;
label_0x2e7ac4: ;
label_0x2e7af0: ;
label_0x2e7af4: ;
    return (DYVal)DYVal();
}

// [0x2e7b10..0x2e7d04] // Refs: NSDictionary
DYVal hook_or_fn_0x2e7b10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v4, v8;
    if (arg2 hi 5) goto label_0x2e7b54;
    if (!(*v4)) goto label_0x2e7b54;
    r1 = [(id)arg3 containsObject:arg0];
    if (!(r1 & 1)) goto label_0x2e7b78;

label_0x2e7b54: ;
    if ((*stack_chk_guard) != v8) goto label_0x2e7d00;
    return 0;

label_0x2e7b78: ;
    *v4 = ((*v4) - 1);
    r2 = [(id)arg3 addObject:arg0];
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(isPKOnGoing), arg0);
    if ((r3 & 1)) goto label_0x2e7c28;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(isMultiPKOnGoing), arg0);
    if ((r4 & 1)) goto label_0x2e7c28;
    r5 = [NSDictionary class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r5, arg0);
    if (!(r6 & 1)) goto label_0x2e7c00;
    r7 = [(id)arg0 objectForKeyedSubscript:@"isPKOnGoing"];
    if (!r7) goto label_0x2e7be0;
    goto label_0x2e7c28;

label_0x2e7be0: ;
    r8 = [(id)arg0 objectForKeyedSubscript:@"isMultiPKOnGoing"];
    if (r8) goto label_0x2e7c28;
    r9 = DY_SDK_CALL(object_getClass, arg0, @"isMultiPKOnGoing");
    r10 = DY_SDK_CALL(NSStringFromClass, r9, @"isMultiPKOnGoing");
    r11 = [(id)r10 containsString:@"HTSLiveRoom"];
    if (!r11) goto label_0x2e7c50;

label_0x2e7c28: ;
    r12 = hook_or_fn_0x2f7764(arg0);
    r13 = [(id)r12 isEqual:arg1];
    if (!r13) goto label_0x2e7c50;
    goto label_0x2e7b58;
    r14 = [@[@"roomModel", @"roomGuarder", @"room", @"currentRoom", @"roomConfig", @"rawRoom", @"rawHTSLiveRoomModel", @"liveRoom", @"liveRoomModel", @"roomInfo", @"roomInfoModel", @"roomData", /* +5 more */] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r14) goto label_0x2e7b54;

label_0x2e7c70: ;
    if ((*v8) == (*v8)) goto label_0x2e7c88;
    r15 = DY_SDK_CALL(objc_enumerationMutation, @[@"roomModel", @"roomGuarder", @"room", @"currentRoom", @"roomConfig", @"rawRoom", @"rawHTSLiveRoomModel", @"liveRoom", @"liveRoomModel", @"roomInfo", @"roomInfoModel", @"roomData", /* +5 more */]);

label_0x2e7c88: ;
    r16 = hook_or_fn_0x2f751c(arg0, v8[0]);
    if (r16 != 0) goto label_0x2e7cb0;
    goto label_0x2e7cdc;

label_0x2e7cb0: ;
    r17 = hook_or_fn_0x2e7b10(r16, arg1, (arg2 + 1), arg3);
    if (r17) goto label_0x2e7b58;
    if ((0 + 1) < r14) goto label_0x2e7c74;
    r18 = [@[@"roomModel", @"roomGuarder", @"room", @"currentRoom", @"roomConfig", @"rawRoom", @"rawHTSLiveRoomModel", @"liveRoom", @"liveRoomModel", @"roomInfo", @"roomInfoModel", @"roomData", /* +5 more */] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r18) goto label_0x2e7c70;
    goto label_0x2e7b54;

label_0x2e7d00: ;

label_0x2e7b58: ;
label_0x2e7c00: ;
label_0x2e7c50: ;
label_0x2e7c74: ;
label_0x2e7cdc: ;
    return (DYVal)DYVal();
}

// [0x2e7d04..0x2e7df8] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x2e7d04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2e7d6c;
    r3 = [(id)arg0 isEqual:0x801cc0];
    if ((r3 & 1)) goto label_0x2e7d4c;
    r4 = [(id)arg0 isEqual:@(9007199261256542)];
    if (!r4) goto label_0x2e7d6c;

label_0x2e7d4c: ;
    r5 = [(id)arg0 boolValue];
    r6 = [NSNumber numberWithBool:r5];
    goto label_0x2e7de8;

label_0x2e7d6c: ;
    r7 = [NSString class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r7);
    if (!(r8 & 1)) goto label_0x2e7de4;
    r9 = [(id)arg0 lowercaseString];
    r10 = [@[@"0", @"1", @"true", @"false"] containsObject:r9];
    if (!r10) goto label_0x2e7de4;
    r11 = [(id)arg0 lowercaseString];
    r12 = [@[@"1", @"true"] containsObject:r11];
    r13 = [NSNumber numberWithBool:r12];
    goto label_0x2e7de8;

label_0x2e7de4: ;
    return 0;

label_0x2e7de8: ;
    return (DYVal)DYVal();
}

// [0x2e7df8..0x2e7e64]
DYVal hook_or_fn_0x2e7df8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x2e7e4c;
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x2e7e4c;
    r2 = [(id)arg0 isDescendantOfView:arg2];
    if (!r2) goto label_0x2e7e4c;
    r3 = [(id)arg0 accessibilityLabel];
    r4 = hook_or_fn_0x2e79d8(r3, arg1, arg2, arg3);
    goto label_0x2e7e50;

label_0x2e7e4c: ;
    return 0;

label_0x2e7e50: ;
    return (DYVal)DYVal();
}

// [0x2e7e64..0x2e7e70]
DYVal hook_or_fn_0x2e7e64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return [(id)v8 preferences:arg2];
}

#pragma mark - @implementation DY778LivePointsRecord

@implementation DY778LivePointsRecord

// [0x2e7e70..0x2e7e74]
- (id)failureReason {
    return self->_failureReason;
}

// [0x2e7e74..0x2e7e78]
- (void)setFailureReason:(id)failureReason {
    self->_failureReason = failureReason;
    return;
}

// [0x2e7e78..0x2e7e7c]
- (id)failedAt {
    return self->_failedAt;
}

// [0x2e7e7c..0x2e7e98]
- (void)setFailedAt:(id)failedAt {
    self->_failedAt = failedAt;
    return;
}

// [0x2e7e98..0x2e7e9c]
- (id)retryAfter {
    return self->_retryAfter;
}

// [0x2e7e9c..0x2e7eb8]
- (void)setRetryAfter:(id)retryAfter {
    self->_retryAfter = retryAfter;
    return;
}

// [0x2e7eb8..0x2e7ebc]
- (NSUInteger)failures {
    return self->_failures;
}

// [0x2e7ebc..0x2e7ec0]
- (void)setFailures:(NSUInteger)failures {
    self->_failures = failures;
    return;
}

// [0x2e7ec0..0x2e7ee0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
