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
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(beginBackgroundTaskWithName:expirationHandler:), @"TKKSCardImport", &local_0x8);
    r3 = DYMsg(*(arg0 + 0x20), @selector(setBgTaskId:), r2);
    return (&local_0x8 + 0x20);
    r4 = __Unwind_Resume((&local_0x8 + 0x20), (arg0 + 0x20), r2, &local_0x8);
    return (DYVal)DYVal();
}

// [0x0fbb48..0x0fbb6c]
DYVal hook_or_fn_0x0fbb48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(stopLocalServer));
    return *(arg0 + 0x20);
}

// [0x0fbb6c..0x0fbc44]
DYVal hook_or_fn_0x0fbb6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x34, local_0x38, local_0x8;
    DYVal stack_chk_guard;
    if (!*(arg0 + 0x20)) goto label_0x0fbc30;
    r1 = DYMsg(*(arg0 + 0x20), @selector(serverFD));
    if (r1 != arg0[0x28]) goto label_0x0fbc30;
    r2 = DYCallSDK(accept, arg0[0x28], &local_0x38, &local_0x34, arg3);
    if (((r2 >> 31) & 1)) goto label_0x0fbc30;
    r3 = DYCallSDK(dispatch_get_global_queue, 25, 0, &local_0x34, arg3);
    r4 = DYCallSDK(dispatch_async, r3, &local_0x8, &local_0x34, arg3);
    goto label_0x0fbbac;
    if (stack_chk_guard != stack_chk_guard) goto label_0x0fbc40;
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
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(openURL:options:completionHandler:), arg0[0x20], NSDictionary0__struct, 0);
    return r1;

label_0x0fbc88: ;
    return v0;
}

// [0x0fbc8c..0x0fbcb4]
DYVal hook_or_fn_0x0fbc8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(handleClientSocket:), arg0[0x28]);
    return *(arg0 + 0x20);
}

// [0x0fbcb4..0x0fbcd8]
DYVal hook_or_fn_0x0fbcb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(stopLocalServer));
    return *(arg0 + 0x20);
}

// [0x0fbcd8..0x0fbdcc] // Refs: NSString
DYVal hook_or_fn_0x0fbcd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(arg3, @selector(length));
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"HTTP/1.1 %@\r\nContent-Type: %@\r\nContent-Length: %lu\r\nConnection: close\r\nCache-Control: no-store\r\n\r\n");
    r3 = DYMsg(r2, @selector(dataUsingEncoding:), 4);
    r4 = DYMsg(r3, @selector(bytes));
    r5 = DYMsg(r3, @selector(length));
    r6 = DYCallSDK(send, arg0, r4, r5, 0);
    r7 = DYMsg(arg3, @selector(bytes));
    r8 = DYMsg(arg3, @selector(length));
    if (0 >= r8) goto label_0x0fbdb0;
    r9 = DYMsg(arg3, @selector(length));
    r10 = DYCallSDK(send, arg0, (r7 + 0), (r9 - 0), 0);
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
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(r1, @selector(processRawArchiveData:fileName:importedIds:failedCount:), arg2, arg0[0x30], r1, &local_0x8);
    r3 = DYMsg(arg0[0x20], @selector(finalizeImportWithIds:failedCount:), r1, 0);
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
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(endBackgroundTask:), arg0[0x20]);
    return r1;
}

// [0x0fbe8c..0x0fc0d4] // Refs: NSData, NSFileManager, NSMutableArray
DYVal hook_or_fn_0x0fbe8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x28, local_0x5f, local_0x60, local_0xa8, local_0xb0;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(ensureDirectoriesExist));
    r2 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r3 = DYMsg(arg0[0x20], @selector(importDropDirectory));
    r4 = DYMsg(r2, @selector(contentsOfDirectoryAtPath:error:), r3, 0);
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(((r4 == 0) ? DYVal(NSArray0__struct ) : DYVal(r4)), @selector(sortedArrayUsingSelector:), @selector(localizedStandardCompare:));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xb0, 16);
    if (!r7) goto label_0x0fc048;

label_0x0fbf48: ;
    if ((*DYVal(v8)) == @selector(liveBadgeGrad)) goto label_0x0fbf58;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x0fbf58: ;
    r9 = DYMsg(v8[0], @selector(hasPrefix:), @".");
    if ((r9 & 1)) goto label_0x0fc02c;
    r10 = DYMsg(r3, @selector(stringByAppendingPathComponent:), v8[0]);
    r11 = DYMsg(r2, @selector(fileExistsAtPath:isDirectory:), r10, &local_0x5f);
    if (!r11) goto label_0x0fc028;
    if ((0 & 1)) goto label_0x0fc028;
    r12 = hook_or_fn_0x0fc0d4(v8[0], r10, &local_0x5f);
    if (!r12) goto label_0x0fc028;
    r13 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:options:error:), r10, 1, 0);
    r14 = DYMsg(r5, @selector(count));
    r15 = DYMsg(arg0[0x20], @selector(processRawArchiveData:fileName:importedIds:failedCount:), r13, v8[0], r5, &local_0xa8);
    r16 = DYMsg(r5, @selector(count));
    if (r16 != r14) goto label_0x0fc018;
    r17 = DYMsg(r2, @selector(removeItemAtPath:error:), r10, 0);
    if ((0 + 1) < r7) goto label_0x0fbf4c;
    r18 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xb0, 16);
    if (r18) goto label_0x0fbf48;
    r19 = DYMsg((0 + 1)[0x20], @selector(finalizeImportWithIds:failedCount:), &local_0x60, 0);
    if (!(0 + 1)[0x28]) goto label_0x0fc0ac;
    r20 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x28, &local_0x60, 0);
    if (stack_chk_guard != &hook_or_fn_0x0fc144) goto label_0x0fc0d0;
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
    r2 = DYMsg(arg0, @selector(pathExtension));
    r3 = DYMsg(r2, @selector(lowercaseString));
    r4 = DYMsg(r3, @selector(isEqualToString:), @"zip");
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
    r1 = DYMsg(arg0, @selector(pathExtension));
    r2 = DYMsg(r1, @selector(lowercaseString));
    r3 = DYMsg(r2, @selector(isEqualToString:), @"naiwacard");
    return r3;
}

// [0x0fc198..0x0fc2f0] // Refs: NSMutableArray
DYVal hook_or_fn_0x0fc198(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x10, local_0x40, local_0x88, local_0x90;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (!r2) goto label_0x0fc270;

label_0x0fc1f8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0fc208;
    r3 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);

