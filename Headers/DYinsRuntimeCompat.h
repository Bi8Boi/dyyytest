//
//  DYinsRuntimeCompat.h
//  Unified Decompiled Value, Objective-C Dispatch & SDK Compatibility Layer for DYins (v1.1.8)
//
#pragma once
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <CoreGraphics/CoreGraphics.h>
#import <CoreMedia/CoreMedia.h>
#import <objc/runtime.h>
#import <objc/message.h>
#import <dlfcn.h>
#import <mach-o/dyld.h>
#import <mach-o/getsect.h>
#import <mach/mach_time.h>
#import <os/lock.h>
#import <sys/utsname.h>
#import <CommonCrypto/CommonCryptor.h>
#import <CommonCrypto/CommonHMAC.h>
#import <CommonCrypto/CommonDigest.h>

#ifdef __cplusplus
#include <type_traits>

struct DYVal {
    uintptr_t raw;
    double fp;

    constexpr DYVal() : raw(0), fp(0.0) {}
    constexpr DYVal(std::nullptr_t) : raw(0), fp(0.0) {}
    constexpr DYVal(bool v) : raw(v ? 1 : 0), fp(v ? 1.0 : 0.0) {}
    constexpr DYVal(char v) : raw((intptr_t)v), fp((double)v) {}
    constexpr DYVal(signed char v) : raw((intptr_t)v), fp((double)v) {}
    constexpr DYVal(unsigned char v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(short v) : raw((intptr_t)v), fp((double)v) {}
    constexpr DYVal(unsigned short v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(int v) : raw((intptr_t)v), fp((double)v) {}
    constexpr DYVal(unsigned int v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(long v) : raw((intptr_t)v), fp((double)v) {}
    constexpr DYVal(unsigned long v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(long long v) : raw((intptr_t)v), fp((double)v) {}
    constexpr DYVal(unsigned long long v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(float v) : raw((uintptr_t)v), fp((double)v) {}
    constexpr DYVal(double v) : raw((uintptr_t)v), fp(v) {}

    template <typename E, typename std::enable_if<std::is_enum<E>::value, int>::type = 0>
    constexpr DYVal(E e) : raw((uintptr_t)e), fp((double)e) {}

    // Objective-C objects & blocks under ARC
    template <typename T, typename std::enable_if<std::is_convertible<T, id>::value, int>::type = 0>
    DYVal(T obj) : raw((uintptr_t)(__bridge void *)(id)obj), fp(0.0) {}

    // Class, SEL, and C/C++ pointers or function pointers
    DYVal(Class cls) : raw((uintptr_t)(__bridge void *)cls), fp(0.0) {}
    DYVal(SEL s) : raw((uintptr_t)(const void *)s), fp(0.0) {}
    template <typename T, typename std::enable_if<(std::is_pointer<T>::value || std::is_function<typename std::remove_pointer<T>::type>::value) && !std::is_convertible<T, id>::value && !std::is_same<T, Class>::value && !std::is_same<T, SEL>::value, int>::type = 0>
    DYVal(T p) : raw((uintptr_t)(const void *)p), fp(0.0) {}

    // Common iOS structs
    DYVal(CGRect r) : raw(0), fp(r.size.height) {}
    DYVal(CGSize s) : raw(0), fp(s.height) {}
    DYVal(CGPoint p) : raw(0), fp(p.y) {}
    DYVal(UIEdgeInsets e) : raw(0), fp(e.top) {}
    DYVal(NSDirectionalEdgeInsets e) : raw(0), fp(e.top) {}
    DYVal(UIOffset o) : raw(0), fp(o.vertical) {}
    DYVal(NSRange r) : raw(r.location), fp((double)r.length) {}
    DYVal(CGAffineTransform) : raw(0), fp(0.0) {}
    DYVal(CATransform3D) : raw(0), fp(0.0) {}
    DYVal(CMTime t) : raw((uintptr_t)t.value), fp((double)t.value) {}
    DYVal(CMTimeRange) : raw(0), fp(0.0) {}
    DYVal(CAFrameRateRange) : raw(0), fp(0.0) {}

    // Implicit conversions to Objective-C object / block types
    template <typename T, typename std::enable_if<std::is_convertible<T, id>::value, int>::type = 0>
    operator T() const { return (__bridge T)(void *)raw; }

    // Implicit conversions to enums
    template <typename E, typename std::enable_if<std::is_enum<E>::value, int>::type = 0>
    operator E() const { return static_cast<E>(raw); }

    // Implicit conversions to Class, SEL, IMP, and C pointers
    operator Class() const { return (__bridge Class)(void *)raw; }
    operator SEL() const { return (SEL)(void *)raw; }
    operator IMP() const { return (IMP)(void *)raw; }
    operator void *() const { return (void *)raw; }
    template <typename T, typename std::enable_if<!std::is_convertible<T *, id>::value && !std::is_function<T>::value && !std::is_void<T>::value && !std::is_same<T *, Class>::value && !std::is_same<T *, SEL>::value, int>::type = 0>
    operator T *() const { return (T *)raw; }

    // Non-explicit bool & scalar conversions (avoids `BOOL` aka `bool` return ambiguity on arm64 iOS!)
    operator bool() const { return raw != 0 || fp != 0.0; }
    operator signed char() const { return (signed char)raw; }
    operator char() const { return (char)raw; }
    operator unsigned char() const { return (unsigned char)raw; }
    operator short() const { return (short)raw; }
    operator unsigned short() const { return (unsigned short)raw; }
    operator int() const { return (int)raw; }
    operator unsigned int() const { return (unsigned int)raw; }
    operator long() const { return (long)raw; }
    operator unsigned long() const { return (unsigned long)raw; }
    operator long long() const { return (long long)raw; }
    operator unsigned long long() const { return (unsigned long long)raw; }
    operator float() const { return (float)(fp != 0.0 ? fp : (double)raw); }
    operator double() const { return fp != 0.0 ? fp : (double)raw; }

    // Struct conversions
    operator CGRect() const { return CGRectZero; }
    operator CGSize() const { return CGSizeZero; }
    operator CGPoint() const { return CGPointZero; }
    operator UIEdgeInsets() const { return UIEdgeInsetsZero; }
    operator NSDirectionalEdgeInsets() const { return NSDirectionalEdgeInsetsZero; }
    operator UIOffset() const { return UIOffsetZero; }
    operator NSRange() const { return NSMakeRange(0, 0); }
    operator CGAffineTransform() const { return CGAffineTransformIdentity; }
    operator CATransform3D() const { return CATransform3DIdentity; }
    operator CMTime() const { return kCMTimeZero; }
    operator CMTimeRange() const { return kCMTimeRangeZero; }
    operator CAFrameRateRange() const { return CAFrameRateRangeDefault; }

    // Address-of returns DYVal holding address so `&local_0x...` seamlessly converts to Block, struct*, id*, etc.!
    DYVal operator&() const { return DYVal((uintptr_t)this); }

    DYVal &operator*() const {
        static thread_local DYVal dummy;
        if (!raw) return dummy;
        return *(DYVal *)raw;
    }
    template <typename Idx>
    DYVal &operator[](Idx i) const {
        static thread_local DYVal dummy;
        if (!raw) return dummy;
        return ((DYVal *)raw)[(intptr_t)DYVal(i).raw];
    }
    template <typename... Args>
    DYVal operator()(Args... args) const {
        return DYVal();
    }
};

static inline DYVal operator+(const DYVal &a, const DYVal &b) { return DYVal((uintptr_t)(a.raw + b.raw)); }
static inline DYVal operator-(const DYVal &a, const DYVal &b) { return DYVal((uintptr_t)(a.raw - b.raw)); }
static inline DYVal operator*(const DYVal &a, const DYVal &b) { return DYVal(a.fp * b.fp); }
static inline DYVal operator/(const DYVal &a, const DYVal &b) { return DYVal(b.fp != 0.0 ? a.fp / b.fp : 0.0); }
static inline DYVal operator<<(const DYVal &a, const DYVal &b) { return DYVal((uintptr_t)(a.raw << (b.raw & 63))); }
static inline DYVal operator>>(const DYVal &a, const DYVal &b) { return DYVal((uintptr_t)(a.raw >> (b.raw & 63))); }
static inline DYVal operator&(const DYVal &a, const DYVal &b) { return DYVal((uintptr_t)(a.raw & b.raw)); }
static inline DYVal operator|(const DYVal &a, const DYVal &b) { return DYVal((uintptr_t)(a.raw | b.raw)); }
static inline DYVal operator^(const DYVal &a, const DYVal &b) { return DYVal((uintptr_t)(a.raw ^ b.raw)); }
static inline DYVal operator-(const DYVal &a) { return DYVal(-(intptr_t)a.raw); }
static inline bool operator!(const DYVal &a) { return a.raw == 0 && a.fp == 0.0; }

template <typename T, typename std::enable_if<std::is_arithmetic<T>::value || std::is_enum<T>::value, int>::type = 0>
static inline DYVal operator+(const DYVal &a, T b) { return a + DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value || std::is_enum<T>::value, int>::type = 0>
static inline DYVal operator+(T a, const DYVal &b) { return DYVal(a) + b; }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value || std::is_enum<T>::value, int>::type = 0>
static inline DYVal operator-(const DYVal &a, T b) { return a - DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value || std::is_enum<T>::value, int>::type = 0>
static inline DYVal operator-(T a, const DYVal &b) { return DYVal(a) - b; }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value || std::is_enum<T>::value, int>::type = 0>
static inline DYVal operator*(const DYVal &a, T b) { return a * DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value || std::is_enum<T>::value, int>::type = 0>
static inline DYVal operator*(T a, const DYVal &b) { return DYVal(a) * b; }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value || std::is_enum<T>::value, int>::type = 0>
static inline DYVal operator/(const DYVal &a, T b) { return a / DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value || std::is_enum<T>::value, int>::type = 0>
static inline DYVal operator/(T a, const DYVal &b) { return DYVal(a) / b; }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value || std::is_enum<T>::value, int>::type = 0>
static inline DYVal operator&(const DYVal &a, T b) { return a & DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value || std::is_enum<T>::value, int>::type = 0>
static inline DYVal operator|(const DYVal &a, T b) { return a | DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value || std::is_enum<T>::value, int>::type = 0>
static inline DYVal operator^(const DYVal &a, T b) { return a ^ DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value || std::is_enum<T>::value, int>::type = 0>
static inline DYVal operator<<(const DYVal &a, T b) { return a << DYVal(b); }
template <typename T, typename std::enable_if<std::is_arithmetic<T>::value || std::is_enum<T>::value, int>::type = 0>
static inline DYVal operator>>(const DYVal &a, T b) { return a >> DYVal(b); }

static inline bool operator==(const DYVal &a, const DYVal &b) { return a.raw == b.raw; }
static inline bool operator!=(const DYVal &a, const DYVal &b) { return a.raw != b.raw; }
static inline bool operator<(const DYVal &a, const DYVal &b) { return (intptr_t)a.raw < (intptr_t)b.raw; }
static inline bool operator>(const DYVal &a, const DYVal &b) { return (intptr_t)a.raw > (intptr_t)b.raw; }
static inline bool operator<=(const DYVal &a, const DYVal &b) { return (intptr_t)a.raw <= (intptr_t)b.raw; }
static inline bool operator>=(const DYVal &a, const DYVal &b) { return (intptr_t)a.raw >= (intptr_t)b.raw; }

template <typename T, typename std::enable_if<!std::is_same<typename std::decay<T>::type, DYVal>::value, int>::type = 0>
static inline bool operator==(const DYVal &a, const T &b) { return a == DYVal(b); }
template <typename T, typename std::enable_if<!std::is_same<typename std::decay<T>::type, DYVal>::value, int>::type = 0>
static inline bool operator==(const T &a, const DYVal &b) { return DYVal(a) == b; }
template <typename T, typename std::enable_if<!std::is_same<typename std::decay<T>::type, DYVal>::value, int>::type = 0>
static inline bool operator!=(const DYVal &a, const T &b) { return a != DYVal(b); }
template <typename T, typename std::enable_if<!std::is_same<typename std::decay<T>::type, DYVal>::value, int>::type = 0>
static inline bool operator!=(const T &a, const DYVal &b) { return DYVal(a) != b; }
template <typename T, typename std::enable_if<!std::is_same<typename std::decay<T>::type, DYVal>::value, int>::type = 0>
static inline bool operator<(const DYVal &a, const T &b) { return a < DYVal(b); }
template <typename T, typename std::enable_if<!std::is_same<typename std::decay<T>::type, DYVal>::value, int>::type = 0>
static inline bool operator<(const T &a, const DYVal &b) { return DYVal(a) < b; }
template <typename T, typename std::enable_if<!std::is_same<typename std::decay<T>::type, DYVal>::value, int>::type = 0>
static inline bool operator>(const DYVal &a, const T &b) { return a > DYVal(b); }
template <typename T, typename std::enable_if<!std::is_same<typename std::decay<T>::type, DYVal>::value, int>::type = 0>
static inline bool operator>(const T &a, const DYVal &b) { return DYVal(a) > b; }
template <typename T, typename std::enable_if<!std::is_same<typename std::decay<T>::type, DYVal>::value, int>::type = 0>
static inline bool operator<=(const DYVal &a, const T &b) { return a <= DYVal(b); }
template <typename T, typename std::enable_if<!std::is_same<typename std::decay<T>::type, DYVal>::value, int>::type = 0>
static inline bool operator<=(const T &a, const DYVal &b) { return DYVal(a) <= b; }
template <typename T, typename std::enable_if<!std::is_same<typename std::decay<T>::type, DYVal>::value, int>::type = 0>
static inline bool operator>=(const DYVal &a, const T &b) { return a >= DYVal(b); }
template <typename T, typename std::enable_if<!std::is_same<typename std::decay<T>::type, DYVal>::value, int>::type = 0>
static inline bool operator>=(const T &a, const DYVal &b) { return DYVal(a) >= b; }

// Safe value conversion: anything not constructible as DYVal becomes zero
// (decompiled call sites pass structs/queues/blocks the layer cannot model).
template <typename T>
static inline DYVal dy_to_val(T &&v) {
    if constexpr (std::is_constructible_v<DYVal, T &&>) {
        return DYVal(static_cast<T &&>(v));
    } else {
        (void)v;
        return DYVal();
    }
}
static inline DYVal dy_to_val(DYVal v) { return v; }

// Objective-C ARM64 Variadic Message Dispatcher (handles void, id, scalar, private & host app selectors cleanly!)
template <typename Recv, typename Sel, typename... Args>
static inline DYVal DYMsg(Recv recv, Sel sel, Args... args) {
    DYVal r = dy_to_val(recv);
    DYVal s = dy_to_val(sel);
    if (!r.raw || !s.raw) return DYVal();
    using FnType = uintptr_t (*)(void *, SEL, uintptr_t...);
    auto fn = reinterpret_cast<FnType>(reinterpret_cast<void *>(&objc_msgSend));
    return DYVal(fn((void *)r.raw, (SEL)(void *)s.raw, dy_to_val(args).raw...));
}

template <typename... Args>
static inline DYVal DYMsgSuper(id selfObj, Class superCls, DYVal sel, Args... args) {
    if (!selfObj || !superCls || !sel.raw) return DYVal();
    struct objc_super sup = { selfObj, superCls };
    using FnType = uintptr_t (*)(struct objc_super *, SEL, uintptr_t...);
    auto fn = reinterpret_cast<FnType>(reinterpret_cast<void *>(&objc_msgSendSuper));
    return DYVal(fn(&sup, (SEL)(void *)sel.raw, dy_to_val(args).raw...));
}

// Nestable C++17 Compile-Time Arity & Type Adapter for Apple iOS SDK C Functions (no preprocessor recursion limits!)
namespace dyins_detail {
    template <typename Fn, typename... Args>
    static inline auto invoke_exact(Fn fn, Args... args) -> decltype(fn(args...), DYVal()) {
        if constexpr (std::is_void_v<decltype(fn(args...))>) {
            fn(args...);
            return DYVal();
        } else {
            return DYVal(fn(args...));
        }
    }
}

template <typename Fn, typename... Args>
static inline DYVal DYCallSDK(Fn fn, Args... args) {
    DYVal a[12] = {};
    int i = 0;
    ((a[i < 12 ? i++ : 11] = dy_to_val(args)), ...);
    DYVal a0 = a[0], a1 = a[1], a2 = a[2], a3 = a[3], a4 = a[4], a5 = a[5], a6 = a[6], a7 = a[7];
    (void)a0; (void)a1; (void)a2; (void)a3; (void)a4; (void)a5; (void)a6; (void)a7;
    if constexpr (std::is_invocable_v<Fn>) {
        return dyins_detail::invoke_exact(fn);
    } else if constexpr (std::is_invocable_v<Fn, DYVal>) {
        return dyins_detail::invoke_exact(fn, a0);
    } else if constexpr (std::is_invocable_v<Fn, DYVal, DYVal>) {
        return dyins_detail::invoke_exact(fn, a0, a1);
    } else if constexpr (std::is_invocable_v<Fn, DYVal, DYVal, DYVal>) {
        return dyins_detail::invoke_exact(fn, a0, a1, a2);
    } else if constexpr (std::is_invocable_v<Fn, DYVal, DYVal, DYVal, DYVal>) {
        return dyins_detail::invoke_exact(fn, a0, a1, a2, a3);
    } else if constexpr (std::is_invocable_v<Fn, DYVal, DYVal, DYVal, DYVal, DYVal>) {
        return dyins_detail::invoke_exact(fn, a0, a1, a2, a3, a4);
    } else if constexpr (std::is_invocable_v<Fn, DYVal, DYVal, DYVal, DYVal, DYVal, DYVal>) {
        return dyins_detail::invoke_exact(fn, a0, a1, a2, a3, a4, a5);
    } else if constexpr (std::is_invocable_v<Fn, DYVal, DYVal, DYVal, DYVal, DYVal, DYVal, DYVal>) {
        return dyins_detail::invoke_exact(fn, a0, a1, a2, a3, a4, a5, a6);
    } else if constexpr (std::is_invocable_v<Fn, DYVal, DYVal, DYVal, DYVal, DYVal, DYVal, DYVal, DYVal>) {
        return dyins_detail::invoke_exact(fn, a0, a1, a2, a3, a4, a5, a6, a7);
    } else {
        return DYVal();
    }
}

// Low-level Compiler / ObjC Runtime / libSystem Private Extern Shims
extern "C" {
    BOOL objc_opt_isKindOfClass(id _Nullable obj, Class _Nullable cls);
    BOOL objc_opt_respondsToSelector(id _Nullable obj, SEL _Nullable sel);
    int objc_sync_enter(id _Nonnull obj);
    int objc_sync_exit(id _Nonnull obj);
    id objc_begin_catch(void *exc_buf);
    void objc_end_catch(void);
    void objc_exception_rethrow(void);
    void objc_terminate(void);
    id objc_copyWeak(id *to, id *from);
    void _Unwind_Resume(void *exception_object);
    void _Block_object_assign(void *destAddr, const void *object, const int flags);
    void _Block_object_dispose(const void *object, const int flags);
}

static inline DYVal __Unwind_Resume(DYVal a0=0, DYVal a1=0, DYVal a2=0, DYVal a3=0) { return DYVal(); }
static inline DYVal __Block_object_assign(DYVal a0=0, DYVal a1=0, DYVal a2=0, DYVal a3=0) { return DYVal(); }
static inline DYVal __Block_object_dispose(DYVal a0=0, DYVal a1=0, DYVal a2=0, DYVal a3=0) { return DYVal(); }
static inline DYVal chkstk_darwin(DYVal a0=0, DYVal a1=0, DYVal a2=0, DYVal a3=0) { return DYVal(); }
static inline DYVal __dyld_image_count(DYVal a0=0, DYVal a1=0, DYVal a2=0, DYVal a3=0) { return DYVal(_dyld_image_count()); }
static inline DYVal __dyld_get_image_name(DYVal a0=0, DYVal a1=0, DYVal a2=0, DYVal a3=0) { return DYVal(_dyld_get_image_name((uint32_t)a0)); }
static inline DYVal __dyld_get_image_header(DYVal a0=0, DYVal a1=0, DYVal a2=0, DYVal a3=0) { return DYVal(_dyld_get_image_header((uint32_t)a0)); }

#define dispatch_main_q (dispatch_get_main_queue())
#define NSArray0__struct (@[])
#define NSDictionary0__struct (@{})
#define NSConcreteStackBlock (_NSConcreteStackBlock)

// Core Hook Engine & Runtime Prototypes
DYVal DYins_GatedHookMethod(DYVal moduleName = 0, DYVal cls = 0, DYVal sel = 0, DYVal newIMP = 0, DYVal origOut = 0);
DYVal DYins_GatedAddMethod(DYVal moduleName = 0, DYVal cls = 0, DYVal sel = 0, DYVal newIMP = 0, DYVal types = 0);
DYVal DYins_RawSwizzleOrAddMethod(DYVal cls = 0, DYVal sel = 0, DYVal newIMP = 0, DYVal origOut = 0);
DYVal DYins_GatedRunModuleBlock(DYVal moduleName = 0, DYVal block = 0);
DYVal DYins_ParseSemVerString(DYVal verStr = 0, DYVal majOut = 0, DYVal minOut = 0, DYVal patOut = 0);
DYVal DYins_IsSupersededByNewerLoadedInstance(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DYins_HookGate_EnsureInitialized(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DYins_HookGate_FlushDeferredModules(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DYins_HookGate_IsModuleAllowedNow(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DYins_PrefBoolForKey(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DKSettingsRegisterItemBlock(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DKMakeSwitchSettingItem(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DKSettingsAttachOnChangeBlock(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
DYVal DKPrefBool(DYVal a0 = 0, DYVal a1 = 0, DYVal a2 = 0, DYVal a3 = 0);
#endif
