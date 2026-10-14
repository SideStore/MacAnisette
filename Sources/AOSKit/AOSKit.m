#import <Foundation/Foundation.h>
#import "include/AOSKit.h"

#if __MAC_OS_X_VERSION_MAX_ALLOWED >= 270000
#error "This code cannot be used on macOS 27 or higher."
#endif

NS_ASSUME_NONNULL_BEGIN

@implementation AOSKit

+ (NSDictionary *)getAnisetteData {

  AKDevice *device = [AKDevice currentDevice];
  id headers = [AOSUtilities retrieveOTPHeadersForDSID:@"-2"];

  NSISO8601DateFormatter *formatter = [[NSISO8601DateFormatter alloc] init];
  NSString *dateString = [formatter stringFromDate:[NSDate date]];

  NSDictionary *dict = @{
    @"date" : dateString,
    @"oneTimePassword" : [headers valueForKey:@"X-Apple-MD"],
    @"localUserID" : [device localUserUUID],
    @"machineID" : [headers valueForKey:@"X-Apple-MD-M"],
    @"routingInfo" : @"0",
    @"deviceSerialNumber" : [AOSUtilities machineSerialNumber],
    @"timeZone" : [[NSTimeZone systemTimeZone] abbreviation],
    @"locale" : [[device locale] localeIdentifier],
    @"deviceDescription" : [device serverFriendlyDescription],
    @"deviceUniqueIdentifier" : [device uniqueDeviceIdentifier]
  };
    
    return dict;
}

@end

NS_ASSUME_NONNULL_END

