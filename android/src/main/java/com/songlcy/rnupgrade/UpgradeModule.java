package com.songlcy.rnupgrade;

import com.facebook.react.bridge.Promise;
import com.facebook.react.bridge.ReactApplicationContext;
import com.songlcy.rnupgrade.Constants.Constants;
import com.songlcy.rnupgrade.utils.ApkInstallUtils;
import com.songlcy.rnupgrade.utils.FileUtils;

import java.util.HashMap;
import java.util.Map;

/**
 * Created by Song on 2017/7/10.
 * Update by Song on 2021/01/21.19:58
 */
public class UpgradeModule extends NativeUpgradeSpec {

    private static ReactApplicationContext context;

    public UpgradeModule(ReactApplicationContext reactContext) {
        super(reactContext);
        this.context = reactContext;
    }

    @Override
    protected Map<String, Object> getTypedExportedConstants() {
        final Map<String, Object> constants = new HashMap<>();
        String apkFilePath = FileUtils.getCacheDirectory(this.context).getAbsolutePath() + Constants.APK_FILE_DIR_NAME;
        constants.put("downloadApkFilePath", apkFilePath);
        return constants;
    }

    /**
     * RN调用安装apk
     * @param filePath
     */
    @Override
    public void installApk(String filePath) {
        ApkInstallUtils.install(context, filePath);
    }

    // 以下为 harmony / iOS 专用方法，Android 端不支持
    @Override
    public void checkUpgrade(Promise promise) {
        promise.reject("UNSUPPORTED", "Android 不支持 checkUpgrade");
    }

    @Override
    public void startUpgrade(Promise promise) {
        promise.reject("UNSUPPORTED", "Android 不支持 startUpgrade");
    }

    @Override
    public void openAPPStore(String appid) {
    }
}
