// ============================================================================
//  TKKSCountdownBarView.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSCountdownBarView : UIView
//  Layout    : Binary Class @ 0x8829b0 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 20 methods, 7 helper/hook funcs
//  Class Refs: NSDate, NSDateFormatter, NSString, TKKSConfig, TKKSGlassCardView, UIColor, UIFont, UIImage (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x133b6c..0x133bac] // GlobalBlock struct @ 0x73e1d0 | Refs: UIColor
DYVal __global_block_invoke_0x133b6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 userInterfaceStyle];
    r2 = [UIColor colorWithWhite:arg2 alpha:arg3];
    return r2;
}

// [0x133bac..0x133bf0] // GlobalBlock struct @ 0x73e210 | Refs: UIColor
DYVal __global_block_invoke_0x133bac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 userInterfaceStyle];
    r2 = [UIColor colorWithWhite:arg2 alpha:arg3];
    return r2;
}

// [0x133bf0..0x133c74]
DYVal hook_or_fn_0x133bf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x133c3c;
    r1 = [(id)*(arg0 + 0x20) activeStyle];
    if (r1 != 5) goto label_0x133c44;
    r2 = [(id)*(arg0 + 0x20) refreshClockValues];
    goto label_0x133c64;
    r3 = [(id)arg1 invalidate];
    goto label_0x133c68;

label_0x133c44: ;
    r4 = [(id)v0 activeStyle];
    if (r4 != 1) goto label_0x133c68;
    r5 = [(id)*(arg0 + 0x20) refreshTimeCapsuleValues];

label_0x133c64: ;

label_0x133c68: ;
    return arg1;

label_0x133c3c: ;
    return (DYVal)DYVal();
}

// [0x133c74..0x133c9c] // Refs: UISelectionFeedbackGenerator
DYVal hook_or_fn_0x133c74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [[UISelectionFeedbackGenerator alloc] init];
    r2 = [(id)r1 selectionChanged];
    return r1;
}

// [0x133c9c..0x133cb8]
DYVal hook_or_fn_0x133c9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

// [0x133cb8..0x133cc0]
DYVal hook_or_fn_0x133cb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] refreshFortuneValues];
}

// [0x133cc0..0x133cc8]
DYVal hook_or_fn_0x133cc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] refreshTimeCapsuleValues];
}

#pragma mark - @implementation TKKSCountdownBarView

@implementation TKKSCountdownBarView

// [0x133cc8..0x133f68]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x133f5c;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [[TKKSGlassCardView alloc] initWithCornerRadius:r2 tintAlpha:v3];
    r1->_countdownBar = r4;
    r5 = [r1->_countdownBar setCardMaterialKey:@"card_countdown"];
    r6 = [r1->_countdownBar setInteractiveGlass:1];
    r7 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleCountdownTap)];
    r8 = [r1->_countdownBar addGestureRecognizer:r7];
    r9 = [(id)r1 addSubview:r1->_countdownBar];
    r10 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:@selector(handleCountdownTap)];
    r11 = [UIImage systemImageNamed:@"calendar" withConfiguration:r10];
    r12 = [[UIImageView alloc] initWithImage:r11];
    r1->_calIcon = r12;
    r13 = [UIColor colorWithRed:r11 green:r10 blue:v4 alpha:v5];
    r14 = [r1->_calIcon setTintColor:r13];
    r15 = [r1->_calIcon setContentMode:1];
    r16 = [r1->_countdownBar contentView];
    r17 = [(id)r16 addSubview:r1->_calIcon];
    r18 = [[UILabel alloc] init];
    r1->_countdownTextLabel = r18;
    r19 = [UIFont systemFontOfSize:r1->_calIcon weight:r10];
    r20 = [r1->_countdownTextLabel setFont:r19];
    r21 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r22 = [r1->_countdownTextLabel setTextColor:r21];
    r23 = [r1->_countdownBar contentView];
    r24 = [(id)r23 addSubview:r1->_countdownTextLabel];
    r25 = [[UILabel alloc] init];
    r1->_countdownBadgeLabel = r25;
    r26 = [UIFont systemFontOfSize:r1->_countdownTextLabel weight:r10];
    r27 = [r1->_countdownBadgeLabel setFont:r26];
    r28 = [UIColor whiteColor];
    r29 = [r1->_countdownBadgeLabel setTextColor:r28];
    r30 = [r1->_countdownBadgeLabel setTextAlignment:1];
    r31 = [UIColor colorWithRed:1 green:r10 blue:v4 alpha:v5];
    r32 = [r1->_countdownBadgeLabel setBackgroundColor:r31];
    r33 = [r1->_countdownBadgeLabel layer];
    r34 = [(id)r33 setCornerRadius:12.5];
    r35 = [r1->_countdownBadgeLabel setClipsToBounds:1];
    r36 = [r1->_countdownBar contentView];
    r37 = [(id)r36 addSubview:r1->_countdownBadgeLabel];
    r38 = [(id)r1 reloadFromConfig];

label_0x133f5c: ;
    return r1;
}

// [0x133f68..0x133fb4]
- (void)handleCountdownTap {
    DYVal r1, r2;
    r1 = [self onTapCountdown];
    if (!r1) goto label_0x133fac;
    r2 = [self onTapCountdown];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x133fac: ;
    return;
}

