// ============================================================================
//  TKKSCardRepository.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSCardRepository : NSObject <UIDocumentPickerDelegate>
//  Layout    : Binary Class @ 0x882c30 | Instance Size: 72 bytes
//  Members   : 8 ivars, 12 properties, 40 methods, 21 helper/hook funcs
//  Class Refs: NSArray, NSCharacterSet, NSData, NSDictionary, NSFileManager, NSJSONSerialization, NSMutableArray, NSMutableData (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0fbac0..0x0fbb48] // Refs: UIApplication
DYVal hook_or_fn_0x0fbac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 beginBackgroundTaskWithName:@"TKKSCardImport" expirationHandler:&local_0x8];
    r3 = [(id)*(arg0 + 0x20) setBgTaskId:r2];
    return (&local_0x8 + 0x20);
    r4 = __Unwind_Resume((&local_0x8 + 0x20), (arg0 + 0x20), r2, &local_0x8);
    return (DYVal)DYVal();
}

// [0x0fbb48..0x0fbb6c]
DYVal hook_or_fn_0x0fbb48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) stopLocalServer];
    return *(arg0 + 0x20);
}

// [0x0fbb6c..0x0fbc44]
DYVal hook_or_fn_0x0fbb6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x34, local_0x38, local_0x8;
    DYVal stack_chk_guard;
    if (!*(arg0 + 0x20)) goto label_0x0fbc30;
    r1 = [(id)*(arg0 + 0x20) serverFD];
    if (r1 != arg0[0x28]) goto label_0x0fbc30;
    r2 = DY_SDK_CALL(accept, arg0[0x28], &local_0x38, &local_0x34, arg3);
    if (((r2 >> 31) & 1)) goto label_0x0fbc30;
    r3 = DY_SDK_CALL(dispatch_get_global_queue, 25, 0, &local_0x34, arg3);
    r4 = DY_SDK_CALL(dispatch_async, r3, &local_0x8, &local_0x34, arg3);
    goto label_0x0fbbac;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0fbc40;
    return (&local_0x8 + 0x20);

label_0x0fbc40: ;

label_0x0fbbac: ;
label_0x0fbc30: ;
    return (DYVal)DYVal();
}

// [0x0fbc44..0x0fbc8c] // Refs: UIApplication
DYVal hook_or_fn_0x0fbc44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0[0x20]) goto label_0x0fbc88;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 openURL:arg0[0x20] options:NSDictionary0__struct completionHandler:0];
    return r1;

label_0x0fbc88: ;
    return v0;
}

// [0x0fbc8c..0x0fbcb4]
DYVal hook_or_fn_0x0fbc8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) handleClientSocket:arg0[0x28]];
    return *(arg0 + 0x20);
}

// [0x0fbcb4..0x0fbcd8]
DYVal hook_or_fn_0x0fbcb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) stopLocalServer];
    return *(arg0 + 0x20);
}

// [0x0fbcd8..0x0fbdcc] // Refs: NSString
DYVal hook_or_fn_0x0fbcd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [(id)arg3 length];
    r2 = [NSString stringWithFormat:@"HTTP/1.1 %@\r\nContent-Type: %@\r\nContent-Length: %lu\r\nConnection: close\r\nCache-Control: no-store\r\n\r\n"];
    r3 = [(id)r2 dataUsingEncoding:4];
    r4 = [(id)r3 bytes];
    r5 = [(id)r3 length];
    r6 = DY_SDK_CALL(send, arg0, r4, r5, 0);
    r7 = [(id)arg3 bytes];
    r8 = [(id)arg3 length];
    if (0 >= r8) goto label_0x0fbdb0;
    r9 = [(id)arg3 length];
    r10 = DY_SDK_CALL(send, arg0, (r7 + 0), (r9 - 0), 0);
    if (r10 > 0) goto label_0x0fbd84;
    return arg2;

label_0x0fbd84: ;
label_0x0fbdb0: ;
    return (DYVal)DYVal();
}

// [0x0fbdcc..0x0fbdd0]
DYVal hook_or_fn_0x0fbdcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x0fbdd0..0x0fbdd4]
DYVal hook_or_fn_0x0fbdd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x0fbdd4..0x0fbe44] // Refs: NSMutableArray
DYVal hook_or_fn_0x0fbdd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = [NSMutableArray array];
    r2 = [(id)r1 processRawArchiveData:arg2 fileName:arg0[0x30] importedIds:r1 failedCount:&local_0x8];
    r3 = [arg0[0x20] finalizeImportWithIds:r1 failedCount:0];
    *(arg0[0x38][0x8] + 0x28) = r3;
    return r1;
}

// [0x0fbe44..0x0fbe54]
DYVal hook_or_fn_0x0fbe44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8, v9;
    return (v8[0x10])(v8, v9[0x8][0x28], v8[0x10], arg3);
}

// [0x0fbe54..0x0fbe8c] // Refs: UIApplication
DYVal hook_or_fn_0x0fbe54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 endBackgroundTask:arg0[0x20]];
    return r1;
}

// [0x0fbe8c..0x0fc0d4] // Refs: NSData, NSFileManager, NSMutableArray
DYVal hook_or_fn_0x0fbe8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x28, local_0x5f, local_0x60, local_0xa8, local_0xb0;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] ensureDirectoriesExist];
    r2 = [NSFileManager defaultManager];
    r3 = [arg0[0x20] importDropDirectory];
    r4 = [(id)r2 contentsOfDirectoryAtPath:r3 error:0];
    r5 = [NSMutableArray array];
    r6 = [((r4 == 0) ? NSArray0__struct : r4) sortedArrayUsingSelector:@selector(localizedStandardCompare:)];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x60 objects:&local_0xb0 count:16];
    if (!r7) goto label_0x0fc048;

label_0x0fbf48: ;
    if ((*v8) == @selector(liveBadgeGrad)) goto label_0x0fbf58;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x0fbf58: ;
    r9 = [v8[0] hasPrefix:@"."];
    if ((r9 & 1)) goto label_0x0fc02c;
    r10 = [(id)r3 stringByAppendingPathComponent:v8[0]];
    r11 = [(id)r2 fileExistsAtPath:r10 isDirectory:&local_0x5f];
    if (!r11) goto label_0x0fc028;
    if ((0 & 1)) goto label_0x0fc028;
    r12 = hook_or_fn_0x0fc0d4(v8[0], r10, &local_0x5f);
    if (!r12) goto label_0x0fc028;
    r13 = [NSData dataWithContentsOfFile:r10 options:1 error:0];
    r14 = [(id)r5 count];
    r15 = [arg0[0x20] processRawArchiveData:r13 fileName:v8[0] importedIds:r5 failedCount:&local_0xa8];
    r16 = [(id)r5 count];
    if (r16 != r14) goto label_0x0fc018;
    r17 = [(id)r2 removeItemAtPath:r10 error:0];
    if ((0 + 1) < r7) goto label_0x0fbf4c;
    r18 = [(id)r13 countByEnumeratingWithState:&local_0x60 objects:&local_0xb0 count:16];
    if (r18) goto label_0x0fbf48;
    r19 = [(0 + 1)[0x20] finalizeImportWithIds:&local_0x60 failedCount:0];
    if (!(0 + 1)[0x28]) goto label_0x0fc0ac;
    r20 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x28, &local_0x60, 0);
    if ((*stack_chk_guard) != &hook_or_fn_0x0fc144) goto label_0x0fc0d0;
    return r2;

label_0x0fc0d0: ;

label_0x0fbf4c: ;
label_0x0fc018: ;
label_0x0fc028: ;
label_0x0fc02c: ;
label_0x0fc048: ;
label_0x0fc0ac: ;
    return (DYVal)DYVal();
}

// [0x0fc0d4..0x0fc144]
DYVal hook_or_fn_0x0fc0d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x0fc148(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x0fc0fc;
    goto label_0x0fc134;

label_0x0fc0fc: ;
    r2 = [(id)arg0 pathExtension];
    r3 = [(id)r2 lowercaseString];
    r4 = [(id)r3 isEqualToString:@"zip"];
    return r4;

label_0x0fc134: ;
    return (DYVal)DYVal();
}

// [0x0fc144..0x0fc148]
DYVal hook_or_fn_0x0fc144(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, v8[0x10], arg3);
}

// [0x0fc148..0x0fc198]
DYVal hook_or_fn_0x0fc148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 pathExtension];
    r2 = [(id)r1 lowercaseString];
    r3 = [(id)r2 isEqualToString:@"naiwacard"];
    return r3;
}

