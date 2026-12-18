// ============================================================================
//  DIInsRepostComposerOverlay.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsRepostComposerOverlay : UIView <UITextFieldDelegate>
//  Layout    : Binary Class @ 0x8888d8 | Instance Size: 120 bytes
//  Members   : 14 ivars, 18 properties, 45 methods, 14 helper/hook funcs
//  Class Refs: DIInsFloatingRepostBubbleView, DIInsThoughtBubbleView, NSAttributedString, NSCharacterSet, NSDictionary, NSNotificationCenter, NSThread, UIApplication (+13 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x446634..0x446690]
DYVal hook_or_fn_0x446634(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x446678;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x446678;
    r2 = [(id)arg0 valueForKey:arg1];
    goto label_0x44667c;
    r3 = DY_SDK_CALL(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DY_SDK_CALL(objc_end_catch, r3, arg1, arg1, arg3);

label_0x446678: ;
    return 0;

label_0x44667c: ;
    return (DYVal)DYVal();
}

// [0x446690..0x4466dc]
DYVal hook_or_fn_0x446690(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x890380 != -1) goto label_0x4466c4;

label_0x4466ac: ;
    return g_data_0x890378;

label_0x4466c4: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x890380, __global_block_0x4468f0);
    goto label_0x4466ac;
    return (DYVal)DYVal();
}

// [0x4466dc..0x446780] // Refs: UIImage
DYVal hook_or_fn_0x4466dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (arg3) goto label_0x446728;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x446728;
    r2 = [UIImage imageWithData:arg1];
    goto label_0x44672c;

label_0x446728: ;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0);
    return arg1;

label_0x44672c: ;
    return (DYVal)DYVal();
}

// [0x446780..0x4467f0]
DYVal hook_or_fn_0x446780(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    g_data_0x88bf08 = 0;
    if (!arg0[0x20]) goto label_0x4467bc;
    r1 = hook_or_fn_0x4467f0(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x28]) goto label_0x4467e8;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x20], arg0[0x28][0x10], arg3);

label_0x4467bc: ;
    if (!arg0[0x28]) goto label_0x4467e8;
    r2 = hook_or_fn_0x446690();
    return (arg0[0x28][0x10])(arg0[0x28], r2);
    return r2;

label_0x4467e8: ;
    return v0;
}

// [0x4467f0..0x4468b4] // Refs: NSNotificationCenter, NSThread, UIImage
DYVal hook_or_fn_0x4467f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    double d0 = 0.0, d1 = 0.0;
    r1 = [UIImage class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4468a8;
    r3 = [(id)arg0 size];
    if (d0 > 16) goto label_0x4468a8;
    r4 = [(id)arg0 size];
    if (d1 == 16) goto label_0x4468a8;
    g_data_0x890350 = arg0;
    r5 = [NSThread isMainThread];
    if (!r5) goto label_0x446880;
    r6 = NSNotificationCenter.defaultCenter;
    r7 = [(id)r6 postNotificationName:@"DIInsCurrentUserAvatarUpdated" object:arg0];
    goto label_0x4468a4;
    r8 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, @"DIInsCurrentUserAvatarUpdated", arg0);

label_0x4468a4: ;
    return arg0;

label_0x446880: ;
label_0x4468a8: ;
    return (DYVal)DYVal();
}

// [0x4468b4..0x4468f0] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x4468b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 postNotificationName:@"DIInsCurrentUserAvatarUpdated" object:arg0[0x20]];
    return r1;
}

// [0x4468f0..0x446944] // GlobalBlock struct @ 0x74c908 | Refs: UIGraphicsImageRenderer
DYVal __global_block_invoke_0x4468f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [[UIGraphicsImageRenderer alloc] initWithSize:arg2];
    r2 = [(id)r1 imageWithActions:__global_block_0x446944];
    g_data_0x890378 = r2;
    return r1;
}

// [0x446944..0x446a08] // GlobalBlock struct @ 0x74c928 | Refs: UIColor
DYVal __global_block_invoke_0x446944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v4, v5;
    r1 = [(id)arg1 CGContext];
    r2 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r3 = [(id)r2 setFill];
    r4 = DY_SDK_CALL(CGContextFillRect, r1, arg1, arg2, arg3);
    r5 = [UIColor colorWithWhite:arg2 alpha:arg3];
    r6 = [(id)r5 setFill];
    r7 = DY_SDK_CALL(CGContextFillEllipseInRect, r1, arg1, arg2, arg3);
    return DY_SDK_CALL(CGContextFillEllipseInRect, r1, arg1, arg2, arg3);
}

