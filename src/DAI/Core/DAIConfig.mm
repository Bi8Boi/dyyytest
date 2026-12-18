// ============================================================================
//  DAIConfig.mm
//  Subsystem : DAI / Core
//  Hierarchy : DAIConfig : NSObject
//  Layout    : Binary Class @ 0x8876b8 | Instance Size: 8 bytes
//  Members   : 0 ivars, 30 properties, 64 methods, 13 helper/hook funcs
//  Pref Keys : DYInsExtraLiveViewerCount, DYInsExtra_AutoSparkAutoCheckOnLaunch, DYInsExtra_AutoSparkEnabled, DYInsExtra_AutoSparkEndMin, DYInsExtra_AutoSparkHideAllToast, DYInsExtra_AutoSparkMsgText, DYInsExtra_AutoSparkShowAllDone, DYInsExtra_AutoSparkShowToast (+20 more)
//  Class Refs: NSCharacterSet, NSString, NSUserDefaults
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1aaa44..0x1aaa8c]
DYVal hook_or_fn_0x1aaa44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg1 setPlaceholder:@"开始时间，如 08:00"];
    r2 = [arg0[0x20] autoSparkStartMinute];
    r3 = hook_or_fn_0x1aac9c(r2, arg1, @"开始时间，如 08:00", arg3);
    r4 = [(id)arg1 setText:r3];
    return r3;
}

// [0x1aaa8c..0x1aaad4]
DYVal hook_or_fn_0x1aaa8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg1 setPlaceholder:@"结束时间，如 23:00"];
    r2 = [arg0[0x20] autoSparkEndMinute];
    r3 = hook_or_fn_0x1aac9c(r2, arg1, @"结束时间，如 23:00", arg3);
    r4 = [(id)arg1 setText:r3];
    return r3;
}

// [0x1aaad4..0x1aabb4]
DYVal hook_or_fn_0x1aaad4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v0;
    r1 = [arg0[0x20] setAutoSparkTimeWindowEnabled:1];
    r2 = [arg0[0x28] textFields];
    r3 = [(id)r2 objectAtIndexedSubscript:0];
    r4 = [(id)r3 text];
    r5 = [arg0[0x20] autoSparkStartMinute];
    r6 = hook_or_fn_0x1aabb4(r4, r5, 0, arg3);
    r7 = [arg0[0x20] setAutoSparkStartMinute:r6];
    r8 = [arg0[0x28] textFields];
    r9 = [(id)r8 objectAtIndexedSubscript:1];
    r10 = [(id)r9 text];
    r11 = [arg0[0x20] autoSparkEndMinute];
    r12 = hook_or_fn_0x1aabb4(r10, r11, 1, arg3);
    r13 = [arg0[0x20] setAutoSparkEndMinute:r12];
    if (!arg0[0x30]) goto label_0x1aabac;
    return (arg0[0x30][0x10])(arg0[0x30], arg0[0x30][0x10], r12, arg3);

label_0x1aabac: ;
    return v0;
}

// [0x1aabb4..0x1aac9c] // Refs: NSCharacterSet
DYVal hook_or_fn_0x1aabb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r2 = [(id)arg0 stringByTrimmingCharactersInSet:r1];
    r3 = [(id)r2 stringByReplacingOccurrencesOfString:@"：" withString:@":"];
    r4 = [(id)r3 componentsSeparatedByString:@":"];
    r5 = [(id)r4 count];
    if (r5 != 2) goto label_0x1aac88;
    r6 = [(id)r4 objectAtIndexedSubscript:0];
    r7 = [(id)r6 integerValue];
    r8 = [(id)r4 objectAtIndexedSubscript:1];
    r9 = [(id)r8 integerValue];
    if (r7 hi 23) goto label_0x1aac88;
    if (r9 >= 60) goto label_0x1aac88;
    return arg1;

label_0x1aac88: ;
    return (DYVal)DYVal();
}

// [0x1aac9c..0x1aace8] // Refs: NSString
DYVal hook_or_fn_0x1aac9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSString stringWithFormat:@"%02ld:%02ld"];
    return r1;
}

