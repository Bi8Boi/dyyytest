// ============================================================================
//  DAIJokerTarget.mm
//  Subsystem : DAI / Joker
//  Hierarchy : DAIJokerTarget : NSObject
//  Layout    : Binary Class @ 0x8832e8 | Instance Size: 192 bytes
//  Members   : 23 ivars, 23 properties, 49 methods, 5 helper/hook funcs
//  Class Refs: DAIConfig, NSCharacterSet, NSDictionary, NSMutableArray, NSNumber, NSString, UIButton, UILabel
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1aca3c..0x1acd84] // Refs: NSCharacterSet, UIButton, UILabel
DYVal hook_or_fn_0x1aca3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v0, v8;
    double d0 = 0.0, d12 = 0.0, d13 = 0.0;
    if (!arg0) goto label_0x1aca74;
    r1 = [(id)arg0 isHidden];
    if (!(r1 & 1)) goto label_0x1aca90;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1acd80;
    return arg0;
    r2 = [(id)arg0 alpha];
    if (arg3 > 16) goto label_0x1aca74;
    if (d0 > 0.05) goto label_0x1aca74;
    r3 = [(id)arg2 count];
    if (r3 hi 3) goto label_0x1aca74;
    r4 = [UILabel class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4, arg2, arg3);
    if ((r5 & 1)) goto label_0x1acad8;
    r6 = [UIButton class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r6, arg2, arg3);
    if (!(r7 & 1)) goto label_0x1acc24;
    r8 = [(id)arg0 bounds];
    r9 = [(id)arg0 convertRect:arg1 toView:arg3];
    r10 = DY_SDK_CALL(CGRectIsEmpty, r9, r6, arg1, arg3);
    if ((r10 & 1)) goto label_0x1acc24;
    r11 = DY_SDK_CALL(CGRectIntersectsRect, r10, r6, arg1, arg3);
    if (!r11) goto label_0x1acc24;
    if (d13 hi 42) goto label_0x1acc24;
    if (d12 hi 130) goto label_0x1acc24;
    r12 = [UILabel class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r12, arg1, arg3);
    if (!(r13 & 1)) goto label_0x1acb4c;
    r14 = [(id)arg0 text];
    goto label_0x1acb5c;
    r15 = [(id)arg0 titleForState:0];

label_0x1acb5c: ;
    r16 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r17 = [((v0 == 0) ? @"" : v0) stringByTrimmingCharactersInSet:r16];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x1acc1c;
    r19 = [(id)r17 length];
    if (r19 hi 14) goto label_0x1acc1c;
    r20 = [(id)r17 containsString:@":"];
    if ((r20 & 1)) goto label_0x1acc1c;
    r21 = [(id)r17 containsString:@"%"];
    if ((r21 & 1)) goto label_0x1acc1c;
    r22 = [(id)r17 containsString:@"."];
    if (!r22) goto label_0x1acbf8;
    r23 = [(id)r17 containsString:@"-"];
    if ((r23 & 1)) goto label_0x1acc1c;

label_0x1acbf8: ;
    r24 = [NSCharacterSet decimalDigitCharacterSet];
    r25 = [(id)r17 rangeOfCharacterFromSet:r24];
    if (r25 != 9223372036854775807) goto label_0x1acc88;
    r26 = [(id)arg0 subviews];
    r27 = [(id)r26 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r27) goto label_0x1acc80;

label_0x1acc44: ;
    if ((*v8) == (*9223372036854775807)) goto label_0x1acc54;
    r28 = DY_SDK_CALL(objc_enumerationMutation, r26);
    r29 = hook_or_fn_0x1aca3c((*v8)[0], arg1, arg2, (arg3 + 1));
    if ((0 + 1) < r27) goto label_0x1acc48;
    r30 = [(id)r26 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r30) goto label_0x1acc44;
    goto label_0x1aca74;

label_0x1acc88: ;
    r31 = [NSCharacterSet characterSetWithCharactersInString:@"0123456789.,万+人在线实时看过 "];
    r32 = [(id)r30 componentsSeparatedByCharactersInSet:r31];
    r33 = [(id)r32 componentsJoinedByString:@""];
    r34 = [(id)r33 length];
    if (r34) goto label_0x1acc20;
    if (!arg0) goto label_0x1acd64;

