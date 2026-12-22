
#import "upgrade.h"

#import <UIKit/UIKit.h>
#import <RNAppUpgradeSpec/RNAppUpgradeSpec.h>

// Spec 头文件为 ObjC++，只在 .mm 中声明遵循，避免 upgrade.h 被纯 ObjC / Swift 引用时编译失败
@interface upgrade () <NativeUpgradeSpec>
@end

@implementation upgrade


RCT_EXPORT_MODULE(upgrade)

- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
    (const facebook::react::ObjCTurboModule::InitParams &)params
{
  return std::make_shared<facebook::react::NativeUpgradeSpecJSI>(params);
}

// iOS 不下载 apk，常量仅为满足 Spec
- (facebook::react::ModuleConstants<JS::NativeUpgrade::Constants::Builder>)constantsToExport
{
  return [self getConstants];
}

- (facebook::react::ModuleConstants<JS::NativeUpgrade::Constants::Builder>)getConstants
{
  return facebook::react::typedConstants<JS::NativeUpgrade::Constants::Builder>({
    .downloadApkFilePath = @"",
  });
}

- (void)openAPPStore:(NSString *)storeappID
{
  //此处加入应用在app store的地址，方便用户去更新，一种实现方式如下
  NSURL *url = [NSURL URLWithString:[NSString stringWithFormat:@"https://itunes.apple.com/us/app/id%@?ls=1&mt=8", storeappID]];
  dispatch_async(dispatch_get_main_queue(), ^{
    [[UIApplication sharedApplication] openURL:url options:@{} completionHandler:nil];
  });
}

#pragma mark - harmony / Android 专用方法，iOS 端不支持

- (void)checkUpgrade:(RCTPromiseResolveBlock)resolve
              reject:(RCTPromiseRejectBlock)reject
{
  reject(@"UNSUPPORTED", @"iOS 不支持 checkUpgrade", nil);
}

- (void)startUpgrade:(RCTPromiseResolveBlock)resolve
              reject:(RCTPromiseRejectBlock)reject
{
  reject(@"UNSUPPORTED", @"iOS 不支持 startUpgrade", nil);
}

- (void)installApk:(NSString *)filePath
{
}

@end