// [0x1aace8..0x1aad84] // Refs: DAIConfig, NSString
DYVal hook_or_fn_0x1aace8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [DAIConfig shared];
    r2 = [(id)r1 autoSparkTimeWindowEnabled];
    if (!r2) goto label_0x1aad6c;
    r3 = [(id)r1 autoSparkStartMinute];
    r4 = hook_or_fn_0x1aac9c(r3, arg1, arg2, arg3);
    r5 = [(id)r1 autoSparkEndMinute];
    r6 = hook_or_fn_0x1aac9c(r5, arg1, arg2, arg3);
    r7 = [NSString stringWithFormat:@"%@ - %@"];
    goto label_0x1aad74;

label_0x1aad6c: ;
    return @"全天允许";

label_0x1aad74: ;
    return (DYVal)DYVal();
}

// [0x1aad84..0x1aad8c]
DYVal hook_or_fn_0x1aad84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] runColdLaunchCheckAttempt];
}

// [0x1aad8c..0x1aad94]
DYVal hook_or_fn_0x1aad8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] runColdLaunchCheckAttempt];
}

// [0x1aad94..0x1aae10]
DYVal hook_or_fn_0x1aad94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg2) goto label_0x1aadbc;
    *0x88d4f0 = /* weak */ arg2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1aadf8;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    if (arg0[0x30] != 1) goto label_0x1aadfc;
    if (!r1) goto label_0x1aadfc;
    *0x88d4f8 = /* weak */ r1;
    goto label_0x1aadfc;

label_0x1aadf8: ;
    return 0;

label_0x1aadbc: ;
label_0x1aadfc: ;
    return (DYVal)DYVal();
}

// [0x1aae10..0x1aae78]
DYVal hook_or_fn_0x1aae10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg2) goto label_0x1aae3c;
    *0x88d4f0 = /* weak */ arg2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1aae5c;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x1aae60;

label_0x1aae5c: ;
    return 0;

label_0x1aae3c: ;
label_0x1aae60: ;
    return (DYVal)DYVal();
}

// [0x1aae78..0x1aaed8]
DYVal hook_or_fn_0x1aae78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg1) goto label_0x1aaea0;
    *0x88d500 = /* weak */ arg1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1aaec0;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x1aaec4;

label_0x1aaec0: ;
    return 0;

label_0x1aaea0: ;
label_0x1aaec4: ;
    return (DYVal)DYVal();
}

// [0x1abdd4..0x1abe40] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x1abdd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1abe28;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)arg0 stringByTrimmingCharactersInSet:r3];
    goto label_0x1abe30;

label_0x1abe28: ;
    return @"";

label_0x1abe30: ;
    return (DYVal)DYVal();
}

// [0x1abf0c..0x1abf38] // GlobalBlock struct @ 0x73fbe0 | Refs: DAIConfig
DYVal __global_block_invoke_0x1abf0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [[DAIConfig alloc] init];
    g_data_0x88d520 = r1;
    return g_data_0x88d520;
}

#pragma mark - @implementation DAIConfig

@implementation DAIConfig

// [0x1aaed8..0x1aaee4]
- (id)defaults {
    return NSUserDefaults.standardUserDefaults;
}

// [0x1aaee4..0x1aaf28] // Keys: DYInsExtra_JokerEnabled
- (BOOL)jokerEnabled {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x1aaf20;
    r2 = [self defaults];
    r3 = [(id)r2 boolForKey:@"DYInsExtra_JokerEnabled"];

label_0x1aaf20: ;
    return v0;
}

// [0x1aaf28..0x1aaf7c] // Keys: DYInsExtra_JokerEnabled
- (void)setJokerEnabled:(BOOL)jokerEnabled {
    DYVal r1, r2, r3, r4;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:jokerEnabled forKey:@"DYInsExtra_JokerEnabled"];
    r3 = [self defaults];
    r4 = [(id)r3 synchronize];
    return;
}