// [0x0fc198..0x0fc2f0] // Refs: NSMutableArray
DYVal hook_or_fn_0x0fc198(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x10, local_0x40, local_0x88, local_0x90;
    DYVal stack_chk_guard, v8;
    r1 = [NSMutableArray array];
    r2 = [arg0[0x20] countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (!r2) goto label_0x0fc270;

label_0x0fc1f8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0fc208;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);

label_0x0fc208: ;
    r4 = [v8[0] objectForKeyedSubscript:@"data"];
    r5 = [v8[0] objectForKeyedSubscript:@"name"];
    r6 = [arg0[0x28] processRawArchiveData:r4 fileName:r5 importedIds:r1 failedCount:&local_0x88];
    if ((0 + 1) < r2) goto label_0x0fc1fc;
    r7 = [arg0[0x20] countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (r7) goto label_0x0fc1f8;
    r8 = [arg0[0x28] finalizeImportWithIds:r1 failedCount:0];
    if (!arg0[0x30]) goto label_0x0fc2d4;
    r9 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x10, r1, 0);
    if ((*stack_chk_guard) != &hook_or_fn_0x0fc2f0) goto label_0x0fc2ec;
    return r1;

label_0x0fc2ec: ;

label_0x0fc1fc: ;
label_0x0fc270: ;
label_0x0fc2d4: ;
    return (DYVal)DYVal();
}

// [0x0fc2f0..0x0fc2f4]
DYVal hook_or_fn_0x0fc2f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, v8[0x10], arg3);
}

// [0x0fc2f4..0x0fc39c] // Refs: NSDictionary, NSNotificationCenter
DYVal hook_or_fn_0x0fc2f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 postNotificationName:@"TKKSExternalCardsDidChangeNotification" object:arg0[0x20]];
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r5 = [(id)r3 postNotificationName:@"TKKSUnifiedCardsDidChangeNotification" object:0 userInfo:r4];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0fc398;
    return r3;

label_0x0fc398: ;
    return (DYVal)DYVal();
}

// [0x0fc39c..0x0fc7e8] // Refs: NSCharacterSet, NSDictionary, NSJSONSerialization, NSNumber
DYVal hook_or_fn_0x0fc39c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x0fc578;
    r2 = [[NSString alloc] initWithData:arg0 encoding:4];
    if (!r2) goto label_0x0fc578;
    r3 = [NSJSONSerialization JSONObjectWithData:arg0 options:0 error:0];
    r4 = [NSDictionary class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, arg0, 0);
    if (!(r5 & 1)) goto label_0x0fc590;
    r6 = [(id)r3 objectForKeyedSubscript:@"format"];
    r7 = [(id)r6 isEqual:@"naiwacard"];
    if (!(r7 & 1)) goto label_0x0fc58c;
    r8 = [(id)r3 objectForKeyedSubscript:@"formatVersion"];
    r9 = [(id)r8 isEqual:@(9007199261256542)];
    if (!r9) goto label_0x0fc588;
    r10 = [(id)r3 objectForKeyedSubscript:@"formatVersion"];
    r11 = DY_SDK_CALL(CFGetTypeID, r10, r4, @"formatVersion", 0);
    r12 = DY_SDK_CALL(CFBooleanGetTypeID, r11, r4, @"formatVersion", 0);
    if (r11 == r12) goto label_0x0fc584;
    r13 = [(id)r3 objectForKeyedSubscript:@"renderer"];
    r14 = [(id)r13 isEqual:@"html"];
    if (!r14) goto label_0x0fc580;
    r15 = [(id)r3 objectForKeyedSubscript:@"entry"];
    r16 = [(id)r15 isEqual:@"index.html"];
    if (!r16) goto label_0x0fc590;
    r17 = [(id)r3 objectForKeyedSubscript:@"id"];
    r18 = [(id)r3 objectForKeyedSubscript:@"name"];
    r19 = [NSString class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r19, @"name", 0);
    if (!(r20 & 1)) goto label_0x0fc568;
    r21 = [(id)r17 length];
    if (!r21) goto label_0x0fc568;
    r22 = [(id)r17 length];
    if (r22 hi 64) goto label_0x0fc568;
    r23 = [(id)r17 hasPrefix:@"builtin_"];
    if (!(r23 & 1)) goto label_0x0fc5b0;

label_0x0fc568: ;
    goto label_0x0fc594;

label_0x0fc578: ;
    goto label_0x0fc598;

label_0x0fc590: ;
    if ((*stack_chk_guard) != v8) goto label_0x0fc7e4;
    return 0;

label_0x0fc5b0: ;
    r24 = [NSCharacterSet characterSetWithCharactersInString:@"abcdefghijklmnopqrstuvwxyz0123456789_-"];
    r25 = [(id)r24 invertedSet];
    r26 = [(id)r17 rangeOfCharacterFromSet:r25];
    if (r26 != 9223372036854775807) goto label_0x0fc7c4;
    r27 = [NSString class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r27, r25);
    if (!(r28 & 1)) goto label_0x0fc7c4;
    r29 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r30 = [(id)r18 stringByTrimmingCharactersInSet:r29];
    r31 = [(id)r30 length];
    if (!r31) goto label_0x0fc7c4;
    r32 = [@[@"liquidGlass", @"gyro", @"musicReactive", @"interactiveCanvas"] countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r32) goto label_0x0fc6e0;

label_0x0fc654: ;

label_0x0fc658: ;
    if ((*v8) == (*9223372036854775807)) goto label_0x0fc670;
    r33 = DY_SDK_CALL(objc_enumerationMutation, @[@"liquidGlass", @"gyro", @"musicReactive", @"interactiveCanvas"]);

label_0x0fc670: ;
    r34 = [(id)r3 objectForKeyedSubscript:v8[0]];
    if (!r34) goto label_0x0fc6c0;
    r35 = [(id)r3 objectForKeyedSubscript:v8[0]];
    r36 = DY_SDK_CALL(CFGetTypeID, r35, v8[0]);
    r37 = DY_SDK_CALL(CFBooleanGetTypeID, r36, v8[0]);
    if (r36 != r37) goto label_0x0fc7d8;
    if ((0 + 1) < r32) goto label_0x0fc658;
    r38 = [@[@"liquidGlass", @"gyro", @"musicReactive", @"interactiveCanvas"] countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r38) goto label_0x0fc654;
    r39 = [@[@"height", @"cornerRadius"] countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r39) goto label_0x0fc7b8;

label_0x0fc700: ;

label_0x0fc704: ;
    if ((*v8) == (*v8)) goto label_0x0fc71c;
    r40 = DY_SDK_CALL(objc_enumerationMutation, @[@"height", @"cornerRadius"]);

label_0x0fc71c: ;
    r41 = [(id)r3 objectForKeyedSubscript:v8[0]];
    if (!r41) goto label_0x0fc798;
    r42 = [(id)r3 objectForKeyedSubscript:v8[0]];
    r43 = [NSNumber class];
    r44 = DY_SDK_CALL(objc_opt_isKindOfClass, r42, r43, v8[0]);
    if (!(r44 & 1)) goto label_0x0fc7d0;
    r45 = [(id)r3 objectForKeyedSubscript:v8[0]];
    r46 = DY_SDK_CALL(CFGetTypeID, r45, r43, v8[0]);
    r47 = DY_SDK_CALL(CFBooleanGetTypeID, r46, r43, v8[0]);
    if (r46 == r47) goto label_0x0fc7d8;
    if ((0 + 1) < r39) goto label_0x0fc704;
    r48 = [@[@"height", @"cornerRadius"] countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r48) goto label_0x0fc700;
    goto label_0x0fc7dc;

label_0x0fc7c4: ;
    goto label_0x0fc56c;

label_0x0fc7d8: ;

label_0x0fc7dc: ;
    goto label_0x0fc7c8;

label_0x0fc7e4: ;

label_0x0fc56c: ;
label_0x0fc580: ;
label_0x0fc584: ;
label_0x0fc588: ;
label_0x0fc58c: ;
label_0x0fc594: ;
label_0x0fc598: ;
label_0x0fc6c0: ;
label_0x0fc6e0: ;
label_0x0fc798: ;
label_0x0fc7b8: ;
label_0x0fc7c8: ;
label_0x0fc7d0: ;
    return (DYVal)DYVal();
}

// [0x0fc7e8..0x0fc820] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x0fc7e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 postNotificationName:@"TKKSExternalCardsDidChangeNotification" object:arg0[0x20]];
    return r1;
}

#pragma mark - @implementation TKKSCardRepository

@implementation TKKSCardRepository

// [0x0f932c..0x0f93bc]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [super init];
    if (!r1) goto label_0x0f93b0;
    r2 = DY_SDK_CALL(dispatch_queue_create, "com.tukikingskin.cards.repo.io", 0);
    *(r1 + 0x10) = r2;
    r3 = [NSMutableArray array];
    *(r1 + 0x18) = r3;
    r4 = [NSMutableDictionary dictionary];
    *(r1 + 0x20) = r4;
    *(r1 + 0x8) = -1;
    *(r1 + 0x38) = (*UIBackgroundTaskInvalid);
    r5 = [(id)r1 ensureDirectoriesExist];
    r6 = [(id)r1 reloadCatalogFromDisk];

