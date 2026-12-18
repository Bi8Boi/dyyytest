// ============================================================================
//  TKKSHomeTopState.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSHomeTopState : NSObject <UIGestureRecognizerDelegate, UIScrollViewDelegate>
//  Layout    : Binary Class @ 0x880cf0 | Instance Size: 272 bytes
//  Members   : 38 ivars, 42 properties, 100 methods, 14 helper/hook funcs
//  Class Refs: NSArray, NSDictionary, NSIndexSet, NSMutableArray, NSNotificationCenter, NSString, TKKSConfig, TKKSHomeChannelWheel (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x083078..0x0830c8]
DYVal hook_or_fn_0x083078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = [arg0[0x20] channelMenu];
    if (r1 != arg0[0x28]) goto label_0x0830c0;
    r2 = [arg0[0x20] closeChannels];
    if (!arg0[0x30]) goto label_0x0830c0;
    return (arg0[0x30][0x10])(arg0[0x30], arg0[0x30][0x10], arg2, arg3);

label_0x0830c0: ;
    return v0;
}

// [0x0830c8..0x083130]
DYVal hook_or_fn_0x0830c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeTranslation, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGAffineTransformScale, &local_0x0, arg1, arg2, arg3);
    r3 = [arg0[0x20] channelMenuPlate];
    r4 = [(id)r3 setTransform:&local_0x0];
    r5 = [arg0[0x20] channelArrow];
    r6 = [(id)r5 setTransform:&local_0x0];
    return r5;
}

// [0x083130..0x083134]
DYVal hook_or_fn_0x083130(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);
}

// [0x083134..0x0831d4]
DYVal hook_or_fn_0x083134(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    if (!*(arg0 + 0x40)) goto label_0x0831c8;
    r1 = [(id)*(arg0 + 0x40) channelMenu];
    if (r1 != arg0[0x20]) goto label_0x0831c8;
    r2 = [(id)*(arg0 + 0x40) dismissChannelMenuWithCompletion:&local_0x8];
    return *(arg0 + 0x40);

label_0x0831c8: ;
    return (DYVal)DYVal();
}

// [0x0831d4..0x0831fc]
DYVal hook_or_fn_0x0831d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), arg2, arg3);
}

// [0x0831fc..0x083224]
DYVal hook_or_fn_0x0831fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x083224..0x083228]
DYVal hook_or_fn_0x083224(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x083228..0x083274]
DYVal hook_or_fn_0x083228(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v30;
    r1 = [(id)arg0 contentSize];
    r2 = [(id)arg0 bounds];
    r3 = DY_SDK_CALL(CGRectGetHeight, arg0, v30, arg2, arg3);
    return r3;
}

// [0x083274..0x0832c0]
DYVal hook_or_fn_0x083274(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v2, v3;
    double d0 = 0.0, d2 = 0.0;
    r1 = [arg0[0x20] contentOffset];
    if (d2 == d0) goto label_0x0832a8;
    r2 = [arg0[0x20] setContentOffset:0 animated:arg3];

label_0x0832a8: ;
    return [arg0[0x28] drawChannelWheelAtPosition:v2 offset:v3];
}

// [0x0832c0..0x0832d0]
DYVal hook_or_fn_0x0832c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x0832cc;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x0832cc: ;
    return v0;
}

// [0x0832d0..0x083310]
DYVal hook_or_fn_0x0832d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    double d1 = 0.0;
    if (d1 < 0.0) goto label_0x083308;

label_0x083308: ;
    return v0;
}

// [0x083310..0x083320]
DYVal hook_or_fn_0x083310(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] drawChannelWheelAtPosition:arg2 offset:arg3];
}

// [0x083320..0x0833d4] // Refs: NSArray, TKKSRuntime
DYVal hook_or_fn_0x083320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal cond;
    r1 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"items"]];
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg0, @[@"items"]);
    if (!(r3 & 1)) goto label_0x083384;
    r4 = [(id)r1 count];
    if (!r4) goto label_0x083384;
    goto label_0x0833c0;

label_0x083384: ;
    r5 = [r1[0xf60] safeObjectFrom:arg0 selectors:@[@"itemViews"]];
    r6 = [NSArray class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, arg0, @[@"itemViews"]);
    return ((cond != 0) ? r5 : NSArray0__struct);

label_0x0833c0: ;
    return (DYVal)DYVal();
}

// [0x0833d4..0x0836f4] // Refs: NSArray, NSDictionary, NSMutableArray, NSString
DYVal hook_or_fn_0x0833d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x28, local_0x38;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x083320(arg0, v30, arg2, arg3);
    r2 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"tabIdentiferList"]];
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg0, @[@"tabIdentiferList"]);
    r5 = [(id)r1 count];
    r6 = [NSMutableArray arrayWithCapacity:r5];
    r7 = [(id)r1 count];
    if (0 >= r7) goto label_0x0836cc;
    r8 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"itemViews"]];
    r9 = [NSArray class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, arg0, @[@"itemViews"]);
    if (((0 >> 63) & 1)) goto label_0x083588;
    if (!(r10 & 1)) goto label_0x083588;
    r11 = [(id)r8 count];
    if (0 >= r11) goto label_0x083588;
    r12 = [(id)r8 objectAtIndexedSubscript:0];
    r13 = [TKKSRuntime safeObjectFrom:r12 selectors:@[@"item"]];
    r14 = [TKKSRuntime safeStringFrom:r13 selectors:@[@"title"]];
    if (!r14) goto label_0x083518;
    goto label_0x083564;

label_0x083518: ;
    r15 = [(id)r8 objectAtIndexedSubscript:0];
    r16 = [TKKSRuntime safeStringFrom:r15 selectors:@[@"accessibilityLabel"]];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x083578;
    if (r17) goto label_0x08358c;

label_0x083588: ;
    if (!0) goto label_0x0835a0;
    goto label_0x083614;

label_0x0835a0: ;
    r18 = [(id)r1 objectAtIndexedSubscript:0];
    r19 = [TKKSRuntime safeStringFrom:r18 selectors:@[@"title"]];
    if (!r19) goto label_0x0835e0;
    goto label_0x083608;

label_0x0835e0: ;
    r20 = [NSString stringWithFormat:@"频道 %lu"];
    r21 = [(id)r18 count];
    r22 = [(id)r1 count];
    if (r21 != r22) goto label_0x083640;
    r23 = [(id)r18 objectAtIndexedSubscript:0];
    goto label_0x083644;

label_0x083640: ;

label_0x083644: ;
    r24 = [NSString class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r24);
    if (!(r25 & 1)) goto label_0x083660;
    r26 = [0 length];
    if (r26) goto label_0x083680;

label_0x083660: ;
    r27 = [@"title:" stringByAppendingString:r20];

label_0x083680: ;
    r28 = [NSDictionary dictionaryWithObjects:&local_0x38 forKeys:&local_0x28 count:2];
    r29 = [@selector(iconOnlyMode) addObject:r28];
    goto label_0x08346c;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0836f0;
    return @selector(iconOnlyMode);

label_0x0836f0: ;

