Pod::Spec.new do |spec|
spec.name             = "MobilistenBeta"
spec.version          = "11.2.0-beta.1"
spec.summary          = "Mobilisten Beta iOS SDK"
spec.license          = { :type => "MIT", :text=> <<-LICENSE
MIT License
Copyright (c) 2026 Zoho Corporation
Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:
The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.
THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE
LICENSE
}

spec.homepage         = "https://zoho.com"
spec.author           = { "Mobilisten" => "support@zohosalesiq.com" }
spec.source = { :http => "https://github.com/zoho/Mobilisten-iOS-Beta/releases/download/v#{spec.version}/Mobilisten.zip" }
spec.social_media_url = "http://zoho.com"
spec.ios.deployment_target = '15.0'
spec.requires_arc = true
spec.readme = "https://raw.githubusercontent.com/zoho/Mobilisten-iOS-Beta/v#{spec.version}/README.md"

# Mobilisten.zip holds all six xcframeworks; each subspec vendors only its own, so the SDK
# never reaches an extension.
#
# Extensions load their frameworks from the host app's bundle. CocoaPods embeds an extension's
# pods into the host app only when the extension target uses use_frameworks!, so that is required
# in the extension targets. Listing the extension frameworks in SDK as well embeds them twice
# under use_frameworks! ("Multiple commands produce …/Frameworks/MobilistenNotification.framework"),
# and depending on the extension subspecs from SDK collides in XCFrameworkIntermediates.

# pod 'MobilistenBeta' — the SDK, for the app target.
spec.subspec 'SDK' do |ss|
  ss.ios.vendored_frameworks = 'Mobilisten.xcframework',
                               'MobilistenCore.xcframework',
                               'MobilistenCallsCore.xcframework',
                               'AVCallKitBridge.xcframework'
end

# pod 'MobilistenBeta/NotificationBeta' — for the Notification Service Extension target only.
spec.subspec 'NotificationBeta' do |ns|
  ns.ios.vendored_frameworks = 'MobilistenNotification.xcframework'
end

# pod 'MobilistenBeta/NotificationContentBeta' — for the Notification Content Extension target only.
spec.subspec 'NotificationContentBeta' do |nc|
  nc.ios.vendored_frameworks = 'MobilistenNotificationContent.xcframework'
  nc.ios.frameworks          = 'UserNotifications', 'UserNotificationsUI'
end

spec.default_subspec = 'SDK'
end