label_0x0fc208: ;
    r4 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"data");
    r5 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"name");
    r6 = DYMsg(arg0[0x28], @selector(processRawArchiveData:fileName:importedIds:failedCount:), r4, r5, r1, &local_0x88);
    if ((0 + 1) < r2) goto label_0x0fc1fc;
    r7 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (r7) goto label_0x0fc1f8;
    r8 = DYMsg(arg0[0x28], @selector(finalizeImportWithIds:failedCount:), r1, 0);
    if (!arg0[0x30]) goto label_0x0fc2d4;
    r9 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x10, r1, 0);
    if (stack_chk_guard != &hook_or_fn_0x0fc2f0) goto label_0x0fc2ec;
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
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"TKKSExternalCardsDidChangeNotification", arg0[0x20]);
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r5 = DYMsg(r3, @selector(postNotificationName:object:userInfo:), @"TKKSUnifiedCardsDidChangeNotification", 0, r4);
    if (stack_chk_guard != stack_chk_guard) goto label_0x0fc398;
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
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x0fc578;
    r2 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), arg0, 4);
    if (!r2) goto label_0x0fc578;
    r3 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), arg0, 0, 0);
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, arg0, 0);
    if (!(r5 & 1)) goto label_0x0fc590;
    r6 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"format");
    r7 = DYMsg(r6, @selector(isEqual:), @"naiwacard");
    if (!(r7 & 1)) goto label_0x0fc58c;
    r8 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"formatVersion");
    r9 = DYMsg(r8, @selector(isEqual:), @(9007199261256542));
    if (!r9) goto label_0x0fc588;
    r10 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"formatVersion");
    r11 = DYCallSDK(CFGetTypeID, r10, r4, @"formatVersion", 0);
    r12 = DYCallSDK(CFBooleanGetTypeID, r11, r4, @"formatVersion", 0);
    if (r11 == r12) goto label_0x0fc584;
    r13 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"renderer");
    r14 = DYMsg(r13, @selector(isEqual:), @"html");
    if (!r14) goto label_0x0fc580;
    r15 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"entry");
    r16 = DYMsg(r15, @selector(isEqual:), @"index.html");
    if (!r16) goto label_0x0fc590;
    r17 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"id");
    r18 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"name");
    r19 = DYMsg(objc_getClass("NSString"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r17, r19, @"name", 0);
    if (!(r20 & 1)) goto label_0x0fc568;
    r21 = DYMsg(r17, @selector(length));
    if (!r21) goto label_0x0fc568;
    r22 = DYMsg(r17, @selector(length));
    if (r22 > 64) goto label_0x0fc568;
    r23 = DYMsg(r17, @selector(hasPrefix:), @"builtin_");
    if (!(r23 & 1)) goto label_0x0fc5b0;

label_0x0fc568: ;
    goto label_0x0fc594;

label_0x0fc578: ;
    goto label_0x0fc598;

label_0x0fc590: ;
    if (stack_chk_guard != v8) goto label_0x0fc7e4;
    return 0;

label_0x0fc5b0: ;
    r24 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"abcdefghijklmnopqrstuvwxyz0123456789_-");
    r25 = DYMsg(r24, @selector(invertedSet));
    r26 = DYMsg(r17, @selector(rangeOfCharacterFromSet:), r25);
    if (r26 != 9223372036854775807) goto label_0x0fc7c4;
    r27 = DYMsg(objc_getClass("NSString"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r18, r27, r25);
    if (!(r28 & 1)) goto label_0x0fc7c4;
    r29 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r30 = DYMsg(r18, @selector(stringByTrimmingCharactersInSet:), r29);
    r31 = DYMsg(r30, @selector(length));
    if (!r31) goto label_0x0fc7c4;
    r32 = DYMsg(@[@"liquidGlass", @"gyro", @"musicReactive", @"interactiveCanvas"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r32) goto label_0x0fc6e0;

label_0x0fc654: ;

label_0x0fc658: ;
    if ((*DYVal(v8)) == (*9223372036854775807)) goto label_0x0fc670;
    r33 = DYCallSDK(objc_enumerationMutation, @[@"liquidGlass", @"gyro", @"musicReactive", @"interactiveCanvas"]);

label_0x0fc670: ;
    r34 = DYMsg(r3, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r34) goto label_0x0fc6c0;
    r35 = DYMsg(r3, @selector(objectForKeyedSubscript:), v8[0]);
    r36 = DYCallSDK(CFGetTypeID, r35, v8[0]);
    r37 = DYCallSDK(CFBooleanGetTypeID, r36, v8[0]);
    if (r36 != r37) goto label_0x0fc7d8;
    if ((0 + 1) < r32) goto label_0x0fc658;
    r38 = DYMsg(@[@"liquidGlass", @"gyro", @"musicReactive", @"interactiveCanvas"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r38) goto label_0x0fc654;
    r39 = DYMsg(@[@"height", @"cornerRadius"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r39) goto label_0x0fc7b8;

label_0x0fc700: ;

label_0x0fc704: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0fc71c;
    r40 = DYCallSDK(objc_enumerationMutation, @[@"height", @"cornerRadius"]);

label_0x0fc71c: ;
    r41 = DYMsg(r3, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r41) goto label_0x0fc798;
    r42 = DYMsg(r3, @selector(objectForKeyedSubscript:), v8[0]);
    r43 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r44 = DYCallSDK(objc_opt_isKindOfClass, r42, r43, v8[0]);
    if (!(r44 & 1)) goto label_0x0fc7d0;
    r45 = DYMsg(r3, @selector(objectForKeyedSubscript:), v8[0]);
    r46 = DYCallSDK(CFGetTypeID, r45, r43, v8[0]);
    r47 = DYCallSDK(CFBooleanGetTypeID, r46, r43, v8[0]);
    if (r46 == r47) goto label_0x0fc7d8;
    if ((0 + 1) < r39) goto label_0x0fc704;
    r48 = DYMsg(@[@"height", @"cornerRadius"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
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
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"TKKSExternalCardsDidChangeNotification", arg0[0x20]);
    return r1;
}

#pragma mark - @implementation TKKSCardRepository

@implementation TKKSCardRepository

// [0x0f932c..0x0f93bc]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardRepository")), @selector(init));
    if (!r1) goto label_0x0f93b0;
    r2 = DYCallSDK(dispatch_queue_create, "com.tukikingskin.cards.repo.io", 0);
    *(r1 + 0x10) = r2;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(r1 + 0x18) = r3;
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *(r1 + 0x20) = r4;
    *(r1 + 0x8) = -1;
    *(r1 + 0x38) = DYVal(UIBackgroundTaskInvalid);
    r5 = DYMsg(r1, @selector(ensureDirectoriesExist));
    r6 = DYMsg(r1, @selector(reloadCatalogFromDisk));

label_0x0f93b0: ;
    return r1;
}

// [0x0f93bc..0x0f9440]
- (id)assetsRootDirectory {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 9, 1, 1);
    r2 = DYMsg(r1, @selector(firstObject));
    if (!r2) goto label_0x0f9400;
    goto label_0x0f9410;

label_0x0f9400: ;
    r3 = DYCallSDK(NSTemporaryDirectory);
    r4 = DYMsg(r3, @selector(stringByAppendingPathComponent:), @"TukiKingskinAssets");
    return r4;

label_0x0f9410: ;
    return (id)DYVal();
}

// [0x0f9440..0x0f9480]
- (id)cardsRootDirectory {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(assetsRootDirectory));
    r2 = DYMsg(r1, @selector(stringByAppendingPathComponent:), @"NaiwaCards");
    return r2;
}

// [0x0f9480..0x0f94c0]
- (id)importDropDirectory {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(assetsRootDirectory));
    r2 = DYMsg(r1, @selector(stringByAppendingPathComponent:), @"Import");
    return r2;
}