// [0x133fb4..0x133fc4]
- (double)preferredHeight {
    return 44;
}

// [0x133fc4..0x1341f8]
- (void)reloadFromConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    r1 = [TKKSConfig shared];
    r2 = [self cardInstanceId];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x134034;
    r4 = [self instanceConfig];
    r5 = [(id)r4 count];
    if (!r5) goto label_0x13403c;
    r6 = [self instanceConfig];
    goto label_0x134040;

label_0x134034: ;
    goto label_0x134044;

label_0x13403c: ;
    r7 = [0 objectForKeyedSubscript:@"label"];
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, @"label");
    if (!(r9 & 1)) goto label_0x1340a4;
    r10 = [0 objectForKeyedSubscript:@"label"];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x1340a4;
    r12 = [0 objectForKeyedSubscript:@"label"];
    goto label_0x1340bc;

label_0x1340a4: ;
    r13 = [(id)r1 countdownLabel];
    if (!(r9 & 1)) goto label_0x1340c0;
    r14 = [(id)r1 daysUntilCountdownTarget];
    if (!0) goto label_0x134184;
    r15 = [0 objectForKeyedSubscript:@"targetDate"];
    r16 = [NSString class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, @"targetDate");
    if (!(r17 & 1)) goto label_0x134180;
    r18 = [0 objectForKeyedSubscript:@"targetDate"];
    r19 = [(id)r18 length];
    if (!r19) goto label_0x134184;
    r20 = [[NSDateFormatter alloc] init];
    r21 = [(id)r20 setDateFormat:@"yyyy-MM-dd"];
    r22 = [0 objectForKeyedSubscript:@"targetDate"];
    r23 = [(id)r20 dateFromString:r22];
    if (!r23) goto label_0x13417c;
    r24 = [NSDate date];
    r25 = [(id)r23 timeIntervalSinceDate:r24];

label_0x134184: ;
    r26 = [NSString stringWithFormat:@"距离 %@ 还有"];
    r27 = [self->_countdownTextLabel setText:r26];
    r28 = [NSString stringWithFormat:@"%ld 天"];
    r29 = [self->_countdownBadgeLabel setText:r28];
    r30 = [self setNeedsLayout];
    return;

label_0x134040: ;
label_0x134044: ;
label_0x1340bc: ;
label_0x1340c0: ;
label_0x13417c: ;
label_0x134180: ;
    return;
}

// [0x1341f8..0x1342c8]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v2;
    double d10 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    if (d2 ls 0.0) goto label_0x1342c0;
    r3 = [self->_countdownBar setFrame:CGRectMake(16, 0.0, d2, d3)];
    r4 = [self->_calIcon setFrame:CGRectMake(18, 13, 18, 18)];
    r5 = [self->_countdownBadgeLabel sizeThatFits:v2];
    r6 = [self->_countdownBadgeLabel setFrame:CGRectMake((((d2 + -32) + -14) - d10), 9.5, 18, 25)];
    r7 = [self->_countdownTextLabel setFrame:CGRectMake((((d2 + -32) + -44) - d10), 0.0, ((((d2 + -32) + -44) - d10) + -22), 25)];

label_0x1342c0: ;
    return;
}

// [0x1342c8..0x1342d4]
- (id)cardInstanceId {
    return self->_cardInstanceId;
}

// [0x1342d4..0x1342e0]
- (void)setCardInstanceId:(id)cardInstanceId {
    self->_cardInstanceId = cardInstanceId;
    return;
}

// [0x1342e0..0x1342ec]
- (id)instanceConfig {
    return self->_instanceConfig;
}

// [0x1342ec..0x1342f8]
- (void)setInstanceConfig:(id)instanceConfig {
    self->_instanceConfig = instanceConfig;
    return;
}

// [0x1342f8..0x134304]
- (id /* block */)onTapCountdown {
    return self->_onTapCountdown;
}

// [0x134304..0x134310]
- (void)setOnTapCountdown:(id /* block */)onTapCountdown {
    self->_onTapCountdown = onTapCountdown;
    return;
}

// [0x134310..0x13431c]
- (id)countdownBar {
    return self->_countdownBar;
}

// [0x13431c..0x134348]
- (void)setCountdownBar:(id)countdownBar {
    self->_countdownBar = countdownBar;
    return;
}

// [0x134348..0x134354]
- (id)calIcon {
    return self->_calIcon;
}

// [0x134354..0x134380]
- (void)setCalIcon:(id)calIcon {
    self->_calIcon = calIcon;
    return;
}

// [0x134380..0x13438c]
- (id)countdownTextLabel {
    return self->_countdownTextLabel;
}

// [0x13438c..0x1343b8]
- (void)setCountdownTextLabel:(id)countdownTextLabel {
    self->_countdownTextLabel = countdownTextLabel;
    return;
}

// [0x1343b8..0x1343c4]
- (id)countdownBadgeLabel {
    return self->_countdownBadgeLabel;
}

// [0x1343c4..0x1343f0]
- (void)setCountdownBadgeLabel:(id)countdownBadgeLabel {
    self->_countdownBadgeLabel = countdownBadgeLabel;
    return;
}

// [0x1343f0..0x13442c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