label_0x08346c: ;
label_0x083564: ;
label_0x083578: ;
label_0x08358c: ;
label_0x083608: ;
label_0x083614: ;
label_0x0836cc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSHomeTopState

@implementation TKKSHomeTopState

// [0x080824..0x0808d8]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [super init];
    if (!r1) goto label_0x0808c8;
    r2 = [[TKKSHomeNativePresentation alloc] init];
    *(r1 + 0x20) = r2;
    r3 = [[TKKSHomeNativePresentation alloc] init];
    *(r1 + 0x28) = r3;
    r4 = [[TKKSHomeNativePresentation alloc] init];
    *(r1 + 0x30) = r4;
    r5 = [[TKKSHomeNativePresentation alloc] init];
    *(r1 + 0x38) = r5;
    r6 = [[TKKSHomeNativePresentation alloc] init];
    *(r1 + 0x40) = r6;
    r7 = [[TKKSHomeNativePresentation alloc] init];
    *(r1 + 0x48) = r7;
    r8 = [[TKKSHomeNativePresentation alloc] init];
    *(r1 + 0x50) = r8;
    *(r1 + 0x108) = 9223372036854775807;
    *(r1 + 0xd8) = 9223372036854775807;
    r9 = NSNotificationCenter.defaultCenter;
    r10 = [(id)r9 addObserver:r1 selector:@selector(syncTop) name:@"TKKSConfigDidChangeNotification" object:0];
    return r1;

label_0x0808c8: ;
    return (id)DYVal();
}

// [0x0808d8..0x080918]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x080918..0x080a3c]
- (void)restoreGlassTop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = [self channelMenu];
    if (!r1) goto label_0x080944;
    r2 = [self closeChannels];

label_0x080944: ;
    r3 = [self searchPresentation];
    r4 = [(id)r3 restore];
    r5 = [self searchTextPresentation];
    r6 = [(id)r5 restore];
    r7 = [self searchBackgroundPresentation];
    r8 = [(id)r7 restore];
    r9 = [self menuPresentation];
    r10 = [(id)r9 restore];
    r11 = [self hiddenSearch];
    r12 = [(id)r11 restore];
    r13 = [self hiddenMenu];
    r14 = [(id)r13 restore];
    r15 = [self channelButton];
    r16 = [(id)r15 setHidden:1];
    r17 = [self channelPlate];
    r18 = [(id)r17 setHidden:1];
    r19 = [self searchPlate];
    r20 = [(id)r19 setHidden:1];
    r21 = [self menuPlate];
    r22 = [(id)r21 setHidden:1];
    return;
}

// [0x080a3c..0x080c74]
- (void)syncTop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    r1 = [self bar];
    r2 = [(id)r1 bounds];
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 homeHideChannelTabs];
    r5 = hook_or_fn_0x08380c(r1, @"segmentControlView");
    r6 = [self owner];
    r7 = hook_or_fn_0x08380c(r6, @"segmentControl");
    r8 = hook_or_fn_0x0838b0(r5, r1);
    r9 = hook_or_fn_0x0838b0(((r8 == 0) ? r7 : r5), r1);
    if (r9) goto label_0x080b04;

label_0x080b04: ;
    r10 = hook_or_fn_0x083320(r7);
    r11 = [(id)r10 count];
    r12 = hook_or_fn_0x083320(((r11 == 0) ? r5 : r7));
    r13 = [(id)r12 count];
    if (r13) goto label_0x080b4c;
    r14 = [self setChannelModelView:0];
    r15 = hook_or_fn_0x083320(0, 0);
    r16 = [(id)r15 count];
    if (!r16) goto label_0x080bb0;
    r17 = [self recordedChannelItems];
    r18 = [(id)r17 isEqualToArray:r15];
    if ((r18 & 1)) goto label_0x080bb0;
    r19 = [self setRecordedChannelItems:r15];
    r20 = hook_or_fn_0x0833d4(0, r15);
    r21 = [(id)r3 recordHomeChannelChoices:r20];

label_0x080bb0: ;
    r22 = [self channelPresentation];
    r23 = [(id)r22 view];
    if (r23 == ((r4 != 0) ? 0 : 0)) goto label_0x080c28;
    r24 = [self channelPresentation];
    r25 = [(id)r24 restore];
    r26 = [self channelPresentation];
    r27 = [(id)r26 setView:((r4 != 0) ? 0 : 0)];

label_0x080c28: ;
    r28 = [self channelPresentation];
    r29 = [(id)r28 hideContents];
    r30 = [self restoreGlassTop];
    return;

label_0x080b4c: ;
    return;
}

// [0x080c74..0x080cc8]
- (void)scheduleTopUpdate {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v29;
    r1 = [self updatePending];
    if ((r1 & 1)) goto label_0x080cc0;
    r2 = [self setUpdatePending:1];
    *(v29 - 0x18) = /* weak */ self;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, 1);

label_0x080cc0: ;
    return;
}

// [0x080cc8..0x080e4c]
- (id)hitControlAt:(CGPoint)hitControlAt event:(id)event {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v3;
    r1 = [self channelButton];
    if (!r1) goto label_0x080e38;
    r2 = [self channelButton];
    r3 = [(id)r2 isHidden];
    if (!r3) goto label_0x080d18;
    goto label_0x080d54;

label_0x080d18: ;
    r4 = [self channelButton];
    r5 = [(id)r4 frame];
    r6 = DY_SDK_CALL(CGRectContainsPoint, r5);
    if (!r6) goto label_0x080d54;
    r7 = [self channelButton];
    goto label_0x080e3c;

label_0x080d54: ;
    r8 = [(id)r7 searchPlate];
    r9 = [(id)r8 isHidden];
    if (!r9) goto label_0x080d74;
    goto label_0x080dac;

label_0x080d74: ;
    r10 = [(id)r7 searchPlate];
    r11 = [(id)r10 frame];
    r12 = DY_SDK_CALL(CGRectContainsPoint, r11);
    if (!r12) goto label_0x080dac;
    r13 = [(id)r7 searchControl];
    goto label_0x080e00;

label_0x080dac: ;
    r14 = [(id)r7 menuPlate];
    r15 = [(id)r14 isHidden];
    if (!r15) goto label_0x080dcc;
    goto label_0x080e38;

label_0x080dcc: ;
    r16 = [(id)r7 menuPlate];
    r17 = [(id)r16 frame];
    r18 = DY_SDK_CALL(CGRectContainsPoint, r17);
    if (!r18) goto label_0x080e38;
    r19 = [(id)r7 menuControl];
    r20 = [(id)r7 bar];
    r21 = [(id)r20 convertPoint:r19 toView:v3];
    r22 = [(id)r19 hitTest:hitControlAt withEvent:v3];
    goto label_0x080e3c;

label_0x080e38: ;
    return 0;

label_0x080e00: ;
label_0x080e3c: ;
    return (id)DYVal();
}

