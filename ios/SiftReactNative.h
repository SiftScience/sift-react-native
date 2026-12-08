// Both SwiftPM (React-GeneratedCode package) and CocoaPods (ReactCodegen public
// headers) expose the codegen header as <SiftReactNativeSpec/SiftReactNativeSpec.h>.
// The quoted import is a fallback for setups that only put the spec directory
// itself on the header search path.
#if __has_include(<SiftReactNativeSpec/SiftReactNativeSpec.h>)
#import <SiftReactNativeSpec/SiftReactNativeSpec.h>
#else
#import "SiftReactNativeSpec.h"
#endif

@interface SiftReactNative : NSObject <NativeSiftReactNativeSpec>

@end