// [0x446a08..0x446a48]
DYVal hook_or_fn_0x446a08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] floatContainer];
    r3 = [(id)r2 setTransform:&local_0x0];
    return r2;
}

// [0x446a48..0x446aa0] // Refs: UIView
DYVal hook_or_fn_0x446a48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = [UIView animateWithDuration:0 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:UIView];
    return r1;
}

// [0x446aa0..0x446bfc] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x446aa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 connectedScenes];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (!r3) goto label_0x446bcc;

label_0x446b04: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x446b14;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [UIWindowScene class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r5);
    if (!(r6 & 1)) goto label_0x446ba0;
    r7 = [(*v8)[0] windows];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r8) goto label_0x446b98;

label_0x446b48: ;
    if ((*v8) == (*(*v8))) goto label_0x446b58;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [(*v8)[0] isHidden];
    if ((r10 & 1)) goto label_0x446b84;
    r11 = [(*v8)[0] windowLevel];
    if (d0 != d8) goto label_0x446b84;
    r12 = [(*v8)[0] isKeyWindow];
    if ((r12 & 1)) goto label_0x446bbc;
    if (0) goto label_0x446b84;
    if ((0 + 1) < r8) goto label_0x446b4c;
    r13 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r13) goto label_0x446b48;
    if ((0 + 1) < r3) goto label_0x446b08;
    r14 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (r14) goto label_0x446b04;
    goto label_0x446bd0;
    goto label_0x446bdc;

label_0x446bcc: ;
    if ((*stack_chk_guard) != v8) goto label_0x446bf8;
    return 0;

label_0x446bf8: ;

label_0x446b08: ;
label_0x446b14: ;
label_0x446b4c: ;
label_0x446b58: ;
label_0x446b84: ;
label_0x446b98: ;
label_0x446ba0: ;
label_0x446bbc: ;
label_0x446bd0: ;
label_0x446bdc: ;
    return (DYVal)DYVal();
}

// [0x4486c0..0x448730]
DYVal hook_or_fn_0x4486c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    r1 = [arg0[0x20] backdropView];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = [arg0[0x20] contentContainer];
    r4 = [(id)r3 setAlpha:0.0];
    r5 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r3, arg1, arg2, arg3);
    r6 = [arg0[0x20] contentContainer];
    r7 = [(id)r6 setTransform:&local_0x0];
    return r6;
}

// [0x448730..0x448768]
DYVal hook_or_fn_0x448730(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v8;
    r1 = [arg0[0x20] removeFromSuperview];
    if (g_data_0x88bcb0 == arg0[0x20]) goto label_0x44875c;
    return g_data_0x88bcb0;

label_0x44875c: ;
    *(v8 + 0xcb0) = 0;
    return v0;
}

// [0x448768..0x4487cc]
DYVal hook_or_fn_0x448768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = [arg0[0x20] backdropView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] contentContainer];
    r4 = [(id)r3 setAlpha:1];
    r5 = [arg0[0x20] contentContainer];
    r6 = [(id)r5 setTransform:&local_0x0];
    return r5;
}

#pragma mark - @implementation DIInsRepostComposerOverlay

@implementation DIInsRepostComposerOverlay

