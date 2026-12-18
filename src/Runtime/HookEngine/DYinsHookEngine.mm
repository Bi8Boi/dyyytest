// ============================================================================
//  DYinsHookEngine.mm
//  Subsystem : Runtime / HookEngine (40 functions)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

// [0x394f64..0x394f68]
__attribute__((constructor)) static void DYins_MultiInstanceArbitrator_Init(void) {
    DYVal arg0, arg1, arg2, arg3;
    hook_or_fn_0x394f68(arg0, arg1, arg2, arg3);
    return;
}

// [0x394f68..0x3951b8]
DYVal hook_or_fn_0x394f68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x1c, local_0x20, local_0x24, local_0x28, local_0x2c, local_0x30, local_0x58, local_0x60, local_0x80;
    DYVal stack_chk_guard, v0, v8, v9, w10, w8, w9;
    if ((g_data_0x88bebc & 1)) goto label_0x3951a4;
    g_data_0x88bebc = 1;
    r1 = DYCallSDK(dladdr, &hook_or_fn_0x394f68, &local_0x30, arg2, arg3);
    r2 = DYCallSDK(snprintf, &local_0x80, 32, "%p", arg3);
    r3 = DYins_ParseSemVerString("1.1.8", &local_0x2c, &local_0x28, &local_0x24);
    r4 = __dyld_image_count(r3, &local_0x2c, &local_0x28, &local_0x24);

label_0x395034: ;
    if (0 == r4) goto label_0x39514c;
    r5 = __dyld_get_image_header(0);
    if (!r5) goto label_0x3950c8;
    if (r5 == ((r1 == 0) ? DYVal(0 ) : DYVal(68))) goto label_0x3950c0;
    r6 = DYCallSDK(getsectiondata, r5, "__DATA", "__dyins_ver", &local_0x58);
    if (!r6) goto label_0x3950c8;
    if (0 < 15) goto label_0x3950c8;
    r7 = DYCallSDK(memcmp, r6, "DYINS_VER_TAG=", 14, &local_0x58);
    if (r7) goto label_0x3950c8;

label_0x39509c: ;
    if (v8 >= 30) goto label_0x3950d0;
    if (!v9[v8]) goto label_0x3950d8;
    (&local_0x60)[v8] = v9[v8];
    goto label_0x39509c;

label_0x3950c0: ;

label_0x3950c8: ;
    goto label_0x395034;

label_0x3950d0: ;
    (&local_0x60)[v8] = 0;
    goto label_0x3950e0;

label_0x3950d8: ;
    (&local_0x60)[v8] = 0;
    if (!v8) goto label_0x3950c8;

label_0x3950e0: ;
    r8 = DYins_ParseSemVerString(&local_0x60, &local_0x58, &local_0x20, &local_0x1c);
    if (0 != 1) goto label_0x395134;
    if (w9 != 1) goto label_0x395134;
    if (w10 != 1) goto label_0x395134;
    if ((0 + 1) >= ((-1 == -1) ? DYVal(0 ) : DYVal(-1))) goto label_0x3950c8;
    goto label_0x395138;

label_0x395134: ;
    if ((0 + 1) <= ((-1 == -1) ? DYVal(0 ) : DYVal(-1))) goto label_0x3950c8;

label_0x395138: ;
    goto label_0x3950c8;

label_0x39514c: ;
    if (r5 == ((r1 == 0) ? DYVal(0 ) : DYVal(68))) goto label_0x395160;

label_0x395158: ;
    goto label_0x39519c;

label_0x395160: ;
    r9 = DYCallSDK(getenv, "DYINS_ACTIVE_OWNER_BASE");
    if (!r9) goto label_0x395184;
    if (!(*DYVal(r9))) goto label_0x395184;
    r10 = DYCallSDK(strcmp, r9, &local_0x80);
    if (r10) goto label_0x395158;

label_0x395184: ;
    r11 = DYCallSDK(setenv, "DYINS_ACTIVE_OWNER_BASE", &local_0x80, 1);

label_0x39519c: ;
    g_data_0x88bebb = w8;
    if (stack_chk_guard != v8) goto label_0x3951b4;
    return v0;

label_0x3951b4: ;

label_0x3951a4: ;
    return (DYVal)DYVal();
}

// [0x3951b8..0x3951fc]
DYVal DYins_ParseSemVerString(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    *arg1 = 0;
    *arg2 = 0;
    *arg3 = 0;
    if (!arg0) goto label_0x3951f8;
    if (!(*DYVal(arg0))) goto label_0x3951f8;
    r1 = DYCallSDK(sscanf, arg0, "%d.%d.%d", arg2, arg3);

label_0x3951f8: ;
    return v0;
}

// [0x3951fc..0x395218]
DYVal DYins_IsSupersededByNewerLoadedInstance(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x394f68(arg0, arg1, arg2, arg3);
    return g_data_0x88bebb;
}

// [0x395250..0x395284]
__attribute__((constructor)) static void DYins_HookGate_Init(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x395268;
    return;

label_0x395268: ;
    r2 = DYins_HookGate_EnsureInitialized();
    hook_or_fn_0x3751a8(@"hook_gate", __global_block_0x3952ac);
    return;
}

// [0x395284..0x3952ac]
DYVal DYins_HookGate_EnsureInitialized(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bc18 != -1) goto label_0x395298;
    return arg0;

label_0x395298: ;
    return DYCallSDK(dispatch_once, 0x88bc18, __global_block_0x395408);
}

// [0x3952ac..0x395408] // GlobalBlock struct @ 0x749598 | Refs: NSDictionary, NSNumber
DYVal __global_block_invoke_0x3952ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x28, local_0x8;
    DYVal stack_chk_guard, v0;
    r1 = DYCallSDK(objc_sync_enter, g_data_0x88f238, arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x88f230, @selector(count));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r2);
    r4 = DYMsg(g_data_0x88f220, @selector(count));
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r4);
    r6 = DYMsg(g_data_0x88f228, @selector(count));
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r6);
    r8 = DYMsg(g_data_0x88f230, @selector(allObjects));
    r9 = DYMsg(r8, @selector(sortedArrayUsingSelector:), @selector(compare:));
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x28, &local_0x8, 4);
    r11 = DYCallSDK(objc_sync_exit, g_data_0x88f238, arg1, &local_0x28, &local_0x8);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3953f4;
    return r10;

label_0x3953f4: ;
    goto label_0x395404;
    r12 = DYCallSDK(objc_sync_exit, g_data_0x88f238);
    r13 = __Unwind_Resume(v0);

label_0x395404: ;
    return (DYVal)DYVal();
}

// [0x395408..0x395480] // GlobalBlock struct @ 0x7495b8 | Refs: NSMutableDictionary, NSMutableSet, NSObject
DYVal __global_block_invoke_0x395408(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSObject"), @selector(new));
    g_data_0x88f238 = r1;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88f220 = r2;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88f228 = r3;
    r4 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88f230 = r4;
    return g_data_0x88f230;
}

// [0x395480..0x395840] // Refs: NSMutableArray
DYVal DYins_HookGate_FlushDeferredModules(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x10, local_0x110, local_0x190, local_0x210, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v30, v8, v9;
    r1 = DYins_HookGate_EnsureInitialized(v30, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYCallSDK(objc_sync_enter, g_data_0x88f238, arg1, arg2, arg3);
    if (!(g_data_0x88bebe & 1)) goto label_0x3954f4;
    r5 = DYCallSDK(objc_sync_exit, g_data_0x88f238, arg1, arg2, arg3);
    goto label_0x3957f4;

label_0x3954f4: ;
    *(v9 + 0xebe) = 1;
    r6 = DYMsg(g_data_0x88f220, @selector(allKeys));
    r7 = DYMsg(r6, @selector(copy));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (!r8) goto label_0x3955bc;

label_0x395540: ;

label_0x395544: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x395554;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x395554: ;
    r10 = DYMsg(v8[0], @selector(UTF8String));
    r11 = DYins_HookGate_IsModuleAllowedNow(r10);
    if (!r11) goto label_0x3955a4;
    r12 = DYMsg(g_data_0x88f220, @selector(objectForKeyedSubscript:), v8[0]);
    r13 = DYMsg(r2, @selector(addObjectsFromArray:), r12);
    r14 = DYMsg(g_data_0x88f220, @selector(removeObjectForKey:), v8[0]);
    r15 = DYMsg(g_data_0x88f230, @selector(addObject:), v8[0]);
    if ((0 + 1) < r8) goto label_0x395544;
    r16 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (r16) goto label_0x395540;
    r17 = DYMsg(g_data_0x88f228, @selector(allKeys));
    r18 = DYMsg(r17, @selector(copy));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x210, 16);
    if (!r19) goto label_0x39566c;

label_0x3955f8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x395608;
    r20 = DYCallSDK(objc_enumerationMutation, r18);

label_0x395608: ;
    r21 = DYMsg(v8[0], @selector(UTF8String));
    r22 = DYins_HookGate_IsModuleAllowedNow(r21);
    if (!r22) goto label_0x395654;
    r23 = DYMsg(g_data_0x88f228, @selector(objectForKeyedSubscript:), v8[0]);
    r24 = DYMsg(r3, @selector(addObjectsFromArray:), r23);
    r25 = DYMsg(g_data_0x88f228, @selector(removeObjectForKey:), v8[0]);
    r26 = DYMsg(g_data_0x88f230, @selector(addObject:), v8[0]);
    if ((0 + 1) < r19) goto label_0x3955fc;
    r27 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x210, 16);
    if (r27) goto label_0x3955f8;
    g_data_0x88bebe = 0;
    r28 = DYCallSDK(objc_sync_exit, g_data_0x88f238, &local_0x90, &local_0x210);
    r29 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x190, 16);
    if (!r29) goto label_0x39579c;

label_0x3956a8: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x3956b8;
    r30 = DYCallSDK(objc_enumerationMutation, r2);
    r31 = DYMsg((*DYVal(v8))[0], @selector(isAddMethod));
    r32 = DYMsg((*DYVal(v8))[0], @selector(cls));
    if (!r31) goto label_0x395760;
    if (!r32) goto label_0x395784;
    r33 = DYMsg((*DYVal(v8))[0], @selector(sel));
    if (!r33) goto label_0x395784;
    r34 = DYMsg((*DYVal(v8))[0], @selector(newIMP));
    if (!r34) goto label_0x395784;
    r35 = DYMsg((*DYVal(v8))[0], @selector(types));
    r36 = DYMsg(r35, @selector(length));
    if (((r36 == 0) & 1)) goto label_0x395784;
    r37 = DYMsg((*DYVal(v8))[0], @selector(cls));
    r38 = DYMsg((*DYVal(v8))[0], @selector(sel));
    r39 = DYMsg((*DYVal(v8))[0], @selector(newIMP));
    r40 = DYMsg((*DYVal(v8))[0], @selector(types));
    r41 = DYMsg(r40, @selector(UTF8String));
    DYCallSDK(class_addMethod, r37, r38, r39, r41);
    goto label_0x395784;

label_0x395760: ;
    r42 = DYMsg(r40, @selector(sel));
    r43 = DYMsg(r40, @selector(newIMP));
    r44 = DYMsg(r40, @selector(origIMP));
    DYins_RawSwizzleOrAddMethod(r37, r42, r43, r44);
    if ((0 + 1) < r29) goto label_0x3956ac;
    r45 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x190, 16);
    if (r45) goto label_0x3956a8;
    r46 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x110, 16);
    if (!r46) goto label_0x3957f0;

label_0x3957bc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3957cc;
    r47 = DYCallSDK(objc_enumerationMutation, r3);
    r48 = ((*DYVal(v8))[0][0x10])((*DYVal(v8))[0]);
    if ((0 + 1) < r46) goto label_0x3957c0;
    r49 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x110, 16);
    if (r49) goto label_0x3957bc;
    if (stack_chk_guard != (*DYVal(v8))[0][0x10]) goto label_0x395810;
    return r2;

label_0x395810: ;
    goto label_0x395830;
    goto label_0x395830;
    goto label_0x395830;
    goto label_0x395830;
    goto label_0x395830;
    goto label_0x395830;
    goto label_0x395830;
    r50 = DYCallSDK(objc_sync_exit, g_data_0x88f238);
    goto label_0x39583c;
    r51 = __Unwind_Resume(r50);

label_0x3955a4: ;
label_0x3955bc: ;
label_0x3955fc: ;
label_0x395654: ;
label_0x39566c: ;
label_0x3956ac: ;
label_0x3956b8: ;
label_0x395784: ;
label_0x39579c: ;
label_0x3957c0: ;
label_0x3957cc: ;
label_0x3957f0: ;
label_0x3957f4: ;
label_0x395830: ;
label_0x39583c: ;
    return (DYVal)DYVal();
}