// [0x0f94c0..0x0f9528]
- (void)ensureDirectoriesExist {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = DYMsg(self, @selector(cardsRootDirectory));
    r3 = DYMsg(r1, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r2, 1, 0, 0);
    r4 = DYMsg(self, @selector(importDropDirectory));
    r5 = DYMsg(r1, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r4, 1, 0, 0);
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
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = DYMsg(parseMetaInDirectory, @selector(stringByAppendingPathComponent:), @"card.json");
    r3 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r2);
    r4 = hook_or_fn_0x0fc39c(r3, r2, fallbackId);
    if (!r4) goto label_0x0f96c4;
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"id");
    r6 = DYMsg(r5, @selector(isEqual:), fallbackId);
    if (!r6) goto label_0x0f96c4;
    r7 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"entry");
    r8 = DYMsg(parseMetaInDirectory, @selector(stringByAppendingPathComponent:), r7);
    r9 = DYMsg(r1, @selector(fileExistsAtPath:isDirectory:), r8, &local_0xf);
    if (!r9) goto label_0x0f99ec;
    if ((0 & 1)) goto label_0x0f99ec;
    r10 = DYMsg(DYMsg(objc_getClass("TKKSExternalCardMeta"), @selector(alloc)), @selector(init));
    r11 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"id");
    r12 = DYMsg(r10, @selector(setCardId:), r11);
    r13 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"name");
    r14 = DYMsg(r10, @selector(setName:), r13);
    r15 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"description");
    r16 = DYMsg(objc_getClass("NSString"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, @"description", &local_0xf);
    if (!(r17 & 1)) goto label_0x0f96cc;
    r18 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"description");
    goto label_0x0f96d4;

label_0x0f96c4: ;
    goto label_0x0f99f0;

label_0x0f96cc: ;
    r19 = DYMsg(0, @selector(setSummary:), @"外置 .naiwacard 互动卡片");
    if (!(r17 & 1)) goto label_0x0f96e4;
    r20 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"category");
    r21 = DYMsg(objc_getClass("NSString"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21, @"category");
    if (!(r22 & 1)) goto label_0x0f9730;
    r23 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"category");
    goto label_0x0f9738;

label_0x0f9730: ;
    r24 = DYMsg(0, @selector(setCategory:), @"external");
    if (!(r22 & 1)) goto label_0x0f9748;
    r25 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"author");
    r26 = DYMsg(objc_getClass("NSString"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r25, r26, @"author");
    if (!(r27 & 1)) goto label_0x0f9794;
    r28 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"author");
    goto label_0x0f979c;

label_0x0f9794: ;
    r29 = DYMsg(0, @selector(setAuthor:), @"");
    if (!(r27 & 1)) goto label_0x0f97ac;
    r30 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"version");
    r31 = DYMsg(objc_getClass("NSString"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r30, r31, @"version");
    if (!(r32 & 1)) goto label_0x0f97f8;
    r33 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"version");
    goto label_0x0f9800;

label_0x0f97f8: ;
    r34 = DYMsg(0, @selector(setVersion:), @"1.0");
    if (!(r32 & 1)) goto label_0x0f9810;
    r35 = DYMsg(0, @selector(setEntryFile:), r7);
    r36 = DYMsg(0, @selector(setDirectoryPath:), parseMetaInDirectory);
    r37 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"height");
    r38 = DYCallSDK(objc_opt_respondsToSelector, r37, @selector(doubleValue), @"height");
    if (!(r38 & 1)) goto label_0x0f9874;
    r39 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"height");
    r40 = DYMsg(r39, @selector(doubleValue));
    goto label_0x0f987c;

label_0x0f9874: ;
    r41 = DYMsg(0, @selector(setDefaultHeight:), v2);
    r42 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"cornerRadius");
    r43 = DYCallSDK(objc_opt_respondsToSelector, r42, @selector(doubleValue), @"cornerRadius");
    if (!(r43 & 1)) goto label_0x0f98f8;
    r44 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"cornerRadius");
    r45 = DYMsg(r44, @selector(doubleValue));
    r46 = DYMsg(0, @selector(setCornerRadius:), 36);
    r47 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"liquidGlass");
    if (!r47) goto label_0x0f995c;
    r48 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"liquidGlass");
    r49 = DYMsg(r48, @selector(boolValue));
    goto label_0x0f9960;

label_0x0f995c: ;

label_0x0f9960: ;
    r50 = DYMsg(0, @selector(setGlassMode:), v2);
    if (!r47) goto label_0x0f9970;
    r51 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"gyro");
    r52 = DYMsg(r51, @selector(boolValue));
    r53 = DYMsg(0, @selector(setGyro:), r52);
    r54 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"musicReactive");
    r55 = DYMsg(r54, @selector(boolValue));
    r56 = DYMsg(0, @selector(setMusicReactive:), r55);
    r57 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"interactiveCanvas");
    r58 = DYMsg(r57, @selector(boolValue));
    r59 = DYMsg(0, @selector(setInteractiveCanvas:), r58);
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
    r1 = DYMsg(self, @selector(ensureDirectoriesExist));
    r2 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r3 = DYMsg(self, @selector(cardsRootDirectory));
    r4 = DYMsg(r2, @selector(contentsOfDirectoryAtPath:error:), r3, 0);
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r7 = DYMsg(((r4 == 0) ? DYVal(NSArray0__struct ) : DYVal(r4)), @selector(sortedArrayUsingSelector:), @selector(localizedStandardCompare:));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r8) goto label_0x0f9b90;

label_0x0f9ad0: ;
    if ((*DYVal(v8)) == @selector(liveBadgeGrad)) goto label_0x0f9ae0;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x0f9ae0: ;
    r10 = DYMsg(v8[0], @selector(hasPrefix:), @".");
    if ((r10 & 1)) goto label_0x0f9b7c;
    r11 = DYMsg(r3, @selector(stringByAppendingPathComponent:), v8[0]);
    r12 = DYMsg(r2, @selector(fileExistsAtPath:isDirectory:), r11, &local_0x2f);
    if (!r12) goto label_0x0f9b78;
    if (!(0 & 1)) goto label_0x0f9b78;
    r13 = DYMsg(self, @selector(parseMetaInDirectory:fallbackId:), r11, v8[0]);
    if (!r13) goto label_0x0f9b74;
    r14 = DYMsg(r13, @selector(setCardId:), v8[0]);
    r15 = DYMsg(r5, @selector(addObject:), r13);
    r16 = DYMsg(r13, @selector(cardId));
    r17 = DYMsg(r16, @selector(setObject:forKeyedSubscript:), r13, r16);
    if ((0 + 1) < r8) goto label_0x0f9ad4;
    r18 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r18) goto label_0x0f9ad0;
    r19 = DYCallSDK(objc_sync_enter, self, &local_0x30, &local_0x70);
    *(self + 0x18) = r5;
    *(self + 0x20) = 0;
    r20 = DYCallSDK(objc_sync_exit, self, &local_0x30, &local_0x70);
    if (stack_chk_guard != 0) goto label_0x0f9bec;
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
    r1 = DYCallSDK(objc_sync_enter, self);
    r2 = DYMsg(self[0x18], @selector(copy));
    r3 = DYCallSDK(objc_sync_exit, self);
    return r2;
    r4 = DYCallSDK(objc_sync_exit, self);
    r5 = __Unwind_Resume(r2);
    return (id)DYVal();
}