// [0x446bfc..0x447238]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x447214;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setAutoresizingMask:18];
    r5 = [UIView new];
    r1->_backdropView = r5;
    r6 = [UIColor colorWithRed:18 green:v3 blue:v4 alpha:v5];
    r7 = [r1->_backdropView setBackgroundColor:r6];
    r8 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleBackdropTap)];
    r9 = [r1->_backdropView addGestureRecognizer:r8];
    r10 = [(id)r1 addSubview:r1->_backdropView];
    r11 = [UIView new];
    r1->_contentContainer = r11;
    r12 = [UIColor clearColor];
    r13 = [r1->_contentContainer setBackgroundColor:r12];
    r14 = [(id)r1 addSubview:r1->_contentContainer];
    r15 = [UIImageView new];
    r1->_avatarView = r15;
    r16 = [r1->_avatarView setContentMode:2];
    r17 = [r1->_avatarView setClipsToBounds:1];
    r18 = [r1->_avatarView layer];
    r19 = [(id)r18 setCornerRadius:50];
    r20 = [r1->_avatarView layer];
    r21 = [(id)r20 setBorderWidth:2];
    r22 = [UIColor colorWithWhite:1 alpha:@selector(handleBackdropTap)];
    r23 = [(id)r22 CGColor];
    r24 = [r1->_avatarView layer];
    r25 = [(id)r24 setBorderColor:r23];
    r26 = hook_or_fn_0x445f08(r22, @selector(initWithFrame:), r23, @selector(handleBackdropTap));
    r27 = [r1->_avatarView setImage:r26];
    r28 = [r1->_contentContainer addSubview:r1->_avatarView];
    r29 = [UIView new];
    r1->_badgeCircle = r29;
    r30 = [UIColor colorWithRed:r1->_avatarView green:@selector(handleBackdropTap) blue:v4 alpha:v5];
    r31 = [r1->_badgeCircle setBackgroundColor:r30];
    r32 = [r1->_badgeCircle layer];
    r33 = [(id)r32 setCornerRadius:15];
    r34 = [r1->_badgeCircle layer];
    r35 = [(id)r34 setBorderWidth:2.2];
    r36 = [UIColor colorWithRed:r30 green:@selector(handleBackdropTap) blue:v4 alpha:v5];
    r37 = [(id)r36 CGColor];
    r38 = [r1->_badgeCircle layer];
    r39 = [(id)r38 setBorderColor:r37];
    r40 = [r1->_contentContainer addSubview:r1->_badgeCircle];
    r41 = [UIColor whiteColor];
    r42 = hook_or_fn_0x41e798(r41, @selector(initWithFrame:), r1->_badgeCircle, @selector(handleBackdropTap));
    r43 = [[UIImageView alloc] initWithImage:r42];
    r1->_badgeIcon = r43;
    r44 = [r1->_badgeIcon setContentMode:1];
    r45 = [r1->_badgeCircle addSubview:r1->_badgeIcon];
    r46 = [[DIInsThoughtBubbleView alloc] initWithLargeMode:1];
    r1->_bubbleView = r46;
    r47 = [r1->_contentContainer addSubview:r1->_bubbleView];
    r48 = [UITextField new];
    r1->_textField = r48;
    r49 = [r1->_textField setDelegate:r1];
    r50 = [UIFont systemFontOfSize:r1 weight:@selector(handleBackdropTap)];
    r51 = [r1->_textField setFont:r50];
    r52 = [UIColor colorWithWhite:r50 alpha:@selector(handleBackdropTap)];
    r53 = [r1->_textField setTextColor:r52];
    r54 = [UIColor colorWithRed:r52 green:@selector(handleBackdropTap) blue:v4 alpha:v5];
    r55 = [r1->_textField setTintColor:r54];
    r56 = [r1->_textField setTextAlignment:1];
    r57 = [r1->_textField setReturnKeyType:9];
    r58 = [r1->_textField addTarget:r1 action:@selector(handleTextChanged) forControlEvents:0x20000];
    r59 = [r1->_bubbleView pillView];
    r60 = [(id)r59 addSubview:r1->_textField];
    r61 = [UIView new];
    r1->_disclaimerRow = r61;
    r62 = [r1->_contentContainer addSubview:r1->_disclaimerRow];
    r63 = [UILabel new];
    r1->_disclaimerLabel = r63;
    r64 = [r1->_disclaimerLabel setText:@"你转发了这条 Reels。"];
    r65 = [UIFont systemFontOfSize:@"你转发了这条 Reels。" weight:@selector(handleTextChanged)];
    r66 = [r1->_disclaimerLabel setFont:r65];
    r67 = [UIColor colorWithRed:r65 green:@selector(handleTextChanged) blue:0x20000 alpha:v5];
    r68 = [r1->_disclaimerLabel setTextColor:r67];
    r69 = [r1->_disclaimerRow addSubview:r1->_disclaimerLabel];
    r70 = [UIButton buttonWithType:1];
    r1->_deleteButton = r70;
    r71 = [r1->_deleteButton setTitle:@"删除" forState:0];
    r72 = [UIColor whiteColor];
    r73 = [r1->_deleteButton setTitleColor:r72 forState:0];
    r74 = [UIFont systemFontOfSize:r72 weight:0];
    r75 = [r1->_deleteButton titleLabel];
    r76 = [(id)r75 setFont:r74];
    r77 = [r1->_deleteButton addTarget:r1 action:@selector(handleDeleteRepost) forControlEvents:64];
    r78 = [r1->_disclaimerRow addSubview:r1->_deleteButton];
    r79 = [UIScrollView new];
    r1->_emojiScrollView = r79;
    r80 = [r1->_emojiScrollView setShowsHorizontalScrollIndicator:0];
    r81 = [r1->_emojiScrollView setAlwaysBounceHorizontal:1];
    r82 = [r1->_contentContainer addSubview:r1->_emojiScrollView];
    r83 = [(id)r1 buildEmojiButtons];
    r84 = [UIButton buttonWithType:1];
    r1->_saveButton = r84;
    r85 = [UIColor whiteColor];
    r86 = [r1->_saveButton setBackgroundColor:r85];
    r87 = [r1->_saveButton setTitle:@"保存" forState:0];
    r88 = [UIColor blackColor];
    r89 = [r1->_saveButton setTitleColor:r88 forState:0];
    r90 = [UIFont systemFontOfSize:r88 weight:0];
    r91 = [r1->_saveButton titleLabel];
    r92 = [(id)r91 setFont:r90];
    r93 = [r1->_saveButton layer];
    r94 = [(id)r93 setCornerRadius:19];
    r95 = [r1->_saveButton layer];
    r96 = [(id)r95 setCornerCurve:(*kCACornerCurveContinuous)];
    r97 = [r1->_saveButton addTarget:r1 action:@selector(handleSaveTap) forControlEvents:64];
    r98 = [r1->_contentContainer addSubview:r1->_saveButton];
    r99 = NSNotificationCenter.defaultCenter;
    r100 = [(id)r99 addObserver:r1 selector:@selector(handleKeyboardFrame:) name:(*UIKeyboardWillChangeFrameNotification) object:0];
    r101 = NSNotificationCenter.defaultCenter;
    r102 = [(id)r101 addObserver:r1 selector:@selector(handleAvatarUpdated:) name:@"DIInsCurrentUserAvatarUpdated" object:0];