label_0x0f93b0: ;
    return r1;
}

// [0x0f93bc..0x0f9440]
- (id)assetsRootDirectory {
    DYVal r1, r2, r3, r4;
    r1 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 9, 1, 1);
    r2 = [(id)r1 firstObject];
    if (!r2) goto label_0x0f9400;
    goto label_0x0f9410;

label_0x0f9400: ;
    r3 = DY_SDK_CALL(NSTemporaryDirectory);
    r4 = [(id)r3 stringByAppendingPathComponent:@"TukiKingskinAssets"];
    return r4;

label_0x0f9410: ;
    return (id)DYVal();
}

// [0x0f9440..0x0f9480]
- (id)cardsRootDirectory {
    DYVal r1, r2;
    r1 = [self assetsRootDirectory];
    r2 = [(id)r1 stringByAppendingPathComponent:@"NaiwaCards"];
    return r2;
}

// [0x0f9480..0x0f94c0]
- (id)importDropDirectory {
    DYVal r1, r2;
    r1 = [self assetsRootDirectory];
    r2 = [(id)r1 stringByAppendingPathComponent:@"Import"];
    return r2;
}

// [0x0f94c0..0x0f9528]
- (void)ensureDirectoriesExist {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSFileManager defaultManager];
    r2 = [self cardsRootDirectory];
    r3 = [(id)r1 createDirectoryAtPath:r2 withIntermediateDirectories:1 attributes:0 error:0];
    r4 = [self importDropDirectory];
    r5 = [(id)r1 createDirectoryAtPath:r4 withIntermediateDirectories:1 attributes:0 error:0];
    return;
}

// [0x0f9528..0x0f9a0c]
- (id)parseMetaInDirectory:(id)parseMetaInDirectory fallbackId:(id)fallbackId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0xf;
    DYVal v2;
    r1 = [NSFileManager defaultManager];
    r2 = [parseMetaInDirectory stringByAppendingPathComponent:@"card.json"];
    r3 = [NSData dataWithContentsOfFile:r2];
    r4 = hook_or_fn_0x0fc39c(r3, r2, fallbackId);
    if (!r4) goto label_0x0f96c4;
    r5 = [(id)r4 objectForKeyedSubscript:@"id"];
    r6 = [(id)r5 isEqual:fallbackId];
    if (!r6) goto label_0x0f96c4;
    r7 = [(id)r4 objectForKeyedSubscript:@"entry"];
    r8 = [parseMetaInDirectory stringByAppendingPathComponent:r7];
    r9 = [(id)r1 fileExistsAtPath:r8 isDirectory:&local_0xf];
    if (!r9) goto label_0x0f99ec;
    if ((0 & 1)) goto label_0x0f99ec;
    r10 = [[TKKSExternalCardMeta alloc] init];
    r11 = [(id)r4 objectForKeyedSubscript:@"id"];
    r12 = [(id)r10 setCardId:r11];
    r13 = [(id)r4 objectForKeyedSubscript:@"name"];
    r14 = [(id)r10 setName:r13];
    r15 = [(id)r4 objectForKeyedSubscript:@"description"];
    r16 = [NSString class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, @"description", &local_0xf);
    if (!(r17 & 1)) goto label_0x0f96cc;
    r18 = [(id)r4 objectForKeyedSubscript:@"description"];
    goto label_0x0f96d4;

label_0x0f96c4: ;
    goto label_0x0f99f0;

label_0x0f96cc: ;
    r19 = [0 setSummary:@"外置 .naiwacard 互动卡片"];
    if (!(r17 & 1)) goto label_0x0f96e4;
    r20 = [(id)r4 objectForKeyedSubscript:@"category"];
    r21 = [NSString class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, @"category");
    if (!(r22 & 1)) goto label_0x0f9730;
    r23 = [(id)r4 objectForKeyedSubscript:@"category"];
    goto label_0x0f9738;

label_0x0f9730: ;
    r24 = [0 setCategory:@"external"];
    if (!(r22 & 1)) goto label_0x0f9748;
    r25 = [(id)r4 objectForKeyedSubscript:@"author"];
    r26 = [NSString class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r26, @"author");
    if (!(r27 & 1)) goto label_0x0f9794;
    r28 = [(id)r4 objectForKeyedSubscript:@"author"];
    goto label_0x0f979c;

label_0x0f9794: ;
    r29 = [0 setAuthor:@""];
    if (!(r27 & 1)) goto label_0x0f97ac;
    r30 = [(id)r4 objectForKeyedSubscript:@"version"];
    r31 = [NSString class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r30, r31, @"version");
    if (!(r32 & 1)) goto label_0x0f97f8;
    r33 = [(id)r4 objectForKeyedSubscript:@"version"];
    goto label_0x0f9800;

label_0x0f97f8: ;
    r34 = [0 setVersion:@"1.0"];
    if (!(r32 & 1)) goto label_0x0f9810;
    r35 = [0 setEntryFile:r7];
    r36 = [0 setDirectoryPath:parseMetaInDirectory];
    r37 = [(id)r4 objectForKeyedSubscript:@"height"];
    r38 = DY_SDK_CALL(objc_opt_respondsToSelector, r37, @selector(doubleValue), @"height");
    if (!(r38 & 1)) goto label_0x0f9874;
    r39 = [(id)r4 objectForKeyedSubscript:@"height"];
    r40 = [(id)r39 doubleValue];
    goto label_0x0f987c;

label_0x0f9874: ;
    r41 = [0 setDefaultHeight:v2];
    r42 = [(id)r4 objectForKeyedSubscript:@"cornerRadius"];
    r43 = DY_SDK_CALL(objc_opt_respondsToSelector, r42, @selector(doubleValue), @"cornerRadius");
    if (!(r43 & 1)) goto label_0x0f98f8;
    r44 = [(id)r4 objectForKeyedSubscript:@"cornerRadius"];
    r45 = [(id)r44 doubleValue];
    r46 = [0 setCornerRadius:36];
    r47 = [(id)r4 objectForKeyedSubscript:@"liquidGlass"];
    if (!r47) goto label_0x0f995c;
    r48 = [(id)r4 objectForKeyedSubscript:@"liquidGlass"];
    r49 = [(id)r48 boolValue];
    goto label_0x0f9960;

label_0x0f995c: ;

label_0x0f9960: ;
    r50 = [0 setGlassMode:v2];
    if (!r47) goto label_0x0f9970;
    r51 = [(id)r4 objectForKeyedSubscript:@"gyro"];
    r52 = [(id)r51 boolValue];
    r53 = [0 setGyro:r52];
    r54 = [(id)r4 objectForKeyedSubscript:@"musicReactive"];
    r55 = [(id)r54 boolValue];
    r56 = [0 setMusicReactive:r55];
    r57 = [(id)r4 objectForKeyedSubscript:@"interactiveCanvas"];
    r58 = [(id)r57 boolValue];
    r59 = [0 setInteractiveCanvas:r58];
    return 0;

label_0x0f96d4: ;
label_0x0f96e4: ;
label_0x0f9738: ;
label_0x0f9748: ;
label_0x0f979c: ;
label_0x0f97ac: ;
label_0x0f9800: ;
label_0x0f9810: ;
label_0x0f987c: ;
label_0x0f98f8: ;
label_0x0f9970: ;
label_0x0f99ec: ;
label_0x0f99f0: ;
    return (id)DYVal();
}

// [0x0f9a0c..0x0f9bf0]
- (void)reloadCatalogFromDisk {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x2f, local_0x30, local_0x70;
    DYVal stack_chk_guard, v8;
    r1 = [self ensureDirectoriesExist];
    r2 = [NSFileManager defaultManager];
    r3 = [self cardsRootDirectory];
    r4 = [(id)r2 contentsOfDirectoryAtPath:r3 error:0];
    r5 = [NSMutableArray array];
    r6 = [NSMutableDictionary dictionary];
    r7 = [((r4 == 0) ? NSArray0__struct : r4) sortedArrayUsingSelector:@selector(localizedStandardCompare:)];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r8) goto label_0x0f9b90;

