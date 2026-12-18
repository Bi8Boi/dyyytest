// ============================================================================
//  DY778SeatAudienceState.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778SeatAudienceState : NSObject
//  Layout    : Binary Class @ 0x886b78 | Instance Size: 96 bytes
//  Members   : 12 ivars, 12 properties, 31 methods, 8 helper/hook funcs
//  Class Refs: DY778PKNodes, DY778SeatAudienceBinding, DY778SeatAudienceReading, HTSLiveRoomAPI, IESLiveDIManager, IESLiveInteractionFanTicketView, IESLiveMediaMultiLinkerInfoView, IESLivePKComponentInteractScore (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x345b3c..0x345dec] // Refs: IESLiveDIManager, NSMethodSignature
DYVal hook_or_fn_0x345b3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 provider];
    r2 = hook_or_fn_0x2f751c(r1, @"room", arg2, arg3);
    r3 = [(id)arg0 roomID];
    r4 = hook_or_fn_0x347608(r2, r3, arg2, arg3);
    if (r4) goto label_0x345dcc;
    r5 = [(id)arg0 owner];
    r6 = [(id)arg0 roomID];
    r7 = DY_SDK_CALL(NSProtocolFromString, @"IESLiveInteractDynamicContainerProvider", r3, arg2, arg3);
    r8 = DY_SDK_CALL(NSSelectorFromString, @"objectforProtocol:withContextAtttacher:", r3, arg2, arg3);
    r9 = DY_SDK_CALL(class_getClassMethod, DY_SDK_CALL(NSClassFromString, @"IESLiveDIManager"), r8, arg2, arg3);
    if (!r7) goto label_0x345cec;
    if (!r9) goto label_0x345cec;
    r10 = DY_SDK_CALL(method_getTypeEncoding, r9, r8, arg2, arg3);
    r11 = [NSMethodSignature signatureWithObjCTypes:r10];
    r12 = [(id)r11 numberOfArguments];
    if (r12 != 4) goto label_0x345ce8;
    r13 = [(id)r11 methodReturnType];
    if ((*r13) != 64) goto label_0x345ce8;
    r14 = [(id)r11 getArgumentTypeAtIndex:2];
    if ((*r14) != 64) goto label_0x345ce8;
    r15 = [(id)r11 getArgumentTypeAtIndex:3];
    if ((*r15) != 64) goto label_0x345ce8;
    r16 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"IESLiveDIManager"), r8, r7);
    r17 = hook_or_fn_0x2f751c(r16, @"room", r7, r5);
    r18 = hook_or_fn_0x347608(r17, r6, r7, r5);
    if (!r18) goto label_0x345cc8;
    if (!r18) goto label_0x345cec;
    goto label_0x345dac;
    if (r6 != 1) goto label_0x345de8;
    r19 = DY_SDK_CALL(objc_begin_catch, r11, r6, r7, r5);
    r20 = DY_SDK_CALL(objc_end_catch, r19, r6, r7, r5);

label_0x345cec: ;
    r21 = [(id)g_data_0x88ed78 allObjects];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r22) goto label_0x345da0;

label_0x345d2c: ;
    if ((*v8) == g_data_0x88e000) goto label_0x345d3c;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x345d3c: ;
    r24 = hook_or_fn_0x2f751c(v8[0], @"dynamicContainerProvider");
    r25 = hook_or_fn_0x2f751c(r24, @"room");
    r26 = hook_or_fn_0x347608(r25, r6);
    if (r26) goto label_0x345da4;
    if ((0 + 1) < r22) goto label_0x345d30;
    r27 = [(id)r21 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r27) goto label_0x345d2c;

label_0x345da0: ;
    r28 = [(id)arg0 setProvider:0];
    if ((*stack_chk_guard) != v8) goto label_0x345de4;
    return 0;

label_0x345de4: ;

label_0x345de8: ;
    r29 = __Unwind_Resume();

label_0x345cc8: ;
label_0x345ce8: ;
label_0x345d30: ;
label_0x345da4: ;
label_0x345dac: ;
label_0x345dcc: ;
    return (DYVal)DYVal();
}

// [0x345dec..0x345fac] // Refs: DY778SeatAudienceBinding
DYVal hook_or_fn_0x345dec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v2, v25, v4, v5;
    r1 = [arg0[0x20] count];
    if (r1 hi 31) goto label_0x345f84;
    r2 = hook_or_fn_0x345fec(arg1, arg0[0x28], arg2, arg3);
    if (!r2) goto label_0x345f84;
    r3 = hook_or_fn_0x346198(arg1, arg0[0x28], arg2, arg3);
    r4 = DY_SDK_CALL(CGRectIsEmpty, r3, arg0[0x28], arg2, arg3);
    if ((r4 & 1)) goto label_0x345f84;
    r5 = [(id)r4 roomID];
    r6 = hook_or_fn_0x3481dc(v4, v25, r5, 0);
    if (!r6) goto label_0x345f80;
    r7 = [DY778SeatAudienceBinding new];
    r8 = [(id)r7 setSeat:arg1];
    r9 = [(id)r7 setGift:arg2];
    if (!arg3) goto label_0x345ed4;
    r10 = [((v5 == 0) ? NSArray0__struct : v5) arrayByAddingObject:arg3];
    goto label_0x345ed8;

label_0x345ed4: ;
    r11 = [(id)r7 setAvoid:v5];
    if (!arg3) goto label_0x345ee8;

label_0x345ee8: ;
    r12 = [(id)r7 setBounds:v2];
    r13 = hook_or_fn_0x348134(v4);
    r14 = [(id)r7 setUid:r13];
    r15 = [(id)r7 setRoomID:r6];
    r16 = [arg0[0x38] roomID];
    r17 = [(id)r6 isEqual:r16];
    if (!r17) goto label_0x345f44;
    goto label_0x345f5c;
    r18 = hook_or_fn_0x2f751c(v4, @"room", r16);
    r19 = [(id)r7 setRoom:r18];
    if ((r17 & 1)) goto label_0x345f6c;
    r20 = [arg0[0x20] addObject:r7];
    return arg1;

label_0x345ed8: ;
label_0x345f44: ;
label_0x345f5c: ;
label_0x345f6c: ;
label_0x345f80: ;
label_0x345f84: ;
    return (DYVal)DYVal();
}

// [0x345fac..0x345fec] // Refs: UIView
DYVal hook_or_fn_0x345fac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal cond;
    r1 = hook_or_fn_0x2f751c(arg0, arg1, arg2, arg3);
    r2 = [UIView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    return ((cond != 0) ? r1 : 0);
}

// [0x345fec..0x346104]
DYVal hook_or_fn_0x345fec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0;
    r1 = [(id)arg0 window];
    if (!r1) goto label_0x346058;
    if (!arg0) goto label_0x346050;
    if (!arg1) goto label_0x346050;
    if (arg0 == arg1) goto label_0x346074;
    r2 = [(id)arg0 isDescendantOfView:arg1];
    if (!(r2 & 1)) goto label_0x346058;
    goto label_0x34607c;

label_0x34605c: ;
    return 0;

label_0x346074: ;
    r3 = [(id)arg0 bounds];
    r4 = DY_SDK_CALL(CGRectIsEmpty, r3);
    if ((r4 & 1)) goto label_0x34605c;
    if (!arg0) goto label_0x3460d8;
    r5 = [(id)arg0 isHidden];
    if ((r5 & 1)) goto label_0x3460e0;
    r6 = [(id)arg0 alpha];
    if (d0 > 0.05) goto label_0x3460e0;
    if (arg0 == arg1) goto label_0x3460e8;
    r7 = [(id)arg0 superview];
    if (r7) goto label_0x3460a0;

label_0x3460d8: ;
    goto label_0x3460f0;

label_0x3460e0: ;
    goto label_0x3460ec;

label_0x3460e8: ;

label_0x3460ec: ;

label_0x3460f0: ;
    goto label_0x346060;

label_0x346050: ;
label_0x346058: ;
label_0x346060: ;
label_0x34607c: ;
label_0x3460a0: ;
    return (DYVal)DYVal();
}

// [0x346104..0x346198]
DYVal hook_or_fn_0x346104(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = [arg0[0x20] count];
    r2 = (arg0[0x28][0x10])(arg0[0x28], arg1, arg2, arg3);
    r3 = [arg0[0x20] count];
    if (r3 ls r1) goto label_0x346190;
    *(arg0[0x30][0x8] + 0x18) = 1;

label_0x346190: ;
    return v0;
}