label_0x447214: ;
    return r1;
}

// [0x447238..0x447284]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x447284..0x44739c]
- (void)buildEmojiButtons {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard;
    r1 = [@[@"😍", @"😭", @"😂", @"❤️", @"😔", @"🥺", @"💔", @"🙏", @"🔥", @"🤣", @"✨", @"👍"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r1) goto label_0x447388;

label_0x4472bc: ;
    if (@selector(searchChanged) == (*(*stack_chk_guard))) goto label_0x4472dc;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"😍", @"😭", @"😂", @"❤️", @"😔", @"🥺", @"💔", @"🙏", @"🔥", @"🤣", @"✨", @"👍"]);
    r3 = [UIButton buttonWithType:0];
    r4 = [(id)r3 setTag:(0 + 0x1f4)];
    r5 = [(id)r3 setTitle:@selector(searchChanged)[0] forState:0];
    r6 = [UIFont systemFontOfSize:28];
    r7 = [(id)r3 titleLabel];
    r8 = [(id)r7 setFont:r6];
    r9 = [(id)r3 addTarget:self action:@selector(handleEmojiTap:) forControlEvents:64];
    r10 = [self emojiScrollView];
    r11 = [(id)r10 addSubview:r3];
    if ((0 + 1) < r1) goto label_0x4472c8;
    r12 = [@[@"😍", @"😭", @"😂", @"❤️", @"😔", @"🥺", @"💔", @"🙏", @"🔥", @"🤣", @"✨", @"👍"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r12) goto label_0x4472bc;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x447398;
    return;

label_0x447398: ;

label_0x4472c8: ;
label_0x4472dc: ;
label_0x447388: ;
    return;
}

// [0x44739c..0x447410]
- (void)handleAvatarUpdated:(id)handleAvatarUpdated {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [handleAvatarUpdated object];
    r2 = [UIImage class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, handleAvatarUpdated);
    if (!(r3 & 1)) goto label_0x447404;
    r4 = [handleAvatarUpdated object];
    r5 = [self avatarView];
    r6 = [(id)r5 setImage:r4];

label_0x447404: ;
    return;
}

// [0x447410..0x4474f8]
- (void)handleKeyboardFrame:(id)handleKeyboardFrame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    DYVal v30, v5, v6;
    r1 = [handleKeyboardFrame userInfo];
    r2 = [(id)r1 objectForKeyedSubscript:(*UIKeyboardFrameEndUserInfoKey)];
    r3 = [(id)r2 CGRectValue];
    r4 = [handleKeyboardFrame userInfo];
    r5 = [(id)r4 objectForKeyedSubscript:(*UIKeyboardAnimationDurationUserInfoKey)];
    r6 = [(id)r5 doubleValue];
    r7 = [self bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, v30, (*UIKeyboardAnimationDurationUserInfoKey));
    r9 = DY_SDK_CALL(CGRectGetMinY, r8, v30, (*UIKeyboardAnimationDurationUserInfoKey));
    r10 = [self setKeyboardHeight:(*UIKeyboardAnimationDurationUserInfoKey)];
    r11 = [UIView animateWithDuration:4 delay:&local_0x8 options:0 animations:v5 completion:v6];
    return;
}