// [0x0f9c28..0x0f9c8c]
- (id)metaForCardId:(id)metaForCardId {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(metaForCardId, @selector(length));
    if (!r1) goto label_0x0f9c70;
    r2 = DYCallSDK(objc_sync_enter, self, metaForCardId);
    r3 = DYMsg(self[0x20], @selector(objectForKeyedSubscript:), metaForCardId);
    r4 = DYCallSDK(objc_sync_exit, self, metaForCardId);
    goto label_0x0f9c74;

label_0x0f9c70: ;
    return 0;
    r5 = DYCallSDK(objc_sync_exit, self);
    r6 = __Unwind_Resume(0);

label_0x0f9c74: ;
    return (id)DYVal();
}

// [0x0f9c8c..0x0f9d20]
- (id)entryHTMLURLForCardId:(id)entryHTMLURLForCardId {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(metaForCardId:), entryHTMLURLForCardId);
    if (!r1) goto label_0x0f9d0c;
    r2 = DYMsg(r1, @selector(directoryPath));
    r3 = DYMsg(r1, @selector(entryFile));
    r4 = DYMsg(r2, @selector(stringByAppendingPathComponent:), r3);
    r5 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r4);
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
    r1 = DYMsg(self, @selector(metaForCardId:), deleteExternalCardId);
    if (!r1) goto label_0x0f9dc8;
    r2 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r3 = DYMsg(r1, @selector(directoryPath));
    r4 = DYMsg(r2, @selector(removeItemAtPath:error:), r3, 0);
    r5 = DYMsg(self, @selector(reloadCatalogFromDisk));
    r6 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r7 = DYMsg(r6, @selector(removeAllInstancesOfCardId:), deleteExternalCardId);
    r8 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, deleteExternalCardId, 0);

label_0x0f9dc8: ;
    return (r1 != 0);
}

// [0x0f9de4..0x0fa09c]
- (BOOL)installNaiwaEntries:(id)installNaiwaEntries cardId:(id)cardId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v0, v8, w1;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = DYMsg(self, @selector(cardsRootDirectory));
    r3 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:isDirectory:), r2, 1);
    r4 = DYMsg(r3, @selector(URLByAppendingPathComponent:isDirectory:), cardId, 1);
    r5 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r6 = DYMsg(r5, @selector(UUIDString));
    r7 = DYMsg(@".import-", @selector(stringByAppendingString:), r6);
    r8 = DYMsg(r3, @selector(URLByAppendingPathComponent:isDirectory:), r7, 1);
    r9 = DYMsg(r1, @selector(createDirectoryAtURL:withIntermediateDirectories:attributes:error:), r8, 0, 0, 0);
    if (!r9) goto label_0x0fa010;
    r10 = DYMsg(installNaiwaEntries, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r10) goto label_0x0f9f80;

label_0x0f9ef4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0f9f04;
    r11 = DYCallSDK(objc_enumerationMutation, installNaiwaEntries);

label_0x0f9f04: ;
    r12 = DYMsg(r8, @selector(URLByAppendingPathComponent:isDirectory:), v8[0], 0);
    r13 = DYMsg(r12, @selector(URLByDeletingLastPathComponent));
    r14 = DYMsg(r1, @selector(createDirectoryAtURL:withIntermediateDirectories:attributes:error:), r13, 1, 0, 0);
    if (!r14) goto label_0x0f9fc4;
    r15 = DYMsg(installNaiwaEntries, @selector(objectForKeyedSubscript:), v8[0]);
    r16 = DYMsg(r15, @selector(writeToURL:options:error:), r12, 1, 0);
    if (!(r16 & 1)) goto label_0x0f9fcc;
    if ((0 + 1) < r10) goto label_0x0f9ef8;
    r17 = DYMsg(installNaiwaEntries, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r17) goto label_0x0f9ef4;
    r18 = DYMsg(r4, @selector(path));
    r19 = DYMsg(r1, @selector(fileExistsAtPath:), r18);
    if (!r19) goto label_0x0f9fd8;
    r20 = DYMsg(r1, @selector(replaceItemAtURL:withItemAtURL:backupItemName:options:resultingItemURL:error:), r4, r8, 0, 0, 0, 0);
    goto label_0x0f9fe8;
    goto label_0x0f9ff8;
    r21 = DYMsg(r1, @selector(moveItemAtURL:toURL:error:), r8, r4, 0);

label_0x0f9fe8: ;
    if (!(v0 & 1)) goto label_0x0f9ff8;
    goto label_0x0fa00c;

label_0x0f9ff8: ;
    r22 = DYMsg(r1, @selector(removeItemAtURL:error:), r8, 0);
    if (0) goto label_0x0fa044;

label_0x0fa00c: ;
    if (stack_chk_guard != v8) goto label_0x0fa040;
    return r17;

label_0x0fa040: ;

label_0x0fa044: ;
    r23 = DYCallSDK(objc_exception_rethrow);
    goto label_0x0fa084;
    goto label_0x0fa060;
    if (!(0 & 1)) goto label_0x0fa080;

label_0x0fa060: ;
    r24 = DYCallSDK(objc_end_catch);
    goto label_0x0fa080;
    if (!w1) goto label_0x0fa07c;
    r25 = DYCallSDK(objc_terminate, r24);
    goto label_0x0fa084;
    goto label_0x0fa084;
    goto label_0x0fa084;

label_0x0fa07c: ;
    r26 = __Unwind_Resume(v0);

label_0x0fa084: ;
    if (!w1) goto label_0x0fa080;
    r27 = DYCallSDK(objc_begin_catch, v0);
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
    r3 = DYMsg(processRawArchiveData, @selector(length));
    if (r3 < 22) goto label_0x0fa118;
    r4 = DYMsg(processRawArchiveData, @selector(length));
    if (r4 <= 0x4000000) goto label_0x0fa324;

label_0x0fa118: ;
    r5 = DYMsg(0, @selector(count));
    if (!r5) goto label_0x0fa1e4;
    r6 = hook_or_fn_0x0fc148(fileName);
    if (!(r6 & 1)) goto label_0x0fa1ec;
    r7 = DYMsg(0, @selector(objectForKeyedSubscript:), @"card.json");
    r8 = hook_or_fn_0x0fc39c(r7, @"card.json");
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"id");
    r10 = DYMsg(0, @selector(objectForKeyedSubscript:), @"index.html");
    if (!r9) goto label_0x0fa310;
    r11 = DYMsg(importedIds, @selector(containsObject:), r9);
    if ((r11 & 1)) goto label_0x0fa310;
    r12 = DYMsg(r10, @selector(length));
    if (!r12) goto label_0x0fa310;
    r13 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r10, 4);
    if (!r13) goto label_0x0fa310;
    r14 = DYMsg(r1, @selector(installNaiwaEntries:cardId:), 0, r9);
    if (!r14) goto label_0x0fa310;
    r15 = DYMsg(importedIds, @selector(addObject:), r9);
    goto label_0x0fa314;
    *failedCount = (DYVal(failedCount) + 1);
    goto label_0x0fa380;
    *failedCount = (DYVal(failedCount) + 1);
    goto label_0x0fa37c;
    r16 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x210, 16);
    if (!r16) goto label_0x0fa248;

label_0x0fa20c: ;
    if ((*DYVal(v8)) == (*(DYVal(failedCount) + 1))) goto label_0x0fa21c;
    r17 = DYCallSDK(objc_enumerationMutation, 0);

label_0x0fa21c: ;
    r18 = hook_or_fn_0x0fc148(v8[0]);
    if (!(r18 & 1)) goto label_0x0fa370;
    if ((0 + 1) < r16) goto label_0x0fa210;
    r19 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x210, 16);
    if (r19) goto label_0x0fa20c;