// [0x080e4c..0x080e8c]
- (void)openChannels {
    DYVal r1;
    DYVal v0;
    r1 = [self channelMenu];
    if (!r1) goto label_0x080e80;
    [self dismissChannelMenu];
    return;

label_0x080e80: ;
    [(id)v0 showChannelMenu];
    return;
}

// [0x080e8c..0x081798]
- (void)showChannelMenu {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127;
    DYVal local_0x70, local_0xa0;
    DYVal v5, v6, v7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self channelMenu];
    if (r1) goto label_0x080ed0;
    r2 = [self channelButton];
    r3 = [(id)r2 isHidden];
    if (!(r3 & 1)) goto label_0x080ee4;

label_0x080ed0: ;
    return;

label_0x080ee4: ;
    r4 = [TKKSConfig shared];
    r5 = [(id)r4 homeHideChannelTabs];
    if ((r5 & 1)) goto label_0x081790;
    r6 = [self channelModelView];
    r7 = [self bar];
    r8 = [(id)r7 window];
    r9 = hook_or_fn_0x083320(r6);
    if (!r8) goto label_0x081784;
    r10 = [(id)r9 count];
    if (!r10) goto label_0x081784;
    r11 = hook_or_fn_0x0833d4(r6);
    r12 = [TKKSConfig shared];
    r13 = [(id)r12 hiddenHomeChannels];
    r14 = [(id)r11 indexesOfObjectsPassingTest:&local_0xa0];
    r15 = [(id)r14 count];
    if (!r15) goto label_0x080fec;
    goto label_0x081010;

label_0x080fec: ;
    r16 = [(id)r11 count];
    r17 = [NSIndexSet indexSetWithIndexesInRange:0];
    r18 = [(id)r17 count];
    if (!r18) goto label_0x081778;
    r19 = [self setMenuSource:r6];
    r20 = [self setMenuItems:r9];
    r21 = [TKKSRuntime safeObjectFrom:r6 selectors:@[@"tabIdentiferList"]];
    r22 = [NSArray class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r22, r6, @[@"tabIdentiferList"]);
    if (!(r23 & 1)) goto label_0x081098;
    r24 = [(id)r21 count];
    r25 = [(id)r9 count];
    if (r24 != r25) goto label_0x081098;
    r26 = [self setMenuIdentifiers:r21];

label_0x081098: ;
    r27 = [(id)r8 bounds];
    r28 = [[UIControl alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r29 = [(id)r28 setAutoresizingMask:18];
    r30 = [(id)r28 setAccessibilityViewIsModal:1];
    r31 = [(id)r28 addTarget:self action:@selector(dismissChannelMenu) forControlEvents:64];
    r32 = [self setChannelMenu:r28];
    r33 = hook_or_fn_0x083734(r32, r28, @selector(dismissChannelMenu));
    r34 = [(id)r33 setCapsuleShape:0];
    r35 = [(id)r33 setUserInteractionEnabled:1];
    r36 = [(id)r33 setAccessibilityElementsHidden:0];
    r37 = [self lightChannelChrome];
    r38 = [(id)r33 setOverrideUserInterfaceStyle:((r37 != 0) ? 1 : (1 + 1))];
    r39 = [self setChannelMenuPlate:r33];
    r40 = [(id)r28 addSubview:r33];
    r41 = [[TKKSHomeChannelWheel alloc] initWithFrame:CGRectMake(16, d1, d2, d3)];
    r42 = [(id)r41 setShowsVerticalScrollIndicator:0];
    r43 = [(id)r41 setContentInsetAdjustmentBehavior:2];
    r44 = [(id)r41 setAlwaysBounceHorizontal:0];
    r45 = [(id)r41 setDecelerationRate:0];
    r46 = [(id)r41 setDelaysContentTouches:1];
    r47 = [(id)r41 setDelegate:self];
    r48 = [self setChannelScroll:r41];
    r49 = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(panChannels:)];
    r50 = [self setShortChannelDrag:r49];
    r51 = [self shortChannelDrag];
    r52 = [(id)r51 setMaximumNumberOfTouches:1];
    r53 = [self shortChannelDrag];
    r54 = [(id)r53 setDelegate:self];
    r55 = [(id)r33 contentView];
    r56 = [self shortChannelDrag];
    r57 = [(id)r55 addGestureRecognizer:r56];
    r58 = [(id)r33 contentView];
    r59 = [(id)r58 addSubview:r41];
    r60 = [TKKSRuntime safeIntegerFrom:r6 selectors:@[@"selectedIndex"] defaultValue:-1];
    r61 = hook_or_fn_0x083734(r60, r6, @[@"selectedIndex"]);
    r62 = [self setChannelSelection:r61];
    r63 = [(id)r33 overrideUserInterfaceStyle];
    r64 = [self channelSelection];
    r65 = [(id)r64 setOverrideUserInterfaceStyle:r63];
    r66 = [self lightChannelChrome];
    r67 = [self lightChannelChrome];
    r68 = [UIColor colorWithWhite:r63 alpha:@[@"selectedIndex"]];
    r69 = [self channelSelection];
    r70 = [(id)r69 setGlassTintColor:r68];
    r71 = [(id)r33 contentView];
    r72 = [self channelSelection];
    r73 = [(id)r71 insertSubview:r72 belowSubview:r41];
    r74 = [(id)r9 count];
    r75 = [NSMutableArray arrayWithCapacity:r74];
    r76 = [(id)r17 firstIndex];
    if (r76 == 9223372036854775807) goto label_0x081604;
    r77 = [UIButton buttonWithType:0];
    r78 = [(id)r77 setTag:r76];
    r79 = [UIFont systemFontOfSize:r76 weight:r41];
    r80 = [(id)r77 titleLabel];
    r81 = [(id)r80 setFont:r79];
    r82 = [(id)r77 titleLabel];
    r83 = [(id)r82 setLineBreakMode:4];
    r84 = [(id)r77 setContentHorizontalAlignment:0];
    r85 = [(id)r77 setContentEdgeInsets:0];
    r86 = [(id)r11 objectAtIndexedSubscript:r76];
    r87 = [(id)r86 objectForKeyedSubscript:@"title"];
    r88 = [(id)r77 setTitle:r87 forState:0];
    r89 = [self lightChannelChrome];
    r90 = [UIColor colorWithWhite:r87 alpha:0];
    r91 = [(id)r77 setTitleColor:r90 forState:0];
    r92 = [UIColor blackColor];
    r93 = [(id)r92 CGColor];
    r94 = [(id)r77 titleLabel];
    r95 = [(id)r94 layer];
    r96 = [(id)r95 setShadowColor:r93];
    r97 = [(id)r77 titleLabel];
    r98 = [(id)r97 layer];
    r99 = [(id)r98 setShadowOffset:r93];
    r100 = [(id)r77 titleLabel];
    r101 = [(id)r100 layer];
    r102 = [(id)r101 setShadowRadius:r93];
    r103 = [self lightChannelChrome];
    r104 = [(id)r77 titleLabel];
    r105 = [(id)r104 layer];
    r106 = [(id)r105 setShadowOpacity:r93];
    if (r76 != r60) goto label_0x0815c4;
    r107 = [(id)r77 accessibilityTraits];
    r108 = [(id)r77 setAccessibilityTraits:r93];
    r109 = [(id)r77 addTarget:self action:0 forControlEvents:64];
    r110 = [(id)r41 addSubview:r77];
    r111 = [(id)r75 addObject:r77];
    r112 = [(id)r17 indexGreaterThanIndex:r76];
    goto label_0x0813b8;

label_0x081604: ;
    r113 = [self setChannelRows:r75];
    r114 = [self setHighlightedMenuIndex:0];
    r115 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r114, 0);
    if ((r115 & 1)) goto label_0x081654;
    r116 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r115, 0);
    r117 = [(id)r33 setTransform:&local_0xa0];