label_0x0f9ad0: ;
    if ((*v8) == @selector(liveBadgeGrad)) goto label_0x0f9ae0;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x0f9ae0: ;
    r10 = [v8[0] hasPrefix:@"."];
    if ((r10 & 1)) goto label_0x0f9b7c;
    r11 = [(id)r3 stringByAppendingPathComponent:v8[0]];
    r12 = [(id)r2 fileExistsAtPath:r11 isDirectory:&local_0x2f];
    if (!r12) goto label_0x0f9b78;
    if (!(0 & 1)) goto label_0x0f9b78;
    r13 = [self parseMetaInDirectory:r11 fallbackId:v8[0]];
    if (!r13) goto label_0x0f9b74;
    r14 = [(id)r13 setCardId:v8[0]];
    r15 = [(id)r5 addObject:r13];
    r16 = [(id)r13 cardId];
    r17 = [(id)r16 setObject:r13 forKeyedSubscript:r16];
    if ((0 + 1) < r8) goto label_0x0f9ad4;
    r18 = [(id)r7 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r18) goto label_0x0f9ad0;
    r19 = DY_SDK_CALL(objc_sync_enter, self, &local_0x30, &local_0x70);
    *(self + 0x18) = r5;
    *(self + 0x20) = 0;
    r20 = DY_SDK_CALL(objc_sync_exit, self, &local_0x30, &local_0x70);
    if ((*stack_chk_guard) != 0) goto label_0x0f9bec;
    return;

label_0x0f9bec: ;

label_0x0f9ad4: ;
label_0x0f9b74: ;
label_0x0f9b78: ;
label_0x0f9b7c: ;
label_0x0f9b90: ;
    return;
}

// [0x0f9bf0..0x0f9c28]
- (id)allExternalCards {
    DYVal r1, r2, r3, r4, r5;
    r1 = DY_SDK_CALL(objc_sync_enter, self);
    r2 = [self[0x18] copy];
    r3 = DY_SDK_CALL(objc_sync_exit, self);
    return r2;
    r4 = DY_SDK_CALL(objc_sync_exit, self);
    r5 = __Unwind_Resume(r2);
    return (id)DYVal();
}

// [0x0f9c28..0x0f9c8c]
- (id)metaForCardId:(id)metaForCardId {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = metaForCardId.length;
    if (!r1) goto label_0x0f9c70;
    r2 = DY_SDK_CALL(objc_sync_enter, self, metaForCardId);
    r3 = [self[0x20] objectForKeyedSubscript:metaForCardId];
    r4 = DY_SDK_CALL(objc_sync_exit, self, metaForCardId);
    goto label_0x0f9c74;

label_0x0f9c70: ;
    return 0;
    r5 = DY_SDK_CALL(objc_sync_exit, self);
    r6 = __Unwind_Resume(0);

label_0x0f9c74: ;
    return (id)DYVal();
}

// [0x0f9c8c..0x0f9d20]
- (id)entryHTMLURLForCardId:(id)entryHTMLURLForCardId {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self metaForCardId:entryHTMLURLForCardId];
    if (!r1) goto label_0x0f9d0c;
    r2 = [(id)r1 directoryPath];
    r3 = [(id)r1 entryFile];
    r4 = [(id)r2 stringByAppendingPathComponent:r3];
    r5 = [NSURL fileURLWithPath:r4];
    goto label_0x0f9d10;

label_0x0f9d0c: ;
    return 0;

label_0x0f9d10: ;
    return (id)DYVal();
}

// [0x0f9d20..0x0f9de4]
- (BOOL)deleteExternalCardId:(id)deleteExternalCardId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = [self metaForCardId:deleteExternalCardId];
    if (!r1) goto label_0x0f9dc8;
    r2 = [NSFileManager defaultManager];
    r3 = [(id)r1 directoryPath];
    r4 = [(id)r2 removeItemAtPath:r3 error:0];
    r5 = [self reloadCatalogFromDisk];
    r6 = [TKKSUnifiedCardStore shared];
    r7 = [(id)r6 removeAllInstancesOfCardId:deleteExternalCardId];
    r8 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, deleteExternalCardId, 0);

label_0x0f9dc8: ;
    return (r1 != 0);
}

// [0x0f9de4..0x0fa09c]
- (BOOL)installNaiwaEntries:(id)installNaiwaEntries cardId:(id)cardId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v0, v8, w1;
    r1 = [NSFileManager defaultManager];
    r2 = [self cardsRootDirectory];
    r3 = [NSURL fileURLWithPath:r2 isDirectory:1];
    r4 = [(id)r3 URLByAppendingPathComponent:cardId isDirectory:1];
    r5 = [NSUUID UUID];
    r6 = [(id)r5 UUIDString];
    r7 = [@".import-" stringByAppendingString:r6];
    r8 = [(id)r3 URLByAppendingPathComponent:r7 isDirectory:1];
    r9 = [(id)r1 createDirectoryAtURL:r8 withIntermediateDirectories:0 attributes:0 error:0];
    if (!r9) goto label_0x0fa010;
    r10 = [installNaiwaEntries countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r10) goto label_0x0f9f80;

label_0x0f9ef4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f9f04;
    r11 = DY_SDK_CALL(objc_enumerationMutation, installNaiwaEntries);

label_0x0f9f04: ;
    r12 = [(id)r8 URLByAppendingPathComponent:v8[0] isDirectory:0];
    r13 = [(id)r12 URLByDeletingLastPathComponent];
    r14 = [(id)r1 createDirectoryAtURL:r13 withIntermediateDirectories:1 attributes:0 error:0];
    if (!r14) goto label_0x0f9fc4;
    r15 = [installNaiwaEntries objectForKeyedSubscript:v8[0]];
    r16 = [(id)r15 writeToURL:r12 options:1 error:0];
    if (!(r16 & 1)) goto label_0x0f9fcc;
    if ((0 + 1) < r10) goto label_0x0f9ef8;
    r17 = [installNaiwaEntries countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r17) goto label_0x0f9ef4;
    r18 = [(id)r4 path];
    r19 = [(id)r1 fileExistsAtPath:r18];
    if (!r19) goto label_0x0f9fd8;
    r20 = [(id)r1 replaceItemAtURL:r4 withItemAtURL:r8 backupItemName:0 options:0 resultingItemURL:0 error:0];
    goto label_0x0f9fe8;
    goto label_0x0f9ff8;
    r21 = [(id)r1 moveItemAtURL:r8 toURL:r4 error:0];

label_0x0f9fe8: ;
    if (!(v0 & 1)) goto label_0x0f9ff8;
    goto label_0x0fa00c;

label_0x0f9ff8: ;
    r22 = [(id)r1 removeItemAtURL:r8 error:0];
    if (0) goto label_0x0fa044;

label_0x0fa00c: ;
    if ((*stack_chk_guard) != v8) goto label_0x0fa040;
    return r17;

label_0x0fa040: ;

label_0x0fa044: ;
    r23 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x0fa084;
    goto label_0x0fa060;
    if (!(0 & 1)) goto label_0x0fa080;

label_0x0fa060: ;
    r24 = DY_SDK_CALL(objc_end_catch);
    goto label_0x0fa080;
    if (!w1) goto label_0x0fa07c;
    r25 = DY_SDK_CALL(objc_terminate, r24);
    goto label_0x0fa084;
    goto label_0x0fa084;
    goto label_0x0fa084;

label_0x0fa07c: ;
    r26 = __Unwind_Resume(v0);

label_0x0fa084: ;
    if (!w1) goto label_0x0fa080;
    r27 = DY_SDK_CALL(objc_begin_catch, v0);
    goto label_0x0f9ffc;

label_0x0f9ef8: ;
label_0x0f9f80: ;
label_0x0f9fc4: ;
label_0x0f9fcc: ;
label_0x0f9fd8: ;
label_0x0f9ffc: ;
label_0x0fa010: ;
label_0x0fa080: ;
    return (BOOL)DYVal();
}