label_0x0fa248: ;
    r20 = DYMsg(0, @selector(allKeys));
    r21 = DYMsg(r20, @selector(sortedArrayUsingSelector:), @selector(localizedStandardCompare:));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x190, 16);
    if (!r22) goto label_0x0fa304;

label_0x0fa298: ;
    if ((*DYVal(v8)) == @selector(liveBadgeGrad)) goto label_0x0fa2a8;
    r23 = DYCallSDK(objc_enumerationMutation, r21);

label_0x0fa2a8: ;
    r24 = DYMsg(0, @selector(objectForKeyedSubscript:), v8[0]);
    r25 = DYMsg(r1, @selector(processRawArchiveData:fileName:importedIds:failedCount:), r24, v8[0], importedIds, failedCount);
    if ((0 + 1) < r22) goto label_0x0fa29c;
    r26 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x190, 16);
    if (r26) goto label_0x0fa298;
    goto label_0x0fa37c;
    *failedCount = (DYVal(failedCount) + 1);
    goto label_0x0fa378;
    r27 = DYMsg((0 + 1), @selector(bytes));
    r28 = DYMsg((0 + 1), @selector(length));

label_0x0fa354: ;
    if (v8 < v9) goto label_0x0fa118;
    if (r27[v8] == w10) goto label_0x0fa3a4;
    goto label_0x0fa354;
    *failedCount = (DYVal(failedCount) + 1);

label_0x0fa378: ;
    if (stack_chk_guard != v8) goto label_0x0fa9f4;
    return;

label_0x0fa3a4: ;
    if (((v8 >> 63) & 1)) goto label_0x0fa118;
    if (((r27 + v8)[0xa] - 0x7d1) < -0x7d0) goto label_0x0fa118;
    if (((r27 + v8) + r24) > v8) goto label_0x0fa118;
    r29 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r30 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));

label_0x0fa420: ;
    if ((r24 + 0x2e) >= ((r27 + v8) + r24)) goto label_0x0fa978;
    if ((*(r27 + r24)) != 0x2014b50) goto label_0x0fa978;
    if (((r27 + r24)[0x8] & 1)) goto label_0x0fa998;
    if ((((r27 + r24)[0x1c] + (r24 + 0x2e)) + ((r27 + r24)[0x1e] + (r27 + r24)[0x20])) > r28) goto label_0x0fa978;
    r31 = DYMsg(objc_getClass("NSData"), @selector(dataWithBytes:length:), ((r27 + r24) + 0x2e), (r27 + r24)[0x1c]);
    r32 = DYMsg(DYMsg(@selector(liveBadgeGrad)[0xb88], @selector(alloc)), @selector(initWithData:encoding:), r31, 4);
    if (r32) goto label_0x0fa4f0;
    r33 = DYCallSDK(CFStringConvertEncodingToNSStringEncoding, 0x632, r31, 4);
    r34 = DYMsg(DYMsg(@selector(liveBadgeGrad)[0xb88], @selector(alloc)), @selector(initWithData:encoding:), r31, r33);
    r35 = DYMsg(r34, @selector(length));
    if (!r35) goto label_0x0fa990;
    r36 = DYMsg(r34, @selector(hasSuffix:), @"/");
    if ((r36 & 1)) goto label_0x0fa898;
    r37 = DYMsg(r34, @selector(hasPrefix:), @"__MACOSX/");
    if ((r37 & 1)) goto label_0x0fa898;
    r38 = DYMsg(r34, @selector(lastPathComponent));
    r39 = DYMsg(r38, @selector(isEqualToString:), @".DS_Store");
    if (!(r39 & 1)) goto label_0x0fa558;
    goto label_0x0fa898;
    r40 = DYMsg(r34, @selector(length));
    if (!r40) goto label_0x0fa5f0;
    r41 = DYMsg(r34, @selector(stringByReplacingOccurrencesOfString:withString:), @"\\", @"/");
    r42 = DYMsg(r41, @selector(hasPrefix:), @"/");
    if (!r42) goto label_0x0fa5bc;
    r43 = DYMsg(r41, @selector(substringFromIndex:), 1);
    goto label_0x0fa594;

label_0x0fa5bc: ;
    r44 = DYMsg(r43, @selector(containsString:), @"__MACOSX/");
    if ((r44 & 1)) goto label_0x0fa5e4;
    r45 = DYMsg(r43, @selector(hasPrefix:), @"__MACOSX");
    if (!(r45 & 1)) goto label_0x0fa5fc;

label_0x0fa5e4: ;
    goto label_0x0fa708;

label_0x0fa5f0: ;
    goto label_0x0fa710;
    r46 = DYMsg(r43, @selector(componentsSeparatedByString:), @"/");
    r47 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r48 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x290, 16);
    if (!r48) goto label_0x0fa6c0;

label_0x0fa64c: ;

label_0x0fa650: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0fa660;
    r49 = DYCallSDK(objc_enumerationMutation, r46);

label_0x0fa660: ;
    r50 = DYMsg(v8[0], @selector(length));
    if (!r50) goto label_0x0fa6a0;
    r51 = DYMsg(v8[0], @selector(isEqualToString:), @".");
    if ((r51 & 1)) goto label_0x0fa6a0;
    r52 = DYMsg(v8[0], @selector(isEqualToString:), @"..");
    if ((r52 & 1)) goto label_0x0fa6f0;
    r53 = DYMsg(r47, @selector(addObject:), v8[0]);
    if ((0 + 1) < r48) goto label_0x0fa650;
    r54 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x290, 16);
    if (r54) goto label_0x0fa64c;
    r55 = DYMsg(r47, @selector(count));
    if (!r55) goto label_0x0fa6f4;
    r56 = DYMsg(r47, @selector(componentsJoinedByString:), @"/");
    goto label_0x0fa6f8;

label_0x0fa6f4: ;

label_0x0fa6f8: ;
    r57 = DYMsg(0, @selector(precomposedStringWithCanonicalMapping));
    r58 = DYMsg(r57, @selector(lowercaseString));
    r59 = DYMsg(0, @selector(length));
    if (!r59) goto label_0x0fa9a4;
    r60 = DYMsg(0, @selector(isEqualToString:), r34);
    if (!r60) goto label_0x0fa9a4;
    r61 = DYMsg(r29, @selector(containsObject:), r58);
    if ((r61 & 1)) goto label_0x0fa9a4;
    if ((r27 + r24)[0x18] > 0x1800000) goto label_0x0fa9a4;
    r62 = DYMsg(r29, @selector(addObject:), r58);
    if (((r27 + r24)[0x18] + 0x1e) > r28) goto label_0x0fa9a4;
    if ((*(r27 + (r27 + r24)[0x18])) != 0x4034b50) goto label_0x0fa9a4;
    tmp63 = (((r27 + (r27 + r24)[0x18])[0x1a] + ((r27 + r24)[0x18] + 0x1e)) + (r27 + (r27 + r24)[0x18])[0x1c]);
    if ((tmp63 + (r27 + r24)[0x14]) hi (r27 + (r27 + r24)[0x18])[0x1c]) goto label_0x0fa9a4;
    if ((r27 + r24)[0xa] == 8) goto label_0x0fa810;
    if ((r27 + r24)[0xa]) goto label_0x0fa9c8;
    r64 = DYMsg(objc_getClass("NSData"), @selector(dataWithBytes:length:), (r27 + tmp63), (r27 + r24)[0x14]);
    goto label_0x0fa830;
    r65 = DYCallSDK(inflateInit2_, &local_0x120, -15, "1.2.12", 112);
    if (!r65) goto label_0x0fa8ac;

