// ============================================================================
//  DIDYskinFriendSelectVC.mm
//  Subsystem : TKKS / Core
//  Hierarchy : DIDYskinFriendSelectVC : UIViewController <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x8816a0 | Instance Size: 64 bytes
//  Members   : 7 ivars, 11 properties, 24 methods, 21 helper/hook funcs
//  Pref Keys : DYInsDYskinMsgBoardCardStyle, DYInsDYskinProfileBgMode
//  Class Refs: DAITheme, NSArray, NSCharacterSet, NSMutableArray, NSMutableSet, NSString, NSUserDefaults, TKKSGlassCardView (+11 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x113fd8..0x114004] // GlobalBlock struct @ 0x73dee8
DYVal __global_block_invoke_0x113fd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 setPlaceholder:@"#0A84FF"];
    r2 = [(id)arg1 setClearButtonMode:1];
    return arg1;
}

// [0x114004..0x1140a4] // Keys: DYInsDYskinMsgBoardCardStyle | Refs: NSUserDefaults
DYVal hook_or_fn_0x114004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [arg0[0x20] setBoardCardStyle:arg0[0x30]];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 setInteger:arg0[0x30] forKey:@"DYInsDYskinMsgBoardCardStyle"];
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 synchronize];
    r6 = [(id)*(arg0 + 0x28) tableView];
    r7 = [(id)r6 reloadData];
    r8 = [(id)*(arg0 + 0x28) selectedIndex];
    r9 = [(id)*(arg0 + 0x28) rebuildPreviewForIndex:r8];
    return *(arg0 + 0x28);
}

// [0x1140a4..0x114144] // Keys: DYInsDYskinProfileBgMode | Refs: NSUserDefaults
DYVal hook_or_fn_0x1140a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [arg0[0x20] setProfileBackgroundMode:arg0[0x30]];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 setInteger:arg0[0x30] forKey:@"DYInsDYskinProfileBgMode"];
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 synchronize];
    r6 = [(id)*(arg0 + 0x28) tableView];
    r7 = [(id)r6 reloadData];
    r8 = [(id)*(arg0 + 0x28) selectedIndex];
    r9 = [(id)*(arg0 + 0x28) rebuildPreviewForIndex:r8];
    return *(arg0 + 0x28);
}

// [0x114144..0x1141a0]
DYVal hook_or_fn_0x114144(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg0 setChatTimelineNicknameColorHex:arg2];
    r2 = [(id)*(arg0 + 0x30) tableView];
    r3 = [(id)r2 reloadData];
    r4 = [(id)*(arg0 + 0x30) selectedIndex];
    r5 = [(id)*(arg0 + 0x30) rebuildPreviewForIndex:r4];
    return *(arg0 + 0x30);
}

// [0x1141a0..0x114294] // Refs: UIAlertAction, UIAlertController
DYVal hook_or_fn_0x1141a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x38;
    r1 = [UIAlertController alertControllerWithTitle:@"自定义时间轴昵称颜色" message:@"输入 6 位十六进制颜色，例如 #FF7EB6（留空恢复默认）" preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:&local_0x38];
    r3 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r4 = [(id)r1 addAction:r3];
    r5 = [UIAlertAction actionWithTitle:@"保存" style:0 handler:&local_0x0];
    r6 = [(id)r1 addAction:r5];
    r7 = [(id)*(arg0 + 0x30) presentViewController:r1 animated:1 completion:0];
    return r1;
    goto label_0x11428c;
    r8 = __Unwind_Resume(r1, (arg0 + 0x30), r1, 1);

label_0x11428c: ;
    return (DYVal)DYVal();
}

// [0x114294..0x1142c8]
DYVal hook_or_fn_0x114294(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 setPlaceholder:@"#4DA3FF"];
    r2 = [(id)arg1 setText:arg0[0x20]];
    r3 = [(id)arg1 setClearButtonMode:1];
    return arg1;
}