label_0x1acd04: ;
    if (0 hi 15) goto label_0x1acd64;
    r35 = DY_SDK_CALL(object_getClassName, arg0);
    if (!r35) goto label_0x1acd44;
    r36 = DY_SDK_CALL(strncmp, r35, "IESLive", 7);
    if (!r36) goto label_0x1acd70;
    r37 = DY_SDK_CALL(strncmp, r35, "HTSLive", 7);
    if (!r37) goto label_0x1acd70;
    r38 = DY_SDK_CALL(strstr, r35, "LiveAudience", 7);
    if (r38) goto label_0x1acd70;

label_0x1acd44: ;
    r39 = [(id)arg0 nextResponder];
    if (r39) goto label_0x1acd04;
    goto label_0x1acc1c;
    r40 = [(id)arg2 addObject:arg0];
    goto label_0x1acc80;

label_0x1acd80: ;

label_0x1aca74: ;
label_0x1aca90: ;
label_0x1acad8: ;
label_0x1acb4c: ;
label_0x1acc1c: ;
label_0x1acc20: ;
label_0x1acc24: ;
label_0x1acc48: ;
label_0x1acc54: ;
label_0x1acc80: ;
label_0x1acd64: ;
label_0x1acd70: ;
    return (DYVal)DYVal();
}

// [0x1acd84..0x1acef4] // Refs: DAIConfig, NSString
DYVal hook_or_fn_0x1acd84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1acdc4;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], v30, arg3);
    goto label_0x1acdc8;

label_0x1acdc4: ;
    r2 = [DAIConfig shared];
    r3 = [(id)r2 liveRealtimeViewerCountEnabled];
    return (g_data_0x88b618)(0x88b618);
    if (!r3) goto label_0x1acecc;
    if ((g_data_0x88b618 & 1)) goto label_0x1acecc;
    g_data_0x88b618 = 1;
    if (!arg1) goto label_0x1ace80;
    r4 = [@[@"total", @"displayValue", @"onlineCount", @"userCount", @"totalUser"] countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r4) goto label_0x1ace80;

label_0x1ace34: ;
    if ((*v8) == (*1)) goto label_0x1ace44;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"total", @"displayValue", @"onlineCount", @"userCount", @"totalUser"]);

label_0x1ace44: ;
    r6 = hook_or_fn_0x1ac6b4(arg1, v8[0]);
    r7 = hook_or_fn_0x1ac710(r6, v8[0]);
    if (r7 > 0) goto label_0x1ace84;
    if ((0 + 1) < r4) goto label_0x1ace38;
    r8 = [@[@"total", @"displayValue", @"onlineCount", @"userCount", @"totalUser"] countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r8) goto label_0x1ace34;

label_0x1ace80: ;
    g_data_0x88b618 = 0;
    if (0) goto label_0x1acea4;
    if (g_data_0x88d548 < 1) goto label_0x1acecc;

label_0x1acea4: ;
    *(v8 + 0x548) = g_data_0x88d548;
    r9 = [NSString stringWithFormat:@"%lld"];
    goto label_0x1aced4;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1acef0;
    return 0;

label_0x1acef0: ;

label_0x1acdc8: ;
label_0x1ace38: ;
label_0x1ace84: ;
label_0x1acecc: ;
label_0x1aced4: ;
    return (DYVal)DYVal();
}

// [0x1acef4..0x1acfbc] // Refs: NSString
DYVal hook_or_fn_0x1acef4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (g_data_0x88d550 != -1) goto label_0x1acfa4;

label_0x1acf28: ;
    r1 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfa0);
    r2 = [NSString stringWithFormat:@"%@ [%@ %@] %@"];
    r3 = [(id)g_data_0x88d530 addObject:r2];
    return DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfa0, r2);

label_0x1acfa4: ;
    r4 = DY_SDK_CALL(dispatch_once, 0x88d550, __global_block_0x1ad0a8);
    goto label_0x1acf28;
    return (DYVal)DYVal();
}

// [0x1acfbc..0x1ad0a8] // Refs: DAIConfig, NSString
DYVal hook_or_fn_0x1acfbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1acff4;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], v30, arg3);
    goto label_0x1acff8;

label_0x1acff4: ;
    r2 = [DAIConfig shared];
    r3 = [(id)r2 liveRealtimeViewerCountEnabled];
    return (g_data_0x88b618)(0x88b618);
    if (!r3) goto label_0x1ad08c;
    if ((g_data_0x88b618 & 1)) goto label_0x1ad08c;
    g_data_0x88b618 = 1;
    r4 = hook_or_fn_0x1ac6b4(arg1, @"total");
    r5 = hook_or_fn_0x1ac710(r4, @"total");
    g_data_0x88b618 = 0;
    if (r5 < 1) goto label_0x1ad08c;
    g_data_0x88d548 = r5;
    r6 = [NSString stringWithFormat:@"%lld"];
    goto label_0x1ad094;
    return 0;

