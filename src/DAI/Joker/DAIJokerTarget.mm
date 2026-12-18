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
    r1 = DYMsg(arg0, @selector(isHidden));
    if (!(r1 & 1)) goto label_0x1aca90;
    if (stack_chk_guard != stack_chk_guard) goto label_0x1acd80;
    return arg0;
    r2 = DYMsg(arg0, @selector(alpha));
    if (arg3 > 16) goto label_0x1aca74;
    if (d0 > 0.05) goto label_0x1aca74;
    r3 = DYMsg(arg2, @selector(count));
    if (r3 > 3) goto label_0x1aca74;
    r4 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4, arg2, arg3);
    if ((r5 & 1)) goto label_0x1acad8;
    r6 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6, arg2, arg3);
    if (!(r7 & 1)) goto label_0x1acc24;
    r8 = DYMsg(arg0, @selector(bounds));
    r9 = DYMsg(arg0, @selector(convertRect:toView:), arg1, arg3);
    r10 = DYCallSDK(CGRectIsEmpty, r9, r6, arg1, arg3);
    if ((r10 & 1)) goto label_0x1acc24;
    r11 = DYCallSDK(CGRectIntersectsRect, r10, r6, arg1, arg3);
    if (!r11) goto label_0x1acc24;
    if (d13 > 42) goto label_0x1acc24;
    if (d12 > 130) goto label_0x1acc24;
    r12 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, arg0, r12, arg1, arg3);
    if (!(r13 & 1)) goto label_0x1acb4c;
    r14 = DYMsg(arg0, @selector(text));
    goto label_0x1acb5c;
    r15 = DYMsg(arg0, @selector(titleForState:), 0);

label_0x1acb5c: ;
    r16 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r17 = DYMsg(((v0 == 0) ? DYVal(@"" ) : DYVal(v0)), @selector(stringByTrimmingCharactersInSet:), r16);
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x1acc1c;
    r19 = DYMsg(r17, @selector(length));
    if (r19 > 14) goto label_0x1acc1c;
    r20 = DYMsg(r17, @selector(containsString:), @":");
    if ((r20 & 1)) goto label_0x1acc1c;
    r21 = DYMsg(r17, @selector(containsString:), @"%");
    if ((r21 & 1)) goto label_0x1acc1c;
    r22 = DYMsg(r17, @selector(containsString:), @".");
    if (!r22) goto label_0x1acbf8;
    r23 = DYMsg(r17, @selector(containsString:), @"-");
    if ((r23 & 1)) goto label_0x1acc1c;

label_0x1acbf8: ;
    r24 = DYMsg(objc_getClass("NSCharacterSet"), @selector(decimalDigitCharacterSet));
    r25 = DYMsg(r17, @selector(rangeOfCharacterFromSet:), r24);
    if (r25 != 9223372036854775807) goto label_0x1acc88;
    r26 = DYMsg(arg0, @selector(subviews));
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r27) goto label_0x1acc80;

label_0x1acc44: ;
    if ((*DYVal(v8)) == (*9223372036854775807)) goto label_0x1acc54;
    r28 = DYCallSDK(objc_enumerationMutation, r26);
    r29 = hook_or_fn_0x1aca3c((*DYVal(v8))[0], arg1, arg2, (arg3 + 1));
    if ((0 + 1) < r27) goto label_0x1acc48;
    r30 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r30) goto label_0x1acc44;
    goto label_0x1aca74;

label_0x1acc88: ;
    r31 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"0123456789.,万+人在线实时看过 ");
    r32 = DYMsg(r30, @selector(componentsSeparatedByCharactersInSet:), r31);
    r33 = DYMsg(r32, @selector(componentsJoinedByString:), @"");
    r34 = DYMsg(r33, @selector(length));
    if (r34) goto label_0x1acc20;
    if (!arg0) goto label_0x1acd64;