// [0x1142c8..0x1143d8] // Refs: NSCharacterSet
DYVal hook_or_fn_0x1142c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [arg0[0x20] textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)r3 stringByTrimmingCharactersInSet:r4];
    r6 = [((r5 == 0) ? @"" : r5) length];
    if (!r6) goto label_0x11438c;
    r7 = [((r5 == 0) ? @"" : r5) hasPrefix:@"#"];
    if ((r7 & 1)) goto label_0x11438c;
    r8 = [@"#" stringByAppendingString:((r5 == 0) ? @"" : r5)];
    r9 = [arg0[0x28] setChatTimelineNicknameColorHex:r8];
    r10 = [(id)*(arg0 + 0x30) tableView];
    r11 = [(id)r10 reloadData];
    r12 = [(id)*(arg0 + 0x30) selectedIndex];
    r13 = [(id)*(arg0 + 0x30) rebuildPreviewForIndex:r12];
    return r8;

label_0x11438c: ;
    return (DYVal)DYVal();
}

// [0x1143d8..0x114414]
DYVal hook_or_fn_0x1143d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) applyMistRulerValue:arg1 forTag:arg0[0x28]];
    r2 = [(id)*(arg0 + 0x20) syncStageMistOverlays];
    return *(arg0 + 0x20);
}

// [0x114414..0x114470]
DYVal hook_or_fn_0x114414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)*(arg0 + 0x20) applyMistRulerValue:arg1 forTag:arg0[0x28]];
    r2 = [(id)*(arg0 + 0x20) syncStageMistOverlays];
    r3 = [(id)*(arg0 + 0x20) tableView];
    r4 = [(id)r3 reloadData];
    return *(arg0 + 0x20);
}

// [0x114470..0x114504] // Refs: NSUserDefaults
DYVal hook_or_fn_0x114470(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setBool:(((arg2 hi 2) ? 0 : arg2) != 0) forKey:arg0];
    r3 = [(id)r1 setBool:(((arg2 hi 2) ? 0 : arg2) == 2) forKey:arg1];
    r4 = [(id)arg0 stringByAppendingString:@".DISeg"];
    r5 = [(id)r1 setInteger:((arg2 hi 2) ? 0 : arg2) forKey:r4];
    r6 = [(id)r1 synchronize];
    return r1;
}

// [0x114504..0x114608] // Refs: TKKSGlassCardView, UIImageView
DYVal hook_or_fn_0x114504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [[TKKSGlassCardView alloc] initWithCornerRadius:arg2 tintAlpha:v30];
    r2 = [(id)r1 setCapsuleShape:1];
    r3 = [(id)r1 setFrame:CGRectMake((d8 * 0.5), 0.16, d2, d3)];
    r4 = [(id)r1 bounds];
    r5 = DY_SDK_CALL(CGRectInset, r4, arg1, 1, v30);
    r6 = [[UIImageView alloc] initWithFrame:CGRectMake((d8 * 0.5), 0.16, d2, d3)];
    r7 = [(id)arg0 imageWithRenderingMode:((arg2 != 0) ? 1 : (1 + 1))];
    r8 = [(id)r6 setImage:r7];
    r9 = [(id)r6 setTintColor:arg1];
    r10 = [(id)r6 setContentMode:1];
    r11 = [(id)r6 layer];
    r12 = [(id)r11 setCornerRadius:(d8 * 0.5)];
    r13 = [(id)r6 setClipsToBounds:arg2];
    r14 = [(id)r1 contentView];
    r15 = [(id)r14 addSubview:r6];
    return r1;
}

// [0x114608..0x114704] // Refs: NSString
DYVal hook_or_fn_0x114608(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v8;
    if (!arg0) goto label_0x1146d0;
    r1 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x1146d8;

label_0x114648: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x114658;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r3 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r3);
    if (!(r4 & 1)) goto label_0x11469c;
    r5 = objc_msgSend(arg0, r3, v2);
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6);
    if (!(r7 & 1)) goto label_0x114698;
    r8 = [(id)r5 length];
    if (r8) goto label_0x1146dc;
    if ((0 + 1) < r1) goto label_0x11464c;
    goto label_0x1146bc;
    if (r6 != 1) goto label_0x114700;
    r9 = DY_SDK_CALL(objc_begin_catch, r5, r6);
    r10 = DY_SDK_CALL(objc_end_catch, r9, r6);
    goto label_0x11469c;
    r11 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x114648;
    goto label_0x1146dc;
    goto label_0x1146e0;
    if ((*stack_chk_guard) != (*v8)) goto label_0x1146fc;
    return @"";