// [0x1aaf7c..0x1aaff8] // Keys: DYInsExtra_JokerAutoRestore
- (BOOL)jokerAutoRestoreOnRestart {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"DYInsExtra_JokerAutoRestore"];
    if (!r2) goto label_0x1aafec;
    r3 = [self defaults];
    r4 = [(id)r3 boolForKey:@"DYInsExtra_JokerAutoRestore"];
    goto label_0x1aaff0;

label_0x1aafec: ;

label_0x1aaff0: ;
    return v0;
}

// [0x1aaff8..0x1ab04c] // Keys: DYInsExtra_JokerAutoRestore
- (void)setJokerAutoRestoreOnRestart:(BOOL)jokerAutoRestoreOnRestart {
    DYVal r1, r2, r3, r4;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:jokerAutoRestoreOnRestart forKey:@"DYInsExtra_JokerAutoRestore"];
    r3 = [self defaults];
    r4 = [(id)r3 synchronize];
    return;
}

// [0x1ab04c..0x1ab084] // Keys: DYInsExtra_JokerPullRestore
- (BOOL)jokerPullRefreshRestore {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"DYInsExtra_JokerPullRestore"];
    return r2;
}

// [0x1ab084..0x1ab0d8] // Keys: DYInsExtra_JokerPullRestore
- (void)setJokerPullRefreshRestore:(BOOL)jokerPullRefreshRestore {
    DYVal r1, r2, r3, r4;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:jokerPullRefreshRestore forKey:@"DYInsExtra_JokerPullRestore"];
    r3 = [self defaults];
    r4 = [(id)r3 synchronize];
    return;
}

// [0x1ab0d8..0x1ab110] // Keys: DYInsExtra_JokerDisclaimerAccepted
- (BOOL)hasAcceptedJokerDisclaimer {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"DYInsExtra_JokerDisclaimerAccepted"];
    return r2;
}

// [0x1ab110..0x1ab164] // Keys: DYInsExtra_JokerDisclaimerAccepted
- (void)setHasAcceptedJokerDisclaimer:(BOOL)hasAcceptedJokerDisclaimer {
    DYVal r1, r2, r3, r4;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:hasAcceptedJokerDisclaimer forKey:@"DYInsExtra_JokerDisclaimerAccepted"];
    r3 = [self defaults];
    r4 = [(id)r3 synchronize];
    return;
}

// [0x1ab164..0x1ab1a8] // Keys: DYInsExtra_LiveGiftEnabled
- (BOOL)liveLocalGiftEnabled {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x1ab1a0;
    r2 = [self defaults];
    r3 = [(id)r2 boolForKey:@"DYInsExtra_LiveGiftEnabled"];

label_0x1ab1a0: ;
    return v0;
}

// [0x1ab1a8..0x1ab1e0] // Keys: DYInsExtra_LiveGiftEnabled
- (void)setLiveLocalGiftEnabled:(BOOL)liveLocalGiftEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:liveLocalGiftEnabled forKey:@"DYInsExtra_LiveGiftEnabled"];
    return;
}

// [0x1ab1e0..0x1ab260] // Keys: DYInsExtra_LiveGiftConfiguredDia
- (NSInteger)liveLocalDiamondConfigured {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"DYInsExtra_LiveGiftConfiguredDia"];
    if (!r2) goto label_0x1ab250;
    r3 = [self defaults];
    r4 = [(id)r3 integerForKey:@"DYInsExtra_LiveGiftConfiguredDia"];
    goto label_0x1ab258;

label_0x1ab250: ;

label_0x1ab258: ;
    return v0;
}

// [0x1ab260..0x1ab298] // Keys: DYInsExtra_LiveGiftConfiguredDia
- (void)setLiveLocalDiamondConfigured:(NSInteger)liveLocalDiamondConfigured {
    DYVal r1, r2;
    DYVal v8;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((v8 < 0x3b9ac9ff) ? v8 : 0x3b9ac9ff) forKey:@"DYInsExtra_LiveGiftConfiguredDia"];
    return;
}