// [0x4474f8..0x4475b0]
- (void)handleTextChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self textField];
    r2 = [(id)r1 text];
    r3 = [(id)r2 length];
    if (r3 < 61) goto label_0x447598;
    r4 = [self textField];
    r5 = [(id)r4 text];
    r6 = [(id)r5 substringToIndex:60];
    r7 = [self textField];
    r8 = [(id)r7 setText:r6];
    [self layoutBubbleSizeAnimated:1];
    return;

label_0x447598: ;
    return;
}

// [0x4475b0..0x44771c]
- (void)handleEmojiTap:(id)handleEmojiTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x30, local_0x8;
    DYVal v30, v5, v6, v7;
    r1 = [handleEmojiTap titleForState:0];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x4476cc;
    r3 = hook_or_fn_0x45c5d0(r2, v30, 0);
    if (!r3) goto label_0x4475f8;
    r4 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r5 = [(id)r4 impactOccurred];

label_0x4475f8: ;
    r6 = [self textField];
    r7 = [(id)r6 text];
    r8 = [((r7 == 0) ? @"" : r7) length];
    if (!r8) goto label_0x447644;
    r9 = hook_or_fn_0x445c98(((r7 == 0) ? @"" : r7));
    if (!r9) goto label_0x4476dc;

label_0x447644: ;
    r10 = [self textField];
    r11 = [(id)r10 setText:r1];
    r12 = [self layoutBubbleSizeAnimated:1];
    r13 = DY_SDK_CALL(CGAffineTransformMakeScale, r12, 1);
    r14 = [handleEmojiTap setTransform:&local_0x30];
    r15 = [UIView animateWithDuration:0 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;
    r16 = [((r7 == 0) ? @"" : r7) length];
    r17 = [(id)r1 length];
    if ((r17 + r16) hi 60) goto label_0x44765c;
    r18 = [((r7 == 0) ? @"" : r7) stringByAppendingString:r1];
    r19 = [UIView textField];
    r20 = [(id)r19 setText:r18];
    goto label_0x447658;

label_0x447658: ;
label_0x44765c: ;
label_0x4476cc: ;
label_0x4476dc: ;
    return;
}

// [0x44771c..0x4478d4]
- (void)handleSaveTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x45c5d0(self, v30);
    if (!r1) goto label_0x44774c;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r3 = [(id)r2 impactOccurred];

label_0x44774c: ;
    r4 = [self textField];
    r5 = [(id)r4 text];
    r6 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r7 = [(id)r5 stringByTrimmingCharactersInSet:r6];
    r8 = [self itemID];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x4478b8;
    r10 = [(id)r7 length];
    r11 = hook_or_fn_0x444d60(r10, r6);
    r12 = [self itemID];
    if (!r10) goto label_0x4477fc;
    r13 = [(id)r11 setObject:r7 forKeyedSubscript:r12];
    goto label_0x447800;
    r14 = [(id)r13 removeObjectForKey:r12];
    r15 = [(id)g_data_0x890360 allObjects];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r16) goto label_0x4478b0;

label_0x447834: ;
    if ((*v8) == g_data_0x890000) goto label_0x447844;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);
    r18 = [DIInsFloatingRepostBubbleView class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r18);
    if (!(r19 & 1)) goto label_0x44789c;
    r20 = [(*v8)[0] itemID];
    r21 = [self itemID];
    r22 = [(id)r20 isEqualToString:r21];
    if (!r22) goto label_0x447898;
    r23 = [(*v8)[0] refreshContentAnimated:1];
    if ((0 + 1) < r16) goto label_0x447838;
    r24 = [(id)r15 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r24) goto label_0x447834;
    r25 = [self dismissAnimated];
    if ((*stack_chk_guard) != (*v8)) goto label_0x4478d0;
    return;

label_0x4478d0: ;

label_0x4477fc: ;
label_0x447800: ;
label_0x447838: ;
label_0x447844: ;
label_0x447898: ;
label_0x44789c: ;
label_0x4478b0: ;
label_0x4478b8: ;
    return;
}