// [0x346198..0x346270]
DYVal hook_or_fn_0x346198(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30;
    r1 = [(id)arg0 bounds];
    r2 = DY_SDK_CALL(CGRectIntersection, r1, arg1, v30, arg3);
    r3 = [(id)arg0 superview];
    if (!r3) goto label_0x346258;
    r4 = [(id)r3 clipsToBounds];
    if (r3 == arg1) goto label_0x34620c;
    if ((r4 & 1)) goto label_0x34620c;
    r5 = [(id)arg1 window];
    if (r3 != r5) goto label_0x346220;
    r6 = [(id)r3 bounds];
    r7 = [(id)r3 convertRect:arg0 toView:arg3];
    r8 = DY_SDK_CALL(CGRectIntersection, r7, arg1, arg0, arg3);

label_0x346220: ;
    r9 = [(id)arg1 window];
    if (r3 == r9) goto label_0x346258;
    r10 = [(id)r3 superview];
    if (r10) goto label_0x3461e0;
    return arg0;

label_0x3461e0: ;
label_0x34620c: ;
label_0x346258: ;
    return (DYVal)DYVal();
}

// [0x346270..0x346510]
DYVal hook_or_fn_0x346270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    double d10 = 0.0, d11 = 0.0, d8 = 0.0;
    r1 = DY_SDK_CALL(CGRectIsEmpty, arg0, arg1, arg2, v30);
    if ((r1 & 1)) goto label_0x3462fc;
    if (d10 ls 0.0) goto label_0x3462fc;
    if (d8 > 0.0) goto label_0x3462fc;
    if (arg0 >= 2) goto label_0x346308;
    r2 = DY_SDK_CALL(CGRectGetMinX, r1, arg1, arg2, v30);
    if (!(arg0 & 1)) goto label_0x346318;
    r3 = DY_SDK_CALL(CGRectGetMaxY, r2, arg1, arg2, v30);
    goto label_0x346324;

label_0x3462fc: ;
    goto label_0x34632c;
    r4 = DY_SDK_CALL(CGRectGetMaxX);
    if ((arg0 & 1)) goto label_0x3462ec;
    r5 = DY_SDK_CALL(CGRectGetMinY, r4);

label_0x346324: ;

label_0x34632c: ;
    r6 = DY_SDK_CALL(CGRectIsEmpty);
    if (!arg2) goto label_0x3464c0;
    if ((r6 & 1)) goto label_0x3464c0;

label_0x346380: ;
    if (0 hi arg2) goto label_0x3464d4;
    if (!0) goto label_0x3463c0;
    if ((arg0 & 1)) goto label_0x3463b0;
    r7 = DY_SDK_CALL(CGRectGetMaxY);
    goto label_0x3463bc;

label_0x3463b0: ;
    r8 = DY_SDK_CALL(CGRectGetMinY);

label_0x3463bc: ;

label_0x3463c0: ;

label_0x3463d8: ;
    if (0 hi arg2) goto label_0x3464b8;
    if (!0) goto label_0x346414;
    if (arg0 >= 2) goto label_0x346408;
    r9 = DY_SDK_CALL(CGRectGetMaxX);
    goto label_0x346414;

label_0x346408: ;
    r10 = DY_SDK_CALL(CGRectGetMinX);
    r11 = DY_SDK_CALL(CGRectContainsRect, r10);
    if (!r11) goto label_0x34648c;
    if (d10 >= d11) goto label_0x34648c;

label_0x346460: ;
    if (d10 == d11) goto label_0x3464a4;
    r12 = DY_SDK_CALL(CGRectIntersectsRect);
    if (!(r12 & 1)) goto label_0x346460;

label_0x34648c: ;

label_0x346494: ;
    goto label_0x3463d8;

label_0x3464a4: ;
    if (d10 == 0.0) goto label_0x3464c8;
    goto label_0x346494;

label_0x3464b8: ;
    goto label_0x346380;

label_0x3464c0: ;
    goto label_0x3464e0;

label_0x3464c8: ;
    goto label_0x3464e0;

label_0x3464d4: ;

label_0x3464e0: ;
    return v30;

label_0x3462ec: ;
label_0x346308: ;
label_0x346318: ;
label_0x346414: ;
    return (DYVal)DYVal();
}

// [0x346510..0x346598]
DYVal hook_or_fn_0x346510(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x30);
}

#pragma mark - @implementation DY778SeatAudienceState

@implementation DY778SeatAudienceState

// [0x342a20..0x342ac4]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = [self badges];
    r2 = [(id)r1 allValues];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r3) goto label_0x342a94;

label_0x342a68: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x342a78;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x342a78: ;
    r5 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r3) goto label_0x342a6c;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r6) goto label_0x342a68;
    r7 = [super dealloc];
    if ((*stack_chk_guard) != 0x85e000) goto label_0x342ac0;
    return;

label_0x342ac0: ;

label_0x342a6c: ;
label_0x342a94: ;
    return;
}

// [0x342ac4..0x342ba0]
- (void)clear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self badges];
    r2 = [(id)r1 allValues];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x342b38;

label_0x342b0c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x342b1c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] removeFromSuperview];
    if ((0 + 1) < r3) goto label_0x342b10;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x342b0c;
    r7 = [self badges];
    r8 = [(id)r7 removeAllObjects];
    r9 = [self readings];
    r10 = [(id)r9 removeAllObjects];
    r11 = [self setProvider:0];
    r12 = [self setPkTrack:0];
    r13 = [self setTickets:0];
    r14 = [self setNextTrackSearch:0];
    if ((*stack_chk_guard) != (*v8)) goto label_0x342b9c;
    return;

label_0x342b9c: ;

label_0x342b10: ;
label_0x342b1c: ;
label_0x342b38: ;
    return;
}

// [0x342ba0..0x342c58]
- (BOOL)isCurrent {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!(g_data_0x88bea0 & 1)) goto label_0x342c38;
    r1 = hook_or_fn_0x190cc4(@"seatAudience.enabled");
    if (!r1) goto label_0x342c38;
    r2 = [self accountID];
    r3 = hook_or_fn_0x191df0(r2);
    r4 = [(id)r2 isEqual:((r3 == 0) ? @"" : r3)];
    if (!r4) goto label_0x342c40;
    r5 = [self owner];
    r6 = [self roomID];
    r7 = hook_or_fn_0x302d00(r5, r6, ((r3 == 0) ? @"" : r3));
    goto label_0x342c44;

label_0x342c38: ;
    goto label_0x342c4c;

label_0x342c40: ;

label_0x342c4c: ;
    return 0;

label_0x342c44: ;
    return (BOOL)DYVal();
}

// [0x342c58..0x342db4]
- (void)request:(id)request at:(double)at {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x38, local_0x40, local_0x48;
    DYVal v30, v5;
    r1 = hook_or_fn_0x2e1a1c(DY_SDK_CALL(NSClassFromString, @"HTSLiveRoomAPI"), v30, request, at);
    if (!r1) goto label_0x342d50;
    r2 = [request roomID];
    r3 = [(id)r2 longLongValue];
    r4 = [NSNumber numberWithLongLong:r3];
    r5 = [[DY_SDK_CALL(NSClassFromString, @"HTSLiveRoomAPI") alloc] initWithRoomID:r4];
    if (!r5) goto label_0x342d48;
    r6 = [request begin:r5 at:at];
    *&local_0x48 = /* weak */ self;
    *&local_0x40 = /* weak */ request;
    *&local_0x38 = /* weak */ r5;
    r7 = [(id)r5 fetchRoomInfoWithRoomID:r4 completion:&local_0x0];
    return;
    if (&local_0x38 != 1) goto label_0x342da4;
    r8 = DY_SDK_CALL(objc_begin_catch, request, &local_0x38, r4, &local_0x0);
    r9 = [request finish:r5 room:0 error:r8 at:v5];
    r10 = DY_SDK_CALL(objc_end_catch, r8, &local_0x38, r5, 0);
    goto label_0x342d3c;
    r11 = DY_SDK_CALL(objc_end_catch, r10, &local_0x38, r5, 0);
    r12 = __Unwind_Resume(r10, &local_0x38, r5, 0);

label_0x342d3c: ;
label_0x342d48: ;
label_0x342d50: ;
label_0x342da4: ;
    return;
}

// [0x342db4..0x342e24]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self refreshing];
    if ((r1 & 1)) goto label_0x342dec;
    r2 = [self setRefreshing:1];
    r3 = [self updateSeats];
    r4 = [self setRefreshing:0];
    if (0) goto label_0x342df4;

label_0x342dec: ;
    return;

label_0x342df4: ;
    r5 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x342e0c;
    if (!0) goto label_0x342e10;

label_0x342e0c: ;
    r6 = DY_SDK_CALL(objc_end_catch);
    r7 = __Unwind_Resume(r5);
    r8 = DY_SDK_CALL(objc_terminate, r7);
    r9 = DY_SDK_CALL(objc_begin_catch, r8);
    goto label_0x342de0;

label_0x342de0: ;
label_0x342e10: ;
    return;
}