// [0x0fa09c..0x0fa9f8]
- (void)processRawArchiveData:(id)processRawArchiveData fileName:(id)fileName importedIds:(id)importedIds failedCount:(NSUInteger *)failedCount {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, tmp63;
    DYVal local_0x120, local_0x190, local_0x210, local_0x290, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v30, v8, v9, w10, w9;
    r1 = (chkstk_darwin)(self, v30, processRawArchiveData, fileName);
    r2 = hook_or_fn_0x0fc0d4(fileName, v30, processRawArchiveData, fileName);
    if (!(r2 & 1)) goto label_0x0fa1dc;
    r3 = processRawArchiveData.length;
    if (r3 < 22) goto label_0x0fa118;
    r4 = processRawArchiveData.length;
    if (r4 ls 0x4000000) goto label_0x0fa324;

label_0x0fa118: ;
    r5 = [0 count];
    if (!r5) goto label_0x0fa1e4;
    r6 = hook_or_fn_0x0fc148(fileName);
    if (!(r6 & 1)) goto label_0x0fa1ec;
    r7 = [0 objectForKeyedSubscript:@"card.json"];
    r8 = hook_or_fn_0x0fc39c(r7, @"card.json");
    r9 = [(id)r8 objectForKeyedSubscript:@"id"];
    r10 = [0 objectForKeyedSubscript:@"index.html"];
    if (!r9) goto label_0x0fa310;
    r11 = [importedIds containsObject:r9];
    if ((r11 & 1)) goto label_0x0fa310;
    r12 = [(id)r10 length];
    if (!r12) goto label_0x0fa310;
    r13 = [[NSString alloc] initWithData:r10 encoding:4];
    if (!r13) goto label_0x0fa310;
    r14 = [(id)r1 installNaiwaEntries:0 cardId:r9];
    if (!r14) goto label_0x0fa310;
    r15 = [importedIds addObject:r9];
    goto label_0x0fa314;
    *failedCount = ((*failedCount) + 1);
    goto label_0x0fa380;
    *failedCount = ((*failedCount) + 1);
    goto label_0x0fa37c;
    r16 = [0 countByEnumeratingWithState:&local_0xe0 objects:&local_0x210 count:16];
    if (!r16) goto label_0x0fa248;

label_0x0fa20c: ;
    if ((*v8) == (*((*failedCount) + 1))) goto label_0x0fa21c;
    r17 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x0fa21c: ;
    r18 = hook_or_fn_0x0fc148(v8[0]);
    if (!(r18 & 1)) goto label_0x0fa370;
    if ((0 + 1) < r16) goto label_0x0fa210;
    r19 = [0 countByEnumeratingWithState:&local_0xe0 objects:&local_0x210 count:16];
    if (r19) goto label_0x0fa20c;

label_0x0fa248: ;
    r20 = [0 allKeys];
    r21 = [(id)r20 sortedArrayUsingSelector:@selector(localizedStandardCompare:)];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0xa0 objects:&local_0x190 count:16];
    if (!r22) goto label_0x0fa304;

label_0x0fa298: ;
    if ((*v8) == @selector(liveBadgeGrad)) goto label_0x0fa2a8;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x0fa2a8: ;
    r24 = [0 objectForKeyedSubscript:v8[0]];
    r25 = [(id)r1 processRawArchiveData:r24 fileName:v8[0] importedIds:importedIds failedCount:failedCount];
    if ((0 + 1) < r22) goto label_0x0fa29c;
    r26 = [(id)r21 countByEnumeratingWithState:&local_0xa0 objects:&local_0x190 count:16];
    if (r26) goto label_0x0fa298;
    goto label_0x0fa37c;
    *failedCount = ((*failedCount) + 1);
    goto label_0x0fa378;
    r27 = [(0 + 1) bytes];
    r28 = [(0 + 1) length];

label_0x0fa354: ;
    if (v8 < v9) goto label_0x0fa118;
    if (r27[v8] == w10) goto label_0x0fa3a4;
    goto label_0x0fa354;
    *failedCount = ((*failedCount) + 1);

label_0x0fa378: ;
    if ((*stack_chk_guard) != v8) goto label_0x0fa9f4;
    return;

label_0x0fa3a4: ;
    if (((v8 >> 63) & 1)) goto label_0x0fa118;
    if (((r27 + v8)[0xa] - 0x7d1) < -0x7d0) goto label_0x0fa118;
    if (((r27 + v8) + r24) hi v8) goto label_0x0fa118;
    r29 = [NSMutableSet set];
    r30 = [NSMutableDictionary dictionary];

label_0x0fa420: ;
    if ((r24 + 0x2e) >= ((r27 + v8) + r24)) goto label_0x0fa978;
    if ((*(r27 + r24)) != 0x2014b50) goto label_0x0fa978;
    if (((r27 + r24)[0x8] & 1)) goto label_0x0fa998;
    if ((((r27 + r24)[0x1c] + (r24 + 0x2e)) + ((r27 + r24)[0x1e] + (r27 + r24)[0x20])) hi r28) goto label_0x0fa978;
    r31 = [NSData dataWithBytes:((r27 + r24) + 0x2e) length:(r27 + r24)[0x1c]];
    r32 = [[@selector(liveBadgeGrad)[0xb88] alloc] initWithData:r31 encoding:4];
    if (r32) goto label_0x0fa4f0;
    r33 = DY_SDK_CALL(CFStringConvertEncodingToNSStringEncoding, 0x632, r31, 4);
    r34 = [[@selector(liveBadgeGrad)[0xb88] alloc] initWithData:r31 encoding:r33];
    r35 = [(id)r34 length];
    if (!r35) goto label_0x0fa990;
    r36 = [(id)r34 hasSuffix:@"/"];
    if ((r36 & 1)) goto label_0x0fa898;
    r37 = [(id)r34 hasPrefix:@"__MACOSX/"];
    if ((r37 & 1)) goto label_0x0fa898;
    r38 = [(id)r34 lastPathComponent];
    r39 = [(id)r38 isEqualToString:@".DS_Store"];
    if (!(r39 & 1)) goto label_0x0fa558;
    goto label_0x0fa898;
    r40 = [(id)r34 length];
    if (!r40) goto label_0x0fa5f0;
    r41 = [(id)r34 stringByReplacingOccurrencesOfString:@"\\" withString:@"/"];
    r42 = [(id)r41 hasPrefix:@"/"];
    if (!r42) goto label_0x0fa5bc;
    r43 = [(id)r41 substringFromIndex:1];
    goto label_0x0fa594;

label_0x0fa5bc: ;
    r44 = [(id)r43 containsString:@"__MACOSX/"];
    if ((r44 & 1)) goto label_0x0fa5e4;
    r45 = [(id)r43 hasPrefix:@"__MACOSX"];
    if (!(r45 & 1)) goto label_0x0fa5fc;

label_0x0fa5e4: ;
    goto label_0x0fa708;

label_0x0fa5f0: ;
    goto label_0x0fa710;
    r46 = [(id)r43 componentsSeparatedByString:@"/"];
    r47 = [NSMutableArray array];
    r48 = [(id)r46 countByEnumeratingWithState:&local_0x120 objects:&local_0x290 count:16];
    if (!r48) goto label_0x0fa6c0;

label_0x0fa64c: ;

label_0x0fa650: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0fa660;
    r49 = DY_SDK_CALL(objc_enumerationMutation, r46);

label_0x0fa660: ;
    r50 = [v8[0] length];
    if (!r50) goto label_0x0fa6a0;
    r51 = [v8[0] isEqualToString:@"."];
    if ((r51 & 1)) goto label_0x0fa6a0;
    r52 = [v8[0] isEqualToString:@".."];
    if ((r52 & 1)) goto label_0x0fa6f0;
    r53 = [(id)r47 addObject:v8[0]];
    if ((0 + 1) < r48) goto label_0x0fa650;
    r54 = [(id)r46 countByEnumeratingWithState:&local_0x120 objects:&local_0x290 count:16];
    if (r54) goto label_0x0fa64c;
    r55 = [(id)r47 count];
    if (!r55) goto label_0x0fa6f4;
    r56 = [(id)r47 componentsJoinedByString:@"/"];
    goto label_0x0fa6f8;

label_0x0fa6f4: ;

label_0x0fa6f8: ;
    r57 = [0 precomposedStringWithCanonicalMapping];
    r58 = [(id)r57 lowercaseString];
    r59 = [0 length];
    if (!r59) goto label_0x0fa9a4;
    r60 = [0 isEqualToString:r34];
    if (!r60) goto label_0x0fa9a4;
    r61 = [(id)r29 containsObject:r58];
    if ((r61 & 1)) goto label_0x0fa9a4;
    if ((r27 + r24)[0x18] hi 0x1800000) goto label_0x0fa9a4;
    r62 = [(id)r29 addObject:r58];
    if (((r27 + r24)[0x18] + 0x1e) hi r28) goto label_0x0fa9a4;
    if ((*(r27 + (r27 + r24)[0x18])) != 0x4034b50) goto label_0x0fa9a4;
    tmp63 = (((r27 + (r27 + r24)[0x18])[0x1a] + ((r27 + r24)[0x18] + 0x1e)) + (r27 + (r27 + r24)[0x18])[0x1c]);
    if ((tmp63 + (r27 + r24)[0x14]) hi (r27 + (r27 + r24)[0x18])[0x1c]) goto label_0x0fa9a4;
    if ((r27 + r24)[0xa] == 8) goto label_0x0fa810;
    if ((r27 + r24)[0xa]) goto label_0x0fa9c8;
    r64 = [NSData dataWithBytes:(r27 + tmp63) length:(r27 + r24)[0x14]];
    goto label_0x0fa830;
    r65 = DY_SDK_CALL(inflateInit2_, &local_0x120, -15, "1.2.12", 112);
    if (!r65) goto label_0x0fa8ac;

label_0x0fa830: ;
    if (!0) goto label_0x0fa9d0;
    r66 = [0 length];
    if (r66 != (r27 + r24)[0x18]) goto label_0x0fa9d0;
    r67 = [0 bytes];
    r68 = [0 length];
    r69 = DY_SDK_CALL(crc32, 0, r67, r68);
    if (r69 != (r27 + r24)[0x10]) goto label_0x0fa9d0;
    r70 = [(id)r69 setObject:0 forKeyedSubscript:r67];