// [0x4478d4..0x447928]
- (void)handleDeleteRepost {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x45c5d0(self);
    if (!r1) goto label_0x4478f8;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r3 = [(id)r2 impactOccurred];

label_0x4478f8: ;
    r4 = [self itemID];
    r5 = [self dismissAnimated];
    r6 = [(id)r4 length];
    if (!r6) goto label_0x44791c;
    r7 = hook_or_fn_0x444b5c(r4);

label_0x44791c: ;
    return;
}

// [0x447928..0x44798c]
- (void)handleBackdropTap {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [self textField];
    r2 = [(id)r1 isFirstResponder];
    if (!r2) goto label_0x44797c;
    r3 = [self textField];
    r4 = [(id)r3 resignFirstResponder];
    return;

label_0x44797c: ;
    [(id)v0 dismissAnimated];
    return;
}

// [0x44798c..0x4479a4]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = [textFieldShouldReturn resignFirstResponder];
    return 1;
}

// [0x4479a4..0x447ca8]
- (void)layoutBubbleSizeAnimated:(BOOL)layoutBubbleSizeAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x58, local_0x60, local_0x8;
    DYVal stack_chk_guard, v0, v2, v3, v30, v5, v6, v7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30, layoutBubbleSizeAnimated);
    r3 = [self textField];
    r4 = [(id)r3 text];
    r5 = [(id)r4 length];
    r6 = [self textField];
    if (!r5) goto label_0x447a24;
    r7 = [(id)r6 text];
    goto label_0x447a44;

label_0x447a24: ;
    r8 = [(id)v0 placeholder];
    r9 = [self textField];
    r10 = [(id)r9 text];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x447aac;
    r12 = [self textField];
    r13 = [(id)r12 text];
    r14 = hook_or_fn_0x445c98(r13);
    goto label_0x447ab0;

label_0x447aac: ;
    if (!0) goto label_0x447ad8;
    r15 = [UIFont systemFontOfSize:22];
    goto label_0x447aec;
    r16 = [(id)r15 systemFontOfSize:v2 weight:v3];
    r17 = [self textField];
    r18 = [(id)r17 setFont:r16];
    r19 = [self textField];
    r20 = [(id)r19 font];
    r21 = [NSDictionary dictionaryWithObjects:&local_0x60 forKeys:&local_0x58 count:1];
    r22 = [((r8 == 0) ? @"分享表情..." : r8) sizeWithAttributes:r21];
    r23 = [self avatarView];
    r24 = [(id)r23 frame];
    r25 = DY_SDK_CALL(CGRectGetMinY, r24, r21, &local_0x58);
    if (!layoutBubbleSizeAnimated) goto label_0x447c18;
    r26 = [UIView animateWithDuration:0 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x447c7c;

label_0x447c18: ;
    r27 = [self bubbleView];
    r28 = [(id)r27 setFrame:CGRectMake(d0, d1, d2, 56)];
    r29 = [self bubbleView];
    r30 = [(id)r29 layoutIfNeeded];
    r31 = [self textField];
    r32 = [(id)r31 setFrame:CGRectMake(14, 0.0, d2, 42)];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x447ca4;
    return;

label_0x447ca4: ;

label_0x447a44: ;
label_0x447ab0: ;
label_0x447ad8: ;
label_0x447aec: ;
label_0x447c7c: ;
    return;
}

// [0x447ca8..0x44807c]
- (void)layoutComposerWidgets {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v30, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [self bounds];
    r2 = [self backdropView];
    r3 = [(id)r2 setFrame:CGRectMake(d0, d1, d2, d3)];
    r4 = [self contentContainer];
    r5 = [(id)r4 setFrame:CGRectMake(d0, d1, d2, d3)];
    r6 = DY_SDK_CALL(CGRectGetWidth, r4, v30);
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, v30);
    r8 = [self safeAreaInsets];
    r9 = [self keyboardHeight];
    if (d0 <= 0.0) goto label_0x447d38;
    r10 = [self keyboardHeight];
    goto label_0x447d50;

label_0x447d38: ;

label_0x447d50: ;
    r11 = [self saveButton];
    r12 = [(id)r11 setFrame:CGRectMake(16, -38, d2, 38)];
    r13 = [self saveButton];
    r14 = [(id)r13 layer];
    r15 = [(id)r14 setCornerRadius:19];
    r16 = [self emojiScrollView];
    r17 = [(id)r16 setFrame:CGRectMake(4, -4, d2, 48)];
    r18 = [self emojiScrollView];
    r19 = [(id)r18 subviews];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r20) goto label_0x447ea4;