label_0x1146fc: ;

label_0x114700: ;
    r12 = __Unwind_Resume();

label_0x11464c: ;
label_0x114658: ;
label_0x114698: ;
label_0x11469c: ;
label_0x1146bc: ;
label_0x1146d0: ;
label_0x1146d8: ;
label_0x1146dc: ;
label_0x1146e0: ;
    return (DYVal)DYVal();
}

// [0x114704..0x1149a8] // Refs: UIFont, UIImageView
DYVal hook_or_fn_0x114704(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v22, v24, v25, v3, v30, v6, v8;
    double d0 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [arg0[0x20] telegramGroupHeaderEnabled];
    if (!r1) goto label_0x114774;
    r2 = [arg0[0x20] telegramAvatarSize];
    r3 = [arg0[0x20] telegramGroupSpacing];
    r4 = [arg0[0x20] telegramAvatarAlign];
    if (!r4) goto label_0x114758;
    r5 = [arg0[0x20] telegramAvatarAlign];
    if (r5 != 1) goto label_0x114788;

label_0x114758: ;
    if (arg0[0x78] != 1) goto label_0x1147a8;
    goto label_0x11479c;

label_0x114774: ;
    return v30;

label_0x114788: ;
    if (arg0[0x78] != 1) goto label_0x1147a4;

label_0x11479c: ;
    goto label_0x1147a8;

label_0x1147a4: ;
    r6 = [[UIImageView alloc] initWithImage:arg0[((arg0[0x78] != 0) ? 40 : 48)]];
    r7 = [(id)r6 setFrame:CGRectMake(arg0[0x60][0x8][0x18], (d11 - d8), d2, d3)];
    r8 = [arg0[0x20] telegramAvatarShapeMode];
    if (r8 != 1) goto label_0x1147fc;
    goto label_0x11481c;

label_0x1147fc: ;
    r9 = [arg0[0x20] telegramAvatarShape];

label_0x11481c: ;
    r10 = [(id)r6 layer];
    r11 = [(id)r10 setCornerRadius:d0];
    r12 = [(id)r6 setClipsToBounds:1];
    r13 = [arg0[0x38] addSubview:r6];
    r14 = [arg0[0x20] telegramDateFormat];
    r15 = [arg0[0x20] telegramHeaderFontSize];
    r16 = [UIFont systemFontOfSize:r6 weight:v3];
    r17 = [arg0[0x48] objectAtIndexedSubscript:((v8 < 2) ? v8 : 2)];
    r18 = [arg0[0x20] telegramHeaderFontSize];
    r19 = [arg0[0x20] telegramHeaderFontSize];
    r20 = [(id)v25 previewLabel:r17 font:r16 color:arg0[0x50] frame:v22 align:v6];
    r21 = [(id)v24 addSubview:r20];
    r22 = [arg0[0x58] objectForKeyedSubscript:@"date2"];
    r23 = [arg0[0x20] telegramHeaderFontSize];
    r24 = [(id)v24 previewLabel:r22 font:r16 color:arg0[0x50] frame:v22 align:v6];
    r25 = [(id)r17 addSubview:r24];
    *(arg0[0x60][0x8] + 0x18) = ((d11 + 6) + arg0[0x60][0x8][0x18]);
    return r6;

label_0x1147a8: ;
    return (DYVal)DYVal();
}

// [0x1149a8..0x1149e8]
DYVal hook_or_fn_0x1149a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x60), arg1[0x60], 8, arg3);
}

// [0x1149e8..0x114a28]
DYVal hook_or_fn_0x1149e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x60], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x114a28..0x114a6c]
DYVal hook_or_fn_0x114a28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4;
    r1 = [(id)*(arg0 + 0x20) showPreviewLongPressMenuForItem:arg1 anchorView:arg2 point:v4];
    return *(arg0 + 0x20);
}