label_0x0fa898: ;
    goto label_0x0fa420;

label_0x0fa8ac: ;
    r71 = [NSMutableData dataWithCapacity:(((w9 - 1) == 0) ? v9 : 0x8000)];

label_0x0fa8f0: ;
    if (0) goto label_0x0fa950;
    r72 = DY_SDK_CALL(inflate, &local_0x120, 0);
    if (0x4000 == 0x4000) goto label_0x0fa92c;
    r73 = [(id)r71 appendBytes:&local_0x290 length:(0x4000 - 0x4000)];
    r74 = [(id)r71 length];
    if (r74 < 0x1800001) goto label_0x0fa8f0;
    r75 = DY_SDK_CALL(inflateEnd, &local_0x120, 0, &local_0x290, (0x4000 - 0x4000));
    goto label_0x0fa964;

label_0x0fa950: ;
    r76 = DY_SDK_CALL(inflateEnd, &local_0x120);

label_0x0fa964: ;
    if (!((0 == 1) ? r71 : 0)) goto label_0x0fa9d0;
    goto label_0x0fa838;

label_0x0fa978: ;
    goto label_0x0fa9bc;

label_0x0fa998: ;

label_0x0fa99c: ;
    goto label_0x0fa9bc;
    goto label_0x0fa11c;

label_0x0fa9c8: ;

label_0x0fa9d0: ;
    goto label_0x0fa99c;

label_0x0fa9f4: ;

label_0x0fa11c: ;
label_0x0fa1dc: ;
label_0x0fa1e4: ;
label_0x0fa1ec: ;
label_0x0fa210: ;
label_0x0fa29c: ;
label_0x0fa304: ;
label_0x0fa310: ;
label_0x0fa314: ;
label_0x0fa324: ;
label_0x0fa370: ;
label_0x0fa37c: ;
label_0x0fa380: ;
label_0x0fa4f0: ;
label_0x0fa558: ;
label_0x0fa594: ;
label_0x0fa5fc: ;
label_0x0fa6a0: ;
label_0x0fa6c0: ;
label_0x0fa6f0: ;
label_0x0fa708: ;
label_0x0fa710: ;
label_0x0fa810: ;
label_0x0fa838: ;
label_0x0fa92c: ;
label_0x0fa990: ;
label_0x0fa9a4: ;
label_0x0fa9bc: ;
    return;
}

// [0x0fa9f8..0x0fac6c]
- (id)finalizeImportWithIds:(id)ids failedCount:(NSUInteger)failedCount {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r22, r23, r24, r25, r26, r27, r28, r29, tmp21;
    DYVal local_0x30, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v2, v8;
    r1 = [NSMutableOrderedSet orderedSetWithArray:ids];
    r2 = [(id)r1 array];
    r3 = [self reloadCatalogFromDisk];
    r4 = [(id)r2 count];
    if (!r4) goto label_0x0fab10;
    r5 = [(id)r2 count];
    if (r5 hi 5) goto label_0x0fab10;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (!r6) goto label_0x0fab18;

label_0x0faa84: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x0faa94;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x0faa94: ;
    r8 = [TKKSUnifiedCardStore shared];
    r9 = [(id)r8 instanceCountForCardId:v8[0]];
    if (!r9) goto label_0x0faac0;
    goto label_0x0faaf4;

label_0x0faac0: ;
    r10 = [TKKSUnifiedCardStore shared];
    r11 = [(id)r10 addInstanceOfCardId:v8[0]];
    if ((0 + 1) < r6) goto label_0x0faa88;
    r12 = [(id)r2 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (r12) goto label_0x0faa84;
    goto label_0x0fab1c;

label_0x0fab10: ;
    goto label_0x0fab28;

label_0x0fab18: ;

label_0x0fab28: ;
    r13 = [[TKKSCardImportResult alloc] init];
    r14 = [(id)r2 count];
    r15 = [(id)r13 setImportedCount:r14];
    r16 = [(id)r13 setFailedCount:failedCount];
    r17 = [(id)r13 setAutoAddedCount:0];
    r18 = [(id)r13 setImportedCardIds:r2];
    r19 = [(id)r2 count];
    if (!r19) goto label_0x0fab84;
    r20 = [(id)r2 count];
    if (!0) goto label_0x0fabac;
    goto label_0x0fabb8;

label_0x0fab84: ;
    tmp21 = ((failedCount == 0) ? @"未发现待导入文件" : @"导入失败。请选择含有效 card.json 和 index.html 的 .naiwacard，或仅含此格式的 ZIP 合集。");
    r22 = [(id)r13 setSummaryText:tmp21];
    if (failedCount) goto label_0x0fabd8;
    goto label_0x0fac1c;

label_0x0fabac: ;

label_0x0fabb8: ;
    r23 = [NSString stringWithFormat:v2];
    r24 = [(id)r13 setSummaryText:r23];
    if (!failedCount) goto label_0x0fac1c;
    r25 = [(id)r2 count];
    if (!r25) goto label_0x0fac1c;
    r26 = [(id)r13 summaryText];
    r27 = [(id)r26 stringByAppendingFormat:@" 另有 %lu 项导入失败，请检查格式及重复 ID。"];
    r28 = [(id)r13 setSummaryText:r27];
    r29 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x30, r27);
    if ((*stack_chk_guard) != &hook_or_fn_0x0fc2f4) goto label_0x0fac68;
    return r13;

label_0x0fac68: ;

label_0x0faa88: ;
label_0x0faaf4: ;
label_0x0fab1c: ;
label_0x0fabd8: ;
label_0x0fac1c: ;
    return (id)DYVal();
}

// [0x0fac6c..0x0fae20]
- (void)importFileURLs:(id)importFileURLs completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x18, local_0x50, local_0x90, local_0xa0, local_0xb0;
    DYVal stack_chk_guard, v10, v8;
    r1 = [NSMutableArray array];
    r2 = [importFileURLs countByEnumeratingWithState:&local_0x50 objects:&local_0xb0 count:16];
    if (!r2) goto label_0x0fadb4;

label_0x0faccc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0facdc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, importFileURLs);

label_0x0facdc: ;
    r4 = [v8[0] startAccessingSecurityScopedResource];
    r5 = [NSData dataWithContentsOfURL:v8[0] options:1 error:0];
    if (!r4) goto label_0x0fad14;
    r6 = [v8[0] stopAccessingSecurityScopedResource];

label_0x0fad14: ;
    r7 = [v8[0] lastPathComponent];
    if (r5) goto label_0x0fad68;
    r8 = [NSData data];

label_0x0fad68: ;
    r9 = [NSDictionary dictionaryWithObjects:&local_0xa0 forKeys:&local_0x90 count:2];
    r10 = [(id)r1 addObject:r9];
    if (r5) goto label_0x0fad94;
    if ((0 + 1) < r2) goto label_0x0facd0;
    r11 = [importFileURLs countByEnumeratingWithState:&local_0x50 objects:&local_0xb0 count:16];
    if (r11) goto label_0x0faccc;

label_0x0fadb4: ;
    r12 = DY_SDK_CALL(dispatch_async, v10[0x10], &local_0x18);
    if ((*stack_chk_guard) != &hook_or_fn_0x0fc198) goto label_0x0fae1c;
    return;

label_0x0fae1c: ;

label_0x0facd0: ;
label_0x0fad94: ;
    return;
}

// [0x0fae20..0x0fae70]
- (void)scanImportDirectoryWithCompletion:(id /* block */)completion {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, self[0x10], &local_0x0, completion);
    return;
}

// [0x0fae70..0x0faf48]
- (void)presentSystemDocumentPickerFromViewController:(id)presentSystemDocumentPickerFromViewController completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    if (!presentSystemDocumentPickerFromViewController) goto label_0x0faf34;
    r1 = [self setPendingPickerCompletion:completion];
    r2 = [UTType typeWithFilenameExtension:@"naiwacard" conformingToType:(*UTTypeData)];
    r3 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r4 = [[UIDocumentPickerViewController alloc] initForOpeningContentTypes:r3 asCopy:1];
    r5 = [(id)r4 setDelegate:self];
    r6 = [(id)r4 setAllowsMultipleSelection:1];
    r7 = [presentSystemDocumentPickerFromViewController presentViewController:r4 animated:1 completion:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0faf44;
    return;

label_0x0faf44: ;

label_0x0faf34: ;
    return;
}

// [0x0faf48..0x0faf90]
- (void)documentPicker:(id)documentPicker didPickDocumentsAtURLs:(id)didPickDocumentsAtURLs {
    DYVal r1, r2, r3;
    r1 = [self pendingPickerCompletion];
    r2 = [self setPendingPickerCompletion:0];
    r3 = [self importFileURLs:didPickDocumentsAtURLs completion:r1];
    return;
}