// [0x395840..0x3975c0] // Keys: DYInsAutoPlayNext, DYInsBottomInputGlass, DYInsChatGroupZoneNoAutoExpand, DYInsChatLiquidBubble | Refs: NSUserDefaults
DYVal DYins_HookGate_IsModuleAllowedNow(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r417, r418, r419, r420, r421, r422, r423, r424, r425;
    DYVal v1, v2;
    if (!arg0) goto label_0x396618;
    if (!(*DYVal(arg0))) goto label_0x396614;
    r1 = DYCallSDK(strcmp, arg0, "DISettingsEngine", arg2, arg3);
    if (!r1) goto label_0x396530;
    r2 = DYCallSDK(strcmp, arg0, "DIAutoFollowHook", arg2, arg3);
    if (!r2) goto label_0x396530;
    r3 = DYCallSDK(strcmp, arg0, "DIAuthAndBackup", arg2, arg3);
    if (!r3) goto label_0x396530;
    r4 = DYCallSDK(strcmp, arg0, "DILocalFollow", arg2, arg3);
    if (!r4) goto label_0x396530;
    r5 = DYCallSDK(strcmp, arg0, "DIInsStyle", arg2, arg3);
    if (!r5) goto label_0x396530;
    r6 = DYCallSDK(strcmp, arg0, "DIInsStyleWindow", arg2, arg3);
    if (!r6) goto label_0x396230;
    r7 = DYCallSDK(strcmp, arg0, "DIAuthorWrench", arg2, arg3);
    if (!r7) goto label_0x3962d4;
    r8 = DYCallSDK(strcmp, arg0, "DIInsQuickPanel", arg2, arg3);
    if (!r8) goto label_0x3962e8;
    r9 = DYCallSDK(strcmp, arg0, "DKCommentBottomBar", arg2, arg3);
    if (!r9) goto label_0x3962f4;
    r10 = DYCallSDK(strcmp, arg0, "DKCommentCopyName", arg2, arg3);
    if (!r10) goto label_0x396308;
    r11 = DYCallSDK(strcmp, arg0, "DKCommentFullBackdrop", arg2, arg3);
    if (!r11) goto label_0x396314;
    r12 = DYCallSDK(strcmp, arg0, "DKCommentGlass", arg2, arg3);
    if (!r12) goto label_0x396320;
    r13 = DYCallSDK(strcmp, arg0, "DKCommentHeaderClean", arg2, arg3);
    if (!r13) goto label_0x396334;
    r14 = DYCallSDK(strcmp, arg0, "DKCommentMediaCleaner", arg2, arg3);
    if (!r14) goto label_0x3963f0;
    r15 = DYCallSDK(strcmp, arg0, "DKCommentSurvey", arg2, arg3);
    if (!r15) goto label_0x3963fc;
    r16 = DYCallSDK(strcmp, arg0, "DICommentSort", arg2, arg3);
    if (!r16) goto label_0x396408;
    r17 = DYCallSDK(strcmp, arg0, "DIInsCommentSheet", arg2, arg3);
    if (!r17) goto label_0x396414;
    r18 = DYCallSDK(strcmp, arg0, "DIBottomInputGlass", arg2, arg3);
    if (!r18) goto label_0x396460;
    r19 = DYCallSDK(strcmp, arg0, "DKCommentMediaSave", arg2, arg3);
    if (!r19) goto label_0x39649c;
    r20 = DYCallSDK(strcmp, arg0, "DKCommentStickerSave", arg2, arg3);
    if (!r20) goto label_0x3966e4;
    r21 = DYCallSDK(strcmp, arg0, "DIProCommentVoice", arg2, arg3);
    if (!r21) goto label_0x3964d8;
    r22 = DYCallSDK(strcmp, arg0, "DKChatEmojiTabGlass", arg2, arg3);
    if (!r22) goto label_0x396538;
    r23 = DYCallSDK(strcmp, arg0, "DKChatInputGlass", arg2, arg3);
    if (!r23) goto label_0x396538;
    r24 = DYCallSDK(strcmp, arg0, "DKChatInputList", arg2, arg3);
    if (!r24) goto label_0x396538;
    r25 = DYCallSDK(strcmp, arg0, "DKChatInputPendant", arg2, arg3);
    if (!r25) goto label_0x396538;
    r26 = DYCallSDK(strcmp, arg0, "DKChatFloatingGlass", arg2, arg3);
    if (!r26) goto label_0x396514;
    r27 = DYCallSDK(strcmp, arg0, "DKChatMessageMenuGlass", arg2, arg3);
    if (!r27) goto label_0x396520;
    r28 = DYCallSDK(strcmp, arg0, "DKChatInputClean", arg2, arg3);
    if (!r28) goto label_0x396544;
    r29 = DYCallSDK(strcmp, arg0, "DKChatTopBar", arg2, arg3);
    if (!r29) goto label_0x3965a0;
    r30 = DYCallSDK(strcmp, arg0, "DKChatTopClean", arg2, arg3);
    if (!r30) goto label_0x396624;
    r31 = DYCallSDK(strcmp, arg0, "DKChatVideoBottomBar", arg2, arg3);
    if (!r31) goto label_0x39667c;
    r32 = DYCallSDK(strcmp, arg0, "DKChatStickerSave", arg2, arg3);
    if (!r32) goto label_0x396670;
    r33 = DYCallSDK(strcmp, arg0, "DKEmoticonPreviewSave", arg2, arg3);
    if (!r33) goto label_0x396670;
    r34 = DYCallSDK(strcmp, arg0, "DKStickerSheetSave", arg2, arg3);
    if (!r34) goto label_0x3966d4;
    r35 = DYCallSDK(strcmp, arg0, "DITgChatUI", arg2, arg3);
    if (!r35) goto label_0x3966f0;
    r36 = DYCallSDK(strcmp, arg0, "DKVideoFullscreen", arg2, arg3);
    if (!r36) goto label_0x396698;
    r37 = DYCallSDK(strcmp, arg0, "DKVideoGeometry", arg2, arg3);
    if (!r37) goto label_0x396698;
    r38 = DYCallSDK(strcmp, arg0, "DKVideoPageChrome", arg2, arg3);
    if (!r38) goto label_0x396698;
    r39 = DYCallSDK(strcmp, arg0, "DKVideoFeedTable", arg2, arg3);
    if (!r39) goto label_0x396698;
    r40 = DYCallSDK(strcmp, arg0, "DKVideoDetailTable", arg2, arg3);
    if (!r40) goto label_0x396698;
    r41 = DYCallSDK(strcmp, arg0, "DKVideoPadFeedTable", arg2, arg3);
    if (!r41) goto label_0x396698;
    r42 = DYCallSDK(strcmp, arg0, "DKFeedCardHooks", arg2, arg3);
    if (!r42) goto label_0x396698;
    r43 = DYCallSDK(strcmp, arg0, "DKNativeFeedCardHooks", arg2, arg3);
    if (!r43) goto label_0x396698;
    r44 = DYCallSDK(strcmp, arg0, "DKProgressUnderline", arg2, arg3);
    if (!r44) goto label_0x396698;
    r45 = DYCallSDK(strcmp, arg0, "DKRichContentCenter", arg2, arg3);
    if (!r45) goto label_0x396698;
    r46 = DYCallSDK(strcmp, arg0, "DKPlaybackOverlay", arg2, arg3);
    if (!r46) goto label_0x39677c;
    r47 = DYCallSDK(strcmp, arg0, "DIVideoHighestQuality", arg2, arg3);
    if (!r47) goto label_0x3967a8;
    r48 = DYCallSDK(strcmp, arg0, "DKProgressOffset", arg2, arg3);
    if (!r48) goto label_0x396874;
    r49 = DYCallSDK(strcmp, arg0, "DKProgressContainerHooks", arg2, arg3);
    if (!r49) goto label_0x396874;
    r50 = DYCallSDK(strcmp, arg0, "DKStoryProgressHooks", arg2, arg3);
    if (!r50) goto label_0x396874;
    r51 = DYCallSDK(strcmp, arg0, "DKProgressAlwaysVisible", arg2, arg3);
    if (!r51) goto label_0x3967b4;
    r52 = DYCallSDK(strcmp, arg0, "DKProgressPlayedOnly", arg2, arg3);
    if (!r52) goto label_0x3967d8;
    r53 = DYCallSDK(strcmp, arg0, "DKProgressTime", arg2, arg3);
    if (!r53) goto label_0x3967c8;
    r54 = DYCallSDK(strcmp, arg0, "DKProgressPadTime", arg2, arg3);
    if (!r54) goto label_0x3967c8;
    r55 = DYCallSDK(strcmp, arg0, "DIInsProgressAndSpeed", arg2, arg3);
    if (!r55) goto label_0x3967e4;
    r56 = DYCallSDK(strcmp, arg0, "DKRelatedBarOffset", arg2, arg3);
    if (!r56) goto label_0x396800;
    r57 = DYCallSDK(strcmp, arg0, "DKDoubleTapComment", arg2, arg3);
    if (!r57) goto label_0x396ef0;
    r58 = DYCallSDK(strcmp, arg0, "DKListenFeedDoubleTapComment", arg2, arg3);
    if (!r58) goto label_0x396ef0;
    r59 = DYCallSDK(strcmp, arg0, "DKRelatedVideoDoubleTapComment", arg2, arg3);
    if (!r59) goto label_0x396ef0;
    r60 = DYCallSDK(strcmp, arg0, "DKHideFollowButton", arg2, arg3);
    if (!r60) goto label_0x39681c;
    r61 = DYCallSDK(strcmp, arg0, "DKHideMusicInfo", arg2, arg3);
    if (!r61) goto label_0x396828;
    r62 = DYCallSDK(strcmp, arg0, "DKElementRowHiding", arg2, arg3);
    if (!r62) goto label_0x396834;
    r63 = DYCallSDK(strcmp, arg0, "DIElementStackEntry", arg2, arg3);
    if (!r63) goto label_0x39685c;
    r64 = DYCallSDK(strcmp, arg0, "DKPlaybackClean", arg2, arg3);
    if (!r64) goto label_0x396850;
    r65 = DYCallSDK(strcmp, arg0, "DKPlaybackCatalogHooks", arg2, arg3);
    if (!r65) goto label_0x396850;
    r66 = DYCallSDK(strcmp, arg0, "DKDetailNavigationClean", arg2, arg3);
    if (!r66) goto label_0x396880;
    r67 = DYCallSDK(strcmp, arg0, "DKDanmakuColorHook", arg2, arg3);
    if (!r67) goto label_0x3968c4;
    r68 = DYCallSDK(strcmp, arg0, "DIAdChapterSkip", arg2, arg3);
    if (!r68) goto label_0x3968d0;
    r69 = DYCallSDK(strcmp, arg0, "DIFeedContentFilter", arg2, arg3);
    if (!r69) goto label_0x3968dc;
    r70 = DYCallSDK(strcmp, arg0, "DKDoubleColumnCopilot", arg2, arg3);
    if (!r70) goto label_0x3969e8;
    r71 = DYCallSDK(strcmp, arg0, "DKDoubleColumnImmersion", arg2, arg3);
    if (!r71) goto label_0x3969f4;
    r72 = DYCallSDK(strcmp, arg0, "DKFeedLongPressSave", arg2, arg3);
    if (!r72) goto label_0x396a08;
    r73 = DYCallSDK(strcmp, arg0, "DKFeedMenuGlass", arg2, arg3);
    if (!r73) goto label_0x396aa8;
    r74 = DYCallSDK(strcmp, arg0, "DKSharePanelGlass", arg2, arg3);
    if (!r74) goto label_0x396a94;
    r75 = DYCallSDK(strcmp, arg0, "DKShareSelectionHooks", arg2, arg3);
    if (!r75) goto label_0x396a94;
    r76 = DYCallSDK(strcmp, arg0, "DKShareTipsGlass", arg2, arg3);
    if (!r76) goto label_0x396a94;
    r77 = DYCallSDK(strcmp, arg0, "DKInnerNotificationGlass", arg2, arg3);
    if (!r77) goto label_0x396ab4;
    r78 = DYCallSDK(strcmp, arg0, "DKTipsGlass", arg2, arg3);
    if (!r78) goto label_0x396ac0;
    r79 = DYCallSDK(strcmp, arg0, "DKListenGlassControl", arg2, arg3);
    if (!r79) goto label_0x396acc;
    r80 = DYCallSDK(strcmp, arg0, "DKListenGlassFilterList", arg2, arg3);
    if (!r80) goto label_0x396acc;
    r81 = DYCallSDK(strcmp, arg0, "DKListenGlassPage", arg2, arg3);
    if (!r81) goto label_0x396acc;
    r82 = DYCallSDK(strcmp, arg0, "DKListenGlassPlayer", arg2, arg3);
    if (!r82) goto label_0x396acc;
    r83 = DYCallSDK(strcmp, arg0, "DKListenGlassPopup", arg2, arg3);
    if (!r83) goto label_0x396acc;
    r84 = DYCallSDK(strcmp, arg0, "DKNoteDetailGlass", arg2, arg3);
    if (!r84) goto label_0x396ad8;
    r85 = DYCallSDK(strcmp, arg0, "DKNoteNativeTopBarGlass", arg2, arg3);
    if (!r85) goto label_0x396ad8;
    r86 = DYCallSDK(strcmp, arg0, "DKNoteSegmentedOverflow", arg2, arg3);
    if (!r86) goto label_0x396ad8;
    r87 = DYCallSDK(strcmp, arg0, "DKComposeTouchRemap", arg2, arg3);
    if (!r87) goto label_0x396ad8;
    r88 = DYCallSDK(strcmp, arg0, "DKTabBarBackdrop", arg2, arg3);
    if (!r88) goto label_0x396ae4;
    r89 = DYCallSDK(strcmp, arg0, "DKTabBarPageImmersion", arg2, arg3);
    if (!r89) goto label_0x396ae4;
    r90 = DYCallSDK(strcmp, arg0, "DKTabBarRemoval", arg2, arg3);
    if (!r90) goto label_0x396b08;
    r91 = DYCallSDK(strcmp, arg0, "DKSideBarSwipe", arg2, arg3);
    if (!r91) goto label_0x396b54;
    r92 = DYCallSDK(strcmp, arg0, "DKTopBarAlpha", arg2, arg3);
    if (!r92) goto label_0x396b60;
    r93 = DYCallSDK(strcmp, arg0, "DKTopBarEntrance", arg2, arg3);
    if (!r93) goto label_0x396b70;
    r94 = DYCallSDK(strcmp, arg0, "DKTopChannelFilter", arg2, arg3);
    if (!r94) goto label_0x396bac;
    r95 = DYCallSDK(strcmp, arg0, "DKUnreadBadge", arg2, arg3);
    if (!r95) goto label_0x396bb8;
    r96 = DYCallSDK(strcmp, arg0, "DKSearchCameraHooks", arg2, arg3);
    if (!r96) goto label_0x396c34;
    r97 = DYCallSDK(strcmp, arg0, "DKSearchCleanHooks", arg2, arg3);
    if (!r97) goto label_0x396be4;
    r98 = DYCallSDK(strcmp, arg0, "DKSearchFooterHooks", arg2, arg3);
    if (!r98) goto label_0x396be4;
    r99 = DYCallSDK(strcmp, arg0, "DKSearchRuntime", arg2, arg3);
    if (!r99) goto label_0x396be4;
    r100 = DYCallSDK(strcmp, arg0, "DKFriendCleanSendMessage", arg2, arg3);
    if (!r100) goto label_0x396c40;
    r101 = DYCallSDK(strcmp, arg0, "DKFriendCleanTopBar", arg2, arg3);
    if (!r101) goto label_0x396c4c;
    r102 = DYCallSDK(strcmp, arg0, "DKFriendRecommendCardFilter", arg2, arg3);
    if (!r102) goto label_0x396c78;
    r103 = DYCallSDK(strcmp, arg0, "DKMessageCleanList", arg2, arg3);
    if (!r103) goto label_0x396c84;
    r104 = DYCallSDK(strcmp, arg0, "DKMessageCleanTopBar", arg2, arg3);
    if (!r104) goto label_0x396cb0;
    r105 = DYCallSDK(strcmp, arg0, "DKProfileCleanHeader", arg2, arg3);
    if (!r105) goto label_0x396cec;
    r106 = DYCallSDK(strcmp, arg0, "DKProfileCleanNameArea", arg2, arg3);
    if (!r106) goto label_0x396d28;
    r107 = DYCallSDK(strcmp, arg0, "DKProfileCleanTabs", arg2, arg3);
    if (!r107) goto label_0x396d54;
    r108 = DYCallSDK(strcmp, arg0, "DKProfileCleanTopBar", arg2, arg3);
    if (!r108) goto label_0x396da0;
    r109 = DYCallSDK(strcmp, arg0, "DKProfileCleaner", arg2, arg3);
    if (!r109) goto label_0x396ddc;
    r110 = DYCallSDK(strcmp, arg0, "DIInsTabBar", arg2, arg3);
    if (!r110) goto label_0x396de8;
    r111 = DYCallSDK(strcmp, arg0, "DIInsFeedUI", arg2, arg3);
    if (!r111) goto label_0x396e74;
    r112 = DYCallSDK(strcmp, arg0, "DIInsHomeFeedUI", arg2, arg3);
    if (!r112) goto label_0x396e80;
    r113 = DYCallSDK(strcmp, arg0, "DIInsBottomBlur", arg2, arg3);
    if (!r113) goto label_0x396e9c;
    r114 = DYCallSDK(strcmp, arg0, "DIInsLikeAnim", arg2, arg3);
    if (!r114) goto label_0x396eb0;
    r115 = DYCallSDK(strcmp, arg0, "DIInsLongPressUI", arg2, arg3);
    if (!r115) goto label_0x396efc;
    r116 = DYCallSDK(strcmp, arg0, "DIInsPlaybackToggle", arg2, arg3);
    if (!r116) goto label_0x396f10;
    r117 = DYCallSDK(strcmp, arg0, "DIInsProfileUI", arg2, arg3);
    if (!r117) goto label_0x396f2c;
    r118 = DYCallSDK(strcmp, arg0, "DIInsRepostOverlay", arg2, arg3);
    if (!r118) goto label_0x397018;
    r119 = DYCallSDK(strcmp, arg0, "DIInsStoryAndLiveRing", arg2, arg3);
    if (!r119) goto label_0x39702c;
    r120 = DYCallSDK(strcmp, arg0, "DIInsTopDropMenu", arg2, arg3);
    if (!r120) goto label_0x397040;
    r121 = DYCallSDK(strcmp, arg0, "DIInsEnhancedMore", arg2, arg3);
    if (!r121) goto label_0x39704c;
    r122 = DYCallSDK(strcmp, arg0, "DIXStyle", arg2, arg3);
    if (!r122) goto label_0x396e90;
    r123 = DYCallSDK(strcmp, arg0, "DILowSysGlass", arg2, arg3);
    if (!r123) goto label_0x397080;
    r124 = DYCallSDK(strcmp, arg0, "DICustomTextColors", arg2, arg3);
    if (!r124) goto label_0x39708c;
    r125 = DYCallSDK(strcmp, arg0, "DILivePrestreamGlass", arg2, arg3);
    if (!r125) goto label_0x397120;
    r126 = DYCallSDK(strcmp, arg0, "DINowPlayingBlocker", arg2, arg3);
    if (!r126) goto label_0x39716c;
    r127 = DYCallSDK(strcmp, arg0, "DIProfileCoverMeta", arg2, arg3);
    if (!r127) goto label_0x397188;
    r128 = DYCallSDK(strcmp, arg0, "DIStatusBarHider", arg2, arg3);
    if (!r128) goto label_0x3971a4;
    r129 = DYCallSDK(strcmp, arg0, "DINumberUnitStyle", arg2, arg3);
    if (!r129) goto label_0x3971c0;
    r130 = DYCallSDK(strcmp, arg0, "DITouchVisualizer", arg2, arg3);
    if (!r130) goto label_0x3971cc;
    r131 = DYCallSDK(strcmp, arg0, "DILiveAutoExit", arg2, arg3);
    if (!r131) goto label_0x3971d8;
    r132 = DYCallSDK(strcmp, arg0, "DIPrivacyAndLiveClean", arg2, arg3);
    if (!r132) goto label_0x3971f4;
    r133 = DYCallSDK(strcmp, arg0, "DIProFontManager", arg2, arg3);
    if (!r133) goto label_0x397350;
    r134 = DYCallSDK(strcmp, arg0, "DIProLiveTools", arg2, arg3);
    if (!r134) goto label_0x3973c0;
    r135 = DYCallSDK(strcmp, arg0, "DIProSpecialFollow", arg2, arg3);
    if (!r135) goto label_0x3973ec;
    r136 = DYCallSDK(strcmp, arg0, "DIProSystemAndMedia", arg2, arg3);
    if (!r136) goto label_0x3973f8;
    r137 = DYCallSDK(strcmp, arg0, "DAIJokerProfile", arg2, arg3);
    if (!r137) goto label_0x39744c;
    r138 = DYCallSDK(strcmp, arg0, "DAIAutoSpark", arg2, arg3);
    if (!r138) goto label_0x397458;
    r139 = DYCallSDK(strcmp, arg0, "DAIRecallGuard", arg2, arg3);
    if (!r139) goto label_0x397464;
    r140 = DYCallSDK(strcmp, arg0, "DAILiveLocalGift", arg2, arg3);
    if (!r140) goto label_0x397470;
    r141 = DYCallSDK(strcmp, arg0, "DAIConfirmGuard", arg2, arg3);
    if (!r141) goto label_0x39747c;
    r142 = DYCallSDK(strcmp, arg0, "DAIMiniAppAdSkip", arg2, arg3);
    if (!r142) goto label_0x397488;
    r143 = DYCallSDK(strcmp, arg0, "DISparkBridge", arg2, arg3);
    if (!r143) goto label_0x397494;
    r144 = DYCallSDK(strcmp, arg0, "DY778AccountScope", arg2, arg3);
    if (!r144) goto label_0x3974a0;
    r145 = DYCallSDK(strcmp, arg0, "DY778RecordDuration", arg2, arg3);
    if (!r145) goto label_0x3974d4;
    r146 = DYCallSDK(strcmp, arg0, "DY778DisplayStats", arg2, arg3);
    if (!r146) goto label_0x3974e0;
    r147 = DYCallSDK(strcmp, arg0, "DY778ListClear", arg2, arg3);
    if (!r147) goto label_0x3974ec;
    r148 = DYCallSDK(strcmp, arg0, "DY778DrawReminders", arg2, arg3);
    if (!r148) goto label_0x3974f8;
    r149 = DYCallSDK(strcmp, arg0, "DY778LiveInfo", arg2, arg3);
    if (!r149) goto label_0x39750c;
    r150 = DYCallSDK(strcmp, arg0, "DY778LiveTools", arg2, arg3);
    if (!r150) goto label_0x397518;
    r151 = DYCallSDK(strcmp, arg0, "DY778LiveIdentity", arg2, arg3);
    if (!r151) goto label_0x397554;
    r152 = DYCallSDK(strcmp, arg0, "DY778RedEnvelope", arg2, arg3);
    if (!r152) goto label_0x397560;
    r153 = DYCallSDK(strcmp, arg0, "DY778SuperLucky", arg2, arg3);
    if (!r153) goto label_0x397574;
    r154 = DYCallSDK(strcmp, arg0, "DY778SeatAudience", arg2, arg3);
    if (!r154) goto label_0x397590;
    r155 = DYCallSDK(strcmp, arg0, "DY778FansCheckin", arg2, arg3);
    if (!r155) goto label_0x39759c;
    r156 = DYCallSDK(strcmp, arg0, "DY778FansQuery", arg2, arg3);
    if (!r156) goto label_0x3975a8;
    r157 = DYCallSDK(strcmp, arg0, "DIChatTimeLabel", arg2, arg3);
    if (!r157) goto label_0x3974c8;
    goto label_0x396614;

label_0x396230: ;
    r158 = hook_or_fn_0x397684();
    if ((r158 & 1)) goto label_0x396530;
    r159 = DYins_PrefBoolForKey(@"DYInsStyleTabBar");
    if ((r159 & 1)) goto label_0x396530;
    r160 = DYins_PrefBoolForKey(@"DYInsStyleFeedUI");
    if ((r160 & 1)) goto label_0x396530;
    r161 = DYins_PrefBoolForKey(@"DYInsStyleProfileUI");
    if ((r161 & 1)) goto label_0x396530;
    r162 = DYins_PrefBoolForKey(@"DYInsStyleHomeFeed");
    if ((r162 & 1)) goto label_0x396530;
    r163 = DYins_PrefBoolForKey(@"DYInsStyleCommentUI");
    if ((r163 & 1)) goto label_0x396530;
    r164 = hook_or_fn_0x3976d4(r163);
    if ((r164 & 1)) goto label_0x396530;
    r165 = hook_or_fn_0x3976e0(r164);
    if ((r165 & 1)) goto label_0x396530;
    r166 = hook_or_fn_0x3976fc(r165);
    if ((r166 & 1)) goto label_0x396530;
    r167 = hook_or_fn_0x397718(r166);
    if ((r167 & 1)) goto label_0x396530;
    r168 = hook_or_fn_0x397794(r167);
    if (!r168) goto label_0x396614;
    r169 = DYins_PrefBoolForKey(@"DYInsDYskinMsgEnabled");
    if ((r169 & 1)) goto label_0x396530;
    r170 = DYins_PrefBoolForKey(@"DYInsDYskinChatEnabled");
    if ((r170 & 1)) goto label_0x396530;
    r171 = DYins_PrefBoolForKey(@"DYInsDYskinProfileEnabled");
    if ((r171 & 1)) goto label_0x396530;
    r172 = DYins_PrefBoolForKey(@"DYInsDYskinUserDetailEnabled");
    if ((r172 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x3962d4: ;

label_0x3962dc: ;
    return DYins_PrefBoolForKey();

label_0x3962e8: ;
    goto label_0x396618;

label_0x3962f4: ;

label_0x3962fc: ;
    return hook_or_fn_0x3977a0();

label_0x396308: ;
    goto label_0x3962dc;

label_0x396314: ;
    return hook_or_fn_0x3977ec();
    r173 = DYins_PrefBoolForKey(@"DYInsCommentGlass");
    if ((r173 & 1)) goto label_0x396530;
    return hook_or_fn_0x397684(r173);

label_0x396334: ;
    r174 = DYins_PrefBoolForKey(@"DYInsCommentRemoveAllTopTags");
    if ((r174 & 1)) goto label_0x396530;
    r175 = DYins_PrefBoolForKey(@"DYInsCommentRemoveAllTabs");
    if ((r175 & 1)) goto label_0x396530;
    r176 = hook_or_fn_0x3977a0(@"DYInsCommentAIParseMode");
    if ((r176 & 1)) goto label_0x396530;
    r177 = hook_or_fn_0x3977a0(@"DYInsCommentSearchAnchorMode");
    if ((r177 & 1)) goto label_0x396530;
    r178 = hook_or_fn_0x3977a0(@"DYInsCommentLunaAnchorMode");
    if ((r178 & 1)) goto label_0x396530;
    r179 = hook_or_fn_0x3977a0(@"DYInsCommentLocationMode");
    if ((r179 & 1)) goto label_0x396530;
    r180 = hook_or_fn_0x3977a0(@"DYInsCommentGameAnchorMode");
    if ((r180 & 1)) goto label_0x396530;
    r181 = hook_or_fn_0x3977a0(@"DYInsCommentPlayerDiscussionMode");
    if ((r181 & 1)) goto label_0x396530;
    r182 = hook_or_fn_0x3977a0(@"DYInsCommentStoreReviewMode");
    if ((r182 & 1)) goto label_0x396530;
    r183 = hook_or_fn_0x3977a0(@"DYInsCommentSeriesAnchorMode");
    if ((r183 & 1)) goto label_0x396530;
    r184 = hook_or_fn_0x3977a0(@"DYInsCommentDramaAnchorMode");
    if ((r184 & 1)) goto label_0x396530;
    goto label_0x3962fc;

label_0x3963f0: ;
    goto label_0x3962dc;

label_0x3963fc: ;
    goto label_0x3962dc;

label_0x396408: ;
    goto label_0x3962dc;

label_0x396414: ;
    r185 = hook_or_fn_0x397684();
    if ((r185 & 1)) goto label_0x396530;
    r186 = DYins_PrefBoolForKey(@"DYInsStyleCommentUI");
    if ((r186 & 1)) goto label_0x396530;
    r187 = DYins_PrefBoolForKey(@"DYInsStyleCommentShowLeftAvatar");
    if ((r187 & 1)) goto label_0x396530;
    r188 = hook_or_fn_0x3977a0(@"DYInsStyleCommentTheme");
    if ((r188 & 1)) goto label_0x396530;
    r189 = hook_or_fn_0x3977a0(@"DYInsCommentCornerRadius");
    if ((r189 & 1)) goto label_0x396530;
    goto label_0x396488;

label_0x396460: ;
    r190 = DYins_PrefBoolForKey(@"DYInsBottomInputGlass");
    if ((r190 & 1)) goto label_0x396530;
    r191 = DYins_PrefBoolForKey(@"DYInsDanmakuInputGlass");
    if ((r191 & 1)) goto label_0x396530;

label_0x396488: ;
    r192 = DYins_PrefBoolForKey();
    if ((r192 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x39649c: ;
    r193 = DYins_PrefBoolForKey(@"DYInsMediaSaveComment");
    if ((r193 & 1)) goto label_0x396530;
    r194 = DYins_PrefBoolForKey(@"DYInsMediaSaveCommentSticker");
    if ((r194 & 1)) goto label_0x396530;
    r195 = DYins_PrefBoolForKey(@"DYInsCommentImageNoWatermark");
    if ((r195 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x3964d8: ;
    r196 = DYins_PrefBoolForKey(@"DYInsPro_SaveCommentAudio");
    if ((r196 & 1)) goto label_0x396530;
    r197 = DYins_PrefBoolForKey(@"DYInsPro_VoiceChangerEnabled");
    if ((r197 & 1)) goto label_0x396530;
    r198 = DYins_PrefBoolForKey(@"DYInsPro_VoicePackEnabled");
    if ((r198 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x396514: ;
    goto label_0x396528;

label_0x396520: ;

label_0x396528: ;
    r199 = DYins_PrefBoolForKey();
    if (!(r199 & 1)) goto label_0x396538;

label_0x396530: ;
    goto label_0x396618;

label_0x396538: ;
    return hook_or_fn_0x397814();

label_0x396544: ;
    r200 = hook_or_fn_0x3977a0(@"DYInsChatPlayEntryMode");
    if ((r200 & 1)) goto label_0x396530;
    r201 = DYins_PrefBoolForKey(@"DYInsChatRemoveEmojiSuggestions");
    if ((r201 & 1)) goto label_0x396530;
    r202 = DYins_PrefBoolForKey(@"DYInsChatRemovePlusPhotos");
    if ((r202 & 1)) goto label_0x396530;
    r203 = DYins_PrefBoolForKey(@"DYInsStyleChatHideInputVoice");
    if ((r203 & 1)) goto label_0x396530;
    r204 = DYins_PrefBoolForKey(@"DYInsStyleChatHideInputEmoji");
    if ((r204 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x3965a0: ;
    r205 = DYins_PrefBoolForKey(@"DYInsChatTopBlur");
    if ((r205 & 1)) goto label_0x396530;
    r206 = hook_or_fn_0x3977a0(@"DYInsChatTopCenter");
    if ((r206 & 1)) goto label_0x396530;
    r207 = hook_or_fn_0x3977a0(@"DYInsChatTopStreakPosition");
    if ((r207 & 1)) goto label_0x396530;
    r208 = hook_or_fn_0x3977a0(@"DYInsChatTopOnlinePosition");
    if ((r208 & 1)) goto label_0x396530;
    r209 = DYins_PrefBoolForKey(@"DYInsChatRemoveBack");
    if ((r209 & 1)) goto label_0x396530;
    r210 = DYins_PrefBoolForKey(@"DYInsChatRemoveUnread");
    if ((r210 & 1)) goto label_0x396530;
    r211 = DYins_PrefBoolForKey(@"DYInsChatRemoveMenu");
    if ((r211 & 1)) goto label_0x396530;
    r212 = hook_or_fn_0x397794(r211);
    if (!r212) goto label_0x396614;
    goto label_0x3962dc;

label_0x396614: ;

label_0x396618: ;
    return 0;

label_0x396624: ;
    r213 = DYins_PrefBoolForKey(@"DYInsChatGroupZoneNoAutoExpand");
    if ((r213 & 1)) goto label_0x396530;
    r214 = DYins_PrefBoolForKey(@"DYInsChatRemoveBack");
    if ((r214 & 1)) goto label_0x396530;
    r215 = DYins_PrefBoolForKey(@"DYInsChatRemoveCall");
    if ((r215 & 1)) goto label_0x396530;
    r216 = DYins_PrefBoolForKey(@"DYInsChatRemoveMenu");
    if ((r216 & 1)) goto label_0x396530;
    r217 = DYins_PrefBoolForKey(@"DYInsChatRemoveOnline");
    if ((r217 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x396670: ;
    goto label_0x3962dc;
    r218 = DYins_PrefBoolForKey(@"DYInsHideChatVideoBottomBar");
    if ((r218 & 1)) goto label_0x396530;
    r219 = DYins_PrefBoolForKey(@"DYInsDetailHideBottomComment");
    if ((r219 & 1)) goto label_0x396530;

label_0x39668c: ;
    return hook_or_fn_0x397860();

label_0x396698: ;
    r220 = hook_or_fn_0x397860();
    if ((r220 & 1)) goto label_0x396530;
    r221 = hook_or_fn_0x3977ec(r220);
    if ((r221 & 1)) goto label_0x396530;
    r222 = hook_or_fn_0x397684(r221);
    if ((r222 & 1)) goto label_0x396530;
    r223 = DYins_PrefBoolForKey(@"DYInsStyleFeedUI");
    if ((r223 & 1)) goto label_0x396530;
    r224 = DYins_PrefBoolForKey(@"DYInsStyleTabBar");
    if ((r224 & 1)) goto label_0x396530;
    r225 = hook_or_fn_0x3976d4(r224);
    if ((r225 & 1)) goto label_0x396530;

label_0x3966c8: ;
    return hook_or_fn_0x3976e0();

label_0x3966d4: ;
    r226 = DYins_PrefBoolForKey(@"DYInsMediaSaveChatSticker");
    if ((r226 & 1)) goto label_0x396530;

label_0x3966e4: ;
    goto label_0x3962dc;

label_0x3966f0: ;
    r227 = DYins_PrefBoolForKey(@"DYInsChatLiquidBubble");
    if ((r227 & 1)) goto label_0x396530;
    r228 = DYins_PrefBoolForKey(@"DYInsChatShareCardGlass");
    if ((r228 & 1)) goto label_0x396530;
    r229 = DYins_PrefBoolForKey(@"DYInsChatShareEmojiGlass");
    if ((r229 & 1)) goto label_0x396530;
    r230 = DYins_PrefBoolForKey(@"DYInsChatShareLocationGlass");
    if ((r230 & 1)) goto label_0x396530;
    r231 = DYins_PrefBoolForKey(@"DYInsChatShareShootGlass");
    if ((r231 & 1)) goto label_0x396530;
    r232 = DYins_PrefBoolForKey(@"DYInsDanmakuIconGlass");
    if ((r232 & 1)) goto label_0x396530;
    r233 = DYins_PrefBoolForKey(@"DYInsRecommendTipGlass");
    if ((r233 & 1)) goto label_0x396530;
    r234 = hook_or_fn_0x39786c(@"DYInsChatShareCardRadius", 0);
    if ((r234 & 1)) goto label_0x396530;

label_0x396770: ;
    return hook_or_fn_0x39786c();

label_0x39677c: ;
    r235 = hook_or_fn_0x397860();
    if ((r235 & 1)) goto label_0x396530;
    r236 = hook_or_fn_0x3978d4(r235);
    if ((r236 & 1)) goto label_0x396530;

label_0x39678c: ;
    r237 = hook_or_fn_0x397684();
    if ((r237 & 1)) goto label_0x396530;
    r238 = DYins_PrefBoolForKey(@"DYInsStyleFeedUI");
    if ((r238 & 1)) goto label_0x396530;

label_0x39679c: ;
    return hook_or_fn_0x3976d4();

label_0x3967a8: ;
    goto label_0x3962dc;
    r239 = DYins_PrefBoolForKey(@"DYInsProgressAlwaysVisible");
    if ((r239 & 1)) goto label_0x396530;
    goto label_0x3962fc;
    r240 = hook_or_fn_0x3977a0(@"DYInsProgressTimeStyle");
    if ((r240 & 1)) goto label_0x396530;
    r241 = hook_or_fn_0x3977a0(@"DYInsProgressHide");
    if ((r241 & 1)) goto label_0x396530;

label_0x3967d8: ;
    goto label_0x3962dc;
    r242 = hook_or_fn_0x3977a0(@"DYInsProgressStyle");
    if ((r242 & 1)) goto label_0x396530;
    r243 = DYins_PrefBoolForKey(@"DYInsSpeedLockGlass");
    if (!(r243 & 1)) goto label_0x3967d8;
    goto label_0x396530;
    r244 = hook_or_fn_0x3977a0(@"DYInsRelatedBarOffset");
    if ((r244 & 1)) goto label_0x396530;
    r245 = DYins_PrefBoolForKey(@"DYInsPlaybackBottomBarTransparent");
    if ((r245 & 1)) goto label_0x396530;
    r246 = hook_or_fn_0x397860(r245);
    if (!(r246 & 1)) goto label_0x39678c;
    goto label_0x396530;

label_0x39681c: ;
    goto label_0x3962fc;

label_0x396828: ;
    goto label_0x3962fc;

label_0x396834: ;
    r247 = hook_or_fn_0x3979d0();
    if ((r247 & 1)) goto label_0x396530;
    r248 = hook_or_fn_0x397c24(r247);
    if ((r248 & 1)) goto label_0x396530;
    return hook_or_fn_0x397e90(r248);

label_0x396850: ;
    return hook_or_fn_0x397c24();

label_0x39685c: ;
    r249 = hook_or_fn_0x3979d0();
    if ((r249 & 1)) goto label_0x396530;
    r250 = hook_or_fn_0x397e90(r249);
    if ((r250 & 1)) goto label_0x396530;
    r251 = hook_or_fn_0x397c24(r250);
    if ((r251 & 1)) goto label_0x396530;

label_0x396874: ;
    return hook_or_fn_0x397914();

label_0x396880: ;
    r252 = hook_or_fn_0x3977a0(@"DYInsDetailReturnMode");
    if ((r252 & 1)) goto label_0x396530;
    r253 = hook_or_fn_0x3977a0(@"DYInsDetailSearchMode");
    if ((r253 & 1)) goto label_0x396530;
    r254 = DYins_PrefBoolForKey(@"DYInsDetailHideTopSearch");
    if ((r254 & 1)) goto label_0x396530;
    r255 = DYins_PrefBoolForKey(@"DYInsDetailHideBottomComment");
    if ((r255 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x3968c4: ;
    goto label_0x3962dc;

label_0x3968d0: ;
    goto label_0x3962dc;

label_0x3968dc: ;
    r256 = DYins_PrefBoolForKey(@"DYInsFilterAd");
    if ((r256 & 1)) goto label_0x396530;
    r257 = DYins_PrefBoolForKey(@"DYInsFilterLive");
    if ((r257 & 1)) goto label_0x396530;
    r258 = DYins_PrefBoolForKey(@"DYInsFilterShopping");
    if ((r258 & 1)) goto label_0x396530;
    r259 = DYins_PrefBoolForKey(@"DYInsFilterPhoto");
    if ((r259 & 1)) goto label_0x396530;
    r260 = DYins_PrefBoolForKey(@"DYInsFilterSpecialCard");
    if ((r260 & 1)) goto label_0x396530;
    r261 = DYins_PrefBoolForKey(@"DYInsFilterPaid");
    if ((r261 & 1)) goto label_0x396530;
    r262 = hook_or_fn_0x3977a0(@"DYInsFilterLowDigg");
    if ((r262 & 1)) goto label_0x396530;
    r263 = hook_or_fn_0x3977a0(@"DYInsFilterLongVideo");
    if ((r263 & 1)) goto label_0x396530;
    r264 = hook_or_fn_0x39803c(@"DYInsFilterKeywords");
    if ((r264 & 1)) goto label_0x396530;
    r265 = hook_or_fn_0x39803c(@"DYInsFilterAuthors");
    if ((r265 & 1)) goto label_0x396530;
    r266 = DYins_PrefBoolForKey(@"DYInsFilterAds");
    if ((r266 & 1)) goto label_0x396530;
    r267 = DYins_PrefBoolForKey(@"DYInsRemoveRecommendedLive");
    if ((r267 & 1)) goto label_0x396530;
    r268 = DYins_PrefBoolForKey(@"DYInsFilterLowLikes");
    if ((r268 & 1)) goto label_0x396530;
    r269 = DYins_PrefBoolForKey(@"DYInsFilterRecommendedMusic");
    if ((r269 & 1)) goto label_0x396530;
    r270 = DYins_PrefBoolForKey(@"DYInsFilterRecommendedArticle");
    if ((r270 & 1)) goto label_0x396530;
    r271 = DYins_PrefBoolForKey(@"DYInsFilterRecommendedMerchantNote");
    if ((r271 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x3969e8: ;
    goto label_0x3962dc;

label_0x3969f4: ;
    r272 = hook_or_fn_0x3978d4();
    if ((r272 & 1)) goto label_0x396530;
    r273 = hook_or_fn_0x3980ac(r272);
    if (!(r273 & 1)) goto label_0x39668c;
    goto label_0x396530;

label_0x396a08: ;
    r274 = DYins_PrefBoolForKey(@"DYInsMediaSaveVideo");
    if ((r274 & 1)) goto label_0x396530;
    r275 = DYins_PrefBoolForKey(@"DYInsMediaSaveCurrentImage");
    if ((r275 & 1)) goto label_0x396530;
    r276 = DYins_PrefBoolForKey(@"DYInsMediaSaveAllImages");
    if ((r276 & 1)) goto label_0x396530;
    r277 = DYins_PrefBoolForKey(@"DYInsMediaSaveCover");
    if ((r277 & 1)) goto label_0x396530;
    r278 = DYins_PrefBoolForKey(@"DYInsMediaSaveMusic");
    if ((r278 & 1)) goto label_0x396530;
    r279 = DYins_PrefBoolForKey(@"DYInsCustomParseEnabled");
    if ((r279 & 1)) goto label_0x396530;
    r280 = DYins_PrefBoolForKey(@"DYInsFeedMenuNoPanel");
    if ((r280 & 1)) goto label_0x396530;
    r281 = hook_or_fn_0x3977a0(@"DYInsFeedMenuColumns");
    if ((r281 & 1)) goto label_0x396530;
    goto label_0x397440;

label_0x396a94: ;
    r282 = hook_or_fn_0x3981f8();
    if ((r282 & 1)) goto label_0x396530;
    goto label_0x397440;

label_0x396aa8: ;
    goto label_0x3962dc;

label_0x396ab4: ;
    goto label_0x3962dc;

label_0x396ac0: ;
    goto label_0x3962dc;

label_0x396acc: ;
    return hook_or_fn_0x398204();

label_0x396ad8: ;
    return hook_or_fn_0x398210();

label_0x396ae4: ;
    r283 = hook_or_fn_0x3978d4();
    if ((r283 & 1)) goto label_0x396530;
    r284 = hook_or_fn_0x397860(r283);
    if ((r284 & 1)) goto label_0x396530;
    r285 = hook_or_fn_0x397684(r284);
    if ((r285 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x396b08: ;
    r286 = DYins_PrefBoolForKey(@"DYInsHideBottomBar.homepage_publish");
    if ((r286 & 1)) goto label_0x396530;
    r287 = hook_or_fn_0x3980f0(@"DYInsHideBottomBar.");
    if ((r287 & 1)) goto label_0x396530;
    r288 = hook_or_fn_0x3977a0(@"DYInsTabBarStyle");
    if ((r288 & 1)) goto label_0x396530;
    r289 = hook_or_fn_0x3977a0(@"DYInsPlusStyle");
    if ((r289 & 1)) goto label_0x396530;
    goto label_0x397440;

label_0x396b54: ;
    goto label_0x3962dc;

label_0x396b60: ;
    goto label_0x396770;

label_0x396b70: ;
    r290 = hook_or_fn_0x3977a0(@"DYInsTopBarSideBarMode");
    if ((r290 & 1)) goto label_0x396530;
    r291 = hook_or_fn_0x3977a0(@"DYInsTopBarSearchMode");
    if ((r291 & 1)) goto label_0x396530;
    r292 = hook_or_fn_0x397684(r291);
    if ((r292 & 1)) goto label_0x396530;
    r293 = DYins_PrefBoolForKey(@"DYInsStyleTopBar");
    if ((r293 & 1)) goto label_0x396530;
    return hook_or_fn_0x3980ac(r293);

label_0x396bac: ;
    goto label_0x397440;

label_0x396bb8: ;
    r294 = DYins_PrefBoolForKey(@"DYInsTabBarRemoveBadge");
    if ((r294 & 1)) goto label_0x396530;
    r295 = DYins_PrefBoolForKey(@"DYInsTopBarRemoveBadge");
    if ((r295 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x396be4: ;
    r296 = DYins_PrefBoolForKey(@"DYInsSearchRemoveHistory");
    if ((r296 & 1)) goto label_0x396530;
    r297 = DYins_PrefBoolForKey(@"DYInsSearchRemoveGuess");
    if ((r297 & 1)) goto label_0x396530;
    r298 = DYins_PrefBoolForKey(@"DYInsSearchRemoveAllRanks");
    if ((r298 & 1)) goto label_0x396530;
    r299 = DYins_PrefBoolForKey(@"DYInsSearchRemoveRankFooter");
    if ((r299 & 1)) goto label_0x396530;
    r300 = DYins_PrefBoolForKey(@"DYInsSearchRemoveVoice");
    if ((r300 & 1)) goto label_0x396530;

label_0x396c34: ;
    goto label_0x3962fc;

label_0x396c40: ;
    goto label_0x3962fc;

label_0x396c4c: ;
    r301 = hook_or_fn_0x3977a0(@"DYInsFriendAvatarEntryMode");
    if ((r301 & 1)) goto label_0x396530;
    r302 = hook_or_fn_0x3977a0(@"DYInsFriendButtonMode");
    if ((r302 & 1)) goto label_0x396530;
    goto label_0x3962fc;

label_0x396c78: ;
    goto label_0x3962dc;

label_0x396c84: ;
    r303 = hook_or_fn_0x3977a0(@"DYInsMessageDailyMode");
    if ((r303 & 1)) goto label_0x396530;
    r304 = hook_or_fn_0x3977a0(@"DYInsMessageFriendAvatarMode");
    if ((r304 & 1)) goto label_0x396530;
    goto label_0x3962fc;

label_0x396cb0: ;
    r305 = hook_or_fn_0x3977a0(@"DYInsMessagePlusMode");
    if ((r305 & 1)) goto label_0x396530;
    r306 = hook_or_fn_0x3977a0(@"DYInsMessageSearchMode");
    if ((r306 & 1)) goto label_0x396530;
    r307 = hook_or_fn_0x3977a0(@"DYInsMessageSideBarMode");
    if ((r307 & 1)) goto label_0x396530;
    goto label_0x3962fc;

label_0x396cec: ;
    r308 = hook_or_fn_0x3977a0(@"DYInsProfileEditMode");
    if ((r308 & 1)) goto label_0x396530;
    r309 = hook_or_fn_0x3977a0(@"DYInsProfileGuideBannerMode");
    if ((r309 & 1)) goto label_0x396530;
    r310 = DYins_PrefBoolForKey(@"DYInsProfileRemoveServiceArea");
    if ((r310 & 1)) goto label_0x396530;
    goto label_0x3962fc;

label_0x396d28: ;
    r311 = hook_or_fn_0x3977a0(@"DYInsProfileAvatarPlusMode");
    if ((r311 & 1)) goto label_0x396530;
    r312 = hook_or_fn_0x3977a0(@"DYInsProfileCapsuleMode");
    if ((r312 & 1)) goto label_0x396530;
    goto label_0x3962fc;

label_0x396d54: ;
    r313 = DYins_PrefBoolForKey(@"DYInsProfileRemoveDailyTab");
    if ((r313 & 1)) goto label_0x396530;
    r314 = DYins_PrefBoolForKey(@"DYInsProfileRemoveFavoriteTab");
    if ((r314 & 1)) goto label_0x396530;
    r315 = DYins_PrefBoolForKey(@"DYInsProfileRemoveFootprintTab");
    if ((r315 & 1)) goto label_0x396530;
    r316 = DYins_PrefBoolForKey(@"DYInsProfileRemoveLikeTab");
    if ((r316 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x396da0: ;
    r317 = hook_or_fn_0x3977a0(@"DYInsProfileAddFriendMode");
    if ((r317 & 1)) goto label_0x396530;
    r318 = hook_or_fn_0x3977a0(@"DYInsProfileSearchMode");
    if ((r318 & 1)) goto label_0x396530;
    r319 = hook_or_fn_0x3977a0(@"DYInsProfileSideBarMode");
    if ((r319 & 1)) goto label_0x396530;
    goto label_0x3962fc;

label_0x396ddc: ;
    goto label_0x3962dc;

label_0x396de8: ;
    r320 = hook_or_fn_0x397684();
    if ((r320 & 1)) goto label_0x396530;
    r321 = hook_or_fn_0x3976e0(r320);
    if ((r321 & 1)) goto label_0x396530;
    r322 = hook_or_fn_0x3976fc(r321);
    if ((r322 & 1)) goto label_0x396530;
    r323 = hook_or_fn_0x3976d4(r322);
    if ((r323 & 1)) goto label_0x396530;
    r324 = DYins_PrefBoolForKey(@"DYInsStyleTabBar");
    if ((r324 & 1)) goto label_0x396530;
    r325 = DYins_PrefBoolForKey(@"DYInsStyleTopBar");
    if ((r325 & 1)) goto label_0x396530;
    r326 = DYins_PrefBoolForKey(@"DYInsStyleHomeFeed");
    if ((r326 & 1)) goto label_0x396530;
    r327 = hook_or_fn_0x3977a0(@"DYInsStyleStartupTab");
    if ((r327 & 1)) goto label_0x396530;
    r328 = DYins_PrefBoolForKey(@"DYInsStyleTabBarScrollShrink");
    if ((r328 & 1)) goto label_0x396530;
    r329 = hook_or_fn_0x3977a0(@"DYInsTabBarIdleShrinkSec");
    if ((r329 & 1)) goto label_0x396530;
    r330 = DYins_PrefBoolForKey(@"DYInsDockCustomIconsEnabled");
    if ((r330 & 1)) goto label_0x396530;
    r331 = hook_or_fn_0x397794(r330);
    if (!r331) goto label_0x397548;
    goto label_0x397540;

label_0x396e74: ;
    return hook_or_fn_0x3979d0();

label_0x396e80: ;
    r332 = hook_or_fn_0x397684();
    if ((r332 & 1)) goto label_0x396530;
    r333 = DYins_PrefBoolForKey(@"DYInsStyleHomeFeed");
    if ((r333 & 1)) goto label_0x396530;

label_0x396e90: ;
    r334 = hook_or_fn_0x3976d4();
    if ((r334 & 1)) goto label_0x396530;
    goto label_0x3966c8;

label_0x396e9c: ;
    r335 = hook_or_fn_0x397684();
    if ((r335 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x396eb0: ;
    r336 = hook_or_fn_0x397684();
    if ((r336 & 1)) goto label_0x396530;
    r337 = DYins_PrefBoolForKey(@"DYInsStyleFeedUI");
    if ((r337 & 1)) goto label_0x396530;
    r338 = hook_or_fn_0x3976d4(r337);
    if ((r338 & 1)) goto label_0x396530;
    r339 = DYins_PrefBoolForKey(@"DYInsStyleHideNativeLikeFX");
    if ((r339 & 1)) goto label_0x396530;
    r340 = DYins_PrefBoolForKey(@"DYInsStyleHideNativeFavFX");
    if ((r340 & 1)) goto label_0x396530;
    r341 = DYins_PrefBoolForKey(@"DYInsConfirmLike");
    if ((r341 & 1)) goto label_0x396530;

label_0x396ef0: ;
    goto label_0x3962dc;

label_0x396efc: ;
    r342 = hook_or_fn_0x397684();
    if ((r342 & 1)) goto label_0x396530;
    goto label_0x396f20;

label_0x396f10: ;
    r343 = hook_or_fn_0x397684();
    if ((r343 & 1)) goto label_0x396530;

label_0x396f20: ;
    r344 = DYins_PrefBoolForKey();
    if ((r344 & 1)) goto label_0x396530;
    goto label_0x39679c;

label_0x396f2c: ;
    r345 = hook_or_fn_0x397684();
    if ((r345 & 1)) goto label_0x396530;
    r346 = DYins_PrefBoolForKey(@"DYInsStyleProfileUI");
    if ((r346 & 1)) goto label_0x396530;
    r347 = DYins_PrefBoolForKey(@"DYInsStyleOtherProfileUI");
    if ((r347 & 1)) goto label_0x396530;
    r348 = DYins_PrefBoolForKey(@"DYInsStyleProfileNoteBubble");
    if ((r348 & 1)) goto label_0x396530;
    r349 = DYins_PrefBoolForKey(@"DYInsStyleProfileIconTabs");
    if ((r349 & 1)) goto label_0x396530;
    r350 = hook_or_fn_0x3977a0(@"DYInsStyleProfileTabStyle");
    if ((r350 & 1)) goto label_0x396530;
    r351 = hook_or_fn_0x3977a0(@"DYInsStyleProfileMoreMenuStyle");
    if ((r351 & 1)) goto label_0x396530;
    r352 = DYins_PrefBoolForKey(@"DYInsProfileHideBannerCover");
    if ((r352 & 1)) goto label_0x396530;
    r353 = DYins_PrefBoolForKey(@"DYInsProfileHideTopSearch");
    if ((r353 & 1)) goto label_0x396530;
    r354 = DYins_PrefBoolForKey(@"DYInsProfileHideShake");
    if ((r354 & 1)) goto label_0x396530;
    r355 = DYins_PrefBoolForKey(@"DYInsProfileHideVirtualAvatar");
    if ((r355 & 1)) goto label_0x396530;
    r356 = DYins_PrefBoolForKey(@"DYInsProfileHideTagArea");
    if ((r356 & 1)) goto label_0x396530;
    r357 = DYins_PrefBoolForKey(@"DYInsProfileHideMixBar");
    if ((r357 & 1)) goto label_0x396530;
    r358 = DYins_PrefBoolForKey(@"DYInsProfileHideWorkPlayCount");
    if ((r358 & 1)) goto label_0x396530;
    r359 = DYins_PrefBoolForKey(@"DYInsProfileRemoveRecommendTab");
    if ((r359 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x397018: ;
    r360 = hook_or_fn_0x397684();
    if ((r360 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x39702c: ;
    r361 = hook_or_fn_0x397684();
    if ((r361 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x397040: ;
    goto label_0x3962dc;

label_0x39704c: ;
    r362 = DYins_PrefBoolForKey(@"DYInsEnhancedMoreEnabled");
    if ((r362 & 1)) goto label_0x396530;
    r363 = DYins_PrefBoolForKey(@"DYInsAutoPlayNext");
    if ((r363 & 1)) goto label_0x396530;
    r364 = hook_or_fn_0x3977a0(@"DYInsDefaultLiveQuality");
    if ((r364 & 1)) goto label_0x396530;
    goto label_0x3971b4;

label_0x397080: ;
    return hook_or_fn_0x397718();

label_0x39708c: ;
    r365 = DYins_PrefBoolForKey(@"DYInsGentleTextEnable");
    if ((r365 & 1)) goto label_0x396530;
    r366 = hook_or_fn_0x39803c(@"DYInsCustomCommentTextColor");
    if ((r366 & 1)) goto label_0x396530;
    r367 = hook_or_fn_0x39803c(@"DYInsCustomCommentTimeColor");
    if ((r367 & 1)) goto label_0x396530;
    r368 = hook_or_fn_0x39803c(@"DYInsCustomCommentAuthorColor");
    if ((r368 & 1)) goto label_0x396530;
    r369 = hook_or_fn_0x39803c(@"DYInsCustomFeedAuthorColor");
    if ((r369 & 1)) goto label_0x396530;
    r370 = hook_or_fn_0x39803c(@"DYInsCustomFeedDescColor");
    if ((r370 & 1)) goto label_0x396530;
    r371 = hook_or_fn_0x39803c(@"DYInsCustomFeedMetaColor");
    if ((r371 & 1)) goto label_0x396530;
    r372 = hook_or_fn_0x39803c(@"DYInsCustomChatOtherTextColor");
    if ((r372 & 1)) goto label_0x396530;
    return hook_or_fn_0x39803c(@"DYInsCustomChatSelfTextColor");

label_0x397120: ;
    r373 = DYins_PrefBoolForKey(@"DYInsLivePrestreamEnterGlass");
    if ((r373 & 1)) goto label_0x396530;
    r374 = DYins_PrefBoolForKey(@"DYInsLivePrestreamViewerCount");
    if ((r374 & 1)) goto label_0x396530;
    r375 = DYins_PrefBoolForKey(@"DYInsLivePrestreamDuration");
    if ((r375 & 1)) goto label_0x396530;
    r376 = DYins_PrefBoolForKey(@"DYInsLiveInRoomDuration");
    if ((r376 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x39716c: ;
    r377 = DYins_PrefBoolForKey(@"DYInsDisableNowPlayingInfo");
    if ((r377 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x397188: ;
    r378 = DYins_PrefBoolForKey(@"DYInsProfileCoverMetaMy");
    if ((r378 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x3971a4: ;
    r379 = DYins_PrefBoolForKey(@"DYInsHideStatusBarAlways");
    if ((r379 & 1)) goto label_0x396530;

label_0x3971b4: ;
    goto label_0x3962dc;

label_0x3971c0: ;
    goto label_0x3962fc;

label_0x3971cc: ;
    goto label_0x3962dc;

label_0x3971d8: ;
    r380 = DYins_PrefBoolForKey(@"DYInsLiveAutoExitOnEnd");
    if ((r380 & 1)) goto label_0x396530;
    goto label_0x3962fc;

label_0x3971f4: ;
    r381 = DYins_PrefBoolForKey(@"DYInsCommentExactTime");
    if ((r381 & 1)) goto label_0x396530;
    r382 = DYins_PrefBoolForKey(@"DYInsDisableAwemeViewRecord");
    if ((r382 & 1)) goto label_0x396530;
    r383 = DYins_PrefBoolForKey(@"DYInsDisableProfileVisitRec");
    if ((r383 & 1)) goto label_0x396530;
    r384 = DYins_PrefBoolForKey(@"DYInsEnableModernLongPress");
    if ((r384 & 1)) goto label_0x396530;
    r385 = DYins_PrefBoolForKey(@"DYInsPro_PreventWatchOnce");
    if ((r385 & 1)) goto label_0x396530;
    r386 = DYins_PrefBoolForKey(@"DYInsLiveHideShareCompanion");
    if ((r386 & 1)) goto label_0x396530;
    r387 = DYins_PrefBoolForKey(@"DYInsLiveHidePlayground");
    if ((r387 & 1)) goto label_0x396530;
    r388 = DYins_PrefBoolForKey(@"DYInsLiveHideCloseBtn");
    if ((r388 & 1)) goto label_0x396530;
    r389 = DYins_PrefBoolForKey(@"DYInsLiveHideFullscreenBtn");
    if ((r389 & 1)) goto label_0x396530;
    r390 = DYins_PrefBoolForKey(@"DYInsLiveHideMirrorBtn");
    if ((r390 & 1)) goto label_0x396530;
    r391 = DYins_PrefBoolForKey(@"DYInsLiveHideClearBtn");
    if ((r391 & 1)) goto label_0x396530;
    r392 = DYins_PrefBoolForKey(@"DYInsLiveHideGiftPavilion");
    if ((r392 & 1)) goto label_0x396530;
    r393 = DYins_PrefBoolForKey(@"DYInsLiveHideHotRank");
    if ((r393 & 1)) goto label_0x396530;
    r394 = DYins_PrefBoolForKey(@"DYInsLiveHideRedPacket");
    if ((r394 & 1)) goto label_0x396530;
    r395 = DYins_PrefBoolForKey(@"DYInsLiveHideKTVSong");
    if ((r395 & 1)) goto label_0x396530;
    r396 = DYins_PrefBoolForKey(@"DYInsLiveHideGoodsPromo");
    if ((r396 & 1)) goto label_0x396530;
    r397 = DYins_PrefBoolForKey(@"DYInsLiveHideLikeAnim");
    if ((r397 & 1)) goto label_0x396530;
    r398 = DYins_PrefBoolForKey(@"DYInsLiveHideEnterEffect");
    if ((r398 & 1)) goto label_0x396530;
    r399 = DYins_PrefBoolForKey(@"DYInsLiveHideScrollDanmaku");
    if ((r399 & 1)) goto label_0x396530;
    r400 = DYins_PrefBoolForKey(@"DYInsLiveHideHotMessage");
    if ((r400 & 1)) goto label_0x396530;
    r401 = DYins_PrefBoolForKey(@"DYInsLiveHideGiftChallenge");
    if ((r401 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x397350: ;
    r402 = hook_or_fn_0x39803c(@"tkks.typography.activeFontID.v2");
    if ((r402 & 1)) goto label_0x396530;
    r403 = hook_or_fn_0x39803c(@"tkks.typography.fontFile.v1");
    if ((r403 & 1)) goto label_0x396530;
    r404 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r405 = DYMsg(r404, @selector(objectForKey:), @"tkks.typography.globalFontScale.v1");
    if (!r405) goto label_0x3975b4;
    r406 = DYMsg(r405, @selector(doubleValue));
    goto label_0x3975b8;

label_0x3973c0: ;
    r407 = DYins_PrefBoolForKey(@"DYInsPro_LiveAutoLikeEnabled");
    if ((r407 & 1)) goto label_0x396530;
    r408 = DYins_PrefBoolForKey(@"DYInsPro_LiveLuckyEnabled");
    if ((r408 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x3973ec: ;
    goto label_0x3962dc;

label_0x3973f8: ;
    r409 = DYins_PrefBoolForKey(@"DYInsPro_DisableGlobalHDR");
    if ((r409 & 1)) goto label_0x396530;
    r410 = DYins_PrefBoolForKey(@"DYInsPro_DisableHotUpdate");
    if ((r410 & 1)) goto label_0x396530;
    r411 = DYins_PrefBoolForKey(@"DYInsPro_AutoOriginalPhoto");
    if ((r411 & 1)) goto label_0x396530;
    r412 = DYins_PrefBoolForKey(@"DYInsPro_CommentMenuClean");
    if ((r412 & 1)) goto label_0x396530;

label_0x397440: ;
    return hook_or_fn_0x3980f0();

label_0x39744c: ;
    goto label_0x3962dc;

label_0x397458: ;
    goto label_0x3962dc;

label_0x397464: ;
    goto label_0x3962dc;

label_0x397470: ;
    goto label_0x3962dc;

label_0x39747c: ;
    goto label_0x3962dc;

label_0x397488: ;
    goto label_0x3962dc;

label_0x397494: ;
    goto label_0x3962dc;

label_0x3974a0: ;
    r413 = hook_or_fn_0x39821c();
    if ((r413 & 1)) goto label_0x396530;
    r414 = DYins_PrefBoolForKey(@"DYInsChatSparkEnabled");
    if ((r414 & 1)) goto label_0x396530;
    r415 = DYins_PrefBoolForKey(@"DYInsFansQueryEnabled");
    if ((r415 & 1)) goto label_0x396530;

label_0x3974c8: ;
    goto label_0x3962dc;

label_0x3974d4: ;
    goto label_0x3962dc;

label_0x3974e0: ;
    goto label_0x3962dc;

label_0x3974ec: ;
    goto label_0x3962dc;
    r416 = DYins_PrefBoolForKey(@"DYInsLiveSuperLuckyEnabled");
    if ((r416 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x39750c: ;
    r417 = hook_or_fn_0x39821c();
    if ((r417 & 1)) goto label_0x396530;
    goto label_0x397548;
    r418 = DYins_PrefBoolForKey(@"DYInsLiveAnalysisEnabled");
    if ((r418 & 1)) goto label_0x396530;
    r419 = DYins_PrefBoolForKey(@"DYInsLivePKBarEnabled");
    if ((r419 & 1)) goto label_0x396530;
    r420 = DYins_PrefBoolForKey(@"DYInsLiveTimedDanmakuEnabled");
    if ((r420 & 1)) goto label_0x396530;
    r421 = DYins_PrefBoolForKey(@"DYInsLiveAutoPointsEnabled");
    if ((r421 & 1)) goto label_0x396530;

label_0x397540: ;
    r422 = DYins_PrefBoolForKey();
    if ((r422 & 1)) goto label_0x396530;

label_0x397548: ;
    goto label_0x3962dc;

label_0x397554: ;
    goto label_0x3962dc;
    r423 = DYins_PrefBoolForKey(@"DYInsLiveRedEnvelopeEnabled");
    if ((r423 & 1)) goto label_0x396530;
    goto label_0x3962dc;
    r424 = DYins_PrefBoolForKey(@"DYInsLiveSuperLuckyEnabled");
    if ((r424 & 1)) goto label_0x396530;
    r425 = DYins_PrefBoolForKey(@"DYInsLiveSuperLuckyAutoDismiss");
    if ((r425 & 1)) goto label_0x396530;
    goto label_0x3962dc;

label_0x397590: ;
    goto label_0x3962dc;

label_0x39759c: ;
    goto label_0x3962dc;

label_0x3975a8: ;
    goto label_0x3962dc;

label_0x3975b4: ;
    goto label_0x396618;

label_0x396320: ;
label_0x39667c: ;
label_0x3967b4: ;
label_0x3967c8: ;
label_0x3967e4: ;
label_0x396800: ;
label_0x3974f8: ;
label_0x397518: ;
label_0x397560: ;
label_0x397574: ;
label_0x3975b8: ;
    return (DYVal)DYVal();
}

// [0x3975c0..0x397684]
DYVal DYins_RawSwizzleOrAddMethod(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0xc;
    DYVal v0;
    if (!arg0) goto label_0x397680;
    if (!arg1) goto label_0x397668;
    if (!arg2) goto label_0x397668;
    if (!arg0) goto label_0x397668;

label_0x3975f4: ;
    r1 = DYCallSDK(class_copyMethodList, arg0, &local_0xc);
    if (0 >= 0) goto label_0x397618;
    r2 = DYCallSDK(method_getName, r1[0], &local_0xc);
    if (r2 != arg1) goto label_0x397600;
    goto label_0x39762c;
    r3 = DYCallSDK(free, r1, &local_0xc);
    r4 = DYCallSDK(class_getSuperclass, arg0, &local_0xc);
    if (!r4) goto label_0x397668;
    goto label_0x3975f4;
    if (arg0 == r4) goto label_0x397658;
    r5 = DYCallSDK(method_getImplementation, r1[0], &local_0xc);
    if (!arg3) goto label_0x397640;
    *arg3 = r5;

label_0x397640: ;
    r6 = DYCallSDK(method_getTypeEncoding, r1[0]);
    DYCallSDK(class_addMethod, arg0, arg1, arg2, r6);
    goto label_0x397664;
    DYCallSDK(method_setImplementation, arg0, arg2, arg2, r6);
    if (!arg3) goto label_0x397664;
    *arg3 = arg0;
    r7 = DYCallSDK(free, r1, arg2, arg2, r6);

label_0x397668: ;

label_0x397680: ;
    return v0;

label_0x397600: ;
label_0x397618: ;
label_0x39762c: ;
label_0x397658: ;
label_0x397664: ;
    return (DYVal)DYVal();
}

// [0x397684..0x397690] // Keys: DYInsStyleEnabled
DYVal hook_or_fn_0x397684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYins_PrefBoolForKey(@"DYInsStyleEnabled", arg1, arg2, arg3);
}

// [0x397690..0x3976d4] // Refs: NSUserDefaults
DYVal DYins_PrefBoolForKey(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), arg0);
    return r2;
}

// [0x3976d4..0x3976e0] // Keys: DYInsXStyleEnabled
DYVal hook_or_fn_0x3976d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYins_PrefBoolForKey(@"DYInsXStyleEnabled", arg1, arg2, arg3);
}

// [0x3976e0..0x3976fc]
DYVal hook_or_fn_0x3976e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x398374(arg0, arg1, arg2, arg3);
    return (r1 == 3);
}

// [0x3976fc..0x397718]
DYVal hook_or_fn_0x3976fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x398374(arg0, arg1, arg2, arg3);
    return (r1 == 5);
}

// [0x397718..0x397794] // Keys: DYInsChatTopBlur, DYInsCommentGlass, DYInsFeedMenuGlass, DYInsInnerNotiGlass
DYVal hook_or_fn_0x397718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYins_PrefBoolForKey(@"DYInsCommentGlass", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x397778;
    r2 = hook_or_fn_0x3981f8(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x397778;
    r3 = hook_or_fn_0x397814(r2, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x397778;
    r4 = hook_or_fn_0x398204(r3, arg1, arg2, arg3);
    if ((r4 & 1)) goto label_0x397778;
    r5 = hook_or_fn_0x398210(r4, arg1, arg2, arg3);
    if ((r5 & 1)) goto label_0x397778;
    r6 = DYins_PrefBoolForKey(@"DYInsInnerNotiGlass", arg1, arg2, arg3);
    if ((r6 & 1)) goto label_0x397778;
    r7 = DYins_PrefBoolForKey(@"DYInsTipsGlass", arg1, arg2, arg3);
    if ((r7 & 1)) goto label_0x397778;
    r8 = DYins_PrefBoolForKey(@"DYInsFeedMenuGlass", arg1, arg2, arg3);
    if (!(r8 & 1)) goto label_0x397784;

label_0x397778: ;
    return 1;

label_0x397784: ;
    return DYins_PrefBoolForKey(@"DYInsChatTopBlur");
}

// [0x397794..0x3977a0] // Keys: DYInsDYskinMasterEnabled
DYVal hook_or_fn_0x397794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYins_PrefBoolForKey(@"DYInsDYskinMasterEnabled", arg1, arg2, arg3);
}

// [0x3977a0..0x3977ec] // Refs: NSUserDefaults
DYVal hook_or_fn_0x3977a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), arg0);
    return (r2 != 0);
}

// [0x3977ec..0x397814] // Keys: DYInsVideoFullscreenCommentScale
DYVal hook_or_fn_0x3977ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x397860(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x39780c;
    return DYins_PrefBoolForKey(@"DYInsVideoFullscreenCommentScale", arg1, arg2, arg3);

label_0x39780c: ;
    return v0;
}

// [0x397814..0x397860] // Keys: DYInsChatInputGlass, DYInsChatPanelGlass, DYInsDYskinChatEnabled
DYVal hook_or_fn_0x397814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYins_PrefBoolForKey(@"DYInsChatInputGlass", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x39783c;
    r2 = DYins_PrefBoolForKey(@"DYInsChatPanelGlass", arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x397848;

label_0x39783c: ;

label_0x397840: ;
    return v0;

label_0x397848: ;
    r3 = hook_or_fn_0x397794();
    if (!r3) goto label_0x397840;
    return DYins_PrefBoolForKey(@"DYInsDYskinChatEnabled");
}

// [0x397860..0x39786c] // Keys: DYInsVideoFullscreen
DYVal hook_or_fn_0x397860(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYins_PrefBoolForKey(@"DYInsVideoFullscreen", arg1, arg2, arg3);
}

// [0x39786c..0x3978d4] // Refs: NSUserDefaults
DYVal hook_or_fn_0x39786c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), arg0);
    if (!r2) goto label_0x3978c0;
    r3 = DYMsg(r2, @selector(integerValue));
    goto label_0x3978c4;

label_0x3978c0: ;
    return 0;

label_0x3978c4: ;
    return (DYVal)DYVal();
}

// [0x3978d4..0x397914] // Keys: DYInsGlassTabBar
DYVal hook_or_fn_0x3978d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYins_PrefBoolForKey(@"DYInsGlassTabBar", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3978f4;
    goto label_0x39790c;

label_0x3978f4: ;
    r2 = hook_or_fn_0x398374();
    if (r2 == 1) goto label_0x39790c;
    r3 = hook_or_fn_0x398374(r2);

label_0x39790c: ;
    return v0;
}

// [0x397914..0x3979d0] // Keys: DYInsDetailHideBottomComment, DYInsHideChatVideoBottomBar, DYInsPlaybackAllBottomBarsMode, DYInsProgressAlwaysVisible
DYVal hook_or_fn_0x397914(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = hook_or_fn_0x397860(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3979b4;
    r2 = hook_or_fn_0x397684(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x3979b4;
    r3 = DYins_PrefBoolForKey(@"DYInsStyleFeedUI", arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x3979b4;
    r4 = hook_or_fn_0x3976d4(r3, arg1, arg2, arg3);
    if ((r4 & 1)) goto label_0x3979b4;
    r5 = hook_or_fn_0x3976e0(r4, arg1, arg2, arg3);
    if ((r5 & 1)) goto label_0x3979b4;
    r6 = hook_or_fn_0x3976fc(r5, arg1, arg2, arg3);
    if ((r6 & 1)) goto label_0x3979b4;
    r7 = hook_or_fn_0x3978d4(r6, arg1, arg2, arg3);
    if ((r7 & 1)) goto label_0x3979b4;
    r8 = hook_or_fn_0x3977a0(@"DYInsProgressOffset", arg1, arg2, arg3);
    if ((r8 & 1)) goto label_0x3979b4;
    r9 = hook_or_fn_0x3977a0(@"DYInsStoryIndicatorOffset", arg1, arg2, arg3);
    if ((r9 & 1)) goto label_0x3979b4;
    r10 = hook_or_fn_0x3977a0(@"DYInsProgressHide", arg1, arg2, arg3);
    if ((r10 & 1)) goto label_0x3979b4;
    r11 = DYins_PrefBoolForKey(@"DYInsProgressAlwaysVisible", arg1, arg2, arg3);
    if ((r11 & 1)) goto label_0x3979b4;
    r12 = DYins_PrefBoolForKey(@"DYInsProgressPlayedOnly", arg1, arg2, arg3);
    if ((r12 & 1)) goto label_0x3979b4;
    r13 = hook_or_fn_0x3977a0(@"DYInsProgressTimeStyle", arg1, arg2, arg3);
    if ((r13 & 1)) goto label_0x3979b4;
    r14 = hook_or_fn_0x3977a0(@"DYInsProgressStyle", arg1, arg2, arg3);
    if ((r14 & 1)) goto label_0x3979b4;
    r15 = DYins_PrefBoolForKey(@"DYInsHideChatVideoBottomBar", arg1, arg2, arg3);
    if ((r15 & 1)) goto label_0x3979b4;
    r16 = DYins_PrefBoolForKey(@"DYInsDetailHideBottomComment", arg1, arg2, arg3);
    if (!(r16 & 1)) goto label_0x3979c0;

label_0x3979b4: ;
    return 1;

label_0x3979c0: ;
    return hook_or_fn_0x3977a0(@"DYInsPlaybackAllBottomBarsMode");
}

// [0x3979d0..0x397c24] // Keys: DYInsConfirmFavorite, DYInsConfirmFollow, DYInsConfirmLike, DYInsDYskinHomeRailEnabled
DYVal hook_or_fn_0x3979d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    r1 = hook_or_fn_0x397684(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x397c08;
    r2 = DYins_PrefBoolForKey(@"DYInsStyleFeedUI", arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x397c08;
    r3 = hook_or_fn_0x3976d4(r2, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x397c08;
    r4 = hook_or_fn_0x3976e0(r3, arg1, arg2, arg3);
    if ((r4 & 1)) goto label_0x397c08;
    r5 = hook_or_fn_0x3976fc(r4, arg1, arg2, arg3);
    if ((r5 & 1)) goto label_0x397c08;
    r6 = DYins_PrefBoolForKey(@"DYInsConfirmFollow", arg1, arg2, arg3);
    if ((r6 & 1)) goto label_0x397c08;
    r7 = DYins_PrefBoolForKey(@"DYInsConfirmLike", arg1, arg2, arg3);
    if ((r7 & 1)) goto label_0x397c08;
    r8 = DYins_PrefBoolForKey(@"DYInsConfirmFavorite", arg1, arg2, arg3);
    if ((r8 & 1)) goto label_0x397c08;
    r9 = DYins_PrefBoolForKey(@"DYInsTopDropMenuEnabled", arg1, arg2, arg3);
    if ((r9 & 1)) goto label_0x397c08;
    r10 = hook_or_fn_0x3977a0(@"DYInsStyleDoubleTapZoneEnabled", arg1, arg2, arg3);
    if ((r10 & 1)) goto label_0x397c08;
    r11 = hook_or_fn_0x397794(r10, arg1, arg2, arg3);
    if (!r11) goto label_0x397a60;
    r12 = DYins_PrefBoolForKey(@"DYInsDYskinHomeRailEnabled", arg1, arg2, arg3);
    if ((r12 & 1)) goto label_0x397c08;

label_0x397a60: ;
    r13 = DYins_PrefBoolForKey(@"DYInsStyleFeedNoticeUnderAuthor");
    if ((r13 & 1)) goto label_0x397c08;
    r14 = DYins_PrefBoolForKey(@"DYInsStyleFeedNoticeSimplify");
    if ((r14 & 1)) goto label_0x397c08;
    r15 = DYins_PrefBoolForKey(@"DYInsStyleFeedDateNextToFollow");
    if ((r15 & 1)) goto label_0x397c08;
    r16 = hook_or_fn_0x3977a0(@"DYInsStyleFeedDateMode");
    if ((r16 & 1)) goto label_0x397c08;
    r17 = DYins_PrefBoolForKey(@"DYInsStyleFeedShowIP");
    if ((r17 & 1)) goto label_0x397c08;
    r18 = DYins_PrefBoolForKey(@"DYInsStyleFeedShowCity");
    if ((r18 & 1)) goto label_0x397c08;
    r19 = DYins_PrefBoolForKey(@"DYInsStyleFeedHideRecommendTag");
    if ((r19 & 1)) goto label_0x397c08;
    r20 = DYins_PrefBoolForKey(@"DYInsStyleStoryOverlapFix");
    if ((r20 & 1)) goto label_0x397c08;
    r21 = hook_or_fn_0x3977a0(@"DYInsFeedWeatherMode");
    if ((r21 & 1)) goto label_0x397c08;
    r22 = hook_or_fn_0x3977a0(@"DYInsStyleRightBottomMusicMode");
    if ((r22 & 1)) goto label_0x397c08;
    r23 = DYins_PrefBoolForKey(@"DYInsStyleHideRightLike");
    if ((r23 & 1)) goto label_0x397c08;
    r24 = DYins_PrefBoolForKey(@"DYInsStyleHideRightComment");
    if ((r24 & 1)) goto label_0x397c08;
    r25 = DYins_PrefBoolForKey(@"DYInsStyleHideRightRepost");
    if ((r25 & 1)) goto label_0x397c08;
    r26 = DYins_PrefBoolForKey(@"DYInsStyleHideRightShare");
    if ((r26 & 1)) goto label_0x397c08;
    r27 = DYins_PrefBoolForKey(@"DYInsStyleHideRightFavorite");
    if ((r27 & 1)) goto label_0x397c08;
    r28 = DYins_PrefBoolForKey(@"DYInsStyleHideRightMore");
    if ((r28 & 1)) goto label_0x397c08;
    r29 = hook_or_fn_0x398308(@"DYInsStyleRightStackOffsetX");
    if ((r29 & 1)) goto label_0x397c08;
    r30 = hook_or_fn_0x398308(@"DYInsStyleRightStackOffsetY");
    if ((r30 & 1)) goto label_0x397c08;
    r31 = hook_or_fn_0x39786c(@"DYInsStyleRightStackAlpha", 100);
    if ((r31 & 1)) goto label_0x397c08;
    r32 = hook_or_fn_0x39786c(@"DYInsStyleRightStackScale", 100);
    if ((r32 & 1)) goto label_0x397c08;
    r33 = DYins_PrefBoolForKey(@"DYInsHideDanmakuInputBtn", 100);
    if ((r33 & 1)) goto label_0x397c08;
    r34 = DYins_PrefBoolForKey(@"DYInsDanmakuIconGlass", 100);
    if ((r34 & 1)) goto label_0x397c08;
    r35 = DYins_PrefBoolForKey(@"DYInsRecommendTipGlass", 100);
    if ((r35 & 1)) goto label_0x397c08;
    r36 = hook_or_fn_0x3980ac(r35, 100);
    if ((r36 & 1)) goto label_0x397c08;
    r37 = DYins_PrefBoolForKey(@"DYInsTopBarHideIndicator", 100);
    if ((r37 & 1)) goto label_0x397c08;
    r38 = DYins_PrefBoolForKey(@"DYInsStyleTopBarHidePlus", 100);
    if ((r38 & 1)) goto label_0x397c08;
    r39 = DYins_PrefBoolForKey(@"DYInsStyleTopBarAlwaysVisible", 100);
    if ((r39 & 1)) goto label_0x397c08;
    r40 = DYins_PrefBoolForKey(@"DYInsDetailHideBottomComment", 100);
    if ((r40 & 1)) goto label_0x397c08;
    r41 = DYins_PrefBoolForKey(@"DYInsHideChatVideoBottomBar", 100);
    if (!(r41 & 1)) goto label_0x397c14;

label_0x397c08: ;
    return 1;

label_0x397c14: ;
    return hook_or_fn_0x3977a0(@"DYInsStyleRepostTapAction");
}

// [0x397c24..0x397e90] // Keys: DYInsFriendFastReplyMode, DYInsFriendFollowTagMode, DYInsFriendRelationTagMode, DYInsFriendStoryTagMode
DYVal hook_or_fn_0x397c24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    r1 = hook_or_fn_0x3977a0(@"DYInsPlaybackFullscreenMode", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x397e74;
    r2 = hook_or_fn_0x3977a0(@"DYInsPlaybackDanmakuMode", arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x397e74;
    r3 = DYins_PrefBoolForKey(@"DYInsPlaybackRemoveAllAnchors", arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x397e74;
    r4 = hook_or_fn_0x3977a0(@"DYInsPlaybackAllAnchorsMode", arg1, arg2, arg3);
    if ((r4 & 1)) goto label_0x397e74;
    r5 = DYins_PrefBoolForKey(@"DYInsPlaybackRemoveAllBottomBars", arg1, arg2, arg3);
    if ((r5 & 1)) goto label_0x397e74;
    r6 = hook_or_fn_0x3977a0(@"DYInsPlaybackAllBottomBarsMode", arg1, arg2, arg3);
    if ((r6 & 1)) goto label_0x397e74;
    r7 = DYins_PrefBoolForKey(@"DYInsPlaybackBottomBarTransparent", arg1, arg2, arg3);
    if ((r7 & 1)) goto label_0x397e74;
    r8 = hook_or_fn_0x3977a0(@"DYInsPlaybackGameTagMode", arg1, arg2, arg3);
    if ((r8 & 1)) goto label_0x397e74;
    r9 = hook_or_fn_0x3977a0(@"DYInsPlaybackMusicAnchorMode", arg1, arg2, arg3);
    if ((r9 & 1)) goto label_0x397e74;
    r10 = hook_or_fn_0x3977a0(@"DYInsPlaybackPropEffectMode", arg1, arg2, arg3);
    if ((r10 & 1)) goto label_0x397e74;
    r11 = hook_or_fn_0x3977a0(@"DYInsPlaybackJianyingMode", arg1, arg2, arg3);
    if ((r11 & 1)) goto label_0x397e74;
    r12 = hook_or_fn_0x3977a0(@"DYInsPlaybackPaidContentMode", arg1, arg2, arg3);
    if ((r12 & 1)) goto label_0x397e74;
    r13 = hook_or_fn_0x3977a0(@"DYInsPlaybackLocationMode", arg1, arg2, arg3);
    if ((r13 & 1)) goto label_0x397e74;
    r14 = hook_or_fn_0x3977a0(@"DYInsPlaybackOtherUserRecommendMode", arg1, arg2, arg3);
    if ((r14 & 1)) goto label_0x397e74;
    r15 = hook_or_fn_0x3977a0(@"DYInsPlaybackFriendRecommendMode", arg1, arg2, arg3);
    if ((r15 & 1)) goto label_0x397e74;
    r16 = hook_or_fn_0x3977a0(@"DYInsPlaybackFriendShareMode", arg1, arg2, arg3);
    if ((r16 & 1)) goto label_0x397e74;
    r17 = hook_or_fn_0x3977a0(@"DYInsPlaybackSelectedMode", arg1, arg2, arg3);
    if ((r17 & 1)) goto label_0x397e74;
    r18 = hook_or_fn_0x3977a0(@"DYInsPlaybackStoreMode", arg1, arg2, arg3);
    if ((r18 & 1)) goto label_0x397e74;
    r19 = hook_or_fn_0x3977a0(@"DYInsPlaybackChapterHighlightsMode", arg1, arg2, arg3);
    if ((r19 & 1)) goto label_0x397e74;
    r20 = hook_or_fn_0x3977a0(@"DYInsPlaybackCoCreatorMode", arg1, arg2, arg3);
    if ((r20 & 1)) goto label_0x397e74;
    r21 = hook_or_fn_0x3977a0(@"DYInsPlaybackSlidesTagMode", arg1, arg2, arg3);
    if ((r21 & 1)) goto label_0x397e74;
    r22 = hook_or_fn_0x3977a0(@"DYInsPlaybackArticleTagMode", arg1, arg2, arg3);
    if ((r22 & 1)) goto label_0x397e74;
    r23 = hook_or_fn_0x3977a0(@"DYInsPlaybackRiskNoticeMode", arg1, arg2, arg3);
    if ((r23 & 1)) goto label_0x397e74;
    r24 = hook_or_fn_0x3977a0(@"DYInsPlaybackMusicInfoMode", arg1, arg2, arg3);
    if ((r24 & 1)) goto label_0x397e74;
    r25 = hook_or_fn_0x3977a0(@"DYInsPlaybackQuickReplyMode", arg1, arg2, arg3);
    if ((r25 & 1)) goto label_0x397e74;
    r26 = hook_or_fn_0x3977a0(@"DYInsPlaybackRelatedSearchMode", arg1, arg2, arg3);
    if ((r26 & 1)) goto label_0x397e74;
    r27 = hook_or_fn_0x3977a0(@"DYInsPlaybackRelatedVideoMode", arg1, arg2, arg3);
    if ((r27 & 1)) goto label_0x397e74;
    r28 = hook_or_fn_0x3977a0(@"DYInsPlaybackVideoCollectionMode", arg1, arg2, arg3);
    if ((r28 & 1)) goto label_0x397e74;
    r29 = hook_or_fn_0x3977a0(@"DYInsPlaybackHotspotMode", arg1, arg2, arg3);
    if ((r29 & 1)) goto label_0x397e74;
    r30 = hook_or_fn_0x3977a0(@"DYInsPlaybackAppDownloadMode", arg1, arg2, arg3);
    if ((r30 & 1)) goto label_0x397e74;
    r31 = hook_or_fn_0x3977a0(@"DYInsFriendRelationTagMode", arg1, arg2, arg3);
    if ((r31 & 1)) goto label_0x397e74;
    r32 = hook_or_fn_0x3977a0(@"DYInsFriendFastReplyMode", arg1, arg2, arg3);
    if ((r32 & 1)) goto label_0x397e74;
    r33 = hook_or_fn_0x3977a0(@"DYInsFriendStoryTagMode", arg1, arg2, arg3);
    if ((r33 & 1)) goto label_0x397e74;
    r34 = hook_or_fn_0x3977a0(@"DYInsFriendFollowTagMode", arg1, arg2, arg3);
    if ((r34 & 1)) goto label_0x397e74;
    r35 = hook_or_fn_0x3980f0(@"DYInsPlaybackAnchorMode.", arg1, arg2, arg3);
    if ((r35 & 1)) goto label_0x397e74;
    r36 = hook_or_fn_0x3980f0(@"DYInsPlaybackBottomBarMode.", arg1, arg2, arg3);
    if ((r36 & 1)) goto label_0x397e74;
    r37 = hook_or_fn_0x3980f0(@"DYInsPlaybackAnchorName.", arg1, arg2, arg3);
    if (!(r37 & 1)) goto label_0x397e80;

label_0x397e74: ;
    return 1;

label_0x397e80: ;
    return hook_or_fn_0x3980f0(@"DYInsPlaybackBottomBarName.");
}

// [0x397e90..0x39803c] // Keys: DYInsAvatarAlpha, DYInsAvatarDisplay, DYInsAvatarScale, DYInsDescriptionAlpha
DYVal hook_or_fn_0x397e90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    r1 = hook_or_fn_0x39786c(@"DYInsNicknameAlpha", 100, arg2, arg3);
    if ((r1 & 1)) goto label_0x398020;
    r2 = hook_or_fn_0x39786c(@"DYInsDescriptionAlpha", 100, arg2, arg3);
    if ((r2 & 1)) goto label_0x398020;
    r3 = hook_or_fn_0x39786c(@"DYInsNicknameScale", 100, arg2, arg3);
    if ((r3 & 1)) goto label_0x398020;
    r4 = hook_or_fn_0x39786c(@"DYInsDescriptionScale", 100, arg2, arg3);
    if ((r4 & 1)) goto label_0x398020;
    r5 = hook_or_fn_0x3977a0(@"DYInsInfoOffset", 100, arg2, arg3);
    if ((r5 & 1)) goto label_0x398020;
    r6 = hook_or_fn_0x39786c(@"DYInsInteractionIconAlpha", 100, arg2, arg3);
    if ((r6 & 1)) goto label_0x398020;
    r7 = hook_or_fn_0x39786c(@"DYInsInteractionLabelAlpha", 100, arg2, arg3);
    if ((r7 & 1)) goto label_0x398020;
    r8 = hook_or_fn_0x39786c(@"DYInsAvatarAlpha", 100, arg2, arg3);
    if ((r8 & 1)) goto label_0x398020;
    r9 = hook_or_fn_0x39786c(@"DYInsMusicAlpha", 100, arg2, arg3);
    if ((r9 & 1)) goto label_0x398020;
    r10 = hook_or_fn_0x39786c(@"DYInsInteractionScale", 100, arg2, arg3);
    if ((r10 & 1)) goto label_0x398020;
    r11 = hook_or_fn_0x39786c(@"DYInsAvatarScale", 100, arg2, arg3);
    if ((r11 & 1)) goto label_0x398020;
    r12 = hook_or_fn_0x39786c(@"DYInsMusicScale", 100, arg2, arg3);
    if ((r12 & 1)) goto label_0x398020;
    r13 = hook_or_fn_0x3977a0(@"DYInsInteractionDisplay", 100, arg2, arg3);
    if ((r13 & 1)) goto label_0x398020;
    r14 = hook_or_fn_0x3977a0(@"DYInsAvatarDisplay", 100, arg2, arg3);
    if ((r14 & 1)) goto label_0x398020;
    r15 = hook_or_fn_0x3977a0(@"DYInsMusicDisplay", 100, arg2, arg3);
    if ((r15 & 1)) goto label_0x398020;
    r16 = hook_or_fn_0x3977a0(@"DYInsInteractionOffset", 100, arg2, arg3);
    if ((r16 & 1)) goto label_0x398020;
    r17 = hook_or_fn_0x3977a0(@"DYInsInteractionLikeStyle", 100, arg2, arg3);
    if ((r17 & 1)) goto label_0x398020;
    r18 = hook_or_fn_0x3977a0(@"DYInsInteractionCommentStyle", 100, arg2, arg3);
    if ((r18 & 1)) goto label_0x398020;
    r19 = hook_or_fn_0x3977a0(@"DYInsInteractionFavoriteStyle", 100, arg2, arg3);
    if ((r19 & 1)) goto label_0x398020;
    r20 = hook_or_fn_0x3977a0(@"DYInsInteractionShareStyle", 100, arg2, arg3);
    if ((r20 & 1)) goto label_0x398020;
    r21 = DYins_PrefBoolForKey(@"DYInsLongPressCopyNickname", 100, arg2, arg3);
    if ((r21 & 1)) goto label_0x398020;
    r22 = DYins_PrefBoolForKey(@"DYInsLongPressCopyDescription", 100, arg2, arg3);
    if ((r22 & 1)) goto label_0x398020;
    r23 = DYins_PrefBoolForKey(@"DYInsShowPublishTime", 100, arg2, arg3);
    if ((r23 & 1)) goto label_0x398020;
    r24 = DYins_PrefBoolForKey(@"DYInsShowPublishLocation", 100, arg2, arg3);
    if ((r24 & 1)) goto label_0x398020;
    r25 = hook_or_fn_0x3977a0(@"DYInsRelatedBarOffset", 100, arg2, arg3);
    if (!(r25 & 1)) goto label_0x39802c;

label_0x398020: ;
    return 1;

label_0x39802c: ;
    return DYins_PrefBoolForKey(@"DYInsPlaybackBottomBarTransparent");
}

// [0x39803c..0x3980ac] // Refs: NSString, NSUserDefaults
DYVal hook_or_fn_0x39803c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), arg0);
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg0, arg3);
    if (!(r4 & 1)) goto label_0x398098;
    r5 = DYMsg(r2, @selector(length));
    goto label_0x39809c;

label_0x398098: ;
    return 0;

label_0x39809c: ;
    return (DYVal)DYVal();
}

// [0x3980ac..0x3980f0] // Keys: DYInsTopBarChannelGlass, DYInsTopBarGlass, DYInsTopBarSideButtonsGlass
DYVal hook_or_fn_0x3980ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYins_PrefBoolForKey(@"DYInsTopBarGlass", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3980d4;
    r2 = DYins_PrefBoolForKey(@"DYInsTopBarChannelGlass", arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3980e0;

label_0x3980d4: ;
    return 1;

label_0x3980e0: ;
    return DYins_PrefBoolForKey(@"DYInsTopBarSideButtonsGlass");
}

// [0x3980f0..0x3981f8] // Refs: NSNumber, NSString, NSUserDefaults
DYVal hook_or_fn_0x3980f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(dictionaryRepresentation));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x3981d4;

label_0x39814c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x39815c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(hasPrefix:), arg0);
    if (!r5) goto label_0x3981b4;
    r6 = DYMsg(r2, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, (*DYVal(v8))[0]);
    if (!(r8 & 1)) goto label_0x398198;
    r9 = DYMsg(r6, @selector(integerValue));
    if (r9) goto label_0x3981cc;

label_0x398198: ;
    r10 = DYMsg(objc_getClass("NSString"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r6, r10);
    if (!(r11 & 1)) goto label_0x3981b0;
    r12 = DYMsg(r6, @selector(length));
    if (r12) goto label_0x3981cc;
    if ((0 + 1) < r3) goto label_0x398150;
    r13 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x39814c;
    goto label_0x3981d4;
    if (stack_chk_guard != v8) goto label_0x3981f4;
    return 1;

label_0x3981f4: ;

label_0x398150: ;
label_0x39815c: ;
label_0x3981b0: ;
label_0x3981b4: ;
label_0x3981cc: ;
label_0x3981d4: ;
    return (DYVal)DYVal();
}

// [0x3981f8..0x398204] // Keys: DYInsSharePanelGlass
DYVal hook_or_fn_0x3981f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYins_PrefBoolForKey(@"DYInsSharePanelGlass", arg1, arg2, arg3);
}

// [0x398204..0x398210] // Keys: DYInsListenFeedGlass
DYVal hook_or_fn_0x398204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYins_PrefBoolForKey(@"DYInsListenFeedGlass", arg1, arg2, arg3);
}

// [0x398210..0x39821c] // Keys: DYInsNoteDetailGlass
DYVal hook_or_fn_0x398210(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYins_PrefBoolForKey(@"DYInsNoteDetailGlass", arg1, arg2, arg3);
}

// [0x39821c..0x398308] // Keys: DYInsListBatchClearEnabled, DYInsLiveAnalysisEnabled, DYInsLiveAutoPointsEnabled, DYInsLiveFansCheckinEnabled
DYVal hook_or_fn_0x39821c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYins_PrefBoolForKey(@"DYInsLiveAnalysisEnabled", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3982ec;
    r2 = DYins_PrefBoolForKey(@"DYInsLivePKBarEnabled", arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x3982ec;
    r3 = DYins_PrefBoolForKey(@"DYInsLiveSeatAudienceEnabled", arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x3982ec;
    r4 = DYins_PrefBoolForKey(@"DYInsLiveTimedDanmakuEnabled", arg1, arg2, arg3);
    if ((r4 & 1)) goto label_0x3982ec;
    r5 = DYins_PrefBoolForKey(@"DYInsLiveIdentityEnabled", arg1, arg2, arg3);
    if ((r5 & 1)) goto label_0x3982ec;
    r6 = DYins_PrefBoolForKey(@"DYInsLiveLampEnabled", arg1, arg2, arg3);
    if ((r6 & 1)) goto label_0x3982ec;
    r7 = DYins_PrefBoolForKey(@"DYInsLiveRedEnvelopeEnabled", arg1, arg2, arg3);
    if ((r7 & 1)) goto label_0x3982ec;
    r8 = DYins_PrefBoolForKey(@"DYInsLiveRedEnvelopeAutoDismiss", arg1, arg2, arg3);
    if ((r8 & 1)) goto label_0x3982ec;
    r9 = DYins_PrefBoolForKey(@"DYInsLiveSuperLuckyEnabled", arg1, arg2, arg3);
    if ((r9 & 1)) goto label_0x3982ec;
    r10 = DYins_PrefBoolForKey(@"DYInsLiveSuperLuckyAutoDismiss", arg1, arg2, arg3);
    if ((r10 & 1)) goto label_0x3982ec;
    r11 = DYins_PrefBoolForKey(@"DYInsProLiveLuckyAutoDismiss", arg1, arg2, arg3);
    if ((r11 & 1)) goto label_0x3982ec;
    r12 = DYins_PrefBoolForKey(@"DYInsLiveFansCheckinEnabled", arg1, arg2, arg3);
    if ((r12 & 1)) goto label_0x3982ec;
    r13 = DYins_PrefBoolForKey(@"DYInsLiveAutoPointsEnabled", arg1, arg2, arg3);
    if ((r13 & 1)) goto label_0x3982ec;
    r14 = DYins_PrefBoolForKey(@"DYInsLiveMysteryRevealEnabled", arg1, arg2, arg3);
    if ((r14 & 1)) goto label_0x3982ec;
    r15 = DYins_PrefBoolForKey(@"DYInsRecordExtendedDuration", arg1, arg2, arg3);
    if ((r15 & 1)) goto label_0x3982ec;
    r16 = DYins_PrefBoolForKey(@"DYInsListBatchClearEnabled", arg1, arg2, arg3);
    if (!(r16 & 1)) goto label_0x3982f8;

label_0x3982ec: ;
    return 1;

label_0x3982f8: ;
    return DYins_PrefBoolForKey(@"DYInsLocalProfileStatsEnabled");
}

// [0x398308..0x398374] // Refs: NSUserDefaults
DYVal hook_or_fn_0x398308(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), arg0);
    if (!r2) goto label_0x398360;
    r3 = DYMsg(r2, @selector(doubleValue));
    goto label_0x398364;

label_0x398360: ;
    return 0;

label_0x398364: ;
    return (DYVal)DYVal();
}

// [0x398374..0x3983b4] // Keys: DYInsTabBarGlassStyle | Refs: NSUserDefaults
DYVal hook_or_fn_0x398374(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsTabBarGlassStyle");
    return r2;
}

// [0x3983b4..0x3984e0] // Refs: DIPendingHookRecord, NSMutableArray, NSString
DYVal DYins_GatedHookMethod(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v4;
    r1 = DYins_HookGate_EnsureInitialized(arg0, arg1, arg2, arg3);
    if (!arg0) goto label_0x39842c;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), arg0);
    r3 = DYins_HookGate_IsModuleAllowedNow(arg0, arg1, arg0, arg3);
    if (!r3) goto label_0x398434;
    r4 = DYCallSDK(objc_sync_enter, g_data_0x88f238, arg1, arg0, arg3);
    r5 = DYMsg(g_data_0x88f230, @selector(addObject:), r2);
    r6 = DYCallSDK(objc_sync_exit, g_data_0x88f238, arg1, r2, arg3);
    DYins_RawSwizzleOrAddMethod(arg1, arg2, arg3, v4);
    goto label_0x3984c8;

label_0x39842c: ;
    r7 = DYMsg(objc_getClass("DIPendingHookRecord"), @selector(new));
    r8 = DYMsg(r7, @selector(setIsAddMethod:), 0);
    r9 = DYMsg(r7, @selector(setCls:), arg1);
    r10 = DYMsg(r7, @selector(setSel:), arg2);
    r11 = DYMsg(r7, @selector(setNewIMP:), arg3);
    r12 = DYMsg(r7, @selector(setOrigIMP:), v4);
    r13 = DYCallSDK(objc_sync_enter, g_data_0x88f238, v4);
    r14 = DYMsg(g_data_0x88f220, @selector(objectForKeyedSubscript:), @"");
    if (r14) goto label_0x3984b4;
    r15 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r16 = DYMsg(g_data_0x88f220, @selector(setObject:forKeyedSubscript:), r15, @"");
    r17 = DYMsg(r15, @selector(addObject:), r7);
    r18 = DYCallSDK(objc_sync_exit, g_data_0x88f238, r7, @"");

label_0x3984c8: ;
    return @"";
    goto label_0x3984d8;
    r19 = DYCallSDK(objc_sync_exit, g_data_0x88f238);
    r20 = __Unwind_Resume(@"");

label_0x398434: ;
label_0x3984b4: ;
label_0x3984d8: ;
    return (DYVal)DYVal();
}

// [0x3984e0..0x398630] // Refs: DIPendingHookRecord, NSMutableArray, NSString
DYVal DYins_GatedAddMethod(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v4;
    r1 = DYins_HookGate_EnsureInitialized(arg0, arg1, arg2, arg3);
    if (!arg0) goto label_0x398564;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), arg0);
    r3 = DYins_HookGate_IsModuleAllowedNow(arg0, arg1, arg0, arg3);
    if (!r3) goto label_0x39856c;
    r4 = DYCallSDK(objc_sync_enter, g_data_0x88f238, arg1, arg0, arg3);
    r5 = DYMsg(g_data_0x88f230, @selector(addObject:), r2);
    r6 = DYCallSDK(objc_sync_exit, g_data_0x88f238, arg1, r2, arg3);
    if (!arg1) goto label_0x398618;
    if (!arg2) goto label_0x398618;
    if (!arg3) goto label_0x398618;
    DYCallSDK(class_addMethod, arg1, arg2, arg3, v4);
    goto label_0x398618;

label_0x398564: ;
    r7 = DYMsg(objc_getClass("DIPendingHookRecord"), @selector(new));
    r8 = DYMsg(r7, @selector(setIsAddMethod:), 1);
    r9 = DYMsg(r7, @selector(setCls:), arg1);
    r10 = DYMsg(r7, @selector(setSel:), arg2);
    r11 = DYMsg(r7, @selector(setNewIMP:), arg3);
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), v4);
    r13 = DYMsg(r7, @selector(setTypes:), r12);
    r14 = DYCallSDK(objc_sync_enter, g_data_0x88f238, r12);
    r15 = DYMsg(g_data_0x88f220, @selector(objectForKeyedSubscript:), @"");
    if (r15) goto label_0x398604;
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r17 = DYMsg(g_data_0x88f220, @selector(setObject:forKeyedSubscript:), r16, @"");
    r18 = DYMsg(r16, @selector(addObject:), r7);
    r19 = DYCallSDK(objc_sync_exit, g_data_0x88f238, r7, @"");

label_0x398618: ;
    return @"";
    goto label_0x398628;
    r20 = DYCallSDK(objc_sync_exit, g_data_0x88f238);
    r21 = __Unwind_Resume(@"");

label_0x39856c: ;
label_0x398604: ;
label_0x398628: ;
    return (DYVal)DYVal();
}

// [0x398630..0x39872c] // Refs: NSMutableArray, NSString
DYVal DYins_GatedRunModuleBlock(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    if (!arg1) goto label_0x398714;
    r1 = DYins_HookGate_EnsureInitialized(arg1, arg1, arg2, arg3);
    if (!arg0) goto label_0x39867c;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), arg0);
    r3 = DYins_HookGate_IsModuleAllowedNow(arg0, arg1, arg0, arg3);
    goto label_0x398688;

label_0x39867c: ;

label_0x398688: ;
    r4 = DYCallSDK(objc_sync_enter, g_data_0x88f238);
    if (!0) goto label_0x3986b8;
    r5 = DYMsg(g_data_0x88f230, @selector(addObject:), @"");
    r6 = DYCallSDK(objc_sync_exit, g_data_0x88f238, @"");
    return (arg1[0x10])(arg1, @"");
    goto label_0x398710;

label_0x3986b8: ;
    r7 = DYMsg(g_data_0x88f228, @selector(objectForKeyedSubscript:), @"");
    if (r7) goto label_0x3986f8;
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r9 = DYMsg(g_data_0x88f228, @selector(setObject:forKeyedSubscript:), r8, @"");
    r10 = DYMsg(arg1, @selector(copy));
    r11 = DYMsg(r8, @selector(addObject:), r10);
    r12 = DYCallSDK(objc_sync_exit, g_data_0x88f238, r10, @"");

label_0x398714: ;
    return arg1;
    goto label_0x398724;
    r13 = DYCallSDK(objc_sync_exit, g_data_0x88f238);
    r14 = __Unwind_Resume(arg1);

label_0x3986f8: ;
label_0x398710: ;
label_0x398724: ;
    return (DYVal)DYVal();
}
