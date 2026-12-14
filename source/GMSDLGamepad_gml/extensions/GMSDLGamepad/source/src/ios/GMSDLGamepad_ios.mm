#import "GMSDLGamepad_ios.h"
#import <UIKit/UIKit.h>

@implementation GMSDLGamepad
@end

// How far the screen is turned, as Android counts it: 0 = upright, 1 = turned to the left side ... (src/core/sgp_platform.cpp)
extern "C" int gmsdl_ios_turn(void)
{
    UIInterfaceOrientation o = UIInterfaceOrientationPortrait;
    for (UIScene* scene in UIApplication.sharedApplication.connectedScenes)
        if ([scene isKindOfClass:UIWindowScene.class])
            o = ((UIWindowScene*)scene).interfaceOrientation;
    switch (o)
    {
    case UIInterfaceOrientationLandscapeRight: return 1; // the device is turned left: its home side is on the right
    case UIInterfaceOrientationPortraitUpsideDown: return 2;
    case UIInterfaceOrientationLandscapeLeft: return 3;
    default: return 0;
    }
}