label_0x1acff8: ;
label_0x1ad08c: ;
label_0x1ad094: ;
    return (DYVal)DYVal();
}

// [0x1ad0a8..0x1ad0dc] // GlobalBlock struct @ 0x73fc00 | Refs: NSMutableArray
DYVal __global_block_invoke_0x1ad0a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSMutableArray array];
    g_data_0x88d530 = r1;
    return g_data_0x88d530;
}

#pragma mark - @implementation DAIJokerTarget

@implementation DAIJokerTarget

// [0x1ad0dc..0x1ad4e0]
- (id)toDictionary {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x100, local_0x60;
    DYVal stack_chk_guard;
    r1 = [self uid];
    r2 = [self secUid];
    r3 = [self nickname];
    r4 = [self uniqueId];
    r5 = [self signatureText];
    r6 = [self avatarURL];
    r7 = [self coverURL];
    r8 = [self ipLocation];
    r9 = [self city];
    r10 = [self province];
    r11 = [self customVerify];
    r12 = [self enterpriseVerifyReason];
    r13 = [self verificationType];
    r14 = [NSNumber numberWithInteger:r13];
    r15 = [self gender];
    r16 = [NSNumber numberWithInteger:r15];
    r17 = [self birthday];
    r18 = [self schoolName];
    r19 = [self totalFavorited];
    r20 = [NSNumber numberWithLongLong:r19];
    r21 = [self followingCount];
    r22 = [NSNumber numberWithLongLong:r21];
    r23 = [self followerCount];
    r24 = [NSNumber numberWithLongLong:r23];
    r25 = [self awemeCount];
    r26 = [NSNumber numberWithLongLong:r25];
    r27 = [NSDictionary dictionaryWithObjects:&local_0x100 forKeys:&local_0x60 count:20];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1ad4dc;
    return r27;

label_0x1ad4dc: ;
    return (id)DYVal();
}

// [0x1ad4e0..0x1ad4e4]
- (id)uid {
    return self->_uid;
}

// [0x1ad4e4..0x1ad4e8]
- (void)setUid:(id)uid {
    self->_uid = uid;
    return;
}

// [0x1ad4e8..0x1ad4ec]
- (id)secUid {
    return self->_secUid;
}

// [0x1ad4ec..0x1ad4f0]
- (void)setSecUid:(id)secUid {
    self->_secUid = secUid;
    return;
}

// [0x1ad4f0..0x1ad4f4]
- (id)nickname {
    return self->_nickname;
}

// [0x1ad4f4..0x1ad4f8]
- (void)setNickname:(id)nickname {
    self->_nickname = nickname;
    return;
}

// [0x1ad4f8..0x1ad4fc]
- (id)uniqueId {
    return self->_uniqueId;
}

// [0x1ad4fc..0x1ad500]
- (void)setUniqueId:(id)uniqueId {
    self->_uniqueId = uniqueId;
    return;
}

// [0x1ad500..0x1ad504]
- (id)signatureText {
    return self->_signatureText;
}

// [0x1ad504..0x1ad508]
- (void)setSignatureText:(id)signatureText {
    self->_signatureText = signatureText;
    return;
}

// [0x1ad508..0x1ad50c]
- (id)avatarURL {
    return self->_avatarURL;
}

// [0x1ad50c..0x1ad510]
- (void)setAvatarURL:(id)avatarURL {
    self->_avatarURL = avatarURL;
    return;
}

// [0x1ad510..0x1ad514]
- (id)coverURL {
    return self->_coverURL;
}

// [0x1ad514..0x1ad518]
- (void)setCoverURL:(id)coverURL {
    self->_coverURL = coverURL;
    return;
}

// [0x1ad518..0x1ad51c]
- (id)ipLocation {
    return self->_ipLocation;
}

// [0x1ad51c..0x1ad520]
- (void)setIpLocation:(id)ipLocation {
    self->_ipLocation = ipLocation;
    return;
}

// [0x1ad520..0x1ad524]
- (id)city {
    return self->_city;
}

// [0x1ad524..0x1ad528]
- (void)setCity:(id)city {
    self->_city = city;
    return;
}