label_0x081654: ;
    r118 = [(id)r8 addSubview:r28];
    r119 = [self syncTop];
    r120 = [self channelMenu];
    if (r120 != r28) goto label_0x08175c;
    r121 = [self channelDrag];
    r122 = [(id)r121 state];
    if (r122 == 1) goto label_0x0816dc;
    if (((r60 >> 63) & 1)) goto label_0x0816dc;
    r123 = [(id)r17 containsIndex:r60];
    if (!r123) goto label_0x0816e0;
    r124 = [(id)r17 countOfIndexesInRange:0];
    r125 = [self setHighlightedChannel:r124 animated:0 completion:0];
    goto label_0x0816e0;
    if (!(r115 & 1)) goto label_0x081718;
    (&local_0x70[0x10])(&local_0x70, r124, 0);
    return;
    goto label_0x081740;
    r126 = [UIView animateWithDuration:6 delay:&local_0x70 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];

label_0x081740: ;
    r127 = DY_SDK_CALL(UIAccessibilityPostNotification, (*UIAccessibilityLayoutChangedNotification), r41);

label_0x081790: ;
    return;

label_0x081010: ;
label_0x0813b8: ;
label_0x0815c4: ;
label_0x0816dc: ;
label_0x0816e0: ;
label_0x081718: ;
label_0x08175c: ;
label_0x081778: ;
label_0x081784: ;
    return;
}

// [0x081798..0x0818d8]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [self shortChannelDrag];
    if (gestureRecognizerShouldBegin == r1) goto label_0x0817f0;
    r2 = [self channelDrag];
    if (gestureRecognizerShouldBegin == r2) goto label_0x0817f0;
    goto label_0x0818a0;

label_0x0817f0: ;
    r3 = [1 bar];
    r4 = [(id)r3 window];
    r5 = [gestureRecognizerShouldBegin velocityInView:r4];
    r6 = [1 channelModelView];
    if (!r6) goto label_0x08185c;
    r7 = [1 channelButton];
    r8 = [(id)r7 isHidden];
    if (!(r8 & 1)) goto label_0x081864;
    goto label_0x081898;

label_0x08185c: ;
    goto label_0x08189c;
    r9 = [TKKSConfig shared];
    r10 = [(id)r9 homeHideChannelTabs];
    if ((r10 & 1)) goto label_0x081890;
    r11 = [0 menuClosing];
    if ((r11 & 1)) goto label_0x081890;
    r12 = [0 committingChannel];
    if (!(r12 & 1)) goto label_0x0818b0;

label_0x081890: ;
    return 0;
    r13 = [0 channelPullActive];
    goto label_0x081894;

label_0x081864: ;
label_0x081894: ;
label_0x081898: ;
label_0x08189c: ;
label_0x0818a0: ;
label_0x0818b0: ;
    return (BOOL)DYVal();
}

// [0x0818d8..0x081b2c]
- (void)panChannels:(id)panChannels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v2, v3;
    double d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self channelDrag];
    if (panChannels == r1) goto label_0x08192c;
    r2 = [self shortChannelDrag];
    if (panChannels == r2) goto label_0x081930;
    goto label_0x081a50;
    r3 = [panChannels state];
    if (r3 != 1) goto label_0x081984;
    r4 = [self channelDrag];
    if (panChannels != r4) goto label_0x081960;
    r5 = [self showChannelMenu];

label_0x081960: ;
    r6 = [self channelMenu];
    r7 = [self setChannelPullActive:(r6 != 0)];

label_0x081984: ;
    r8 = [self channelScroll];
    r9 = [self channelPullActive];
    if (!r9) goto label_0x081a4c;
    if (!r8) goto label_0x081a4c;
    r10 = [self menuClosing];
    if ((r10 & 1)) goto label_0x081a4c;
    r11 = [self committingChannel];
    if ((r11 & 1)) goto label_0x081a4c;
    r12 = [panChannels state];
    if (r12 == 4) goto label_0x081a44;
    r13 = [panChannels state];
    if (r13 == 5) goto label_0x081a44;
    r14 = [self channelMenuPlate];
    r15 = [panChannels locationInView:r14];
    r16 = [(id)r8 bounds];
    r17 = DY_SDK_CALL(CGRectGetWidth, r16, r14);
    r18 = [self channelRows];
    r19 = [(id)r18 count];
    if (d9 > -16) goto label_0x081a34;
    if (d10 ls 0.0) goto label_0x081a34;
    if (!r19) goto label_0x081a34;
    if (d8 <= 0.0) goto label_0x081a5c;
    r20 = [panChannels state];
    if (r20 != 3) goto label_0x081a4c;

label_0x081a44: ;
    r21 = [self dismissChannelMenu];

label_0x081a50: ;
    return;

label_0x081a5c: ;
    if (((r14 >> 63) & 1)) goto label_0x081a38;
    r22 = [(id)r8 bounds];
    r23 = DY_SDK_CALL(CGRectGetHeight, r22);
    r24 = hook_or_fn_0x083228(r8);
    r25 = [(id)r8 contentOffset];
    if ((d9 - ((d8 + -5) / 38)) <= 0.01) goto label_0x081ae0;
    r26 = [(id)r8 setContentOffset:v2];

label_0x081ae0: ;
    r27 = [self drawChannelWheelAtPosition:v2 offset:v3];
    r28 = [panChannels state];
    if (r28 != 3) goto label_0x081a4c;
    r29 = [self channelRows];
    r30 = [(id)r29 objectAtIndexedSubscript:r14];
    r31 = [self selectChannel:r30];
    goto label_0x081a4c;

label_0x08192c: ;
label_0x081930: ;
label_0x081a34: ;
label_0x081a38: ;
label_0x081a4c: ;
    return;
}

// [0x081b2c..0x081d94]
- (void)drawChannelWheelAtPosition:(double)drawChannelWheelAtPosition offset:(double)offset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x10, local_0x40;
    double d0 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self channelScroll];
    r2 = [self setHighlightedMenuIndex:drawChannelWheelAtPosition];
    r3 = [self channelSelection];
    r4 = [(id)r3 frame];
    r5 = [(id)r1 bounds];
    r6 = DY_SDK_CALL(CGRectGetHeight, r5, drawChannelWheelAtPosition, offset);
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, drawChannelWheelAtPosition, offset);
    r8 = [self channelSelection];
    r9 = [(id)r8 frame];
    r10 = DY_SDK_CALL(CGRectEqualToRect, r9, drawChannelWheelAtPosition, offset);
    if ((r10 & 1)) goto label_0x081c34;
    r11 = [self channelSelection];
    r12 = [(id)r11 setFrame:CGRectMake((((38 + -5) + -3) - (38 + -5)), -3, d2, d3)];

