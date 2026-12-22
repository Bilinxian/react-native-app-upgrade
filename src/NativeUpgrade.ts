import type {TurboModule} from 'react-native';
import {TurboModuleRegistry} from 'react-native';

type CheckUpdateResult = {
  // 1：有新版本；0：没有新版本
  updateAvailable: number
  versionName: string
  versionCode: number
}

export interface Spec extends TurboModule {
  readonly getConstants: () => {downloadApkFilePath: string};

  // 仅 harmony 实现，Android / iOS 调用会 reject
  checkUpgrade(): Promise<CheckUpdateResult>

  // 仅 harmony 实现，resolve 0 表示弹窗成功，1 表示失败；Android / iOS 调用会 reject
  startUpgrade(): Promise<number>

  // 仅 iOS 实现
  openAPPStore(appid: string): void;

  // 仅 Android 实现
  installApk(filePath: string): void;
}

export default TurboModuleRegistry.getEnforcing<Spec>('upgrade');