label_0x0fa830: ;
    if (!0) goto label_0x0fa9d0;
    r66 = DYMsg(0, @selector(length));
    if (r66 != (r27 + r24)[0x18]) goto label_0x0fa9d0;
    r67 = DYMsg(0, @selector(bytes));
    r68 = DYMsg(0, @selector(length));
    r69 = DYCallSDK(crc32, 0, r67, r68);
    if (r69 != (r27 + r24)[0x10]) goto label_0x0fa9d0;
    r70 = DYMsg(r69, @selector(setObject:forKeyedSubscript:), 0, r67);

label_0x0fa898: ;
    goto label_0x0fa420;

label_0x0fa8ac: ;
    r71 = DYMsg(objc_getClass("NSMutableData"), @selector(dataWithCapacity:), (((w9 - 1) == 0) ? v9 : 0x8000));

label_0x0fa8f0: ;
    if (0) goto label_0x0fa950;
    r72 = DYCallSDK(inflate, &local_0x120, 0);
    if (0x4000 == 0x4000) goto label_0x0fa92c;
    r73 = DYMsg(r71, @selector(appendBytes:length:), &local_0x290, (0x4000 - 0x4000));
    r74 = DYMsg(r71, @selector(length));
    if (r74 < 0x1800001) goto label_0x0fa8f0;
    r75 = DYCallSDK(inflateEnd, &local_0x120, 0, &local_0x290, (0x4000 - 0x4000));
    goto label_0x0fa964;

label_0x0fa950: ;
    r76 = DYCallSDK(inflateEnd, &local_0x120);

label_0x0fa964: ;
    if (!((0 == 1) ? DYVal(r71 ) : DYVal(0))) goto label_0x0fa9d0;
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
    r1 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(orderedSetWithArray:), ids);
    r2 = DYMsg(r1, @selector(array));
    r3 = DYMsg(self, @selector(reloadCatalogFromDisk));
    r4 = DYMsg(r2, @selector(count));
    if (!r4) goto label_0x0fab10;
    r5 = DYMsg(r2, @selector(count));
    if (r5 > 5) goto label_0x0fab10;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r6) goto label_0x0fab18;

label_0x0faa84: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x0faa94;
    r7 = DYCallSDK(objc_enumerationMutation, r2);

label_0x0faa94: ;
    r8 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r9 = DYMsg(r8, @selector(instanceCountForCardId:), v8[0]);
    if (!r9) goto label_0x0faac0;
    goto label_0x0faaf4;

label_0x0faac0: ;
    r10 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r11 = DYMsg(r10, @selector(addInstanceOfCardId:), v8[0]);
    if ((0 + 1) < r6) goto label_0x0faa88;
    r12 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r12) goto label_0x0faa84;
    goto label_0x0fab1c;

label_0x0fab10: ;
    goto label_0x0fab28;

label_0x0fab18: ;

label_0x0fab28: ;
    r13 = DYMsg(DYMsg(objc_getClass("TKKSCardImportResult"), @selector(alloc)), @selector(init));
    r14 = DYMsg(r2, @selector(count));
    r15 = DYMsg(r13, @selector(setImportedCount:), r14);
    r16 = DYMsg(r13, @selector(setFailedCount:), failedCount);
    r17 = DYMsg(r13, @selector(setAutoAddedCount:), 0);
    r18 = DYMsg(r13, @selector(setImportedCardIds:), r2);
    r19 = DYMsg(r2, @selector(count));
    if (!r19) goto label_0x0fab84;
    r20 = DYMsg(r2, @selector(count));
    if (!0) goto label_0x0fabac;
    goto label_0x0fabb8;

label_0x0fab84: ;
    tmp21 = ((failedCount == 0) ? DYVal(@"未发现待导入文件" ) : DYVal(@"导入失败。请选择含有效 card.json 和 index.html 的 .naiwacard，或仅含此格式的 ZIP 合集。"));
    r22 = DYMsg(r13, @selector(setSummaryText:), tmp21);
    if (failedCount) goto label_0x0fabd8;
    goto label_0x0fac1c;

label_0x0fabac: ;

label_0x0fabb8: ;
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), v2);
    r24 = DYMsg(r13, @selector(setSummaryText:), r23);
    if (!failedCount) goto label_0x0fac1c;
    r25 = DYMsg(r2, @selector(count));
    if (!r25) goto label_0x0fac1c;
    r26 = DYMsg(r13, @selector(summaryText));
    r27 = DYMsg(r26, @selector(stringByAppendingFormat:), @" 另有 %lu 项导入失败，请检查格式及重复 ID。");
    r28 = DYMsg(r13, @selector(setSummaryText:), r27);
    r29 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x30, r27);
    if (stack_chk_guard != &hook_or_fn_0x0fc2f4) goto label_0x0fac68;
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
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(importFileURLs, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xb0, 16);
    if (!r2) goto label_0x0fadb4;

label_0x0faccc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0facdc;
    r3 = DYCallSDK(objc_enumerationMutation, importFileURLs);

label_0x0facdc: ;
    r4 = DYMsg(v8[0], @selector(startAccessingSecurityScopedResource));
    r5 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfURL:options:error:), v8[0], 1, 0);
    if (!r4) goto label_0x0fad14;
    r6 = DYMsg(v8[0], @selector(stopAccessingSecurityScopedResource));

label_0x0fad14: ;
    r7 = DYMsg(v8[0], @selector(lastPathComponent));
    if (r5) goto label_0x0fad68;
    r8 = DYMsg(objc_getClass("NSData"), @selector(data));

label_0x0fad68: ;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa0, &local_0x90, 2);
    r10 = DYMsg(r1, @selector(addObject:), r9);
    if (r5) goto label_0x0fad94;
    if ((0 + 1) < r2) goto label_0x0facd0;
    r11 = DYMsg(importFileURLs, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xb0, 16);
    if (r11) goto label_0x0faccc;

label_0x0fadb4: ;
    r12 = DYCallSDK(dispatch_async, v10[0x10], &local_0x18);
    if (stack_chk_guard != &hook_or_fn_0x0fc198) goto label_0x0fae1c;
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
    r1 = DYCallSDK(dispatch_async, self[0x10], &local_0x0, completion);
    return;
}

// [0x0fae70..0x0faf48]
- (void)presentSystemDocumentPickerFromViewController:(id)presentSystemDocumentPickerFromViewController completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    if (!presentSystemDocumentPickerFromViewController) goto label_0x0faf34;
    r1 = DYMsg(self, @selector(setPendingPickerCompletion:), completion);
    r2 = DYMsg(objc_getClass("UTType"), @selector(typeWithFilenameExtension:conformingToType:), @"naiwacard", DYVal(UTTypeData));
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    r4 = DYMsg(DYMsg(objc_getClass("UIDocumentPickerViewController"), @selector(alloc)), @selector(initForOpeningContentTypes:asCopy:), r3, 1);
    r5 = DYMsg(r4, @selector(setDelegate:), self);
    r6 = DYMsg(r4, @selector(setAllowsMultipleSelection:), 1);
    r7 = DYMsg(presentSystemDocumentPickerFromViewController, @selector(presentViewController:animated:completion:), r4, 1, 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x0faf44;
    return;

label_0x0faf44: ;

label_0x0faf34: ;
    return;
}