// [0x114a6c..0x114b30]
DYVal hook_or_fn_0x114a6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x114b28;
    if (!*(arg0 + 0x28)) goto label_0x114b1c;
    if (!*(arg0 + 0x30)) goto label_0x114b28;
    r1 = [(id)*(arg0 + 0x30) preferredHeight];
    r2 = [(id)*(arg0 + 0x30) setFrame:CGRectMake(0.0, d1, d2, d3)];
    r3 = [(id)*(arg0 + 0x28) setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r4 = [(id)*(arg0 + 0x20) setActiveNaturalSize:arg2];
    r5 = [(id)*(arg0 + 0x20) layoutActivePreviewInStage];

label_0x114b1c: ;
    return *(arg0 + 0x20);

label_0x114b28: ;
    return v0;
}

// [0x114b30..0x114b74]
DYVal hook_or_fn_0x114b30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4;
    r1 = [(id)*(arg0 + 0x20) showPreviewLongPressMenuForItem:arg1 anchorView:arg2 point:v4];
    return *(arg0 + 0x20);
}

// [0x114b74..0x114c34]
DYVal hook_or_fn_0x114b74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x114c2c;
    if (!*(arg0 + 0x28)) goto label_0x114c20;
    if (!*(arg0 + 0x30)) goto label_0x114c2c;
    r1 = [(id)*(arg0 + 0x30) preferredHeight];
    r2 = [(id)*(arg0 + 0x30) setFrame:CGRectMake(0.0, d1, d2, d3)];
    r3 = [(id)*(arg0 + 0x28) setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r4 = [(id)*(arg0 + 0x20) setActiveNaturalSize:arg2];
    r5 = [(id)*(arg0 + 0x20) layoutActivePreviewInStage];

label_0x114c20: ;
    return *(arg0 + 0x20);

label_0x114c2c: ;
    return v0;
}

// [0x114c34..0x114c78]
DYVal hook_or_fn_0x114c34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4;
    r1 = [(id)*(arg0 + 0x20) showPreviewLongPressMenuForItem:arg1 anchorView:arg2 point:v4];
    return *(arg0 + 0x20);
}

// [0x114c78..0x114cd4]
DYVal hook_or_fn_0x114c78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = [arg0[0x20] window];
    if (!r1) goto label_0x114ccc;
    r2 = [arg0[0x20] superview];
    if (!r2) goto label_0x114ccc;
    return [arg0[0x20] setCardVisibleOnScreen:1];

label_0x114ccc: ;
    return v0;
}

#pragma mark - @implementation DIDYskinFriendSelectVC

@implementation DIDYskinFriendSelectVC

// [0x114cd4..0x11529c]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89;
    DYVal local_0x20, local_0x70;
    DYVal stack_chk_guard, v8;
    double d2 = 0.0, d3 = 0.0;
    r1 = [super viewDidLoad];
    r2 = [DAITheme canvasBg];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [self pageTitle];
    r6 = [self setTitle:((r5 == 0) ? @"选择好友" : r5)];
    r7 = [TKKSMessageStore latestKnownChatItems];
    r8 = [NSMutableArray array];
    r9 = [NSMutableArray array];
    r10 = [NSMutableSet set];
    r11 = [(id)r7 countByEnumeratingWithState:&local_0x20 objects:&local_0x70 count:16];
    if (!r11) goto label_0x114ea4;

label_0x114dd4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x114de4;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x114de4: ;
    r13 = [v8[0] identifier];
    r14 = [(id)r13 length];
    if (!r14) goto label_0x114e7c;
    r15 = [v8[0] identifier];
    r16 = [(id)r10 containsObject:r15];
    if ((r16 & 1)) goto label_0x114e8c;
    r17 = [v8[0] category];
    if (r17 == 2) goto label_0x114e8c;
    r18 = [self mutualPriorityMode];
    if (!r18) goto label_0x114e4c;
    r19 = [v8[0] category];
    if (r19) goto label_0x114e8c;

label_0x114e4c: ;
    r20 = [v8[0] identifier];
    r21 = [(id)r10 addObject:r20];
    r22 = [v8[0] isMutualFriend];
    if (!r22) goto label_0x114e84;
    goto label_0x114e88;
    goto label_0x114e8c;