label_0x1acd04: ;
    if (0 > 15) goto label_0x1acd64;
    r35 = DYCallSDK(object_getClassName, arg0);
    if (!r35) goto label_0x1acd44;
    r36 = DYCallSDK(strncmp, r35, "IESLive", 7);
    if (!r36) goto label_0x1acd70;
    r37 = DYCallSDK(strncmp, r35, "HTSLive", 7);
    if (!r37) goto label_0x1acd70;
    r38 = DYCallSDK(strstr, r35, "LiveAudience", 7);
    if (r38) goto label_0x1acd70;

label_0x1acd44: ;
    r39 = DYMsg(arg0, @selector(nextResponder));
    if (r39) goto label_0x1acd04;
    goto label_0x1acc1c;
    r40 = DYMsg(arg2, @selector(addObject:), arg0);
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
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(liveRealtimeViewerCountEnabled));
    return (g_data_0x88b618)(0x88b618);
    if (!r3) goto label_0x1acecc;
    if ((g_data_0x88b618 & 1)) goto label_0x1acecc;
    g_data_0x88b618 = 1;
    if (!arg1) goto label_0x1ace80;
    r4 = DYMsg(@[@"total", @"displayValue", @"onlineCount", @"userCount", @"totalUser"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r4) goto label_0x1ace80;

label_0x1ace34: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x1ace44;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"total", @"displayValue", @"onlineCount", @"userCount", @"totalUser"]);

label_0x1ace44: ;
    r6 = hook_or_fn_0x1ac6b4(arg1, v8[0]);
    r7 = hook_or_fn_0x1ac710(r6, v8[0]);
    if (r7 > 0) goto label_0x1ace84;
    if ((0 + 1) < r4) goto label_0x1ace38;
    r8 = DYMsg(@[@"total", @"displayValue", @"onlineCount", @"userCount", @"totalUser"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r8) goto label_0x1ace34;

label_0x1ace80: ;
    g_data_0x88b618 = 0;
    if (0) goto label_0x1acea4;
    if (g_data_0x88d548 < 1) goto label_0x1acecc;

label_0x1acea4: ;
    *(v8 + 0x548) = g_data_0x88d548;
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    goto label_0x1aced4;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1acef0;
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
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfa0);
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ [%@ %@] %@");
    r3 = DYMsg(g_data_0x88d530, @selector(addObject:), r2);
    return DYCallSDK(os_unfair_lock_unlock, 0x88bfa0, r2);

label_0x1acfa4: ;
    r4 = DYCallSDK(dispatch_once, 0x88d550, __global_block_0x1ad0a8);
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
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(liveRealtimeViewerCountEnabled));
    return (g_data_0x88b618)(0x88b618);
    if (!r3) goto label_0x1ad08c;
    if ((g_data_0x88b618 & 1)) goto label_0x1ad08c;
    g_data_0x88b618 = 1;
    r4 = hook_or_fn_0x1ac6b4(arg1, @"total");
    r5 = hook_or_fn_0x1ac710(r4, @"total");
    g_data_0x88b618 = 0;
    if (r5 < 1) goto label_0x1ad08c;
    g_data_0x88d548 = r5;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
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
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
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
    r1 = DYMsg(self, @selector(uid));
    r2 = DYMsg(self, @selector(secUid));
    r3 = DYMsg(self, @selector(nickname));
    r4 = DYMsg(self, @selector(uniqueId));
    r5 = DYMsg(self, @selector(signatureText));
    r6 = DYMsg(self, @selector(avatarURL));
    r7 = DYMsg(self, @selector(coverURL));
    r8 = DYMsg(self, @selector(ipLocation));
    r9 = DYMsg(self, @selector(city));
    r10 = DYMsg(self, @selector(province));
    r11 = DYMsg(self, @selector(customVerify));
    r12 = DYMsg(self, @selector(enterpriseVerifyReason));
    r13 = DYMsg(self, @selector(verificationType));
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r13);
    r15 = DYMsg(self, @selector(gender));
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r15);
    r17 = DYMsg(self, @selector(birthday));
    r18 = DYMsg(self, @selector(schoolName));
    r19 = DYMsg(self, @selector(totalFavorited));
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r19);
    r21 = DYMsg(self, @selector(followingCount));
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r21);
    r23 = DYMsg(self, @selector(followerCount));
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r23);
    r25 = DYMsg(self, @selector(awemeCount));
    r26 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r25);
    r27 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x100, &local_0x60, 20);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1ad4dc;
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