// [0x342e24..0x345a30]
- (void)updateSeats {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400;
    DYVal r401, r402, r403, r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416;
    DYVal r417, r418, r419, r420, r421, r422, r423, r424, r425, r426, r427, r428, r429, r430, r431, r432;
    DYVal r433, r434, r435, r436, r437, r438, r439, r440, r441, r442, r443, r444, r445, r446, r447, r448;
    DYVal r449, r450;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1e0, local_0x220, local_0x260, local_0x2e0, local_0x300, local_0x340, local_0x3b0, local_0x3e0, local_0x420;
    DYVal local_0x460, local_0x4e0, local_0x560, local_0x5e0, local_0x660, local_0x6e0, local_0x760, local_0x7e0, local_0xa60, local_0xae0, local_0xb60, local_0xbe0;
    DYVal local_0xc60, local_0xe0;
    DYVal stack_chk_guard, v0, v10, v2, v29, v3, v4, v8, w8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self isCurrent];
    if (!(r1 & 1)) goto label_0x342ebc;
    r2 = [self owner];
    r3 = [(id)r2 viewIfLoaded];
    r4 = [self owner];
    r5 = [self roomID];
    r6 = hook_or_fn_0x347608(r4, r5);
    if (!r6) goto label_0x342ee0;
    goto label_0x342f30;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3458f4;
    [self clear];
    return;

label_0x342ee0: ;
    r7 = hook_or_fn_0x345b3c(self);
    r8 = hook_or_fn_0x2f751c(r7, @"room");
    r9 = [self roomID];
    r10 = hook_or_fn_0x347608(r8, r9);
    r11 = hook_or_fn_0x3478bc(r10, 1);
    if (!(r11 & 1)) goto label_0x343068;
    r12 = DY_SDK_CALL(CACurrentMediaTime, r11, 1);
    r13 = [NSMutableArray new];
    r14 = hook_or_fn_0x345b3c(self, 1);
    r15 = hook_or_fn_0x2f751c(r14, @"isInRoom");
    r16 = hook_or_fn_0x2f751c(r14, @"getLayout");
    r17 = hook_or_fn_0x2f751c(r14, @"allSeatProviderViews");
    if (!r15) goto label_0x343040;
    r18 = [(id)r15 boolValue];
    if (!r18) goto label_0x343340;

label_0x343040: ;
    r19 = hook_or_fn_0x2f751c(r16, @"isCrossRoomLayout");
    r20 = [(id)r19 boolValue];
    if (!(r20 & 1)) goto label_0x343074;
    goto label_0x3430c4;

label_0x343068: ;
    r21 = [self clear];
    goto label_0x3458d4;

label_0x343074: ;
    r22 = hook_or_fn_0x2f751c(r16, @"isCrossRoomDynamicLayout");
    r23 = [(id)r22 boolValue];
    if (!(r23 & 1)) goto label_0x34309c;
    goto label_0x3430c0;

label_0x34309c: ;
    r24 = hook_or_fn_0x2f751c(r16, @"isRoomBattleOrTeamFlightLayout");
    r25 = [(id)r24 boolValue];
    r26 = [NSDictionary class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r26);
    if (!(r27 & 1)) goto label_0x3430fc;
    r28 = [(id)r17 allValues];

label_0x3430fc: ;
    r29 = [NSArray class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, r28, r29);
    if ((r30 & 1)) goto label_0x34312c;
    r31 = [NSSet class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r28, r31);
    if (!(r32 & 1)) goto label_0x343340;

label_0x34312c: ;
    r33 = [(id)r28 countByEnumeratingWithState:&local_0xbe0 objects:&local_0x7e0 count:16];
    if (!r33) goto label_0x343338;

label_0x343164: ;

label_0x343168: ;
    if ((*v8) == (*v8)) goto label_0x343178;
    r34 = DY_SDK_CALL(objc_enumerationMutation, r28);

label_0x343178: ;
    r35 = hook_or_fn_0x2f751c(v8[0], @"seatContainer");
    if (!r35) goto label_0x3431b0;
    goto label_0x3431cc;

label_0x3431b0: ;
    r36 = hook_or_fn_0x2f751c(v8[0], @"seatContaienr");
    r37 = [UIView class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, r36, r37);
    if (!(r38 & 1)) goto label_0x3431f0;
    if (!r36) goto label_0x3431f4;
    goto label_0x343218;

label_0x3431f4: ;
    r39 = [UIView class];
    r40 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r39);
    if (!(r40 & 1)) goto label_0x343214;
    goto label_0x343218;

label_0x343214: ;

label_0x343218: ;
    r41 = hook_or_fn_0x345fac(v8[0], @"fanticketView");
    r42 = [self owner];
    r43 = [(id)r42 viewIfLoaded];
    r44 = hook_or_fn_0x345fec(r41, r43);
    if ((r44 & 1)) goto label_0x343284;
    r45 = hook_or_fn_0x345fac(v8[0], @"interactGiftContainer");

label_0x343284: ;
    r46 = hook_or_fn_0x345fac(v8[0], @"nickNameView");
    r47 = hook_or_fn_0x2f751c(v8[0], @"user");
    if (!r47) goto label_0x3432c8;
    goto label_0x3432e4;

label_0x3432c8: ;
    r48 = hook_or_fn_0x2f751c(r47, @"linkmicUser");
    if (!0) goto label_0x34330c;
    if (!r48) goto label_0x34330c;
    r49 = [0 bounds];
    (&local_0x300[0x10])(&local_0x300, 0, r45, r46);
    return;
    if ((0 + 1) < r33) goto label_0x343168;
    r50 = [(id)r28 countByEnumeratingWithState:&local_0xbe0 objects:&local_0x7e0 count:16];
    if (r50) goto label_0x343164;
    goto label_0x343344;

label_0x343340: ;
    r51 = [(id)r13 count];
    r52 = [self roomID];
    r53 = [(id)r2 viewIfLoaded];
    r54 = [(id)r52 length];
    if (!r54) goto label_0x343f44;
    r55 = [(id)r53 window];
    if (((r55 == 0) & 1)) goto label_0x343f44;
    r56 = hook_or_fn_0x348634(@"IESLivePKProvider", r2);
    r57 = [(id)g_data_0x88ed90 allObjects];
    r58 = [NSMutableSet setWithArray:((r57 == 0) ? NSArray0__struct : r57)];
    if (!r56) goto label_0x343488;
    r59 = [(id)r58 addObject:r56];
    r60 = [@[@"IESLiveMultiLinkerProvider", @"IESLiveRevenueInteractLinkerProvider", @"IESLiveMediaMultiLinkerProvider"] countByEnumeratingWithState:&local_0x3e0 objects:&local_0xae0 count:16];
    if (!r60) goto label_0x343514;

label_0x3434b8: ;

label_0x3434bc: ;
    if ((*v8) == (*r56)) goto label_0x3434cc;
    r61 = DY_SDK_CALL(objc_enumerationMutation, @[@"IESLiveMultiLinkerProvider", @"IESLiveRevenueInteractLinkerProvider", @"IESLiveMediaMultiLinkerProvider"]);

label_0x3434cc: ;
    r62 = hook_or_fn_0x348634(v8[0], r2);
    if (!r62) goto label_0x3434f4;
    r63 = [(id)r58 addObject:r62];
    if ((0 + 1) < r60) goto label_0x3434bc;
    r64 = [@[@"IESLiveMultiLinkerProvider", @"IESLiveRevenueInteractLinkerProvider", @"IESLiveMediaMultiLinkerProvider"] countByEnumeratingWithState:&local_0x3e0 objects:&local_0xae0 count:16];
    if (r64) goto label_0x3434b8;
    r65 = [(id)r58 countByEnumeratingWithState:&local_0x340 objects:&local_0xa60 count:16];
    if (!r65) goto label_0x34395c;

label_0x3435a0: ;

label_0x3435a8: ;
    if ((*v8) == (*&local_0x3b0)) goto label_0x3435b8;
    r66 = DY_SDK_CALL(objc_enumerationMutation, r58);

label_0x3435b8: ;
    r67 = hook_or_fn_0x34886c(v8[0], r52);
    if (!r67) goto label_0x343920;
    r68 = hook_or_fn_0x2f751c(v8[0], @"userService");
    if (!r68) goto label_0x343618;
    goto label_0x343634;

label_0x343618: ;
    r69 = hook_or_fn_0x2f751c(v8[0], @"interactUserService");
    r70 = hook_or_fn_0x2f751c(r69, @"currentAnchor");
    r71 = hook_or_fn_0x2f751c(r69, @"oppositeAnchor");
    r72 = [NSMutableOrderedSet new];
    if (!r70) goto label_0x343688;
    r73 = [(id)r72 addObject:r70];

label_0x343688: ;
    if (!r71) goto label_0x343694;
    r74 = [(id)r72 addObject:r71];