// [0x1ad528..0x1ad52c]
- (id)province {
    return self->_province;
}

// [0x1ad52c..0x1ad530]
- (void)setProvince:(id)province {
    self->_province = province;
    return;
}

// [0x1ad530..0x1ad534]
- (id)customVerify {
    return self->_customVerify;
}

// [0x1ad534..0x1ad538]
- (void)setCustomVerify:(id)customVerify {
    self->_customVerify = customVerify;
    return;
}

// [0x1ad538..0x1ad53c]
- (id)enterpriseVerifyReason {
    return self->_enterpriseVerifyReason;
}

// [0x1ad53c..0x1ad540]
- (void)setEnterpriseVerifyReason:(id)enterpriseVerifyReason {
    self->_enterpriseVerifyReason = enterpriseVerifyReason;
    return;
}

// [0x1ad540..0x1ad544]
- (NSInteger)verificationType {
    return self->_verificationType;
}

// [0x1ad544..0x1ad548]
- (void)setVerificationType:(NSInteger)verificationType {
    self->_verificationType = verificationType;
    return;
}

// [0x1ad548..0x1ad54c]
- (NSInteger)gender {
    return self->_gender;
}

// [0x1ad54c..0x1ad550]
- (void)setGender:(NSInteger)gender {
    self->_gender = gender;
    return;
}

// [0x1ad550..0x1ad554]
- (id)birthday {
    return self->_birthday;
}

// [0x1ad554..0x1ad558]
- (void)setBirthday:(id)birthday {
    self->_birthday = birthday;
    return;
}

// [0x1ad558..0x1ad55c]
- (id)schoolName {
    return self->_schoolName;
}

// [0x1ad55c..0x1ad560]
- (void)setSchoolName:(id)schoolName {
    self->_schoolName = schoolName;
    return;
}

// [0x1ad560..0x1ad564]
- (NSInteger)totalFavorited {
    return self->_totalFavorited;
}

// [0x1ad564..0x1ad568]
- (void)setTotalFavorited:(NSInteger)totalFavorited {
    self->_totalFavorited = totalFavorited;
    return;
}

// [0x1ad568..0x1ad56c]
- (NSInteger)followingCount {
    return self->_followingCount;
}

// [0x1ad56c..0x1ad570]
- (void)setFollowingCount:(NSInteger)followingCount {
    self->_followingCount = followingCount;
    return;
}

// [0x1ad570..0x1ad574]
- (NSInteger)followerCount {
    return self->_followerCount;
}

// [0x1ad574..0x1ad578]
- (void)setFollowerCount:(NSInteger)followerCount {
    self->_followerCount = followerCount;
    return;
}

// [0x1ad578..0x1ad57c]
- (NSInteger)awemeCount {
    return self->_awemeCount;
}

// [0x1ad57c..0x1ad580]
- (void)setAwemeCount:(NSInteger)awemeCount {
    self->_awemeCount = awemeCount;
    return;
}

// [0x1ad580..0x1ad584]
- (BOOL)displayBuiltWithRealMe {
    return self->_displayBuiltWithRealMe;
}

// [0x1ad584..0x1ad588]
- (void)setDisplayBuiltWithRealMe:(BOOL)realMe {
    self->_displayBuiltWithRealMe = realMe;
    return;
}

// [0x1ad588..0x1ad58c]
- (id)rawTargetUserModel {
    return self->_rawTargetUserModel;
}

// [0x1ad58c..0x1ad5a8]
- (void)setRawTargetUserModel:(id)rawTargetUserModel {
    self->_rawTargetUserModel = rawTargetUserModel;
    return;
}

// [0x1ad5a8..0x1ad5ac]
- (id)displayUserModel {
    return self->_displayUserModel;
}

// [0x1ad5ac..0x1ad5c8]
- (void)setDisplayUserModel:(id)displayUserModel {
    self->_displayUserModel = displayUserModel;
    return;
}

// [0x1ad5c8..0x1ad61c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x1ad61c..0x1adc3c]
+ (id)fromDictionary:(id)fromDictionary {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, fromDictionary, r1, fromDictionary);
    if (!(r2 & 1)) goto label_0x1ad6b8;
    r3 = [fromDictionary objectForKeyedSubscript:@"nickname"];
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, @"nickname");
    if (!(r5 & 1)) goto label_0x1ad6c0;
    r6 = [(id)r3 length];
    if (!r6) goto label_0x1ad6c0;
    r7 = [[DAIJokerTarget alloc] init];
    r8 = [fromDictionary objectForKeyedSubscript:@"uid"];
    r9 = [NSString class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, @"uid");
    if (!(r10 & 1)) goto label_0x1ad6c8;
    r11 = [fromDictionary objectForKeyedSubscript:@"uid"];
    goto label_0x1ad6cc;