label_0x114e84: ;
    r23 = [(id)r9 addObject:v8[0]];
    if ((0 + 1) < r11) goto label_0x114dd8;
    r24 = [(id)r7 countByEnumeratingWithState:&local_0x20 objects:&local_0x70 count:16];
    if (r24) goto label_0x114dd4;
    r25 = [(id)r8 copy];
    r26 = [self setMutualFriends:r25];
    r27 = [(id)r9 copy];
    r28 = [self setOtherFriends:r27];
    r29 = [self view];
    r30 = [(id)r29 bounds];
    r31 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r32 = [(id)r31 setAutoresizingMask:2];
    r33 = [DAITheme canvasBg];
    r34 = [(id)r31 setBackgroundColor:r33];
    r35 = [UIButton buttonWithType:1];
    r36 = [(id)r35 setFrame:CGRectMake(12, 9, d2, d3)];
    r37 = [(id)r35 setTitle:@"取消" forState:0];
    r38 = [DAITheme secondaryText];
    r39 = [(id)r35 setTitleColor:r38 forState:0];
    r40 = [UIFont systemFontOfSize:r38 weight:0];
    r41 = [(id)r35 titleLabel];
    r42 = [(id)r41 setFont:r40];
    r43 = [(id)r35 addTarget:self action:@selector(handleCancel) forControlEvents:64];
    r44 = [(id)r31 addSubview:r35];
    r45 = [self view];
    r46 = [(id)r45 bounds];
    r47 = [[UILabel alloc] initWithFrame:CGRectMake(76, 9, (d2 + -152), d3)];
    r48 = [(id)r47 setAutoresizingMask:2];
    r49 = [self pageTitle];
    r50 = [(id)r47 setText:((r49 == 0) ? @"选择好友" : r49)];
    r51 = [(id)r47 setTextAlignment:1];
    r52 = [UIFont systemFontOfSize:1 weight:@selector(handleCancel)];
    r53 = [(id)r47 setFont:r52];
    r54 = [DAITheme primaryText];
    r55 = [(id)r47 setTextColor:r54];
    r56 = [(id)r31 addSubview:r47];
    r57 = [UIButton buttonWithType:1];
    r58 = [self view];
    r59 = [(id)r58 bounds];
    r60 = [(id)r57 setFrame:CGRectMake(((d2 + -152) + -72), 9, (d2 + -152), d3)];
    r61 = [(id)r57 setAutoresizingMask:1];
    r62 = [(id)r57 setTitle:@"完成" forState:0];
    r63 = [DAITheme primaryText];
    r64 = [(id)r57 setTitleColor:r63 forState:0];
    r65 = [UIFont systemFontOfSize:r63 weight:0];
    r66 = [(id)r57 titleLabel];
    r67 = [(id)r66 setFont:r65];
    r68 = [(id)r57 addTarget:self action:@selector(handleSave) forControlEvents:64];
    r69 = [(id)r31 addSubview:r57];
    r70 = [self view];
    r71 = [(id)r70 addSubview:r31];
    r72 = [self view];
    r73 = [(id)r72 bounds];
    r74 = [self view];
    r75 = [(id)r74 bounds];
    r76 = [[UITableView alloc] initWithFrame:2 style:@selector(handleSave)];
    r77 = [self setTableView:r76];
    r78 = [self tableView];
    r79 = [(id)r78 setAutoresizingMask:18];
    r80 = [DAITheme canvasBg];
    r81 = [self tableView];
    r82 = [(id)r81 setBackgroundColor:r80];
    r83 = [self tableView];
    r84 = [(id)r83 setDataSource:self];
    r85 = [self tableView];
    r86 = [(id)r85 setDelegate:self];
    r87 = [self view];
    r88 = [self tableView];
    r89 = [(id)r87 addSubview:r88];
    if ((*stack_chk_guard) != 0xc04b000000000000) goto label_0x115298;
    return;

label_0x115298: ;

label_0x114dd8: ;
label_0x114e7c: ;
label_0x114e88: ;
label_0x114e8c: ;
label_0x114ea4: ;
    return;
}