label_0x343694: ;
    r75 = [@[@"currentRoomInteractList", @"oppositeRoomInteractList", @"activedListAll", @"activedList"] countByEnumeratingWithState:(v29 - 0xe0) objects:&local_0x7e0 count:16];
    if (!r75) goto label_0x34373c;

label_0x3436c0: ;

label_0x3436c4: ;
    if ((*v8) == (*v8)) goto label_0x3436dc;
    r76 = DY_SDK_CALL(objc_enumerationMutation, @[@"currentRoomInteractList", @"oppositeRoomInteractList", @"activedListAll", @"activedList"]);

label_0x3436dc: ;
    r77 = hook_or_fn_0x2f751c(r69, v8[0]);
    r78 = [NSArray class];
    r79 = DY_SDK_CALL(objc_opt_isKindOfClass, r77, r78);
    if (!(r79 & 1)) goto label_0x343718;
    r80 = [(id)r72 addObjectsFromArray:r77];
    if ((0 + 1) < r75) goto label_0x3436c4;
    r81 = [@[@"currentRoomInteractList", @"oppositeRoomInteractList", @"activedListAll", @"activedList"] countByEnumeratingWithState:(v29 - 0xe0) objects:&local_0x7e0 count:16];
    if (r81) goto label_0x3436c0;

label_0x34373c: ;
    r82 = hook_or_fn_0x2f751c(v8[0], @"infoViewsMap");
    r83 = [NSDictionary class];
    r84 = DY_SDK_CALL(objc_opt_isKindOfClass, r82, r83);
    if (!(r84 & 1)) goto label_0x343878;
    r85 = [(id)r82 count];
    if (r85 hi 64) goto label_0x343878;
    r86 = [(id)r82 allValues];
    r87 = [(id)r86 countByEnumeratingWithState:&local_0xc60 objects:&local_0xbe0 count:16];
    if (!r87) goto label_0x343874;

label_0x3437ac: ;

label_0x3437b0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3437c0;
    r88 = DY_SDK_CALL(objc_enumerationMutation, r86);

label_0x3437c0: ;
    r89 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"IESLiveMediaMultiLinkerInfoView"));
    if (!(r89 & 1)) goto label_0x343858;
    r90 = hook_or_fn_0x348964(v8[0], r53);
    if (!r90) goto label_0x343858;
    r91 = hook_or_fn_0x2f751c(v8[0], @"provider");
    if (!(r91 == v8[0])) goto label_0x343858;
    r92 = hook_or_fn_0x2f751c(v8[0], @"user");
    if (!r92) goto label_0x343854;
    r93 = hook_or_fn_0x348134(r92, @"user");
    if (((r93 == 0) & 1)) goto label_0x343854;
    r94 = [(id)r72 addObject:r92];
    if ((0 + 1) < r87) goto label_0x3437b0;
    r95 = [(id)r86 countByEnumeratingWithState:&local_0xc60 objects:&local_0xbe0 count:16];
    if (r95) goto label_0x3437ac;

label_0x343878: ;
    r96 = hook_or_fn_0x347608(v8[0], r52);
    if (!r96) goto label_0x343908;
    r97 = [(id)r72 countByEnumeratingWithState:&local_0x420 objects:&local_0xb60 count:16];
    if (!r97) goto label_0x343904;

label_0x3438b4: ;

label_0x3438b8: ;
    if ((*v8) == (*v8)) goto label_0x3438c8;
    r98 = DY_SDK_CALL(objc_enumerationMutation, r72);

label_0x3438c8: ;
    r99 = hook_or_fn_0x348aa8(v8[0], v8[0], (v8[0] == r70), r96);
    if ((0 + 1) < r97) goto label_0x3438b8;
    r100 = [(id)r72 countByEnumeratingWithState:&local_0x420 objects:&local_0xb60 count:16];
    if (r100) goto label_0x3438b4;
    if ((0 + 1) < v0) goto label_0x3435a8;
    r101 = [(id)r58 countByEnumeratingWithState:&local_0x340 objects:&local_0xa60 count:16];
    if (r101) goto label_0x3435a0;
    r102 = [(id)g_data_0x88ed98 allObjects];
    r103 = [NSMutableSet setWithArray:((r102 == 0) ? NSArray0__struct : r102)];
    r104 = hook_or_fn_0x34886c(r56, r52, ((r102 == 0) ? NSArray0__struct : r102), &local_0xa60);
    if (!r104) goto label_0x343afc;
    r105 = hook_or_fn_0x2f751c(r56, @"currentInstance", ((r102 == 0) ? NSArray0__struct : r102), &local_0xa60);
    r106 = hook_or_fn_0x2f751c(r105, @"componentManager", ((r102 == 0) ? NSArray0__struct : r102), &local_0xa60);
    r107 = hook_or_fn_0x2f751c(r106, @"components", ((r102 == 0) ? NSArray0__struct : r102), &local_0xa60);
    r108 = [NSDictionary class];
    r109 = DY_SDK_CALL(objc_opt_isKindOfClass, r107, r108, ((r102 == 0) ? NSArray0__struct : r102), &local_0xa60);
    if (!(r109 & 1)) goto label_0x343a9c;
    r110 = [(id)r107 objectEnumerator];
    r111 = [(id)r110 countByEnumeratingWithState:(v29 - 0xe0) objects:&local_0x7e0 count:16];
    if (!r111) goto label_0x343a98;

label_0x343a54: ;

label_0x343a58: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x343a68;
    r112 = DY_SDK_CALL(objc_enumerationMutation, r110);

label_0x343a68: ;
    r113 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"IESLivePKComponentInteractScore"));
    if (!(r113 & 1)) goto label_0x343a80;
    r114 = [(id)r103 addObject:v8[0]];
    if ((0 + 1) < r111) goto label_0x343a58;
    r115 = [(id)r110 countByEnumeratingWithState:(v29 - 0xe0) objects:&local_0x7e0 count:16];
    if (r115) goto label_0x343a54;

label_0x343a9c: ;
    r116 = hook_or_fn_0x2f751c(r56, @"guestPlugin");
    r117 = hook_or_fn_0x2f751c(r116, @"guestInstance");
    r118 = hook_or_fn_0x349124(r117, @"pkGuestListView");
    goto label_0x343b00;

label_0x343afc: ;
    r119 = [(id)r103 countByEnumeratingWithState:&local_0xc60 objects:&local_0xbe0 count:16];
    if (!r119) goto label_0x343e70;

label_0x343b1c: ;

label_0x343b24: ;
    if ((*v8) == (*v8)) goto label_0x343b34;
    r120 = DY_SDK_CALL(objc_enumerationMutation, r103);

label_0x343b34: ;
    r121 = hook_or_fn_0x2f751c(v8[0], @"pkProvider");
    r122 = hook_or_fn_0x34886c(r121, r52);
    if (!r122) goto label_0x343e3c;
    r123 = hook_or_fn_0x2f751c(v8[0], @"roomModel");
    r124 = hook_or_fn_0x2f7764(r123, @"roomModel");
    if (!r124) goto label_0x343bc4;
    r125 = [(id)r124 isEqual:r52];
    if (!r125) goto label_0x343e38;

label_0x343bc4: ;
    r126 = hook_or_fn_0x347608(r121, r52);
    r127 = hook_or_fn_0x2f751c(v8[0], @"pkmodel");
    r128 = hook_or_fn_0x2f751c(r121, @"currentInstance");
    r129 = hook_or_fn_0x348634(@"HTSLiveViewHierarchyProvider", ((r128 == 0) ? r121 : r128));
    r130 = hook_or_fn_0x349124(r129, @"mediaContainer");
    r131 = hook_or_fn_0x2f751c(r121, @"anchorViewFrames");
    r132 = hook_or_fn_0x348964(r130, r53);
    if (!r132) goto label_0x343c8c;
    r133 = [NSDictionary class];
    r134 = DY_SDK_CALL(objc_opt_isKindOfClass, r131, r133);
    if ((r134 & 1)) goto label_0x343c94;

label_0x343c94: ;
    r135 = hook_or_fn_0x2f751c(r127, @"ownUser");
    r136 = hook_or_fn_0x2f751c(r127, @"oppositeUser");
    if (!r135) goto label_0x343d04;
    r137 = hook_or_fn_0x348134(r135, @"oppositeUser");
    r138 = hook_or_fn_0x348134(r136, @"oppositeUser");
    r139 = [(id)r137 isEqual:r138];
    if ((r139 & 1)) goto label_0x343e1c;