label_0x1ad6b8: ;
    goto label_0x1adc2c;

label_0x1ad6c0: ;
    goto label_0x1adc28;
    r12 = [0 setUid:@""];
    if (!(r10 & 1)) goto label_0x1ad6dc;
    r13 = [fromDictionary objectForKeyedSubscript:@"secUid"];
    r14 = [NSString class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14, @"secUid");
    if (!(r15 & 1)) goto label_0x1ad728;
    r16 = [fromDictionary objectForKeyedSubscript:@"secUid"];
    goto label_0x1ad72c;
    r17 = [0 setSecUid:@""];
    if (!(r15 & 1)) goto label_0x1ad73c;
    r18 = [0 setNickname:r3];
    r19 = [fromDictionary objectForKeyedSubscript:@"uniqueId"];
    r20 = [NSString class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, r20, @"uniqueId");
    if (!(r21 & 1)) goto label_0x1ad790;
    r22 = [fromDictionary objectForKeyedSubscript:@"uniqueId"];
    goto label_0x1ad794;
    r23 = [0 setUniqueId:@""];
    if (!(r21 & 1)) goto label_0x1ad7a4;
    r24 = [fromDictionary objectForKeyedSubscript:@"signatureText"];
    r25 = [NSString class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r25, @"signatureText");
    if (!(r26 & 1)) goto label_0x1ad7f0;
    r27 = [fromDictionary objectForKeyedSubscript:@"signatureText"];
    goto label_0x1ad7f4;
    r28 = [0 setSignatureText:@""];
    if (!(r26 & 1)) goto label_0x1ad804;
    r29 = [fromDictionary objectForKeyedSubscript:@"avatarURL"];
    r30 = [NSString class];
    r31 = DY_SDK_CALL(objc_opt_isKindOfClass, r29, r30, @"avatarURL");
    if (!(r31 & 1)) goto label_0x1ad850;
    r32 = [fromDictionary objectForKeyedSubscript:@"avatarURL"];
    goto label_0x1ad854;
    r33 = [0 setAvatarURL:@""];
    if (!(r31 & 1)) goto label_0x1ad864;
    r34 = [fromDictionary objectForKeyedSubscript:@"coverURL"];
    r35 = [NSString class];
    r36 = DY_SDK_CALL(objc_opt_isKindOfClass, r34, r35, @"coverURL");
    if (!(r36 & 1)) goto label_0x1ad8b0;
    r37 = [fromDictionary objectForKeyedSubscript:@"coverURL"];
    goto label_0x1ad8b4;
    r38 = [0 setCoverURL:@""];
    if (!(r36 & 1)) goto label_0x1ad8c4;
    r39 = [fromDictionary objectForKeyedSubscript:@"ipLocation"];
    r40 = [NSString class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, r39, r40, @"ipLocation");
    if (!(r41 & 1)) goto label_0x1ad910;
    r42 = [fromDictionary objectForKeyedSubscript:@"ipLocation"];
    goto label_0x1ad914;
    r43 = [0 setIpLocation:@""];
    if (!(r41 & 1)) goto label_0x1ad924;
    r44 = [fromDictionary objectForKeyedSubscript:@"city"];
    r45 = [NSString class];
    r46 = DY_SDK_CALL(objc_opt_isKindOfClass, r44, r45, @"city");
    if (!(r46 & 1)) goto label_0x1ad960;
    r47 = [fromDictionary objectForKeyedSubscript:@"city"];
    goto label_0x1ad964;
    r48 = [0 setCity:@""];
    if (!(r46 & 1)) goto label_0x1ad974;
    r49 = [fromDictionary objectForKeyedSubscript:@"province"];
    r50 = [NSString class];
    r51 = DY_SDK_CALL(objc_opt_isKindOfClass, r49, r50, @"province");
    if (!(r51 & 1)) goto label_0x1ad9b0;
    r52 = [fromDictionary objectForKeyedSubscript:@"province"];
    goto label_0x1ad9b4;
    r53 = [0 setProvince:@""];
    if (!(r51 & 1)) goto label_0x1ad9c4;
    r54 = [fromDictionary objectForKeyedSubscript:@"customVerify"];
    r55 = [NSString class];
    r56 = DY_SDK_CALL(objc_opt_isKindOfClass, r54, r55, @"customVerify");
    if (!(r56 & 1)) goto label_0x1ada10;
    r57 = [fromDictionary objectForKeyedSubscript:@"customVerify"];
    goto label_0x1ada14;
    r58 = [0 setCustomVerify:@""];
    if (!(r56 & 1)) goto label_0x1ada24;
    r59 = [fromDictionary objectForKeyedSubscript:@"enterpriseVerifyReason"];
    r60 = [NSString class];
    r61 = DY_SDK_CALL(objc_opt_isKindOfClass, r59, r60, @"enterpriseVerifyReason");
    if (!(r61 & 1)) goto label_0x1ada70;
    r62 = [fromDictionary objectForKeyedSubscript:@"enterpriseVerifyReason"];
    goto label_0x1ada74;
    r63 = [0 setEnterpriseVerifyReason:@""];
    if (!(r61 & 1)) goto label_0x1ada84;
    r64 = [fromDictionary objectForKeyedSubscript:@"verificationType"];
    r65 = [(id)r64 integerValue];
    r66 = [0 setVerificationType:r65];
    r67 = [fromDictionary objectForKeyedSubscript:@"gender"];
    r68 = [(id)r67 integerValue];
    r69 = [0 setGender:r68];
    r70 = [fromDictionary objectForKeyedSubscript:@"birthday"];
    r71 = [NSString class];
    r72 = DY_SDK_CALL(objc_opt_isKindOfClass, r70, r71, @"birthday");
    if (!(r72 & 1)) goto label_0x1adb10;
    r73 = [fromDictionary objectForKeyedSubscript:@"birthday"];
    goto label_0x1adb14;
    r74 = [0 setBirthday:@""];
    if (!(r72 & 1)) goto label_0x1adb24;
    r75 = [fromDictionary objectForKeyedSubscript:@"schoolName"];
    r76 = [NSString class];
    r77 = DY_SDK_CALL(objc_opt_isKindOfClass, r75, r76, @"schoolName");
    if (!(r77 & 1)) goto label_0x1adb70;
    r78 = [fromDictionary objectForKeyedSubscript:@"schoolName"];
    goto label_0x1adb74;
    r79 = [0 setSchoolName:@""];
    if (!(r77 & 1)) goto label_0x1adb84;
    r80 = [fromDictionary objectForKeyedSubscript:@"totalFavorited"];
    r81 = [(id)r80 longLongValue];
    r82 = [0 setTotalFavorited:r81];
    r83 = [fromDictionary objectForKeyedSubscript:@"followingCount"];
    r84 = [(id)r83 longLongValue];
    r85 = [0 setFollowingCount:r84];
    r86 = [fromDictionary objectForKeyedSubscript:@"followerCount"];
    r87 = [(id)r86 longLongValue];
    r88 = [0 setFollowerCount:r87];
    r89 = [fromDictionary objectForKeyedSubscript:@"awemeCount"];
    r90 = [(id)r89 longLongValue];
    r91 = [0 setAwemeCount:r90];
    return 0;