// [0x11529c..0x115334]
- (void)handleCancel {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self navigationController];
    if (!r1) goto label_0x115328;
    r2 = [self navigationController];
    r3 = [(id)r2 viewControllers];
    r4 = [(id)r3 count];
    if (r4 < 2) goto label_0x115328;
    r5 = [self navigationController];
    r6 = [(id)r5 popViewControllerAnimated:1];
    return;
    [(id)r5 dismissViewControllerAnimated:1 completion:0];
    return;

label_0x115328: ;
    return;
}

// [0x115334..0x1153bc]
- (void)handleSave {
    DYVal r1, r2, r3, r4;
    r1 = [self onSave];
    if (!r1) goto label_0x1153a8;
    r2 = [self onSave];
    r3 = [self selectedIDs];
    r4 = [(id)r3 allObjects];
    (r2[0x10])(r2, ((r4 == 0) ? NSArray0__struct : r4));
    return;

label_0x1153a8: ;
    [self handleCancel];
    return;
}

// [0x1153bc..0x115490]
- (void)handleSelectAllMutual {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self mutualFriends];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x115460;

label_0x1153f0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x115400;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] identifier];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x11544c;
    r6 = [self selectedIDs];
    r7 = [(*v8)[0] identifier];
    r8 = [(id)r6 addObject:r7];
    if ((0 + 1) < r2) goto label_0x1153f4;
    r9 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x1153f0;
    r10 = [self tableView];
    r11 = [(id)r10 reloadData];
    if ((*stack_chk_guard) != (*v8)) goto label_0x11548c;
    return;

label_0x11548c: ;

label_0x1153f4: ;
label_0x115400: ;
label_0x11544c: ;
label_0x115460: ;
    return;
}

// [0x115490..0x1154f4]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [self mutualFriends];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x1154c4;
    goto label_0x1154ec;

label_0x1154c4: ;
    r3 = [self otherFriends];
    r4 = [(id)r3 count];

label_0x1154ec: ;
    return v0;
}

// [0x1154f4..0x1155c0]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self mutualFriends];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x115528;
    goto label_0x115548;

label_0x115528: ;
    r3 = [self otherFriends];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x1155ac;

label_0x115548: ;
    if (!titleForHeaderInSection) goto label_0x11556c;
    r5 = [self mutualPriorityMode];
    goto label_0x1155b4;

label_0x11556c: ;
    r6 = [((r5 != 0) ? @"其他消息列表好友" : @"其他好友与群聊") mutualFriends];
    r7 = [(id)r6 count];
    r8 = [NSString stringWithFormat:@"抖音互关好友（自动识别 %lu 人）"];
    goto label_0x1155b4;

label_0x1155ac: ;

label_0x1155b4: ;
    return @"请先进入一次「消息」页面加载好友列表";
}

// [0x1155c0..0x11568c]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [self mutualFriends];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x1155f4;
    goto label_0x115614;

label_0x1155f4: ;
    r3 = [self otherFriends];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x115684;

label_0x115614: ;
    if (!numberOfRowsInSection) goto label_0x115634;
    r5 = [self otherFriends];
    r6 = [(id)r5 count];
    goto label_0x115674;

label_0x115634: ;
    r7 = [self mutualFriends];
    r8 = [(id)r7 count];
    r9 = [self mutualPriorityMode];
    if (!r9) goto label_0x115674;
    r10 = [self mutualFriends];
    r11 = [(id)r10 count];

label_0x115678: ;
    return ((r11 == 0) ? r8 : (r8 + 1));

label_0x115684: ;
    goto label_0x115678;

label_0x115674: ;
    return (NSInteger)DYVal();
}