label_0x081c34: ;
    r13 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled);

label_0x081c6c: ;
    r14 = [self channelRows];
    r15 = [(id)r14 count];
    if (0 >= r15) goto label_0x081d68;
    r16 = [self channelRows];
    r17 = [(id)r16 objectAtIndexedSubscript:0];
    r18 = [(id)r17 titleLabel];
    r19 = [(id)r18 alpha];
    if (d0 <= d13) goto label_0x081cf0;
    r20 = [(id)r18 setAlpha:d0];

label_0x081cf0: ;
    r21 = DY_SDK_CALL(CGAffineTransformMakeScale);
    if (!r18) goto label_0x081d1c;
    r22 = [(id)r18 transform];
    goto label_0x081d28;

label_0x081d1c: ;

label_0x081d28: ;
    r23 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x40, &local_0x10);
    if ((r23 & 1)) goto label_0x081d5c;
    r24 = [(id)r18 setTransform:&local_0x40];
    goto label_0x081c6c;
    return;

label_0x081d5c: ;
label_0x081d68: ;
    return;
}

// [0x081d94..0x081e8c]
- (void)scrollViewDidScroll:(id)scrollViewDidScroll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    double d9 = 0.0;
    r1 = [self channelScroll];
    if (scrollViewDidScroll == r1) goto label_0x081dd4;

label_0x081dc8: ;
    return;

label_0x081dd4: ;
    r2 = [self channelRows];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x081e4c;
    r4 = [self committingChannel];
    if ((r4 & 1)) goto label_0x081dc8;
    r5 = hook_or_fn_0x083228(scrollViewDidScroll);
    r6 = [scrollViewDidScroll contentOffset];
    r7 = [self channelPullActive];
    if ((r7 & 1)) goto label_0x081e54;
    if (d9 <= 0.0) goto label_0x081e54;
    r8 = [self channelRows];
    r9 = [(id)r8 count];
    r10 = hook_or_fn_0x0832d0(r9);
    goto label_0x081e60;
    goto label_0x081dc4;

label_0x081e54: ;
    r11 = [self highlightedMenuIndex];
    r12 = [UIView performWithoutAnimation:&local_0x8];
    goto label_0x081dc8;

label_0x081dc4: ;
label_0x081e4c: ;
label_0x081e60: ;
    return;
}

// [0x081e8c..0x081f08]
- (void)scrollViewWillBeginDragging:(id)scrollViewWillBeginDragging {
    DYVal r1, r2, r3, r4;
    DYVal v2;
    r1 = [self channelScroll];
    if (scrollViewWillBeginDragging == r1) goto label_0x081ec8;
    return;

label_0x081ec8: ;
    r2 = [self channelPullActive];
    if ((r2 & 1)) goto label_0x081ee0;
    r3 = [self menuClosing];
    if (!(r3 & 1)) goto label_0x081ee8;

label_0x081ee0: ;
    goto label_0x081ef4;

label_0x081ee8: ;
    r4 = [self committingChannel];

label_0x081ef4: ;
    [self setChannelScrollArmed:v2];
    return;
}

// [0x081f08..0x081fdc]
- (void)scrollViewWillEndDragging:(id)scrollViewWillEndDragging withVelocity:(CGPoint)withVelocity targetContentOffset:(CGPoint *)targetContentOffset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    double d0 = 0.0;
    r1 = [self channelScroll];
    if (scrollViewWillEndDragging != r1) goto label_0x081fcc;
    r2 = [self channelRows];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x081fd0;
    r4 = hook_or_fn_0x083228(scrollViewWillEndDragging, v30, scrollViewWillEndDragging, withVelocity);
    r5 = [self channelRows];
    r6 = [(id)r5 count];
    r7 = [self channelRows];
    r8 = [(id)r7 count];
    if (r8 < 2) goto label_0x081fc8;
    r9 = hook_or_fn_0x0832d0(r6, v30, scrollViewWillEndDragging, withVelocity);

label_0x081fc8: ;
    *(withVelocity + 0x8) = d0;

label_0x081fd0: ;
    return;

label_0x081fcc: ;
    return;
}

// [0x081fdc..0x082110]
- (void)finishChannelScroll:(id)finishChannelScroll decelerating:(BOOL)decelerating {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v8;
    r1 = [self channelScroll];
    if (finishChannelScroll != r1) goto label_0x08205c;
    r2 = [finishChannelScroll panGestureRecognizer];
    r3 = [(id)r2 state];
    if (v8 == 4) goto label_0x082054;
    r4 = [self menuClosing];
    if ((r4 & 1)) goto label_0x082054;
    r5 = [self committingChannel];
    if ((r5 & 1)) goto label_0x082054;
    r6 = [self channelPullActive];
    if (!r6) goto label_0x082068;

label_0x082054: ;

label_0x082058: ;
    *v8 = 0;

label_0x08205c: ;
    return;

label_0x082068: ;
    r7 = [self channelMenu];
    r8 = [(id)r7 window];
    if (!r8) goto label_0x082058;
    if ((decelerating & 1)) goto label_0x08205c;
    if (!((*(self + 11)) & 1)) goto label_0x08205c;
    *(self + 0xb) = 0;
    r9 = [self scrollViewDidScroll:finishChannelScroll];
    r10 = [self highlightedMenuIndex];
    if (((r10 >> 63) & 1)) goto label_0x08205c;
    r11 = [self channelRows];
    r12 = [(id)r11 count];
    if (r10 >= r12) goto label_0x08205c;
    r13 = [self channelRows];
    r14 = [(id)r13 objectAtIndexedSubscript:r10];
    r15 = [self selectChannel:r14];
    goto label_0x08205c;
    return;
}

// [0x082110..0x082114]
- (void)scrollViewDidEndDragging:(id)scrollViewDidEndDragging willDecelerate:(BOOL)willDecelerate {
    [self finishChannelScroll:scrollViewDidEndDragging decelerating:willDecelerate];
    return;
}

// [0x082114..0x082148]
- (void)scrollViewDidEndDecelerating:(id)scrollViewDidEndDecelerating {
    DYVal r1, r2, r3;
    r1 = [scrollViewDidEndDecelerating isTracking];
    if ((r1 & 1)) goto label_0x08213c;
    r2 = [scrollViewDidEndDecelerating isDragging];
    if ((r2 & 1)) goto label_0x08213c;
    r3 = [self finishChannelScroll:scrollViewDidEndDecelerating decelerating:0];

label_0x08213c: ;
    return;
}

