// SwiftPM serves the codegen header from the app's React-GeneratedCode package;
// CocoaPods puts it on the header search path directly.
#if __has_include(<SiftReactNativeSpec/SiftReactNativeSpec.h>)
#import <SiftReactNativeSpec/SiftReactNativeSpec.h>
#else
#import "SiftReactNativeSpec.h"
#endif

@interface SiftReactNative : NSObject <NativeSiftReactNativeSpec>

@end