// [0x11568c..0x115a70]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56;
    DYVal v3, v4, v5;
    r1 = [cellForRowAtIndexPath section];
    if (r1) goto label_0x1157bc;
    r2 = [self mutualPriorityMode];
    if (!r2) goto label_0x1157bc;
    r3 = [self mutualFriends];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x1157b8;
    r5 = [cellForRowAtIndexPath row];
    if (r5) goto label_0x1157bc;
    r6 = [[UITableViewCell alloc] initWithStyle:0 reuseIdentifier:0];
    r7 = [DAITheme cardBg];
    r8 = [(id)r6 setBackgroundColor:r7];
    r9 = [(id)r6 textLabel];
    r10 = [(id)r9 setText:@"一键全选所有互关好友"];
    r11 = [UIFont systemFontOfSize:@"一键全选所有互关好友" weight:0];
    r12 = [(id)r6 textLabel];
    r13 = [(id)r12 setFont:r11];
    r14 = [UIColor colorWithRed:r11 green:0 blue:v4 alpha:v5];
    r15 = [(id)r6 textLabel];
    r16 = [(id)r15 setTextColor:r14];
    r17 = [(id)r6 textLabel];
    r18 = [(id)r17 setTextAlignment:1];
    goto label_0x115a50;

label_0x1157bc: ;
    r19 = [tableView dequeueReusableCellWithIdentifier:@"FriendPickCell"];
    if (r19) goto label_0x1157f0;
    r20 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:@"FriendPickCell"];

label_0x1157f0: ;
    r21 = [DAITheme cardBg];
    r22 = [(id)r20 setBackgroundColor:r21];
    r23 = [cellForRowAtIndexPath section];
    if (r23) goto label_0x115844;
    r24 = [(id)r15 mutualPriorityMode];
    if (!r24) goto label_0x115844;
    r25 = [(id)r15 mutualFriends];
    r26 = [(id)r25 count];
    if (!r26) goto label_0x115a68;
    r27 = [cellForRowAtIndexPath row];
    goto label_0x115854;

label_0x115844: ;
    r28 = [cellForRowAtIndexPath row];
    if (!0) goto label_0x115858;
    r29 = [cellForRowAtIndexPath section];
    if (!r29) goto label_0x115874;
    r30 = [(id)r15 otherFriends];
    goto label_0x115884;

label_0x115874: ;
    r31 = [(id)r15 mutualFriends];
    r32 = [(id)r31 objectAtIndexedSubscript:r28];
    r33 = [(id)r15 selectedIDs];
    r34 = [(id)r32 identifier];
    r35 = [(id)r33 containsObject:((r34 == 0) ? @"" : r34)];
    r36 = [(id)r32 title];
    r37 = [(id)r36 length];
    if (!r37) goto label_0x115910;
    r38 = [(id)r32 title];
    goto label_0x115914;

label_0x115910: ;

label_0x115914: ;
    r39 = [(id)r20 textLabel];
    r40 = [(id)r39 setText:@"好友"];
    if (!r37) goto label_0x115934;
    r41 = [UIFont systemFontOfSize:@"好友" weight:v3];
    r42 = [(id)r20 textLabel];
    r43 = [(id)r42 setFont:r41];
    r44 = [DAITheme primaryText];
    r45 = [(id)r20 textLabel];
    r46 = [(id)r45 setTextColor:r44];
    r47 = [(id)r32 isMutualFriend];
    if (!(r47 & 1)) goto label_0x1159b0;
    goto label_0x1159c4;
    r48 = [(id)r32 category];

label_0x1159c4: ;
    r49 = [(id)r20 detailTextLabel];
    r50 = [(id)r49 setText:((r48 == 1) ? @"群聊" : @"好友")];
    r51 = [DAITheme secondaryText];
    r52 = [(id)r20 detailTextLabel];
    r53 = [(id)r52 setTextColor:r51];
    r54 = [(id)r20 setAccessoryType:((r35 != 0) ? 3 : 0)];
    r55 = [UIColor colorWithRed:((r35 != 0) ? 3 : 0) green:v3 blue:v4 alpha:v5];
    r56 = [(id)r20 setTintColor:r55];
    return r20;

label_0x115a68: ;
    goto label_0x115848;

label_0x1157b8: ;
label_0x115848: ;
label_0x115854: ;
label_0x115858: ;
label_0x115884: ;
label_0x115934: ;
label_0x1159b0: ;
label_0x115a50: ;
    return (id)DYVal();
}