// [0x0faf48..0x0faf90]
- (void)documentPicker:(id)documentPicker didPickDocumentsAtURLs:(id)didPickDocumentsAtURLs {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(pendingPickerCompletion));
    r2 = DYMsg(self, @selector(setPendingPickerCompletion:), 0);
    r3 = DYMsg(self, @selector(importFileURLs:completion:), didPickDocumentsAtURLs, r1);
    return;
}

// [0x0faf90..0x0faf98]
- (void)documentPickerWasCancelled:(id)documentPickerWasCancelled {
    DYMsg(self, @selector(setPendingPickerCompletion:), 0);
    return;
}

// [0x0faf98..0x0fb010]
- (void)stopLocalServer {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    if (!self[0x40]) goto label_0x0fafb8;
    r1 = DYCallSDK(dispatch_source_cancel, self[0x40]);
    *(self + 0x40) = 0;

label_0x0fafb8: ;
    if (((self[0x8] >> 31) & 1)) goto label_0x0fafcc;
    r2 = DYCallSDK(close, self[0x8]);
    *(self + 0x8) = -1;

label_0x0fafcc: ;
    if (self[0x38] == DYVal(UIBackgroundTaskInvalid)) goto label_0x0fb008;
    *(self + 0x38) = DYVal(UIBackgroundTaskInvalid);
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);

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
    r2 = DYMsg(objc_getClass("NSMutableData"), @selector(data));
    r3 = DYMsg(@"\r\n\r\n", @selector(dataUsingEncoding:), 4);
    r4 = DYCallSDK(setsockopt, handleClientSocket, 0xffff, 0x1006, &local_0x120);
    r5 = DYMsg(r2, @selector(length));
    if (20) goto label_0x0fb1dc;
    r6 = DYCallSDK(recv, handleClientSocket, &local_0x1f0, 0x2000, 0);
    if (r6 < 1) goto label_0x0fb1dc;
    r7 = DYMsg(r2, @selector(appendBytes:length:), &local_0x1f0, r6);
    r8 = DYMsg(r2, @selector(length));
    r9 = DYMsg(r2, @selector(rangeOfData:options:range:), r3, 0, 0);
    if (r9 == 9223372036854775807) goto label_0x0fb0a8;
    r10 = DYMsg(r2, @selector(subdataWithRange:), 0);
    r11 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r10, 4);
    r12 = DYMsg(((r11 == 0) ? DYVal(@"" ) : DYVal(r11)), @selector(componentsSeparatedByString:), @"\r\n");
    r13 = DYMsg(r12, @selector(firstObject));
    r14 = DYMsg(((r13 == 0) ? DYVal(@"" ) : DYVal(r13)), @selector(hasPrefix:), @"GET ");
    if (!r14) goto label_0x0fb1e4;
    r15 = DYMsg(@"<!doctype html><html lang='zh-CN'><head><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1,maximum-scale=1'><title>NaiwaCard 本机导入</title><style>body{margin:0;padding:24px 18px;font-family:-apple-system,BlinkMacSystemFont,sans-serif;background:linear-gradient(155deg,#0f172a,#1e1b4b);color:#f8fafc;min-height:100vh;box-sizing:border-box}.card{max-width:460px;margin:0 auto;background:rgba(255,255,255,.09);border:1px solid rgba(255,255,255,.18);border-radius:24px;padding:22px;backdrop-filter:blur(18px)}h1{font-size:20px;margin:0 0 8px}p{font-size:13px;color:#cbd5e1;line-height:1.55;margin:0 0 16px}.btn{display:block;width:100%;padding:14px;border-radius:16px;border:0;font-size:15px;font-weight:700;color:#fff;background:linear-gradient(135deg,#6366f1,#ec4899);cursor:pointer;text-align:center;box-sizing:border-box}input[type=file]{display:none}#log{margin-top:14px;font-size:13px;line-height:1.6;color:#e2e8f0;white-space:pre-wrap;background:rgba(0,0,0,.28);border-radius:14px;padding:12px;display:none}</style></head><body><div class='card'><h1>NaiwaCard 卡片工坊</h1><p>选择一张或多张 <b>.naiwacard</b>，也可以选择只包含这种卡片的 <b>.zip</b> 合集。每个上传文件最大 64 MiB。</p><label class='btn' for='f'>选择卡片或合集</label><input id='f' type='file' multiple accept='.naiwacard,.zip,application/zip,application/octet-stream'><div id='log'></div></div><script>const inp=document.getElementById('f'),log=document.getElementById('log');inp.addEventListener('change',async()=>{  const files=Array.from(inp.files||[]); if(!files.length)return;  log.style.display='block'; log.textContent='⏳ 正在上传并解包校验 '+files.length+' 个文件…';  let ok=0,fail=0,msgs=[];  for(const file of files){    try{      const r=await fetch('/upload?name='+encodeURIComponent(file.name),{method:'POST',body:file});      const j=await r.json();      ok+=(j.imported||0); fail+=(j.failed||0); if(j.summary)msgs.push(j.summary);    }catch(e){fail++; msgs.push(file.name+' 上传失败: '+e);}  }  log.textContent='导入结果（新增/更新 '+ok+' 张，失败 '+fail+' 项）\\n'+msgs.join('\\n')+'\\n\\n切回抖音「Naiwa 卡片工坊」查看模板库。';});</script></body></html>", @selector(dataUsingEncoding:), 4);
    r16 = hook_or_fn_0x0fbcd8(handleClientSocket, 200, @"text/html; charset=utf-8", r15);
    r17 = DYCallSDK(close, handleClientSocket, 200, @"text/html; charset=utf-8", r15);
    goto label_0x0fb704;
    r18 = DYCallSDK(close, handleClientSocket, 200, @"text/html; charset=utf-8", r15);
    goto label_0x0fb710;

label_0x0fb1e4: ;
    r19 = DYMsg(((r13 == 0) ? DYVal(@"" ) : DYVal(r13)), @selector(hasPrefix:), @"POST /upload");
    if (!r19) goto label_0x0fb2f0;
    r20 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x170, 16);
    if (!r20) goto label_0x0fb2c8;

label_0x0fb228: ;

label_0x0fb22c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0fb23c;
    r21 = DYCallSDK(objc_enumerationMutation, r12);

label_0x0fb23c: ;
    r22 = DYMsg(v8[0], @selector(lowercaseString));
    r23 = DYMsg(r22, @selector(hasPrefix:), @"content-length:");
    if (!r23) goto label_0x0fb2ac;
    r24 = DYMsg(v8[0], @selector(substringFromIndex:), 15);
    r25 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceCharacterSet));
    r26 = DYMsg(r24, @selector(stringByTrimmingCharactersInSet:), r25);
    r27 = DYMsg(r26, @selector(longLongValue));
    if ((0 + 1) < r20) goto label_0x0fb22c;
    r28 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x170, 16);
    if (r28) goto label_0x0fb228;
    r29 = DYMsg(((r13 == 0) ? DYVal(@"" ) : DYVal(r13)), @selector(rangeOfString:), @"name=");
    if (r29 != 9223372036854775807) goto label_0x0fb330;
    goto label_0x0fb3e0;