label_0x447e48: ;
    if ((*v8) == (*0x4048000000000000)) goto label_0x447e58;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);
    r22 = [UIButton class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r22);
    if (!(r23 & 1)) goto label_0x447e88;
    r24 = [(*v8)[0] setFrame:CGRectMake((d10 * d0), 0.0, d2, 48)];
    if ((0 + 1) < r20) goto label_0x447e4c;
    r25 = [(id)r19 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r25) goto label_0x447e48;
    goto label_0x447ea8;

label_0x447ea4: ;
    r26 = [self emojiScrollView];
    r27 = [(id)r26 setContentSize:v2];
    r28 = [self disclaimerLabel];
    r29 = [(id)r28 sizeToFit];
    r30 = [self disclaimerLabel];
    r31 = [(id)r30 bounds];
    r32 = DY_SDK_CALL(CGRectGetWidth, r31);
    r33 = [self disclaimerRow];
    r34 = [(id)r33 setFrame:CGRectMake((d8 - (((d10 * 0.0) + d11) + 44)), 0.5, d2, d3)];
    r35 = [self disclaimerLabel];
    r36 = [(id)r35 setFrame:CGRectMake(0.0, 10, d2, 18)];
    r37 = [self deleteButton];
    r38 = [(id)r37 setFrame:CGRectMake(0.0, 0.0, d2, 18)];
    r39 = [self avatarView];
    r40 = [(id)r39 setFrame:CGRectMake((d8 + -100), 0.5, 100, 18)];
    r41 = [self avatarView];
    r42 = [(id)r41 frame];
    r43 = DY_SDK_CALL(CGRectGetMaxX, r42);
    r44 = [self avatarView];
    r45 = [(id)r44 frame];
    r46 = DY_SDK_CALL(CGRectGetMaxY, r45);
    r47 = [self badgeCircle];
    r48 = [(id)r47 setFrame:CGRectMake((d8 + -100), 0.5, 30, 30)];
    r49 = [self badgeIcon];
    r50 = [(id)r49 setFrame:CGRectMake(6, 6, 18, 18)];
    r51 = [self layoutBubbleSizeAnimated:0];
    if ((*stack_chk_guard) != 0xc040000000000000) goto label_0x448078;
    return;

label_0x448078: ;

label_0x447e4c: ;
label_0x447e58: ;
label_0x447e88: ;
label_0x447ea8: ;
    return;
}

// [0x44807c..0x4480b8]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = [super layoutSubviews];
    r2 = [self layoutComposerWidgets];
    return;
}

// [0x4480b8..0x448328]
- (void)presentInWindow:(id)presentInWindow itemID:(id)itemID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x30, local_0x8;
    DYVal stack_chk_guard, v29, v30, v5, v6, v7;
    double d2 = 0.0, d3 = 0.0;
    if (!presentInWindow) goto label_0x44830c;
    r1 = itemID.length;
    if (!r1) goto label_0x44830c;
    r2 = [self setItemID:itemID];
    r3 = [self setKeyboardHeight:itemID];
    r4 = hook_or_fn_0x445f08(r3, v30, itemID, itemID);
    r5 = [self avatarView];
    r6 = [(id)r5 setImage:r4];
    r7 = hook_or_fn_0x445f44(0, v30, r4, itemID);
    r8 = hook_or_fn_0x445dd0(itemID, v30, r4, itemID);
    r9 = [UIColor colorWithWhite:r4 alpha:itemID];
    r10 = [UIFont systemFontOfSize:r4 weight:itemID];
    r11 = [NSDictionary dictionaryWithObjects:(v29 - 0x68) forKeys:(v29 - 0x78) count:2];
    r12 = [[NSAttributedString alloc] initWithString:r8 attributes:r11];
    r13 = [self textField];
    r14 = [(id)r13 setAttributedPlaceholder:r12];
    r15 = hook_or_fn_0x445c44(itemID, v30, r12, r11);
    r16 = [self textField];
    r17 = [(id)r16 setText:((r15 == 0) ? @"" : r15)];
    r18 = presentInWindow.bounds;
    r19 = [self setFrame:CGRectMake(16, (*UIFontWeightMedium), d2, d3)];
    r20 = [self superview];
    if (r20 == presentInWindow) goto label_0x448254;
    r21 = [presentInWindow addSubview:self];
    r22 = [presentInWindow bringSubviewToFront:self];
    r23 = [self setNeedsLayout];
    r24 = [self layoutIfNeeded];
    r25 = [self backdropView];
    r26 = [(id)r25 setAlpha:0.0];
    r27 = [self contentContainer];
    r28 = [(id)r27 setAlpha:0.0];
    r29 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r27, v30, self, r11);
    r30 = [self contentContainer];
    r31 = [(id)r30 setTransform:&local_0x30];
    r32 = [UIView animateWithDuration:2 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x448324;
    return;

label_0x448324: ;

label_0x448254: ;
label_0x44830c: ;
    return;
}

