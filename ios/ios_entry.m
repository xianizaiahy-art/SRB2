#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#include <stdlib.h>

__attribute__((constructor))
static void SRB2_iOS_InitEnvironment(void) {
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    if (paths.count > 0) {
        NSString *docsDir = paths.firstObject;
        setenv("SRB2HOME", [docsDir UTF8String], 1);

        NSString *addonsDir = [docsDir stringByAppendingPathComponent:@"addons"];
        [[NSFileManager defaultManager] createDirectoryAtPath:addonsDir
                                  withIntermediateDirectories:YES
                                                   attributes:nil
                                                        error:nil];
    }

    NSString *bundlePath = [[NSBundle mainBundle] bundlePath];
    if (bundlePath) {
        setenv("SRB2WADDIR", [bundlePath UTF8String], 1);
    }

    dispatch_async(dispatch_get_main_queue(), ^{
        [UIApplication sharedApplication].idleTimerDisabled = YES;
    });
}