label_0x0fb2f0: ;
    r30 = DYMsg(@"Unsupported", @selector(dataUsingEncoding:), 4);
    r31 = hook_or_fn_0x0fbcd8(handleClientSocket, 400, @"text/plain", r30);
    r32 = DYCallSDK(close, handleClientSocket, 400, @"text/plain", r30);
    goto label_0x0fb704;

label_0x0fb330: ;
    r33 = DYMsg(((r13 == 0) ? DYVal(@"" ) : DYVal(r13)), @selector(substringFromIndex:), (v0 + v1));
    r34 = DYMsg(r33, @selector(rangeOfString:), @" ");
    if (r34 == 9223372036854775807) goto label_0x0fb378;
    r35 = DYMsg(r33, @selector(substringToIndex:), r34);

label_0x0fb378: ;
    r36 = DYMsg(r35, @selector(rangeOfString:), @"&");
    if (r36 == 9223372036854775807) goto label_0x0fb3ac;
    r37 = DYMsg(r35, @selector(substringToIndex:), r36);

label_0x0fb3ac: ;
    r38 = DYMsg(r37, @selector(stringByRemovingPercentEncoding));
    r39 = DYMsg(r38, @selector(length));
    if (!r39) goto label_0x0fb3d0;
    goto label_0x0fb3d8;

label_0x0fb3d0: ;

label_0x0fb3e0: ;
    if ((r27 + -67108865) > -67108865) goto label_0x0fb42c;
    r40 = DYMsg(@"{\"imported\":0,\"failed\":1,\"summary\":\"文件为空或超过64MB\"}", @selector(dataUsingEncoding:), 4);
    r41 = hook_or_fn_0x0fbcd8(handleClientSocket, 400, @"application/json; charset=utf-8", r40);
    r42 = DYCallSDK(close, handleClientSocket, 400, @"application/json; charset=utf-8", r40);
    goto label_0x0fb6fc;

label_0x0fb42c: ;
    r43 = DYMsg(objc_getClass("NSMutableData"), @selector(dataWithCapacity:), r27);
    r44 = DYMsg(r2, @selector(length));
    if (r44 ls (r9 + &local_0x1f0)) goto label_0x0fb480;
    r45 = DYMsg(r2, @selector(bytes));
    r46 = DYMsg(r2, @selector(length));
    r47 = DYMsg(r43, @selector(appendBytes:length:), (r45 + (r9 + &local_0x1f0)), (r46 - (r9 + &local_0x1f0)));
    r48 = DYMsg(r43, @selector(length));
    if (r48 >= r27) goto label_0x0fb4b0;
    r49 = DYCallSDK(recv, handleClientSocket, &local_0x1f0, 0x2000, 0);
    if (r49 < 1) goto label_0x0fb4b0;
    r50 = DYMsg(r43, @selector(appendBytes:length:), &local_0x1f0, r49);
    goto label_0x0fb480;

label_0x0fb4b0: ;
    r51 = DYCallSDK(dispatch_sync, r1[0x10], &local_0x70);
    r52 = DYMsg(g_data_0x773eb0, @selector(importedCount));
    r53 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r52);
    r54 = DYMsg(g_data_0x773ed0, @selector(failedCount));
    r55 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r54);
    r56 = DYMsg(g_data_0x773ef0, @selector(autoAddedCount));
    r57 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r56);
    r58 = DYMsg(g_data_0x75ee90, @selector(summaryText));
    r59 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x150, &local_0x130, 4);
    r60 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), r59, 0, 0);
    if (!r60) goto label_0x0fb644;
    goto label_0x0fb65c;

label_0x0fb644: ;
    r61 = DYMsg(objc_getClass("NSData"), @selector(data));
    r62 = hook_or_fn_0x0fbcd8(handleClientSocket, 200, @"application/json; charset=utf-8", r61);
    r63 = DYCallSDK(close, handleClientSocket, 200, @"application/json; charset=utf-8", r61);
    r64 = DYMsg(r1, @selector(pendingSafariCompletion));
    if (!r64) goto label_0x0fb6d4;
    if (!@selector(nativeDescRow)) goto label_0x0fb6d4;
    r65 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x40, @"application/json; charset=utf-8", r61);
    r66 = __Block_object_dispose(&local_0xb0, 8, @"application/json; charset=utf-8", r61);
    if (stack_chk_guard != &local_0xb0) goto label_0x0fb730;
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
    r1 = DYMsg(self, @selector(stopLocalServer));
    r2 = DYMsg(self, @selector(setPendingSafariCompletion:), completion);
    r3 = DYCallSDK(socket, 2, 1, 0);
    if (((r3 >> 31) & 1)) goto label_0x0fb7c4;
    r4 = DYCallSDK(setsockopt, r3, 0xffff, 4, (v29 - 0x7c));
    r5 = DYCallSDK(bind, r3, (v29 - 0x78), 16, (v29 - 0x7c));
    if (r5) goto label_0x0fb7c0;
    r6 = DYCallSDK(listen, r3, 8, 16, (v29 - 0x7c));
    if (!r6) goto label_0x0fb7d8;
    r7 = DYCallSDK(close, r3, 8, 16, (v29 - 0x7c));
    if (stack_chk_guard != 0x100007f) goto label_0x0fb9c0;
    return;

label_0x0fb7d8: ;
    r8 = DYCallSDK(getsockname, r3, (v29 - 0x78), (v29 - 0x80));
    if (!r8) goto label_0x0fb7fc;
    r9 = DYCallSDK(close, r3, (v29 - 0x78), (v29 - 0x80));
    goto label_0x0fb7c4;

label_0x0fb7fc: ;
    r10 = DYMsg(self, @selector(setServerFD:), r3);
    *(v29 - 0x88) = /* weak */ self;
    r11 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x90, r3);
    r12 = DYCallSDK(dispatch_get_global_queue, 17, 0, r3);
    r13 = DYCallSDK(dispatch_source_create, dispatch_source_type_timer, 0, 0, r12);
    r14 = DYCallSDK(dispatch_time, 0, 0x1bf08eb000, 0, r12);
    r15 = DYCallSDK(dispatch_source_set_timer, r13, r14, -1, 0x3b9aca00);
    r16 = DYCallSDK(dispatch_source_set_event_handler, r13, &local_0x68, -1, 0x3b9aca00);
    r17 = DYMsg(self, @selector(setServerStopTimer:), r13);
    r18 = DYCallSDK(dispatch_resume, r13, &local_0x68, r13, 0x3b9aca00);
    r19 = DYCallSDK(dispatch_get_global_queue, 25, 0, r13, 0x3b9aca00);
    r20 = DYCallSDK(dispatch_async, r19, &local_0x38, r13, 0x3b9aca00);
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"http://127.0.0.1:%u/");
    r22 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r21);
    r23 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x10, r21, 0x3b9aca00);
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


// [0x0fc820..0x0fc86c]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d1c0 != -1) goto label_0x0fc854;

label_0x0fc83c: ;
    return g_data_0x88d1b8;

label_0x0fc854: ;
    r1 = DYCallSDK(dispatch_once, 0x88d1c0, __global_block_0x0fc86c);
    goto label_0x0fc83c;
    return (id)DYVal();
}

@end