// [0x448328..0x448394]
- (void)dismissAnimated {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    DYVal v5, v6;
    r1 = [self textField];
    r2 = [(id)r1 resignFirstResponder];
    r3 = [UIView animateWithDuration:0x10000 delay:&local_0x28 options:&local_0x0 animations:v5 completion:v6];
    return;
}

// [0x448394..0x4483a0]
- (id)itemID {
    return self->_itemID;
}

// [0x4483a0..0x4483ac]
- (void)setItemID:(id)itemID {
    self->_itemID = itemID;
    return;
}

// [0x4483ac..0x4483b8]
- (id)backdropView {
    return self->_backdropView;
}

// [0x4483b8..0x4483e4]
- (void)setBackdropView:(id)backdropView {
    self->_backdropView = backdropView;
    return;
}

// [0x4483e4..0x4483f0]
- (id)contentContainer {
    return self->_contentContainer;
}

// [0x4483f0..0x44841c]
- (void)setContentContainer:(id)contentContainer {
    self->_contentContainer = contentContainer;
    return;
}

// [0x44841c..0x448428]
- (id)avatarView {
    return self->_avatarView;
}

// [0x448428..0x448454]
- (void)setAvatarView:(id)avatarView {
    self->_avatarView = avatarView;
    return;
}

// [0x448454..0x448460]
- (id)badgeCircle {
    return self->_badgeCircle;
}

// [0x448460..0x44848c]
- (void)setBadgeCircle:(id)badgeCircle {
    self->_badgeCircle = badgeCircle;
    return;
}

// [0x44848c..0x448498]
- (id)badgeIcon {
    return self->_badgeIcon;
}

// [0x448498..0x4484c4]
- (void)setBadgeIcon:(id)badgeIcon {
    self->_badgeIcon = badgeIcon;
    return;
}

// [0x4484c4..0x4484d0]
- (id)bubbleView {
    return self->_bubbleView;
}

// [0x4484d0..0x4484fc]
- (void)setBubbleView:(id)bubbleView {
    self->_bubbleView = bubbleView;
    return;
}

// [0x4484fc..0x448508]
- (id)textField {
    return self->_textField;
}

// [0x448508..0x448534]
- (void)setTextField:(id)textField {
    self->_textField = textField;
    return;
}

// [0x448534..0x448540]
- (id)disclaimerRow {
    return self->_disclaimerRow;
}

// [0x448540..0x44856c]
- (void)setDisclaimerRow:(id)disclaimerRow {
    self->_disclaimerRow = disclaimerRow;
    return;
}

// [0x44856c..0x448578]
- (id)disclaimerLabel {
    return self->_disclaimerLabel;
}

// [0x448578..0x4485a4]
- (void)setDisclaimerLabel:(id)disclaimerLabel {
    self->_disclaimerLabel = disclaimerLabel;
    return;
}

// [0x4485a4..0x4485b0]
- (id)deleteButton {
    return self->_deleteButton;
}

// [0x4485b0..0x4485dc]
- (void)setDeleteButton:(id)deleteButton {
    self->_deleteButton = deleteButton;
    return;
}

// [0x4485dc..0x4485e8]
- (id)emojiScrollView {
    return self->_emojiScrollView;
}

// [0x4485e8..0x448614]
- (void)setEmojiScrollView:(id)emojiScrollView {
    self->_emojiScrollView = emojiScrollView;
    return;
}

// [0x448614..0x448620]
- (id)saveButton {
    return self->_saveButton;
}

// [0x448620..0x44864c]
- (void)setSaveButton:(id)saveButton {
    self->_saveButton = saveButton;
    return;
}

// [0x44864c..0x448658]
- (double)keyboardHeight {
    return self->_keyboardHeight;
}

// [0x448658..0x448664]
- (void)setKeyboardHeight:(double)keyboardHeight {
    self->_keyboardHeight = keyboardHeight;
    return;
}

// [0x448664..0x4486c0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