// [0x082148..0x0822f8]
- (void)setHighlightedChannel:(NSInteger)highlightedChannel animated:(BOOL)animated completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x28;
    DYVal v30, v5, v6;
    double d8 = 0.0;
    r1 = [self channelScroll];
    if (((highlightedChannel >> 63) & 1)) goto label_0x0822e8;
    r2 = [self channelRows];
    r3 = [(id)r2 count];
    if (highlightedChannel >= r3) goto label_0x0822e8;
    r4 = [self channelPullActive];
    if (!r4) goto label_0x0821cc;
    r5 = [self highlightedMenuIndex];
    if (highlightedChannel != r5) goto label_0x0821cc;
    if (!completion) goto label_0x0822e8;
    (completion[0x10])(completion, v30, highlightedChannel, animated);
    return;
    goto label_0x0822e8;

label_0x0821cc: ;
    r6 = hook_or_fn_0x083228(r1);
    r7 = [self channelRows];
    r8 = [(id)r7 count];
    if (d8 <= 0.0) goto label_0x082228;
    r9 = [(id)r1 contentOffset];
    goto label_0x082238;

label_0x082228: ;
    r10 = [self highlightedMenuIndex];
    if (!animated) goto label_0x082288;
    if (!(highlightedChannel != r10)) goto label_0x082288;
    r11 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, &local_0x28);
    if (!(r11 & 1)) goto label_0x082298;
    (&local_0x28[0x10])(&local_0x28);
    return;
    if (!completion) goto label_0x0822e0;
    (completion[0x10])(completion);
    return;
    goto label_0x0822e0;

label_0x082298: ;
    r12 = [UIView animateWithDuration:0x20004 delay:&local_0x28 options:&local_0x0 animations:v5 completion:v6];
    return;

label_0x082238: ;
label_0x082288: ;
label_0x0822e0: ;
label_0x0822e8: ;
    return;
}

// [0x0822f8..0x0828c8]
- (void)layoutChannelMenu {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74;
    DYVal local_0x20, local_0x60, local_0x68, local_0x70;
    DYVal stack_chk_guard, v0, v2, v3, v30, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self channelMenu];
    r2 = [self channelPlate];
    r3 = [self channelPlate];
    r4 = [(id)r3 bounds];
    r5 = [(id)r2 convertRect:r1 toView:v3];
    r6 = [(id)r1 window];
    r7 = [(id)r6 safeAreaInsets];
    r8 = DY_SDK_CALL(CGRectGetMaxY, r6, v30, r1);
    r9 = [(id)r1 bounds];
    r10 = DY_SDK_CALL(CGRectGetMinX, r9, v30, r1);
    r11 = [(id)r1 bounds];
    r12 = DY_SDK_CALL(CGRectGetMaxX, r11, v30, r1);
    r13 = [self channelRows];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x20 objects:&local_0x70 count:16];
    if (!r14) goto label_0x0824ac;

label_0x082404: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x082414;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x082414: ;
    r16 = [v8[0] currentTitle];
    r17 = [v8[0] titleLabel];
    r18 = [(id)r17 font];
    r19 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x60 count:1];
    r20 = [(id)r16 sizeWithAttributes:r19];
    if ((0 + 1) < r14) goto label_0x082408;
    r21 = [(id)r13 countByEnumeratingWithState:&local_0x20 objects:&local_0x70 count:16];
    if (r21) goto label_0x082404;
    goto label_0x0824b0;

label_0x0824ac: ;
    r22 = DY_SDK_CALL(CGRectGetMidX, r13);
    r23 = [self channelRows];
    r24 = [(id)r23 count];
    r25 = [(id)r1 bounds];
    r26 = DY_SDK_CALL(CGRectGetMaxY, r25);
    if (d8 <= 80) goto label_0x082564;
    r27 = [self closeChannels];
    goto label_0x0828b0;

label_0x082564: ;
    r28 = [self channelMenuPlate];
    r29 = [(id)r28 bounds];
    r30 = DY_SDK_CALL(CGRectEqualToRect, r29);
    if ((r30 & 1)) goto label_0x0825cc;
    r31 = [self channelMenuPlate];
    r32 = [(id)r31 setBounds:v2];

label_0x0825cc: ;
    r33 = [self channelMenuPlate];
    r34 = [(id)r33 center];
    if (d13 == d11) goto label_0x082610;
    r35 = [self channelMenuPlate];
    r36 = [(id)r35 setCenter:v2];

label_0x082610: ;
    r37 = [self channelScroll];
    r38 = [(id)r37 frame];
    r39 = DY_SDK_CALL(CGRectEqualToRect, r38);
    if ((r39 & 1)) goto label_0x08264c;
    r40 = [self channelScroll];
    r41 = [(id)r40 setFrame:CGRectMake(0.0, 0.0, d2, d3)];

label_0x08264c: ;
    r42 = [self channelSelection];
    r43 = [(id)r42 frame];
    r44 = DY_SDK_CALL(CGRectGetMinY, r43);
    r45 = [self channelSelection];
    r46 = [(id)r45 frame];
    r47 = DY_SDK_CALL(CGRectEqualToRect, r46);
    if ((r47 & 1)) goto label_0x0826ec;
    r48 = [self channelSelection];
    r49 = [(id)r48 setFrame:CGRectMake((d8 - d11), 0.5, d2, d3)];

label_0x0826ec: ;

label_0x0826f8: ;
    r50 = [self channelRows];
    r51 = [(id)r50 count];
    if (0 >= r51) goto label_0x082778;
    r52 = [self channelRows];
    r53 = [(id)r52 objectAtIndexedSubscript:0];
    r54 = [(id)r53 frame];
    r55 = DY_SDK_CALL(CGRectEqualToRect, r54, 0);
    if ((r55 & 1)) goto label_0x08276c;
    r56 = [(id)r53 setFrame:CGRectMake(6, d1, d2, d3)];
    goto label_0x0826f8;

label_0x082778: ;
    r57 = [(id)v0 channelScroll];
    r58 = [(id)r57 contentSize];
    if (d10 == d8) goto label_0x0827b8;
    r59 = [self channelScroll];
    r60 = [(id)r59 setContentSize:v2];

label_0x0827b8: ;
    r61 = [self channelScroll];
    r62 = hook_or_fn_0x083228(r61);
    r63 = [self channelScroll];
    r64 = [(id)r63 isScrollEnabled];
    if ((d0 > 0.5) == r64) goto label_0x082828;
    r65 = [self channelScroll];
    r66 = [(id)r65 setScrollEnabled:(d8 > 0.5)];

label_0x082828: ;
    if (d8 <= d9) goto label_0x082838;
    goto label_0x082858;

label_0x082838: ;
    r67 = [self channelRows];
    r68 = [(id)r67 count];

label_0x082858: ;
    r69 = [self shortChannelDrag];
    r70 = [(id)r69 isEnabled];
    if ((r68 hi 1) == r70) goto label_0x082894;
    r71 = [self shortChannelDrag];
    r72 = [(id)r71 setEnabled:(r68 hi 1)];

label_0x082894: ;
    r73 = [self channelScroll];
    r74 = [self scrollViewDidScroll:r73];
    if ((*stack_chk_guard) != v8) goto label_0x0828c4;
    return;

label_0x0828c4: ;