// [0x1ab298..0x1ab31c] // Keys: DYInsExtra_LiveGiftCurrentDia
- (NSInteger)liveLocalDiamondCurrent {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"DYInsExtra_LiveGiftCurrentDia"];
    if (!r2) goto label_0x1ab30c;
    r3 = [self defaults];
    r4 = [(id)r3 integerForKey:@"DYInsExtra_LiveGiftCurrentDia"];
    return r3;

label_0x1ab30c: ;
    return [(id)v0 liveLocalDiamondConfigured];
}

// [0x1ab31c..0x1ab354] // Keys: DYInsExtra_LiveGiftCurrentDia
- (void)setLiveLocalDiamondCurrent:(NSInteger)liveLocalDiamondCurrent {
    DYVal r1, r2;
    DYVal v8;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((v8 < 0x3b9ac9ff) ? v8 : 0x3b9ac9ff) forKey:@"DYInsExtra_LiveGiftCurrentDia"];
    return;
}

// [0x1ab354..0x1ab38c] // Keys: DYInsExtra_LiveGiftWealthEnabled
- (BOOL)liveLocalWealthLevelEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"DYInsExtra_LiveGiftWealthEnabled"];
    return r2;
}

// [0x1ab38c..0x1ab3c4] // Keys: DYInsExtra_LiveGiftWealthEnabled
- (void)setLiveLocalWealthLevelEnabled:(BOOL)liveLocalWealthLevelEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:liveLocalWealthLevelEnabled forKey:@"DYInsExtra_LiveGiftWealthEnabled"];
    return;
}

// [0x1ab3c4..0x1ab450] // Keys: DYInsExtra_LiveGiftWealthLevel
- (NSInteger)liveLocalWealthLevel {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"DYInsExtra_LiveGiftWealthLevel"];
    if (!r2) goto label_0x1ab444;
    r3 = [self defaults];
    r4 = [(id)r3 integerForKey:@"DYInsExtra_LiveGiftWealthLevel"];
    goto label_0x1ab448;

label_0x1ab444: ;

label_0x1ab448: ;
    return v0;
}

// [0x1ab450..0x1ab498] // Keys: DYInsExtra_LiveGiftWealthLevel
- (void)setLiveLocalWealthLevel:(NSInteger)liveLocalWealthLevel {
    DYVal r1, r3, tmp2;
    r1 = [self defaults];
    tmp2 = ((((liveLocalWealthLevel > 1) ? liveLocalWealthLevel : (0 + 1)) < 0x4b) ? ((liveLocalWealthLevel > 1) ? liveLocalWealthLevel : (0 + 1)) : 75);
    r3 = [(id)r1 setInteger:tmp2 forKey:@"DYInsExtra_LiveGiftWealthLevel"];
    return;
}

// [0x1ab498..0x1ab4d0] // Keys: DYInsExtra_LiveGiftSyncRank
- (BOOL)liveLocalSyncRankEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"DYInsExtra_LiveGiftSyncRank"];
    return r2;
}

// [0x1ab4d0..0x1ab508] // Keys: DYInsExtra_LiveGiftSyncRank
- (void)setLiveLocalSyncRankEnabled:(BOOL)liveLocalSyncRankEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:liveLocalSyncRankEnabled forKey:@"DYInsExtra_LiveGiftSyncRank"];
    return;
}

// [0x1ab508..0x1ab540] // Keys: DYInsExtra_LiveGiftEnterBanner
- (BOOL)liveLocalEnterBannerEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"DYInsExtra_LiveGiftEnterBanner"];
    return r2;
}

// [0x1ab540..0x1ab578] // Keys: DYInsExtra_LiveGiftEnterBanner
- (void)setLiveLocalEnterBannerEnabled:(BOOL)liveLocalEnterBannerEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:liveLocalEnterBannerEnabled forKey:@"DYInsExtra_LiveGiftEnterBanner"];
    return;
}

// [0x1ab578..0x1ab5b0] // Keys: DYInsExtra_LiveGiftDisclaimerAccepted
- (BOOL)hasAcceptedLiveGiftDisclaimer {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"DYInsExtra_LiveGiftDisclaimerAccepted"];
    return r2;
}