// [0x115a70..0x115c40]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0;
    DYVal stack_chk_guard, v0, v2;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [didSelectRowAtIndexPath section];
    if (r2) goto label_0x115ae0;
    r3 = [self mutualPriorityMode];
    if (!r3) goto label_0x115ae0;
    r4 = [self mutualFriends];
    r5 = [(id)r4 count];
    if (!r5) goto label_0x115adc;
    r6 = [didSelectRowAtIndexPath row];
    if (r6) goto label_0x115ae0;
    r7 = [self handleSelectAllMutual];
    goto label_0x115c1c;
    r8 = [didSelectRowAtIndexPath section];
    if (r8) goto label_0x115b18;
    r9 = [self mutualPriorityMode];
    if (!r9) goto label_0x115b18;
    r10 = [self mutualFriends];
    r11 = [(id)r10 count];
    if (!r11) goto label_0x115c34;
    r12 = [didSelectRowAtIndexPath row];
    goto label_0x115b28;

label_0x115b18: ;
    r13 = [didSelectRowAtIndexPath row];
    if (!0) goto label_0x115b2c;
    r14 = [didSelectRowAtIndexPath section];
    if (!r14) goto label_0x115b48;
    r15 = [self otherFriends];
    goto label_0x115b58;

label_0x115b48: ;
    r16 = [self mutualFriends];
    r17 = [(id)r16 objectAtIndexedSubscript:r13];
    r18 = [(id)r17 identifier];
    r19 = [(id)r18 length];
    if (!r19) goto label_0x115c18;
    r20 = [self selectedIDs];
    r21 = [(id)r17 identifier];
    r22 = [(id)r20 containsObject:r21];
    r23 = [self selectedIDs];
    r24 = [(id)r17 identifier];
    if (!r22) goto label_0x115be8;
    r25 = [(id)r23 removeObject:r24];
    goto label_0x115bec;

label_0x115be8: ;
    r26 = [(id)v0 addObject:v2];
    r27 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r28 = [tableView reloadRowsAtIndexPaths:r27 withRowAnimation:5];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x115c3c;
    return;

label_0x115c34: ;
    goto label_0x115b1c;

label_0x115c3c: ;

label_0x115adc: ;
label_0x115ae0: ;
label_0x115b1c: ;
label_0x115b28: ;
label_0x115b2c: ;
label_0x115b58: ;
label_0x115bec: ;
label_0x115c18: ;
label_0x115c1c: ;
    return;
}

// [0x115c40..0x115c4c]
- (id)pageTitle {
    return self->_pageTitle;
}

// [0x115c4c..0x115c58]
- (void)setPageTitle:(id)pageTitle {
    self->_pageTitle = pageTitle;
    return;
}

// [0x115c58..0x115c64]
- (BOOL)mutualPriorityMode {
    return self->_mutualPriorityMode;
}

// [0x115c64..0x115c70]
- (void)setMutualPriorityMode:(BOOL)mutualPriorityMode {
    self->_mutualPriorityMode = mutualPriorityMode;
    return;
}

// [0x115c70..0x115c7c]
- (id)selectedIDs {
    return self->_selectedIDs;
}

// [0x115c7c..0x115ca8]
- (void)setSelectedIDs:(id)selectedIDs {
    self->_selectedIDs = selectedIDs;
    return;
}

// [0x115ca8..0x115cb4]
- (id)mutualFriends {
    return self->_mutualFriends;
}

// [0x115cb4..0x115cc0]
- (void)setMutualFriends:(id)mutualFriends {
    self->_mutualFriends = mutualFriends;
    return;
}

// [0x115cc0..0x115ccc]
- (id)otherFriends {
    return self->_otherFriends;
}

// [0x115ccc..0x115cd8]
- (void)setOtherFriends:(id)otherFriends {
    self->_otherFriends = otherFriends;
    return;
}

// [0x115cd8..0x115ce4]
- (id)tableView {
    return self->_tableView;
}

// [0x115ce4..0x115d10]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x115d10..0x115d1c]
- (id /* block */)onSave {
    return self->_onSave;
}

// [0x115d1c..0x115d28]
- (void)setOnSave:(id /* block */)onSave {
    self->_onSave = onSave;
    return;
}

// [0x115d28..0x115d60]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