label_0x343d04: ;
    r140 = hook_or_fn_0x349124(v8[0], @"ownerInteractScoreButton");
    r141 = hook_or_fn_0x349124(v8[0], @"oppositeInteractScoreButton");
    r142 = (&local_0xb60[0x10])(&local_0xb60, r135, r140, r141);
    r143 = (&local_0xb60[0x10])(&local_0xb60, r136, r141, r140);
    if ((0 + 1) < v0) goto label_0x343b24;
    r144 = [(id)r103 countByEnumeratingWithState:&local_0xc60 objects:&local_0xbe0 count:16];
    if (r144) goto label_0x343b1c;
    if (!0) goto label_0x343e90;
    r145 = hook_or_fn_0x3492e4(0, r53, r52, 1);
    r146 = [(id)g_data_0x88eda0 allObjects];
    r147 = [(id)r146 countByEnumeratingWithState:&local_0x420 objects:&local_0xb60 count:16];
    if (!r147) goto label_0x343f18;

label_0x343ec4: ;

label_0x343ec8: ;
    if ((*v8) == g_data_0x88e000) goto label_0x343ed8;
    r148 = DY_SDK_CALL(objc_enumerationMutation, r146);

label_0x343ed8: ;
    if (v8[0] == 0) goto label_0x343f00;
    r149 = hook_or_fn_0x3492e4(v8[0], r53, r52, 0);
    if ((0 + 1) < r147) goto label_0x343ec8;
    r150 = [(id)r146 countByEnumeratingWithState:&local_0x420 objects:&local_0xb60 count:16];
    if (r150) goto label_0x343ec4;
    r151 = __Block_object_dispose(&local_0x3b0, 8, &local_0x420, &local_0xb60);
    r152 = [(id)r13 count];
    if (r51 >= r152) goto label_0x344070;
    r153 = [(id)r13 objectAtIndexedSubscript:r51];
    r154 = [(id)r153 seat];
    r155 = [(id)r154 bounds];
    r156 = [(id)r153 bounds];
    r157 = DY_SDK_CALL(CGRectEqualToRect, r156, 8, r51, &local_0xb60);
    if ((r157 & 1)) goto label_0x344064;

label_0x343fb8: ;
    if (r51 == 0) goto label_0x344064;
    r158 = [(id)r13 objectAtIndexedSubscript:0];
    r159 = [(id)r153 uid];
    r160 = [(id)r158 uid];
    r161 = [(id)r159 isEqual:r160];
    if (!r161) goto label_0x344040;
    r162 = [(id)r153 roomID];
    r163 = [(id)r158 roomID];
    r164 = [(id)r162 isEqual:r163];
    if ((r164 & 1)) goto label_0x344054;
    goto label_0x344048;
    goto label_0x343fb8;

label_0x344054: ;
    r165 = [(id)r13 exchangeObjectAtIndex:r51 withObjectAtIndex:(0 + 1)];
    goto label_0x343f70;

label_0x344070: ;
    r166 = [NSMutableDictionary new];
    r167 = [NSMutableSet new];
    r168 = [(id)r13 countByEnumeratingWithState:&local_0x260 objects:&local_0x760 count:16];
    if (!r168) goto label_0x34418c;

label_0x3440b4: ;

label_0x3440b8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3440c8;
    r169 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x3440c8: ;
    r170 = [v8[0] roomID];
    r171 = [(id)r166 objectForKeyedSubscript:r170];
    if (!r171) goto label_0x344138;
    r172 = [v8[0] uid];
    r173 = [(id)r171 isEqual:r172];
    if ((r173 & 1)) goto label_0x344138;
    r174 = [v8[0] roomID];
    r175 = [(id)r167 addObject:r174];

label_0x344138: ;
    r176 = [v8[0] uid];
    r177 = [v8[0] roomID];
    r178 = [(id)r166 setObject:r176 forKeyedSubscript:r177];
    if ((0 + 1) < r168) goto label_0x3440b8;
    r179 = [(id)r13 countByEnumeratingWithState:&local_0x260 objects:&local_0x760 count:16];
    if (r179) goto label_0x3440b4;
    r180 = [(id)r167 allObjects];
    r181 = [(id)r166 removeObjectsForKeys:r180];
    r182 = [(id)r166 countByEnumeratingWithState:&local_0x220 objects:&local_0x6e0 count:16];
    if (!r182) goto label_0x344234;

label_0x3441d8: ;

label_0x3441dc: ;
    if ((*v8) == (*v8)) goto label_0x3441ec;
    r183 = DY_SDK_CALL(objc_enumerationMutation, r166);

label_0x3441ec: ;
    r184 = [self roomID];
    r185 = [v8[0] isEqual:r184];
    if (!(r185 & 1)) goto label_0x344250;
    if ((0 + 1) < r182) goto label_0x3441dc;
    r186 = [(id)r166 countByEnumeratingWithState:&local_0x220 objects:&local_0x6e0 count:16];
    if (r186) goto label_0x3441d8;

label_0x344234: ;
    if (!(((0 + 1) == r182) & 1)) goto label_0x344258;
    goto label_0x344790;
    r187 = [(id)r166 count];
    if (!r187) goto label_0x344790;
    r188 = [self readings];
    r189 = [(id)r188 allKeys];
    r190 = [(id)r189 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x660 count:16];
    if (!r190) goto label_0x344358;

label_0x3442a4: ;

label_0x3442a8: ;
    if ((*v8) == (*&local_0x2e0[0x18])) goto label_0x3442b8;
    r191 = DY_SDK_CALL(objc_enumerationMutation, r189);

label_0x3442b8: ;
    r192 = [self readings];
    r193 = [(id)r192 objectForKeyedSubscript:v8[0]];
    r194 = [(id)r193 uid];
    r195 = [(id)r166 objectForKeyedSubscript:v8[0]];
    r196 = [(id)r194 isEqual:r195];
    if ((r196 & 1)) goto label_0x34433c;
    r197 = [self readings];
    r198 = [(id)r197 removeObjectForKey:v8[0]];
    if ((0 + 1) < r190) goto label_0x3442a8;
    r199 = [(id)r189 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x660 count:16];
    if (r199) goto label_0x3442a4;
    r200 = [NSMutableArray new];
    r201 = [NSMutableSet new];
    r202 = [(id)r13 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x5e0 count:16];
    if (!r202) goto label_0x344568;

label_0x3443a0: ;

label_0x3443a4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3443b4;
    r203 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x3443b4: ;
    r204 = [v8[0] roomID];
    r205 = [(id)r166 objectForKeyedSubscript:r204];
    if (((r205 == 0) & 1)) goto label_0x344548;
    r206 = [self readings];
    r207 = [(id)r206 objectForKeyedSubscript:r204];
    if (r207) goto label_0x344468;
    r208 = [v8[0] uid];
    r209 = [[DY778SeatAudienceReading alloc] initWithUser:r208 room:r204];
    r210 = [self readings];
    r211 = [(id)r210 setObject:r209 forKeyedSubscript:r204];

label_0x344468: ;
    r212 = hook_or_fn_0x191ba4(@"seatAudience.refresh");
    r213 = [(id)r209 setRefreshInterval:v2];
    r214 = [v8[0] room];
    r215 = [self roomID];
    r216 = [(id)r204 isEqual:r215];
    r217 = [(id)r209 observeRoom:r214 visibleOwner:r216 at:v4];
    r218 = [self roomID];
    r219 = [(id)r204 isEqual:r218];
    if (!(r219 & 1)) goto label_0x3444e4;
    goto label_0x3444fc;

label_0x3444e4: ;
    r220 = [(id)r209 verifiedLive];

label_0x3444fc: ;
    r221 = [(id)r201 containsObject:r204];
    if ((r221 & 1)) goto label_0x344544;
    r222 = [(id)r201 addObject:r204];
    r223 = [(id)r209 readyAt:r204];
    if (!r223) goto label_0x344528;
    r224 = [(id)r200 addObject:r209];

label_0x344528: ;
    r225 = [(id)r209 request];
    if ((0 + 1) < r202) goto label_0x3443a4;
    r226 = [(id)r13 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x5e0 count:16];
    if (r226) goto label_0x3443a0;
    r227 = [(id)r200 countByEnumeratingWithState:&local_0x160 objects:&local_0x560 count:16];
    if (!r227) goto label_0x344638;

label_0x344590: ;

label_0x344594: ;
    if ((*v8) == (*v8)) goto label_0x3445a4;
    r228 = DY_SDK_CALL(objc_enumerationMutation, r200);

label_0x3445a4: ;
    if (((r225 == 0) ? 0 : (0 + 1)) hi 1) goto label_0x344638;
    if ((&local_0x2e0[0x18] & 1)) goto label_0x3445f0;
    r229 = [v8[0] roomID];
    r230 = [self roomID];
    r231 = [(id)r229 isEqual:r230];
    if ((r231 & 1)) goto label_0x34461c;