// [0x1ab5b0..0x1ab604] // Keys: DYInsExtra_LiveGiftDisclaimerAccepted
- (void)setHasAcceptedLiveGiftDisclaimer:(BOOL)hasAcceptedLiveGiftDisclaimer {
    DYVal r1, r2, r3, r4;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:hasAcceptedLiveGiftDisclaimer forKey:@"DYInsExtra_LiveGiftDisclaimerAccepted"];
    r3 = [self defaults];
    r4 = [(id)r3 synchronize];
    return;
}

// [0x1ab604..0x1ab608]
- (BOOL)confirmFollowEnabled {
    return self->_confirmFollowEnabled;
}

// [0x1ab608..0x1ab60c]
- (void)setConfirmFollowEnabled:(BOOL)confirmFollowEnabled {
    self->_confirmFollowEnabled = confirmFollowEnabled;
    return;
}

// [0x1ab60c..0x1ab610]
- (BOOL)confirmLikeEnabled {
    return self->_confirmLikeEnabled;
}

// [0x1ab610..0x1ab614]
- (void)setConfirmLikeEnabled:(BOOL)confirmLikeEnabled {
    self->_confirmLikeEnabled = confirmLikeEnabled;
    return;
}

// [0x1ab614..0x1ab618]
- (BOOL)confirmCollectEnabled {
    return self->_confirmCollectEnabled;
}

// [0x1ab618..0x1ab61c]
- (void)setConfirmCollectEnabled:(BOOL)confirmCollectEnabled {
    self->_confirmCollectEnabled = confirmCollectEnabled;
    return;
}

// [0x1ab61c..0x1ab660] // Keys: DYInsExtraLiveViewerCount
- (BOOL)liveRealtimeViewerCountEnabled {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x1ab658;
    r2 = [self defaults];
    r3 = [(id)r2 boolForKey:@"DYInsExtraLiveViewerCount"];

label_0x1ab658: ;
    return v0;
}

// [0x1ab660..0x1ab698] // Keys: DYInsExtraLiveViewerCount
- (void)setLiveRealtimeViewerCountEnabled:(BOOL)liveRealtimeViewerCountEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:liveRealtimeViewerCountEnabled forKey:@"DYInsExtraLiveViewerCount"];
    return;
}

// [0x1ab698..0x1ab6dc] // Keys: DYInsExtra_AutoSparkEnabled
- (BOOL)autoSparkEnabled {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x1ab6d4;
    r2 = [self defaults];
    r3 = [(id)r2 boolForKey:@"DYInsExtra_AutoSparkEnabled"];

label_0x1ab6d4: ;
    return v0;
}

// [0x1ab6dc..0x1ab714] // Keys: DYInsExtra_AutoSparkEnabled
- (void)setAutoSparkEnabled:(BOOL)autoSparkEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:autoSparkEnabled forKey:@"DYInsExtra_AutoSparkEnabled"];
    return;
}

// [0x1ab714..0x1ab768] // Keys: DYInsExtra_AutoSparkMsgText
- (id)autoSparkMessageText {
    DYVal r1, r2, r3;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"DYInsExtra_AutoSparkMsgText"];
    r3 = [(id)r2 length];
    return ((r3 == 0) ? @"🔥" : r2);
}

// [0x1ab768..0x1ab7c8] // Keys: DYInsExtra_AutoSparkMsgText
- (void)setAutoSparkMessageText:(id)autoSparkMessageText {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x1abdd4(autoSparkMessageText, autoSparkMessageText);
    r2 = [self defaults];
    r3 = [(id)r1 length];
    r4 = [(id)r2 setObject:((r3 == 0) ? @"🔥" : r1) forKey:@"DYInsExtra_AutoSparkMsgText"];
    return;
}

// [0x1ab7c8..0x1ab800] // Keys: DYInsExtra_AutoSparkTimeWinOn
- (BOOL)autoSparkTimeWindowEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"DYInsExtra_AutoSparkTimeWinOn"];
    return r2;
}