label_0x082408: ;
label_0x0824b0: ;
label_0x08276c: ;
label_0x0828b0: ;
    return;
}

// [0x0828c8..0x082a9c]
- (void)selectChannel:(id)selectChannel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x58, local_0x8;
    r1 = [self menuClosing];
    if ((r1 & 1)) goto label_0x082980;
    r2 = [self committingChannel];
    if ((r2 & 1)) goto label_0x082980;
    r3 = [self channelRows];
    r4 = [(id)r3 indexOfObjectIdenticalTo:selectChannel];
    if (r4 == 9223372036854775807) goto label_0x082980;
    r5 = [self menuSource];
    r6 = [selectChannel tag];
    r7 = [self menuItems];
    if (!r5) goto label_0x082970;
    r8 = [(id)r7 count];
    if (r6 >= r8) goto label_0x082970;
    r9 = [self channelModelView];
    if (r5 == r9) goto label_0x08298c;

label_0x082970: ;
    r10 = [self dismissChannelMenu];
    return;

label_0x08298c: ;
    r11 = [self menuIdentifiers];
    r12 = [(id)r11 count];
    if (r6 >= r12) goto label_0x0829d0;
    r13 = [self menuIdentifiers];
    r14 = [(id)r13 objectAtIndexedSubscript:r6];
    goto label_0x0829d4;

label_0x0829d0: ;
    r15 = [self channelMenu];
    r16 = [self setChannelScrollArmed:0];
    r17 = [self setCommittingChannel:1];
    r18 = [(id)r15 setUserInteractionEnabled:0];
    *&local_0x58 = /* weak */ self;
    r19 = [self setHighlightedChannel:r4 animated:1 completion:&local_0x8];
    goto label_0x082978;
    r20 = __Unwind_Resume(0, &local_0x58, r4, 1);

label_0x082978: ;
label_0x082980: ;
label_0x0829d4: ;
    return;
}

// [0x082a9c..0x082aa4]
- (void)dismissChannelMenu {
    [self dismissChannelMenuWithCompletion:0];
    return;
}

// [0x082aa4..0x082bac]
- (void)dismissChannelMenuWithCompletion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30, local_0x58, local_0x8;
    DYVal v30, v5, v6;
    r1 = [self channelMenu];
    if (!r1) goto label_0x082b9c;
    r2 = [self menuClosing];
    if ((r2 & 1)) goto label_0x082b9c;
    r3 = [self setMenuClosing:1];
    r4 = [(id)r1 setUserInteractionEnabled:0];
    r5 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, &local_0x58, v30, 0);
    if (!r5) goto label_0x082b3c;
    (&local_0x58[0x10])(&local_0x58, v30, 0);
    return;
    goto label_0x082b90;

label_0x082b3c: ;
    r6 = [UIView animateWithDuration:4 delay:&local_0x30 options:&local_0x8 animations:v5 completion:v6];
    return;

label_0x082b90: ;
label_0x082b9c: ;
    return;
}

// [0x082bac..0x082c7c]
- (void)closeChannels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0;
    r1 = [self channelMenu];
    r2 = [(id)r1 removeFromSuperview];
    r3 = [self setChannelMenu:0];
    r4 = [self setChannelMenuPlate:0];
    r5 = [self channelScroll];
    r6 = [(id)r5 setDelegate:0];
    r7 = [self setChannelScrollArmed:0];
    r8 = [self setChannelPullActive:0];
    r9 = [self setShortChannelDrag:0];
    r10 = [self setChannelScroll:0];
    r11 = [self setChannelSelection:0];
    r12 = [self setChannelRows:0];
    r13 = [self setCommittingChannel:0];
    r14 = [self setMenuClosing:0];
    r15 = [self channelArrow];
    r16 = [(id)r15 setTransform:&local_0x0];
    r17 = [self setMenuSource:0];
    r18 = [self setMenuItems:0];
    r19 = [self setMenuIdentifiers:0];
    return;
}

// [0x082c7c..0x082c90]
- (id)bar {
    return self->_bar;
}

// [0x082c90..0x082c94]
- (void)setBar:(id)bar {
    self->_bar = bar;
    return;
}

// [0x082c94..0x082ca8]
- (id)owner {
    return self->_owner;
}

// [0x082ca8..0x082cac]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x082cac..0x082cb0]
- (id)channelPresentation {
    return self->_channelPresentation;
}

// [0x082cb0..0x082ccc]
- (void)setChannelPresentation:(id)channelPresentation {
    self->_channelPresentation = channelPresentation;
    return;
}

// [0x082ccc..0x082cd0]
- (id)searchPresentation {
    return self->_searchPresentation;
}

// [0x082cd0..0x082cec]
- (void)setSearchPresentation:(id)searchPresentation {
    self->_searchPresentation = searchPresentation;
    return;
}

// [0x082cec..0x082cf0]
- (id)searchTextPresentation {
    return self->_searchTextPresentation;
}

// [0x082cf0..0x082d0c]
- (void)setSearchTextPresentation:(id)searchTextPresentation {
    self->_searchTextPresentation = searchTextPresentation;
    return;
}

// [0x082d0c..0x082d10]
- (id)searchBackgroundPresentation {
    return self->_searchBackgroundPresentation;
}

// [0x082d10..0x082d2c]
- (void)setSearchBackgroundPresentation:(id)searchBackgroundPresentation {
    self->_searchBackgroundPresentation = searchBackgroundPresentation;
    return;
}

// [0x082d2c..0x082d30]
- (id)menuPresentation {
    return self->_menuPresentation;
}

// [0x082d30..0x082d4c]
- (void)setMenuPresentation:(id)menuPresentation {
    self->_menuPresentation = menuPresentation;
    return;
}

// [0x082d4c..0x082d50]
- (id)hiddenSearch {
    return self->_hiddenSearch;
}

// [0x082d50..0x082d6c]
- (void)setHiddenSearch:(id)hiddenSearch {
    self->_hiddenSearch = hiddenSearch;
    return;
}

// [0x082d6c..0x082d70]
- (id)hiddenMenu {
    return self->_hiddenMenu;
}

// [0x082d70..0x082d8c]
- (void)setHiddenMenu:(id)hiddenMenu {
    self->_hiddenMenu = hiddenMenu;
    return;
}

// [0x082d8c..0x082d90]
- (id)channelPlate {
    return self->_channelPlate;
}

// [0x082d90..0x082dac]
- (void)setChannelPlate:(id)channelPlate {
    self->_channelPlate = channelPlate;
    return;
}

// [0x082dac..0x082db0]
- (id)searchPlate {
    return self->_searchPlate;
}

// [0x082db0..0x082dcc]
- (void)setSearchPlate:(id)searchPlate {
    self->_searchPlate = searchPlate;
    return;
}

// [0x082dcc..0x082dd0]
- (id)menuPlate {
    return self->_menuPlate;
}

// [0x082dd0..0x082dec]
- (void)setMenuPlate:(id)menuPlate {
    self->_menuPlate = menuPlate;
    return;
}

