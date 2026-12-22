require 'json'
Pod::Spec.new do |s|
   package=JSON.parse(File.read(File.join(__dir__,'package.json')))

   s.name          = "react-native-app-upgrade"
   s.version       = package['version']
   s.authors       = package['author']
   s.summary       = package['description']
   s.homepage      = "https://github.com/songxiaoliang/react-native-app-upgrade#readme"
   s.license       = "MIT"
   s.platforms     = { :ios => "15.1" }
   s.source        = { :git => "https://github.com/songxiaoliang/react-native-app-upgrade.git", :tag => "v#{s.version}" }
   s.source_files  = "ios/*.{h,m,mm}"

   # 新架构：拉取 React-Codegen / RCT-Folly 等依赖，并生成 RNAppUpgradeSpec
   install_modules_dependencies(s)
 end