// [0x1ab800..0x1ab838] // Keys: DYInsExtra_AutoSparkTimeWinOn
- (void)setAutoSparkTimeWindowEnabled:(BOOL)autoSparkTimeWindowEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:autoSparkTimeWindowEnabled forKey:@"DYInsExtra_AutoSparkTimeWinOn"];
    return;
}

// [0x1ab838..0x1ab8bc] // Keys: DYInsExtra_AutoSparkStartMin
- (NSInteger)autoSparkStartMinute {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"DYInsExtra_AutoSparkStartMin"];
    if (!r2) goto label_0x1ab8b0;
    r3 = [self defaults];
    r4 = [(id)r3 integerForKey:@"DYInsExtra_AutoSparkStartMin"];
    goto label_0x1ab8b4;

label_0x1ab8b0: ;

label_0x1ab8b4: ;
    return v0;
}

// [0x1ab8bc..0x1ab900] // Keys: DYInsExtra_AutoSparkStartMin
- (void)setAutoSparkStartMinute:(NSInteger)autoSparkStartMinute {
    DYVal r1, r2;
    DYVal v8;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((v8 < 0x59f) ? v8 : 0x59f) forKey:@"DYInsExtra_AutoSparkStartMin"];
    return;
}

// [0x1ab900..0x1ab984] // Keys: DYInsExtra_AutoSparkEndMin
- (NSInteger)autoSparkEndMinute {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"DYInsExtra_AutoSparkEndMin"];
    if (!r2) goto label_0x1ab978;
    r3 = [self defaults];
    r4 = [(id)r3 integerForKey:@"DYInsExtra_AutoSparkEndMin"];
    goto label_0x1ab97c;

label_0x1ab978: ;

label_0x1ab97c: ;
    return v0;
}

// [0x1ab984..0x1ab9c8] // Keys: DYInsExtra_AutoSparkEndMin
- (void)setAutoSparkEndMinute:(NSInteger)autoSparkEndMinute {
    DYVal r1, r2;
    DYVal v8;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((v8 < 0x59f) ? v8 : 0x59f) forKey:@"DYInsExtra_AutoSparkEndMin"];
    return;
}

// [0x1ab9c8..0x1aba00] // Keys: DYInsExtra_AutoSparkShowToast
- (BOOL)autoSparkShowToast {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"DYInsExtra_AutoSparkShowToast"];
    return r2;
}

// [0x1aba00..0x1aba38] // Keys: DYInsExtra_AutoSparkShowToast
- (void)setAutoSparkShowToast:(BOOL)autoSparkShowToast {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:autoSparkShowToast forKey:@"DYInsExtra_AutoSparkShowToast"];
    return;
}

// [0x1aba38..0x1aba70] // Keys: DYInsExtra_AutoSparkShowAllDone
- (BOOL)autoSparkShowAllDoneToast {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"DYInsExtra_AutoSparkShowAllDone"];
    return r2;
}

// [0x1aba70..0x1abaa8] // Keys: DYInsExtra_AutoSparkShowAllDone
- (void)setAutoSparkShowAllDoneToast:(BOOL)autoSparkShowAllDoneToast {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:autoSparkShowAllDoneToast forKey:@"DYInsExtra_AutoSparkShowAllDone"];
    return;
}

// [0x1abaa8..0x1abae0] // Keys: DYInsExtra_AutoSparkAutoCheckOnLaunch
- (BOOL)autoSparkAutoCheckOnLaunch {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"DYInsExtra_AutoSparkAutoCheckOnLaunch"];
    return r2;
}

// [0x1abae0..0x1abb18] // Keys: DYInsExtra_AutoSparkAutoCheckOnLaunch
- (void)setAutoSparkAutoCheckOnLaunch:(BOOL)autoSparkAutoCheckOnLaunch {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:autoSparkAutoCheckOnLaunch forKey:@"DYInsExtra_AutoSparkAutoCheckOnLaunch"];
    return;
}

// [0x1abb18..0x1abb50] // Keys: DYInsExtra_AutoSparkHideAllToast
- (BOOL)autoSparkHideAllToast {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"DYInsExtra_AutoSparkHideAllToast"];
    return r2;
}