// [0x1ad61c..0x1adc3c]
+ (id)fromDictionary:(id)fromDictionary {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, fromDictionary, r1, fromDictionary);
    if (!(r2 & 1)) goto label_0x1ad6b8;
    r3 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"nickname");
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"nickname");
    if (!(r5 & 1)) goto label_0x1ad6c0;
    r6 = DYMsg(r3, @selector(length));
    if (!r6) goto label_0x1ad6c0;
    r7 = DYMsg(DYMsg(objc_getClass("DAIJokerTarget"), @selector(alloc)), @selector(init));
    r8 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"uid");
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, @"uid");
    if (!(r10 & 1)) goto label_0x1ad6c8;
    r11 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"uid");
    goto label_0x1ad6cc;

label_0x1ad6b8: ;
    goto label_0x1adc2c;

label_0x1ad6c0: ;
    goto label_0x1adc28;
    r12 = DYMsg(0, @selector(setUid:), @"");
    if (!(r10 & 1)) goto label_0x1ad6dc;
    r13 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"secUid");
    r14 = DYMsg(objc_getClass("NSString"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, @"secUid");
    if (!(r15 & 1)) goto label_0x1ad728;
    r16 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"secUid");
    goto label_0x1ad72c;
    r17 = DYMsg(0, @selector(setSecUid:), @"");
    if (!(r15 & 1)) goto label_0x1ad73c;
    r18 = DYMsg(0, @selector(setNickname:), r3);
    r19 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"uniqueId");
    r20 = DYMsg(objc_getClass("NSString"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20, @"uniqueId");
    if (!(r21 & 1)) goto label_0x1ad790;
    r22 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"uniqueId");
    goto label_0x1ad794;
    r23 = DYMsg(0, @selector(setUniqueId:), @"");
    if (!(r21 & 1)) goto label_0x1ad7a4;
    r24 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"signatureText");
    r25 = DYMsg(objc_getClass("NSString"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r24, r25, @"signatureText");
    if (!(r26 & 1)) goto label_0x1ad7f0;
    r27 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"signatureText");
    goto label_0x1ad7f4;
    r28 = DYMsg(0, @selector(setSignatureText:), @"");
    if (!(r26 & 1)) goto label_0x1ad804;
    r29 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"avatarURL");
    r30 = DYMsg(objc_getClass("NSString"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, r29, r30, @"avatarURL");
    if (!(r31 & 1)) goto label_0x1ad850;
    r32 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"avatarURL");
    goto label_0x1ad854;
    r33 = DYMsg(0, @selector(setAvatarURL:), @"");
    if (!(r31 & 1)) goto label_0x1ad864;
    r34 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"coverURL");
    r35 = DYMsg(objc_getClass("NSString"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, r34, r35, @"coverURL");
    if (!(r36 & 1)) goto label_0x1ad8b0;
    r37 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"coverURL");
    goto label_0x1ad8b4;
    r38 = DYMsg(0, @selector(setCoverURL:), @"");
    if (!(r36 & 1)) goto label_0x1ad8c4;
    r39 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"ipLocation");
    r40 = DYMsg(objc_getClass("NSString"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, r39, r40, @"ipLocation");
    if (!(r41 & 1)) goto label_0x1ad910;
    r42 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"ipLocation");
    goto label_0x1ad914;
    r43 = DYMsg(0, @selector(setIpLocation:), @"");
    if (!(r41 & 1)) goto label_0x1ad924;
    r44 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"city");
    r45 = DYMsg(objc_getClass("NSString"), @selector(class));
    r46 = DYCallSDK(objc_opt_isKindOfClass, r44, r45, @"city");
    if (!(r46 & 1)) goto label_0x1ad960;
    r47 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"city");
    goto label_0x1ad964;
    r48 = DYMsg(0, @selector(setCity:), @"");
    if (!(r46 & 1)) goto label_0x1ad974;
    r49 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"province");
    r50 = DYMsg(objc_getClass("NSString"), @selector(class));
    r51 = DYCallSDK(objc_opt_isKindOfClass, r49, r50, @"province");
    if (!(r51 & 1)) goto label_0x1ad9b0;
    r52 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"province");
    goto label_0x1ad9b4;
    r53 = DYMsg(0, @selector(setProvince:), @"");
    if (!(r51 & 1)) goto label_0x1ad9c4;
    r54 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"customVerify");
    r55 = DYMsg(objc_getClass("NSString"), @selector(class));
    r56 = DYCallSDK(objc_opt_isKindOfClass, r54, r55, @"customVerify");
    if (!(r56 & 1)) goto label_0x1ada10;
    r57 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"customVerify");
    goto label_0x1ada14;
    r58 = DYMsg(0, @selector(setCustomVerify:), @"");
    if (!(r56 & 1)) goto label_0x1ada24;
    r59 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"enterpriseVerifyReason");
    r60 = DYMsg(objc_getClass("NSString"), @selector(class));
    r61 = DYCallSDK(objc_opt_isKindOfClass, r59, r60, @"enterpriseVerifyReason");
    if (!(r61 & 1)) goto label_0x1ada70;
    r62 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"enterpriseVerifyReason");
    goto label_0x1ada74;
    r63 = DYMsg(0, @selector(setEnterpriseVerifyReason:), @"");
    if (!(r61 & 1)) goto label_0x1ada84;
    r64 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"verificationType");
    r65 = DYMsg(r64, @selector(integerValue));
    r66 = DYMsg(0, @selector(setVerificationType:), r65);
    r67 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"gender");
    r68 = DYMsg(r67, @selector(integerValue));
    r69 = DYMsg(0, @selector(setGender:), r68);
    r70 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"birthday");
    r71 = DYMsg(objc_getClass("NSString"), @selector(class));
    r72 = DYCallSDK(objc_opt_isKindOfClass, r70, r71, @"birthday");
    if (!(r72 & 1)) goto label_0x1adb10;
    r73 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"birthday");
    goto label_0x1adb14;
    r74 = DYMsg(0, @selector(setBirthday:), @"");
    if (!(r72 & 1)) goto label_0x1adb24;
    r75 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"schoolName");
    r76 = DYMsg(objc_getClass("NSString"), @selector(class));
    r77 = DYCallSDK(objc_opt_isKindOfClass, r75, r76, @"schoolName");
    if (!(r77 & 1)) goto label_0x1adb70;
    r78 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"schoolName");
    goto label_0x1adb74;
    r79 = DYMsg(0, @selector(setSchoolName:), @"");
    if (!(r77 & 1)) goto label_0x1adb84;
    r80 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"totalFavorited");
    r81 = DYMsg(r80, @selector(longLongValue));
    r82 = DYMsg(0, @selector(setTotalFavorited:), r81);
    r83 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"followingCount");
    r84 = DYMsg(r83, @selector(longLongValue));
    r85 = DYMsg(0, @selector(setFollowingCount:), r84);
    r86 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"followerCount");
    r87 = DYMsg(r86, @selector(longLongValue));
    r88 = DYMsg(0, @selector(setFollowerCount:), r87);
    r89 = DYMsg(fromDictionary, @selector(objectForKeyedSubscript:), @"awemeCount");
    r90 = DYMsg(r89, @selector(longLongValue));
    r91 = DYMsg(0, @selector(setAwemeCount:), r90);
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