// [0x0faf90..0x0faf98]
- (void)documentPickerWasCancelled:(id)documentPickerWasCancelled {
    [self setPendingPickerCompletion:0];
    return;
}

// [0x0faf98..0x0fb010]
- (void)stopLocalServer {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    if (!self[0x40]) goto label_0x0fafb8;
    r1 = DY_SDK_CALL(dispatch_source_cancel, self[0x40]);
    *(self + 0x40) = 0;

label_0x0fafb8: ;
    if (((self[0x8] >> 31) & 1)) goto label_0x0fafcc;
    r2 = DY_SDK_CALL(close, self[0x8]);
    *(self + 0x8) = -1;

label_0x0fafcc: ;
    if (self[0x38] == (*UIBackgroundTaskInvalid)) goto label_0x0fb008;
    *(self + 0x38) = (*UIBackgroundTaskInvalid);
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);

label_0x0fb008: ;
    return;
}

// [0x0fb010..0x0fb750]
- (void)handleClientSocket:(int)handleClientSocket {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68;
    DYVal local_0x120, local_0x130, local_0x150, local_0x170, local_0x1f0, local_0x40, local_0x70, local_0xb0, local_0xe0;
    DYVal stack_chk_guard, v0, v1, v30, v8;
    r1 = (chkstk_darwin)(self, v30, handleClientSocket);
    r2 = [NSMutableData data];
    r3 = [@"\r\n\r\n" dataUsingEncoding:4];
    r4 = DY_SDK_CALL(setsockopt, handleClientSocket, 0xffff, 0x1006, &local_0x120);
    r5 = [(id)r2 length];
    if (20) goto label_0x0fb1dc;
    r6 = DY_SDK_CALL(recv, handleClientSocket, &local_0x1f0, 0x2000, 0);
    if (r6 < 1) goto label_0x0fb1dc;
    r7 = [(id)r2 appendBytes:&local_0x1f0 length:r6];
    r8 = [(id)r2 length];
    r9 = [(id)r2 rangeOfData:r3 options:0 range:0];
    if (r9 == 9223372036854775807) goto label_0x0fb0a8;
    r10 = [(id)r2 subdataWithRange:0];
    r11 = [[NSString alloc] initWithData:r10 encoding:4];
    r12 = [((r11 == 0) ? @"" : r11) componentsSeparatedByString:@"\r\n"];
    r13 = [(id)r12 firstObject];
    r14 = [((r13 == 0) ? @"" : r13) hasPrefix:@"GET "];
    if (!r14) goto label_0x0fb1e4;
    r15 = [@"<!doctype html><html lang='zh-CN'><head><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1,maximum-scale=1'><title>NaiwaCard 本机导入</title><style>body{margin:0;padding:24px 18px;font-family:-apple-system,BlinkMacSystemFont,sans-serif;background:linear-gradient(155deg,#0f172a,#1e1b4b);color:#f8fafc;min-height:100vh;box-sizing:border-box}.card{max-width:460px;margin:0 auto;background:rgba(255,255,255,.09);border:1px solid rgba(255,255,255,.18);border-radius:24px;padding:22px;backdrop-filter:blur(18px)}h1{font-size:20px;margin:0 0 8px}p{font-size:13px;color:#cbd5e1;line-height:1.55;margin:0 0 16px}.btn{display:block;width:100%;padding:14px;border-radius:16px;border:0;font-size:15px;font-weight:700;color:#fff;background:linear-gradient(135deg,#6366f1,#ec4899);cursor:pointer;text-align:center;box-sizing:border-box}input[type=file]{display:none}#log{margin-top:14px;font-size:13px;line-height:1.6;color:#e2e8f0;white-space:pre-wrap;background:rgba(0,0,0,.28);border-radius:14px;padding:12px;display:none}</style></head><body><div class='card'><h1>NaiwaCard 卡片工坊</h1><p>选择一张或多张 <b>.naiwacard</b>，也可以选择只包含这种卡片的 <b>.zip</b> 合集。每个上传文件最大 64 MiB。</p><label class='btn' for='f'>选择卡片或合集</label><input id='f' type='file' multiple accept='.naiwacard,.zip,application/zip,application/octet-stream'><div id='log'></div></div><script>const inp=document.getElementById('f'),log=document.getElementById('log');inp.addEventListener('change',async()=>{  const files=Array.from(inp.files||[]); if(!files.length)return;  log.style.display='block'; log.textContent='⏳ 正在上传并解包校验 '+files.length+' 个文件…';  let ok=0,fail=0,msgs=[];  for(const file of files){    try{      const r=await fetch('/upload?name='+encodeURIComponent(file.name),{method:'POST',body:file});      const j=await r.json();      ok+=(j.imported||0); fail+=(j.failed||0); if(j.summary)msgs.push(j.summary);    }catch(e){fail++; msgs.push(file.name+' 上传失败: '+e);}  }  log.textContent='导入结果（新增/更新 '+ok+' 张，失败 '+fail+' 项）\\n'+msgs.join('\\n')+'\\n\\n切回抖音「Naiwa 卡片工坊」查看模板库。';});</script></body></html>" dataUsingEncoding:4];
    r16 = hook_or_fn_0x0fbcd8(handleClientSocket, 200, @"text/html; charset=utf-8", r15);
    r17 = DY_SDK_CALL(close, handleClientSocket, 200, @"text/html; charset=utf-8", r15);
    goto label_0x0fb704;
    r18 = DY_SDK_CALL(close, handleClientSocket, 200, @"text/html; charset=utf-8", r15);
    goto label_0x0fb710;

label_0x0fb1e4: ;
    r19 = [((r13 == 0) ? @"" : r13) hasPrefix:@"POST /upload"];
    if (!r19) goto label_0x0fb2f0;
    r20 = [(id)r12 countByEnumeratingWithState:&local_0xe0 objects:&local_0x170 count:16];
    if (!r20) goto label_0x0fb2c8;

label_0x0fb228: ;

label_0x0fb22c: ;
    if ((*v8) == (*v8)) goto label_0x0fb23c;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x0fb23c: ;
    r22 = [v8[0] lowercaseString];
    r23 = [(id)r22 hasPrefix:@"content-length:"];
    if (!r23) goto label_0x0fb2ac;
    r24 = [v8[0] substringFromIndex:15];
    r25 = [NSCharacterSet whitespaceCharacterSet];
    r26 = [(id)r24 stringByTrimmingCharactersInSet:r25];
    r27 = [(id)r26 longLongValue];
    if ((0 + 1) < r20) goto label_0x0fb22c;
    r28 = [(id)r12 countByEnumeratingWithState:&local_0xe0 objects:&local_0x170 count:16];
    if (r28) goto label_0x0fb228;
    r29 = [((r13 == 0) ? @"" : r13) rangeOfString:@"name="];
    if (r29 != 9223372036854775807) goto label_0x0fb330;
    goto label_0x0fb3e0;

label_0x0fb2f0: ;
    r30 = [@"Unsupported" dataUsingEncoding:4];
    r31 = hook_or_fn_0x0fbcd8(handleClientSocket, 400, @"text/plain", r30);
    r32 = DY_SDK_CALL(close, handleClientSocket, 400, @"text/plain", r30);
    goto label_0x0fb704;

label_0x0fb330: ;
    r33 = [((r13 == 0) ? @"" : r13) substringFromIndex:(v0 + v1)];
    r34 = [(id)r33 rangeOfString:@" "];
    if (r34 == 9223372036854775807) goto label_0x0fb378;
    r35 = [(id)r33 substringToIndex:r34];

label_0x0fb378: ;
    r36 = [(id)r35 rangeOfString:@"&"];
    if (r36 == 9223372036854775807) goto label_0x0fb3ac;
    r37 = [(id)r35 substringToIndex:r36];

label_0x0fb3ac: ;
    r38 = [(id)r37 stringByRemovingPercentEncoding];
    r39 = [(id)r38 length];
    if (!r39) goto label_0x0fb3d0;
    goto label_0x0fb3d8;

label_0x0fb3d0: ;

label_0x0fb3e0: ;
    if ((r27 + -67108865) hi -67108865) goto label_0x0fb42c;
    r40 = [@"{\"imported\":0,\"failed\":1,\"summary\":\"文件为空或超过64MB\"}" dataUsingEncoding:4];
    r41 = hook_or_fn_0x0fbcd8(handleClientSocket, 400, @"application/json; charset=utf-8", r40);
    r42 = DY_SDK_CALL(close, handleClientSocket, 400, @"application/json; charset=utf-8", r40);
    goto label_0x0fb6fc;

label_0x0fb42c: ;
    r43 = [NSMutableData dataWithCapacity:r27];
    r44 = [(id)r2 length];
    if (r44 ls (r9 + &local_0x1f0)) goto label_0x0fb480;
    r45 = [(id)r2 bytes];
    r46 = [(id)r2 length];
    r47 = [(id)r43 appendBytes:(r45 + (r9 + &local_0x1f0)) length:(r46 - (r9 + &local_0x1f0))];
    r48 = [(id)r43 length];
    if (r48 >= r27) goto label_0x0fb4b0;
    r49 = DY_SDK_CALL(recv, handleClientSocket, &local_0x1f0, 0x2000, 0);
    if (r49 < 1) goto label_0x0fb4b0;
    r50 = [(id)r43 appendBytes:&local_0x1f0 length:r49];
    goto label_0x0fb480;

label_0x0fb4b0: ;
    r51 = DY_SDK_CALL(dispatch_sync, r1[0x10], &local_0x70);
    r52 = [(id)g_data_0x773eb0 importedCount];
    r53 = [NSNumber numberWithUnsignedInteger:r52];
    r54 = [(id)g_data_0x773ed0 failedCount];
    r55 = [NSNumber numberWithUnsignedInteger:r54];
    r56 = [(id)g_data_0x773ef0 autoAddedCount];
    r57 = [NSNumber numberWithUnsignedInteger:r56];
    r58 = [(id)g_data_0x75ee90 summaryText];
    r59 = [NSDictionary dictionaryWithObjects:&local_0x150 forKeys:&local_0x130 count:4];
    r60 = [NSJSONSerialization dataWithJSONObject:r59 options:0 error:0];
    if (!r60) goto label_0x0fb644;
    goto label_0x0fb65c;

label_0x0fb644: ;
    r61 = [NSData data];
    r62 = hook_or_fn_0x0fbcd8(handleClientSocket, 200, @"application/json; charset=utf-8", r61);
    r63 = DY_SDK_CALL(close, handleClientSocket, 200, @"application/json; charset=utf-8", r61);
    r64 = [(id)r1 pendingSafariCompletion];
    if (!r64) goto label_0x0fb6d4;
    if (!@selector(nativeDescRow)) goto label_0x0fb6d4;
    r65 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x40, @"application/json; charset=utf-8", r61);
    r66 = __Block_object_dispose(&local_0xb0, 8, @"application/json; charset=utf-8", r61);
    if ((*stack_chk_guard) != &local_0xb0) goto label_0x0fb730;
    return;