label_0x3445f0: ;
    r232 = [self request:v8[0] at:v3];
    r233 = [v8[0] request];
    if ((0 + 1) < r227) goto label_0x344594;
    r234 = [(id)r200 countByEnumeratingWithState:&local_0x160 objects:&local_0x560 count:16];
    if (r234) goto label_0x344590;
    r235 = [NSMutableSet new];
    r236 = [self owner];
    r237 = [(id)r236 viewIfLoaded];
    r238 = [self nextTrackSearch];
    if (d1 < d0) goto label_0x344c90;
    r239 = [self setNextTrackSearch:&local_0x160];
    r240 = [self pkTrack];
    r241 = hook_or_fn_0x345fec(r240, r237, &local_0x160, &local_0x560);
    if ((r241 & 1)) goto label_0x3447e4;
    r242 = [self owner];
    r243 = [self roomID];
    r244 = [(id)g_data_0x88e868 objectForKey:r242];
    r245 = [(id)r242 viewIfLoaded];
    r246 = [(id)r244 room];
    r247 = [(id)r246 isEqual:r243];
    if (!(r247 & 1)) goto label_0x34479c;
    r248 = [(id)r244 nodes];
    r249 = [(id)r248 bar];
    r250 = hook_or_fn_0x2e7100(r249, r245, r243, &local_0x560);
    if (!r250) goto label_0x3447a0;
    r251 = [(id)r244 nodes];
    goto label_0x3447b0;

label_0x344790: ;
    r252 = [(id)r242 clear];
    goto label_0x345894;
    r253 = hook_or_fn_0x2e6a80(r245, 0);

label_0x3447b0: ;
    r254 = [(id)v0 bar];
    r255 = [self setPkTrack:r254];

label_0x3447e4: ;
    r256 = [NSHashTable weakObjectsHashTable];
    r257 = [self setTickets:r256];
    r258 = [NSMutableArray arrayWithObject:r237];
    r259 = [(id)r258 count];
    if (!r259) goto label_0x344c88;
    if (!-2000) goto label_0x344c88;
    r260 = [(id)r258 lastObject];
    r261 = [(id)r258 removeLastObject];
    r262 = [(id)r260 isHidden];
    if ((r262 & 1)) goto label_0x344c20;
    r263 = [(id)r260 alpha];
    if (d0 > 0.05) goto label_0x344c20;
    r264 = [self pkTrack];
    if (r264) goto label_0x344960;
    r265 = [(id)r260 bounds];
    if (d3 > 10) goto label_0x344958;
    r266 = [(id)r237 bounds];
    if (d8 > (d9 * 5)) goto label_0x344958;
    r267 = hook_or_fn_0x2e7100(r260, r237, r237);
    if (!r267) goto label_0x344958;
    r268 = DY_SDK_CALL(objc_opt_isKindOfClass, r260, DY_SDK_CALL(NSClassFromString, @"UILynxView"), r237);
    if (!(r268 & 1)) goto label_0x344958;
    r269 = [DY778PKNodes new];
    r270 = [(id)r269 setBar:r260];
    r271 = hook_or_fn_0x2e6c38(r269, r260, DY_SDK_CALL(NSClassFromString, @"UILynxView"), 0);
    if (!r271) goto label_0x344964;
    r272 = [self setPkTrack:r260];
    goto label_0x344964;

label_0x344960: ;

label_0x344964: ;
    r273 = DY_SDK_CALL(objc_opt_isKindOfClass, r260, DY_SDK_CALL(NSClassFromString, @"IESLiveInteractionFanTicketView"));
    if ((r273 & 1)) goto label_0x344c04;
    r274 = [(id)r260 bounds];
    r275 = [(id)r260 bounds];
    if (d3 <= d11) goto label_0x3449c8;

label_0x3449ac: ;
    r276 = [(id)r260 subviews];
    r277 = [(id)r258 addObjectsFromArray:r276];
    goto label_0x344c1c;

label_0x3449c8: ;
    if (!r260) goto label_0x3449e4;
    r278 = [(id)r260 class];
    r279 = DY_SDK_CALL(NSStringFromClass, r278);
    goto label_0x3449ec;

label_0x3449e4: ;

label_0x3449ec: ;
    r280 = [@"nil" lowercaseString];
    r281 = [(id)r280 containsString:@"fanticket"];
    if ((r281 & 1)) goto label_0x344bfc;
    r282 = [(id)r280 containsString:@"giftbutton"];
    if ((r282 & 1)) goto label_0x344bfc;
    r283 = [(id)r280 containsString:@"scoreview"];
    if ((r283 & 1)) goto label_0x344bfc;
    r284 = [(id)r280 containsString:@"scorebutton"];
    if ((r284 & 1)) goto label_0x344bfc;
    r285 = [(id)r280 containsString:@"lynx"];
    if (!r285) goto label_0x344c38;
    r286 = hook_or_fn_0x2f751c(r260, @"accessibilityLabel", @"lynx");
    r287 = [NSString class];
    r288 = DY_SDK_CALL(objc_opt_isKindOfClass, r286, r287, @"lynx");
    if (!(r288 & 1)) goto label_0x344abc;
    r289 = [(id)r286 containsString:@"礼物"];
    if ((r289 & 1)) goto label_0x344bf8;
    r290 = [(id)r286 containsString:@"票数"];
    if ((r290 & 1)) goto label_0x344bf8;

label_0x344abc: ;
    r291 = [(id)r280 containsString:@"uilynxview"];
    if ((((d9 ls 24) ? w8 : (0 + 1)) & 1)) goto label_0x344b18;
    if (d8 < 26) goto label_0x344b18;
    if (d8 ls d13) goto label_0x344bf8;
    r292 = [(id)r260 subviews];
    r293 = [(id)r292 count];
    if (!(r293 == 0)) goto label_0x344bf8;

label_0x344b18: ;
    r294 = [(id)r280 containsString:@"textview"];
    if (!r294) goto label_0x344c34;
    r295 = hook_or_fn_0x2f751c(r260, @"textRenderer", @"textview");
    r296 = hook_or_fn_0x2f751c(r295, @"attrStr", @"textview");
    if (!r296) goto label_0x344b70;
    goto label_0x344b8c;

label_0x344b70: ;
    r297 = hook_or_fn_0x2f751c(r260, @"text");
    r298 = [NSAttributedString class];
    r299 = DY_SDK_CALL(objc_opt_isKindOfClass, r297, r298);
    if (!(r299 & 1)) goto label_0x344bc8;
    r300 = [(id)r297 string];

label_0x344bc8: ;
    r301 = [NSString class];
    r302 = DY_SDK_CALL(objc_opt_isKindOfClass, r300, r301);
    if (!(r302 & 1)) goto label_0x344c30;
    r303 = [(id)r300 length];
    if (!r303) goto label_0x344c30;
    r304 = [(id)r300 containsString:@"礼物"];
    if (!(r304 & 1)) goto label_0x344c40;

label_0x344c04: ;
    r305 = [self tickets];
    r306 = [(id)r305 addObject:r260];
    goto label_0x344870;
    goto label_0x3449a8;

label_0x344c40: ;
    r307 = [NSCharacterSet decimalDigitCharacterSet];
    r308 = [(id)r300 rangeOfCharacterFromSet:r307];
    if (((r308 == 9223372036854775807) & 1)) goto label_0x3449ac;
    goto label_0x344c04;

label_0x344c90: ;
    r309 = [NSMutableOrderedSet new];
    r310 = [self pkTrack];
    if (!r310) goto label_0x344ccc;
    r311 = [self pkTrack];
    r312 = [(id)r309 addObject:r311];

label_0x344ccc: ;
    r313 = [self tickets];
    r314 = [(id)r313 countByEnumeratingWithState:&local_0xb60 objects:&local_0x7e0 count:16];
    if (!r314) goto label_0x344d9c;

label_0x344d20: ;

label_0x344d24: ;
    if ((*&hook_or_fn_0x349164) == (*&hook_or_fn_0x349164)) goto label_0x344d34;
    r315 = DY_SDK_CALL(objc_enumerationMutation, r313);

label_0x344d34: ;
    r316 = DY_SDK_CALL(objc_opt_isKindOfClass, d8[0], DY_SDK_CALL(NSClassFromString, @"IESLiveInteractionFanTicketView"));
    if (!(r316 & 1)) goto label_0x344d64;
    r317 = hook_or_fn_0x345fac(d8[0], @"fanticketBGView");
    goto label_0x344d68;

label_0x344d64: ;
    r318 = hook_or_fn_0x345fec(0, r237);
    r319 = [(id)r309 addObject:((r318 != 0) ? 0 : d8[0])];
    if ((0 + 1) < r314) goto label_0x344d24;
    r320 = [(id)r313 countByEnumeratingWithState:&local_0xb60 objects:&local_0x7e0 count:16];
    if (r320) goto label_0x344d20;
    r321 = [(id)r13 countByEnumeratingWithState:&local_0xae0 objects:&local_0xbe0 count:16];
    if (!r321) goto label_0x344e74;

label_0x344dd8: ;