// [0x082dec..0x082df0]
- (id)channelButton {
    return self->_channelButton;
}

// [0x082df0..0x082e0c]
- (void)setChannelButton:(id)channelButton {
    self->_channelButton = channelButton;
    return;
}

// [0x082e0c..0x082e10]
- (id)channelLabel {
    return self->_channelLabel;
}

// [0x082e10..0x082e2c]
- (void)setChannelLabel:(id)channelLabel {
    self->_channelLabel = channelLabel;
    return;
}

// [0x082e2c..0x082e30]
- (id)channelArrow {
    return self->_channelArrow;
}

// [0x082e30..0x082e4c]
- (void)setChannelArrow:(id)channelArrow {
    self->_channelArrow = channelArrow;
    return;
}

// [0x082e4c..0x082e50]
- (id)channelDrag {
    return self->_channelDrag;
}

// [0x082e50..0x082e6c]
- (void)setChannelDrag:(id)channelDrag {
    self->_channelDrag = channelDrag;
    return;
}

// [0x082e6c..0x082e80]
- (id)channelModelView {
    return self->_channelModelView;
}

// [0x082e80..0x082e84]
- (void)setChannelModelView:(id)channelModelView {
    self->_channelModelView = channelModelView;
    return;
}

// [0x082e84..0x082e88]
- (id)lastChannelTitle {
    return self->_lastChannelTitle;
}

// [0x082e88..0x082e8c]
- (void)setLastChannelTitle:(id)lastChannelTitle {
    self->_lastChannelTitle = lastChannelTitle;
    return;
}

// [0x082e8c..0x082ea0]
- (id)searchControl {
    return self->_searchControl;
}

// [0x082ea0..0x082ea4]
- (void)setSearchControl:(id)searchControl {
    self->_searchControl = searchControl;
    return;
}

// [0x082ea4..0x082eb8]
- (id)menuControl {
    return self->_menuControl;
}

// [0x082eb8..0x082ebc]
- (void)setMenuControl:(id)menuControl {
    self->_menuControl = menuControl;
    return;
}

// [0x082ebc..0x082ec0]
- (id)channelMenu {
    return self->_channelMenu;
}

// [0x082ec0..0x082edc]
- (void)setChannelMenu:(id)channelMenu {
    self->_channelMenu = channelMenu;
    return;
}

// [0x082edc..0x082ee0]
- (id)channelMenuPlate {
    return self->_channelMenuPlate;
}

// [0x082ee0..0x082efc]
- (void)setChannelMenuPlate:(id)channelMenuPlate {
    self->_channelMenuPlate = channelMenuPlate;
    return;
}

// [0x082efc..0x082f00]
- (id)channelScroll {
    return self->_channelScroll;
}

// [0x082f00..0x082f1c]
- (void)setChannelScroll:(id)channelScroll {
    self->_channelScroll = channelScroll;
    return;
}

// [0x082f1c..0x082f20]
- (id)channelSelection {
    return self->_channelSelection;
}

// [0x082f20..0x082f3c]
- (void)setChannelSelection:(id)channelSelection {
    self->_channelSelection = channelSelection;
    return;
}

// [0x082f3c..0x082f40]
- (BOOL)lightChannelChrome {
    return self->_lightChannelChrome;
}

// [0x082f40..0x082f44]
- (void)setLightChannelChrome:(BOOL)lightChannelChrome {
    self->_lightChannelChrome = lightChannelChrome;
    return;
}

// [0x082f44..0x082f48]
- (id)channelRows {
    return self->_channelRows;
}

// [0x082f48..0x082f4c]
- (void)setChannelRows:(id)channelRows {
    self->_channelRows = channelRows;
    return;
}

// [0x082f4c..0x082f50]
- (NSInteger)highlightedMenuIndex {
    return self->_highlightedMenuIndex;
}

// [0x082f50..0x082f54]
- (void)setHighlightedMenuIndex:(NSInteger)highlightedMenuIndex {
    self->_highlightedMenuIndex = highlightedMenuIndex;
    return;
}

// [0x082f54..0x082f58]
- (BOOL)menuClosing {
    return self->_menuClosing;
}

// [0x082f58..0x082f5c]
- (void)setMenuClosing:(BOOL)menuClosing {
    self->_menuClosing = menuClosing;
    return;
}

// [0x082f5c..0x082f70]
- (id)menuSource {
    return self->_menuSource;
}

// [0x082f70..0x082f74]
- (void)setMenuSource:(id)menuSource {
    self->_menuSource = menuSource;
    return;
}

// [0x082f74..0x082f78]
- (id)menuItems {
    return self->_menuItems;
}

// [0x082f78..0x082f80]
- (void)setMenuItems:(id)menuItems {
    self->_menuItems = menuItems;
    return;
}

// [0x082f80..0x082f84]
- (id)menuIdentifiers {
    return self->_menuIdentifiers;
}

// [0x082f84..0x082f8c]
- (void)setMenuIdentifiers:(id)menuIdentifiers {
    self->_menuIdentifiers = menuIdentifiers;
    return;
}

// [0x082f8c..0x082f90]
- (id)recordedChannelItems {
    return self->_recordedChannelItems;
}

// [0x082f90..0x082f98]
- (void)setRecordedChannelItems:(id)recordedChannelItems {
    self->_recordedChannelItems = recordedChannelItems;
    return;
}

// [0x082f98..0x082f9c]
- (id)shortChannelDrag {
    return self->_shortChannelDrag;
}

// [0x082f9c..0x082fb8]
- (void)setShortChannelDrag:(id)shortChannelDrag {
    self->_shortChannelDrag = shortChannelDrag;
    return;
}

// [0x082fb8..0x082fbc]
- (BOOL)channelPullActive {
    return self->_channelPullActive;
}

// [0x082fbc..0x082fc0]
- (void)setChannelPullActive:(BOOL)channelPullActive {
    self->_channelPullActive = channelPullActive;
    return;
}

// [0x082fc0..0x082fc4]
- (BOOL)channelScrollArmed {
    return self->_channelScrollArmed;
}

// [0x082fc4..0x082fc8]
- (void)setChannelScrollArmed:(BOOL)channelScrollArmed {
    self->_channelScrollArmed = channelScrollArmed;
    return;
}

// [0x082fc8..0x082fcc]
- (BOOL)committingChannel {
    return self->_committingChannel;
}

// [0x082fcc..0x082fd0]
- (void)setCommittingChannel:(BOOL)committingChannel {
    self->_committingChannel = committingChannel;
    return;
}

// [0x082fd0..0x082fd4]
- (BOOL)updatePending {
    return self->_updatePending;
}

// [0x082fd4..0x082fd8]
- (void)setUpdatePending:(BOOL)updatePending {
    self->_updatePending = updatePending;
    return;
}

// [0x082fd8..0x082fdc]
- (NSUInteger)reportedParts {
    return self->_reportedParts;
}

// [0x082fdc..0x082fe0]
- (void)setReportedParts:(NSUInteger)reportedParts {
    self->_reportedParts = reportedParts;
    return;
}

// [0x082fe0..0x083078]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