label_0x0fb730: ;
    goto label_0x0fb73c;
    goto label_0x0fb73c;

label_0x0fb73c: ;
    r67 = __Block_object_dispose(&local_0xb0, 8);
    goto label_0x0fb74c;
    r68 = __Unwind_Resume(r67, 8);

label_0x0fb0a8: ;
label_0x0fb1dc: ;
label_0x0fb2ac: ;
label_0x0fb2c8: ;
label_0x0fb3d8: ;
label_0x0fb480: ;
label_0x0fb65c: ;
label_0x0fb6d4: ;
label_0x0fb6fc: ;
label_0x0fb704: ;
label_0x0fb710: ;
label_0x0fb74c: ;
    return;
}

// [0x0fb750..0x0fb9ec]
- (void)openLocalSafariImporterWithCompletion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x10, local_0x38, local_0x68, local_0x90;
    DYVal stack_chk_guard, v29;
    r1 = [self stopLocalServer];
    r2 = [self setPendingSafariCompletion:completion];
    r3 = DY_SDK_CALL(socket, 2, 1, 0);
    if (((r3 >> 31) & 1)) goto label_0x0fb7c4;
    r4 = DY_SDK_CALL(setsockopt, r3, 0xffff, 4, (v29 - 0x7c));
    r5 = DY_SDK_CALL(bind, r3, (v29 - 0x78), 16, (v29 - 0x7c));
    if (r5) goto label_0x0fb7c0;
    r6 = DY_SDK_CALL(listen, r3, 8, 16, (v29 - 0x7c));
    if (!r6) goto label_0x0fb7d8;
    r7 = DY_SDK_CALL(close, r3, 8, 16, (v29 - 0x7c));
    if ((*stack_chk_guard) != 0x100007f) goto label_0x0fb9c0;
    return;

label_0x0fb7d8: ;
    r8 = DY_SDK_CALL(getsockname, r3, (v29 - 0x78), (v29 - 0x80));
    if (!r8) goto label_0x0fb7fc;
    r9 = DY_SDK_CALL(close, r3, (v29 - 0x78), (v29 - 0x80));
    goto label_0x0fb7c4;

label_0x0fb7fc: ;
    r10 = [self setServerFD:r3];
    *(v29 - 0x88) = /* weak */ self;
    r11 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x90, r3);
    r12 = DY_SDK_CALL(dispatch_get_global_queue, 17, 0, r3);
    r13 = DY_SDK_CALL(dispatch_source_create, dispatch_source_type_timer, 0, 0, r12);
    r14 = DY_SDK_CALL(dispatch_time, 0, 0x1bf08eb000, 0, r12);
    r15 = DY_SDK_CALL(dispatch_source_set_timer, r13, r14, -1, 0x3b9aca00);
    r16 = DY_SDK_CALL(dispatch_source_set_event_handler, r13, &local_0x68, -1, 0x3b9aca00);
    r17 = [self setServerStopTimer:r13];
    r18 = DY_SDK_CALL(dispatch_resume, r13, &local_0x68, r13, 0x3b9aca00);
    r19 = DY_SDK_CALL(dispatch_get_global_queue, 25, 0, r13, 0x3b9aca00);
    r20 = DY_SDK_CALL(dispatch_async, r19, &local_0x38, r13, 0x3b9aca00);
    r21 = [NSString stringWithFormat:@"http://127.0.0.1:%u/"];
    r22 = [NSURL URLWithString:r21];
    r23 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x10, r21, 0x3b9aca00);
    goto label_0x0fb7c4;

label_0x0fb9c0: ;
    goto label_0x0fb9d4;
    goto label_0x0fb9e8;
    r24 = __Unwind_Resume((v29 - 0x88));

label_0x0fb7c0: ;
label_0x0fb7c4: ;
label_0x0fb9d4: ;
label_0x0fb9e8: ;
    return;
}

// [0x0fb9ec..0x0fb9f0]
- (id)ioQueue {
    return self->_ioQueue;
}

// [0x0fb9f0..0x0fba0c]
- (void)setIoQueue:(id)ioQueue {
    self->_ioQueue = ioQueue;
    return;
}

// [0x0fba0c..0x0fba10]
- (id)catalog {
    return self->_catalog;
}

// [0x0fba10..0x0fba2c]
- (void)setCatalog:(id)catalog {
    self->_catalog = catalog;
    return;
}

// [0x0fba2c..0x0fba30]
- (id)catalogById {
    return self->_catalogById;
}

// [0x0fba30..0x0fba4c]
- (void)setCatalogById:(id)catalogById {
    self->_catalogById = catalogById;
    return;
}

// [0x0fba4c..0x0fba50]
- (id /* block */)pendingPickerCompletion {
    return self->_pendingPickerCompletion;
}

// [0x0fba50..0x0fba54]
- (void)setPendingPickerCompletion:(id /* block */)pendingPickerCompletion {
    self->_pendingPickerCompletion = pendingPickerCompletion;
    return;
}

// [0x0fba54..0x0fba58]
- (id /* block */)pendingSafariCompletion {
    return self->_pendingSafariCompletion;
}

// [0x0fba58..0x0fba5c]
- (void)setPendingSafariCompletion:(id /* block */)pendingSafariCompletion {
    self->_pendingSafariCompletion = pendingSafariCompletion;
    return;
}

// [0x0fba5c..0x0fba64]
- (int)serverFD {
    return self->_serverFD;
}

// [0x0fba64..0x0fba6c]
- (void)setServerFD:(int)serverFD {
    self->_serverFD = serverFD;
    return;
}

// [0x0fba6c..0x0fba70]
- (NSUInteger)bgTaskId {
    return self->_bgTaskId;
}

// [0x0fba70..0x0fba74]
- (void)setBgTaskId:(NSUInteger)bgTaskId {
    self->_bgTaskId = bgTaskId;
    return;
}

// [0x0fba74..0x0fba78]
- (id)serverStopTimer {
    return self->_serverStopTimer;
}

// [0x0fba78..0x0fba94]
- (void)setServerStopTimer:(id)serverStopTimer {
    self->_serverStopTimer = serverStopTimer;
    return;
}

// [0x0fba94..0x0fbac0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x0fc820..0x0fc86c]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d1c0 != -1) goto label_0x0fc854;

label_0x0fc83c: ;
    return g_data_0x88d1b8;

label_0x0fc854: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88d1c0, __global_block_0x0fc86c);
    goto label_0x0fc83c;
    return (id)DYVal();
}

@end