label_0x344ddc: ;
    if ((*v8) == (*v8)) goto label_0x344dec;
    r322 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x344dec: ;
    r323 = [v8[0] gift];
    if (!r323) goto label_0x344e24;
    r324 = [v8[0] gift];
    r325 = [(id)r309 addObject:r324];

label_0x344e24: ;
    r326 = [v8[0] avoid];
    if (!r326) goto label_0x344e58;
    r327 = [v8[0] avoid];
    r328 = [(id)r309 addObjectsFromArray:r327];
    if ((0 + 1) < r321) goto label_0x344ddc;
    r329 = [(id)r13 countByEnumeratingWithState:&local_0xae0 objects:&local_0xbe0 count:16];
    if (r329) goto label_0x344dd8;
    r330 = [(id)r309 array];
    r331 = [NSMutableSet new];
    r332 = [(id)r13 countByEnumeratingWithState:&local_0x120 objects:&local_0x4e0 count:16];
    if (!r332) goto label_0x3457b4;

label_0x344ee4: ;
    if ((*v8) == (*v10)) goto label_0x344f00;
    r333 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x344f00: ;
    if (!(&local_0x2e0[0x18] & 1)) goto label_0x345760;
    r334 = [&local_0x2e0[0x18][0] uid];
    r335 = [(id)r331 containsObject:r334];
    if ((r335 & 1)) goto label_0x345760;
    r336 = [self readings];
    r337 = [&local_0x2e0[0x18][0] roomID];
    r338 = [(id)r336 objectForKeyedSubscript:r337];
    r339 = [(id)r338 textAt:r337];
    r340 = [&local_0x2e0[0x18][0] setAvoid:r330];
    r341 = [&local_0x2e0[0x18][0] seat];
    r342 = [self owner];
    r343 = [(id)r342 viewIfLoaded];
    if (!r339) goto label_0x34570c;
    r344 = hook_or_fn_0x345fec(r341, r343, r330);
    if (!r344) goto label_0x345708;
    r345 = [&local_0x2e0[0x18][0] bounds];
    r346 = hook_or_fn_0x346198(r341, r343, r330);
    r347 = [(id)r341 convertRect:r343 toView:v3];
    r348 = DY_SDK_CALL(CGRectIsEmpty, r347, r343, r343);
    if ((((d8 <= 18) ? r348 : (0 + 1)) & 1)) goto label_0x345708;
    if (d9 > 12) goto label_0x345708;
    r349 = DY_SDK_CALL(CGRectInset, r348, r343, r343);
    r350 = [&local_0x2e0[0x18][0] avoid];
    r351 = [(id)r350 countByEnumeratingWithState:&local_0xb60 objects:&local_0xbe0 count:16];
    if (!r351) goto label_0x345158;

label_0x3450ac: ;

label_0x3450b0: ;
    if ((*&hook_or_fn_0x349164) == (*&hook_or_fn_0x349164)) goto label_0x3450c0;
    r352 = DY_SDK_CALL(objc_enumerationMutation, r350);

label_0x3450c0: ;
    r353 = hook_or_fn_0x345fec(d8[0], r343);
    if (!r353) goto label_0x34513c;
    r354 = [d8[0] bounds];
    r355 = hook_or_fn_0x346198(d8[0], r343);
    r356 = DY_SDK_CALL(CGRectIsEmpty, r355, r343);
    if ((r356 & 1)) goto label_0x34513c;
    r357 = [d8[0] convertRect:r343 toView:v3];
    if (d3 > d10) goto label_0x34513c;
    r358 = DY_SDK_CALL(CGRectInset, r357, r343, r343);
    r359 = DY_SDK_CALL(CGRectIntersectsRect, r358, r343, r343);
    if (!r359) goto label_0x345134;

label_0x345134: ;
    if ((0 + 1) == 20) goto label_0x345158;
    if ((0 + 1) < r351) goto label_0x3450b0;
    r360 = [(id)r350 countByEnumeratingWithState:&local_0xb60 objects:&local_0xbe0 count:16];
    if (r360) goto label_0x3450ac;
    r361 = hook_or_fn_0x191bfc(@"seatAudience.position", &local_0xb60, &local_0xbe0);
    r362 = [(id)r361 isEqual:@"topLeft"];
    if (!(r362 & 1)) goto label_0x345190;
    goto label_0x3451e0;

label_0x345190: ;
    r363 = [(id)r361 isEqual:@"bottomLeft"];
    if ((r363 & 1)) goto label_0x3451b8;
    r364 = [(id)r361 isEqual:@"below"];
    if (!(r364 & 1)) goto label_0x3451c0;

label_0x3451b8: ;
    goto label_0x3451dc;

label_0x3451c0: ;
    r365 = [(id)r361 isEqual:@"bottomRight"];

label_0x3451dc: ;

label_0x3451e0: ;
    r366 = hook_or_fn_0x191ba4(@"seatAudience.scale");
    r367 = hook_or_fn_0x191ba4(@"seatAudience.fontSize");
    r368 = [UIFont monospacedDigitSystemFontOfSize:v2 weight:v3];
    r369 = [(id)r368 lineHeight];
    r370 = hook_or_fn_0x191bfc(@"seatAudience.countFormat");
    r371 = [(id)r370 isEqual:@"compact"];
    r372 = hook_or_fn_0x2f39e0(r339, @"compact");
    if (!r372) goto label_0x345310;
    r373 = [(id)r372 longLongValue];
    if (((r373 <= 0x5f5e0ff) ? 0 : r371) != 1) goto label_0x3452b8;
    r374 = [NSString stringWithFormat:@"%lld亿+"];
    goto label_0x3452f8;

label_0x3452b8: ;
    if (((v0 <= 0x270f) ? 0 : r371) != 1) goto label_0x345300;
    r375 = [NSString stringWithFormat:@"%lld万+"];

label_0x3452f8: ;
    goto label_0x345318;

label_0x345300: ;
    if ((v0 & 1)) goto label_0x345310;
    r376 = [(id)r339 length];
    if (r376 hi 3) goto label_0x345774;

label_0x345310: ;
    r377 = [@"在线 " stringByAppendingString:r339];
    r378 = hook_or_fn_0x190cc4(@"seatAudience.digitsOnly", r339);
    r379 = [NSDictionary dictionaryWithObjects:&local_0xae0 forKeys:&local_0xa60 count:1];
    r380 = [((r378 != 0) ? r339 : r377) sizeWithAttributes:r379];
    r381 = hook_or_fn_0x346270(v8, &local_0x7e0, (0 + 1), &local_0xa60);
    r382 = DY_SDK_CALL(CGRectIsNull, r381, &local_0x7e0, (0 + 1), &local_0xa60);
    if (!r382) goto label_0x345458;
    r383 = [NSDictionary dictionaryWithObjects:(v29 - 0xe0) forKeys:&local_0xc60 count:1];
    r384 = [(id)r339 sizeWithAttributes:r383];
    r385 = hook_or_fn_0x346270(v8, &local_0x7e0, (0 + 1), &local_0xc60);
    r386 = DY_SDK_CALL(CGRectIsNull, r385, &local_0x7e0, (0 + 1), &local_0xc60);
    if ((r386 & 1)) goto label_0x3456f8;
    r387 = [self badges];
    r388 = [&local_0x2e0[0x18][0] uid];
    r389 = [(id)r387 objectForKeyedSubscript:r388];
    if (r389) goto label_0x3454f8;
    r390 = [UILabel new];
    r391 = [(id)r390 setUserInteractionEnabled:0];
    r392 = [(id)r390 setTextAlignment:1];
    r393 = [(id)r390 setIsAccessibilityElement:1];
    r394 = [(id)r390 setClipsToBounds:1];
    r395 = [self badges];
    r396 = [&local_0x2e0[0x18][0] uid];
    r397 = [(id)r395 setObject:r390 forKeyedSubscript:r396];
    r398 = DY_SDK_CALL(CGRectIsEmpty, r395, &local_0x7e0, r390, r396);
    if ((r398 & 1)) goto label_0x3456f4;
    r399 = [(id)r343 bounds];
    r400 = DY_SDK_CALL(CGRectContainsRect, r399, &local_0x7e0, r390, r396);
    if (((r341 == r343) ? 0 : r400) != 1) goto label_0x3456f4;
    r401 = [(id)r343 convertRect:r341 toView:r396];
    r402 = [(id)r390 superview];
    if (((r402 == r341) & 1)) goto label_0x345578;
    r403 = [(id)r341 addSubview:r390];
    r404 = [(id)r390 setHidden:0];
    r405 = [(id)r390 setAlpha:1];
    r406 = [(id)r390 frame];
    r407 = DY_SDK_CALL(CGRectEqualToRect, r406, &local_0x7e0, 0, r396);
    if ((r407 & 1)) goto label_0x3455a0;
    r408 = [(id)r390 setFrame:CGRectMake(1, d1, d2, d3)];