// [0x1abb50..0x1abb88] // Keys: DYInsExtra_AutoSparkHideAllToast
- (void)setAutoSparkHideAllToast:(BOOL)autoSparkHideAllToast {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:autoSparkHideAllToast forKey:@"DYInsExtra_AutoSparkHideAllToast"];
    return;
}

// [0x1abb88..0x1abbcc] // Keys: DYInsExtra_RecallGuardEnabled
- (BOOL)recallGuardEnabled {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x1abbc4;
    r2 = [self defaults];
    r3 = [(id)r2 boolForKey:@"DYInsExtra_RecallGuardEnabled"];

label_0x1abbc4: ;
    return v0;
}

// [0x1abbcc..0x1abc04] // Keys: DYInsExtra_RecallGuardEnabled
- (void)setRecallGuardEnabled:(BOOL)recallGuardEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:recallGuardEnabled forKey:@"DYInsExtra_RecallGuardEnabled"];
    return;
}

// [0x1abc04..0x1abc3c] // Keys: DYInsExtra_RecallShowToast
- (BOOL)recallShowToast {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"DYInsExtra_RecallShowToast"];
    return r2;
}

// [0x1abc3c..0x1abc74] // Keys: DYInsExtra_RecallShowToast
- (void)setRecallShowToast:(BOOL)recallShowToast {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:recallShowToast forKey:@"DYInsExtra_RecallShowToast"];
    return;
}

// [0x1abc74..0x1abcb8] // Keys: DYInsExtra_MiniAppAdSkipEnabled
- (BOOL)miniAppAdSkipEnabled {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x1abcb0;
    r2 = [self defaults];
    r3 = [(id)r2 boolForKey:@"DYInsExtra_MiniAppAdSkipEnabled"];

label_0x1abcb0: ;
    return v0;
}

// [0x1abcb8..0x1abcf0] // Keys: DYInsExtra_MiniAppAdSkipEnabled
- (void)setMiniAppAdSkipEnabled:(BOOL)miniAppAdSkipEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:miniAppAdSkipEnabled forKey:@"DYInsExtra_MiniAppAdSkipEnabled"];
    return;
}

// [0x1abcf0..0x1abd28] // Keys: DYInsExtra_MiniAppAdSkipMode
- (NSInteger)miniAppAdSkipMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"DYInsExtra_MiniAppAdSkipMode"];
    return (r2 == 1);
}

// [0x1abd28..0x1abd64] // Keys: DYInsExtra_MiniAppAdSkipMode
- (void)setMiniAppAdSkipMode:(NSInteger)miniAppAdSkipMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:(miniAppAdSkipMode == 1) forKey:@"DYInsExtra_MiniAppAdSkipMode"];
    return;
}

// [0x1abd64..0x1abd9c] // Keys: DYInsExtra_MiniAppAdSkipToast
- (BOOL)miniAppAdSkipShowToast {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"DYInsExtra_MiniAppAdSkipToast"];
    return r2;
}

// [0x1abd9c..0x1abdd4] // Keys: DYInsExtra_MiniAppAdSkipToast
- (void)setMiniAppAdSkipShowToast:(BOOL)miniAppAdSkipShowToast {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:miniAppAdSkipShowToast forKey:@"DYInsExtra_MiniAppAdSkipToast"];
    return;
}

// [0x1abe40..0x1abe8c]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d528 != -1) goto label_0x1abe74;

label_0x1abe5c: ;
    return g_data_0x88d520;

label_0x1abe74: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88d528, __global_block_0x1abf0c);
    goto label_0x1abe5c;
    return (id)DYVal();
}

// [0x1abe8c..0x1abf00] // Keys: DYInsSettingsCustomName
+ (id)pluginDisplayName {
    DYVal r1, r2, r3, r4;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:@"DYInsSettingsCustomName"];
    r3 = hook_or_fn_0x1abdd4(r2, @"DYInsSettingsCustomName");
    r4 = [(id)r3 length];
    return ((r4 == 0) ? @"DYins" : r3);
}

// [0x1abf00..0x1abf0c]
+ (id)pluginVersion {
    return @"1.1.8";
}

@end