label_0x1ad6c8: ;
label_0x1ad6cc: ;
label_0x1ad6dc: ;
label_0x1ad728: ;
label_0x1ad72c: ;
label_0x1ad73c: ;
label_0x1ad790: ;
label_0x1ad794: ;
label_0x1ad7a4: ;
label_0x1ad7f0: ;
label_0x1ad7f4: ;
label_0x1ad804: ;
label_0x1ad850: ;
label_0x1ad854: ;
label_0x1ad864: ;
label_0x1ad8b0: ;
label_0x1ad8b4: ;
label_0x1ad8c4: ;
label_0x1ad910: ;
label_0x1ad914: ;
label_0x1ad924: ;
label_0x1ad960: ;
label_0x1ad964: ;
label_0x1ad974: ;
label_0x1ad9b0: ;
label_0x1ad9b4: ;
label_0x1ad9c4: ;
label_0x1ada10: ;
label_0x1ada14: ;
label_0x1ada24: ;
label_0x1ada70: ;
label_0x1ada74: ;
label_0x1ada84: ;
label_0x1adb10: ;
label_0x1adb14: ;
label_0x1adb24: ;
label_0x1adb70: ;
label_0x1adb74: ;
label_0x1adb84: ;
label_0x1adc28: ;
label_0x1adc2c: ;
    return (id)DYVal();
}

@end