label_0x3455a0: ;
    r409 = hook_or_fn_0x191bfc(@"seatAudience.backgroundColor");
    r410 = [UIColor colorWithWhite:v2 alpha:v3];
    r411 = hook_or_fn_0x192304(r409, r410);
    r412 = hook_or_fn_0x191ba4(@"seatAudience.opacity", r410);
    r413 = [(id)r411 colorWithAlphaComponent:v2];
    r414 = [(id)r390 setBackgroundColor:r413];
    r415 = hook_or_fn_0x191bfc(@"seatAudience.textColor", r410, r413);
    r416 = [UIColor whiteColor];
    r417 = hook_or_fn_0x192304(r415, r416, r413);
    r418 = [(id)r390 setTextColor:r417];
    r419 = [(id)r390 setFont:r368];
    r420 = [(id)r390 text];
    r421 = [(id)r420 isEqual:r339];
    if ((r421 & 1)) goto label_0x3456a8;
    r422 = [(id)r390 setText:r339];
    r423 = [(id)r390 setAccessibilityLabel:r377];
    r424 = [(id)r390 layer];
    r425 = [(id)r424 setCornerRadius:(d10 * 0.5)];
    r426 = [&local_0x2e0[0x18][0] uid];
    r427 = [(id)r235 addObject:r426];
    r428 = [&local_0x2e0[0x18][0] uid];
    r429 = [(id)r235 containsObject:r428];
    if (!r429) goto label_0x34575c;
    r430 = [&local_0x2e0[0x18][0] uid];
    r431 = [(id)r331 addObject:r430];

label_0x345760: ;
    if ((0 + 1) < v0) goto label_0x344eec;
    goto label_0x3457a4;
    r432 = [(id)r339 mutableCopy];
    r433 = [(id)r432 length];

label_0x345780: ;
    if (r433 < 4) goto label_0x345318;
    r434 = [(id)r432 insertString:@"," atIndex:(r433 - 3)];
    goto label_0x345780;

label_0x3457a4: ;
    r435 = [(id)r13 countByEnumeratingWithState:&local_0x120 objects:&local_0x4e0 count:16];
    if (r435) goto label_0x344ee4;
    r436 = [self badges];
    r437 = [(id)r436 allKeys];
    r438 = [(id)r437 countByEnumeratingWithState:&local_0xe0 objects:&local_0x460 count:16];
    if (!r438) goto label_0x34587c;

label_0x3457f8: ;
    if ((*v8) == (*v8)) goto label_0x345808;
    r439 = DY_SDK_CALL(objc_enumerationMutation, r437);

label_0x345808: ;
    r440 = [(id)r235 containsObject:v8[0]];
    if ((r440 & 1)) goto label_0x345860;
    r441 = [self badges];
    r442 = [(id)r441 objectForKeyedSubscript:v8[0]];
    r443 = [(id)r442 removeFromSuperview];
    r444 = [self badges];
    r445 = [(id)r444 removeObjectForKey:v8[0]];
    if ((0 + 1) < r438) goto label_0x3457fc;
    r446 = [(id)r437 countByEnumeratingWithState:&local_0xe0 objects:&local_0x460 count:16];
    if (r446) goto label_0x3457f8;
    r447 = __Block_object_dispose(&local_0x2e0, 8, &local_0xe0, &local_0x460);
    if ((*stack_chk_guard) != v8) goto label_0x3458f4;
    return;

label_0x3458f4: ;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;

label_0x345a04: ;
    goto label_0x345a24;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a2c;

label_0x345a1c: ;
    r448 = __Block_object_dispose(&local_0x3b0, 8);

label_0x345a24: ;
    r449 = __Block_object_dispose(&local_0x2e0, 8);
    r450 = __Unwind_Resume(v0, 8);

label_0x342ebc: ;
label_0x342f30: ;
label_0x3430c0: ;
label_0x3430c4: ;
label_0x3431cc: ;
label_0x3431f0: ;
label_0x3432e4: ;
label_0x34330c: ;
label_0x343338: ;
label_0x343344: ;
label_0x343488: ;
label_0x3434f4: ;
label_0x343514: ;
label_0x343634: ;
label_0x343718: ;
label_0x343854: ;
label_0x343858: ;
label_0x343874: ;
label_0x343904: ;
label_0x343908: ;
label_0x343920: ;
label_0x34395c: ;
label_0x343a80: ;
label_0x343a98: ;
label_0x343b00: ;
label_0x343c8c: ;
label_0x343e1c: ;
label_0x343e38: ;
label_0x343e3c: ;
label_0x343e70: ;
label_0x343e90: ;
label_0x343f00: ;
label_0x343f18: ;
label_0x343f44: ;
label_0x343f70: ;
label_0x344040: ;
label_0x344048: ;
label_0x344064: ;
label_0x34418c: ;
label_0x344250: ;
label_0x344258: ;
label_0x34433c: ;
label_0x344358: ;
label_0x344544: ;
label_0x344548: ;
label_0x344568: ;
label_0x34461c: ;
label_0x344638: ;
label_0x34479c: ;
label_0x3447a0: ;
label_0x344870: ;
label_0x344958: ;
label_0x3449a8: ;
label_0x344b8c: ;
label_0x344bf8: ;
label_0x344bfc: ;
label_0x344c1c: ;
label_0x344c20: ;
label_0x344c30: ;
label_0x344c34: ;
label_0x344c38: ;
label_0x344c88: ;
label_0x344d68: ;
label_0x344d9c: ;
label_0x344e58: ;
label_0x344e74: ;
label_0x344eec: ;
label_0x34513c: ;
label_0x345158: ;
label_0x345318: ;
label_0x345458: ;
label_0x3454f8: ;
label_0x345578: ;
label_0x3456a8: ;
label_0x3456f4: ;
label_0x3456f8: ;
label_0x345708: ;
label_0x34570c: ;
label_0x34575c: ;
label_0x345774: ;
label_0x3457b4: ;
label_0x3457fc: ;
label_0x345860: ;
label_0x34587c: ;
label_0x345894: ;
label_0x3458d4: ;
label_0x345a2c: ;
    return;
}

// [0x345a30..0x345a44]
- (id)owner {
    return self->_owner;
}

// [0x345a44..0x345a48]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x345a48..0x345a5c]
- (id)provider {
    return self->_provider;
}

// [0x345a5c..0x345a60]
- (void)setProvider:(id)provider {
    self->_provider = provider;
    return;
}

// [0x345a60..0x345a64]
- (id)roomID {
    return self->_roomID;
}

// [0x345a64..0x345a68]
- (void)setRoomID:(id)roomID {
    self->_roomID = roomID;
    return;
}

// [0x345a68..0x345a6c]
- (id)accountID {
    return self->_accountID;
}

// [0x345a6c..0x345a70]
- (void)setAccountID:(id)accountID {
    self->_accountID = accountID;
    return;
}

// [0x345a70..0x345a74]
- (id)readings {
    return self->_readings;
}

// [0x345a74..0x345a90]
- (void)setReadings:(id)readings {
    self->_readings = readings;
    return;
}

// [0x345a90..0x345a94]
- (id)badges {
    return self->_badges;
}

// [0x345a94..0x345ab0]
- (void)setBadges:(id)badges {
    self->_badges = badges;
    return;
}

// [0x345ab0..0x345ab4]
- (double)layoutAt {
    return self->_layoutAt;
}

// [0x345ab4..0x345ab8]
- (void)setLayoutAt:(double)layoutAt {
    self->_layoutAt = layoutAt;
    return;
}

// [0x345ab8..0x345abc]
- (double)nextTrackSearch {
    return self->_nextTrackSearch;
}

// [0x345abc..0x345ac0]
- (void)setNextTrackSearch:(double)nextTrackSearch {
    self->_nextTrackSearch = nextTrackSearch;
    return;
}

// [0x345ac0..0x345ad4]
- (id)pkTrack {
    return self->_pkTrack;
}

// [0x345ad4..0x345ad8]
- (void)setPkTrack:(id)pkTrack {
    self->_pkTrack = pkTrack;
    return;
}

// [0x345ad8..0x345adc]
- (id)tickets {
    return self->_tickets;
}

// [0x345adc..0x345af8]
- (void)setTickets:(id)tickets {
    self->_tickets = tickets;
    return;
}

// [0x345af8..0x345afc]
- (BOOL)refreshing {
    return self->_refreshing;
}

// [0x345afc..0x345b00]
- (void)setRefreshing:(BOOL)refreshing {
    self->_refreshing = refreshing;
    return;
}

// [0x345b00..0x345b04]
- (BOOL)updatePending {
    return self->_updatePending;
}

// [0x345b04..0x345b08]
- (void)setUpdatePending:(BOOL)updatePending {
    self->_updatePending = updatePending;
    return;
}

// [0x345b08..0x345b3c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
