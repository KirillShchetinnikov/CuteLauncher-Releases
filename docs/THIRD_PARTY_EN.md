# Third-party components and authors

[Русский](THIRD_PARTY_RU.md) · [Documentation](README_EN.md)

CuteLauncher uses the projects and resources listed below. Copyright notices and full terms are preserved in the source tree and the application license screen. The Dart package list includes transitive and development dependencies from `pubspec.lock`; not all are shipped in the APK.

## Origins and platform

- [LTvLauncher](https://github.com/leanbitlab-org/LtvLauncher), [FLauncher](https://gitlab.com/flauncher/flauncher) — Étienne Fesser, [osrosal](https://github.com/osrosal/flauncher): [GNU GPLv3](../LICENSE).
- [Flutter / Dart](https://github.com/flutter/flutter): Flutter / Dart authors; BSD-style licenses and third-party notices in Flutter NOTICES.
- [dadb](https://github.com/mobile-dev-inc/dadb) — mobile.dev inc.: [Apache 2.0](DADB_LICENSE.txt).
- [apksig](https://android.googlesource.com/platform/tools/apksig/) — Android Open Source Project, APK signature verification: [Apache 2.0](../assets/licenses/android_runtime.txt).
- AndroidX / AOSP, Media3 / ExoPlayer, Kotlin / JetBrains, Kotlinx Coroutines, Okio / Square, ReLinker / KeepSafe, Guava, JSpecify: [Android runtime notices](../assets/licenses/android_runtime.txt).
- SMBJ 0.15.0 and asn-one 0.6.0 (Apache-2.0), MBassador 1.3.2, SLF4J 2.0.18 and Bouncy Castle 1.85.2 (MIT): [SMB client licenses](../assets/licenses/android_runtime.txt).
- [TLS notices for earlier builds](../assets/licenses/adb_tls.txt).
- [GeoNames](https://www.geonames.org/) — data for the bundled city catalog,
  online search, and fallback sunrise and sunset times.
  The catalog contains selected records with fewer fields.
  [CC BY 4.0 notice](../assets/licenses/geonames.txt).
- [Sunrise-Sunset.org](https://sunrise-sunset.org/) — primary source of sunrise
  and sunset times for the solar schedule.

## Fonts

Medeo was created by Timur Akhimov and DNF for prtner.ai, based on Geist and Inter. Upstream authors include Andrés Briganti, Mateo Zaragoza, basement.studio, Vercel, Rasmus Andersson and The Inter Project Authors. The complete [author list](../assets/fonts/AUTHORS_medeo.txt) is preserved.
Medeo Serif also uses Geist Serif, PT Serif (ParaType) and Noto Serif Display (Google).

[Medeo source](https://github.com/DNFDEVS/medeo-font/tree/99100fec4a63928150584de918ba2953c2cff4e8), [website](https://prtner.ai/font). Medeo Sans, Mono and Serif 1.1.0 (`v1.1.0`): unmodified Sans/Mono variable TTF files and static Serif Regular from the [official release](https://github.com/DNFDEVS/medeo-font/releases/tag/v1.1.0), commit `99100fec4a63928150584de918ba2953c2cff4e8`, SIL OFL 1.1. The complete license and author list are preserved from the same release.

| Family | Copyright holders | Terms |
|---|---|---|
| Medeo Sans / Mono / Serif | Copyright 2026 The Medeo Project Authors (https://github.com/DNFDEVS/medeo-font) | [license](../assets/fonts/LICENSE_medeo.txt) |
| Roboto | Copyright 2011 The Roboto Project Authors (https://github.com/googlefonts/roboto-classic) | [license](../assets/fonts/LICENSE_roboto.txt) |
| Roboto Condensed | Copyright 2011 Google Inc. All Rights Reserved. | [license](../assets/fonts/LICENSE_robotocondensed.txt) |
| Roboto Mono | Copyright 2015 The Roboto Mono Project Authors (https://github.com/googlefonts/robotomono) | [license](../assets/fonts/LICENSE_robotomono.txt) |
| Noto Serif | Copyright 2022 The Noto Project Authors (https://github.com/notofonts/latin-greek-cyrillic) | [license](../assets/fonts/LICENSE_notoserif.txt) |
| Outfit | Copyright 2021 The Outfit Project Authors (https://github.com/Outfitio/Outfit-Fonts) | [license](../assets/fonts/LICENSE_outfit.txt) |
| Manrope | Copyright 2018 The Manrope Project Authors (https://github.com/googlefonts/manrope) | [license](../assets/fonts/LICENSE_manrope.txt) |
| Onest | Copyright 2021 The Onest Project Authors (https://github.com/googlefonts/onest) | [license](../assets/fonts/LICENSE_onest.txt) |
| Google Sans | Copyright 2022 The Google Sans Flex Project Authors (github.com/googlefonts/googlesans-flex) | [license](../assets/fonts/LICENSE_googlesans.txt) |

All listed fonts use SIL OFL 1.1 except Roboto Condensed (Apache 2.0). [Google Sans trademarks](../assets/fonts/TRADEMARKS_googlesans.txt). Test-only [DejaVu Sans](../test/design/fonts/LICENSE_DEJAVU) is not included in the APK.

## Dart packages

Links point to locked versions with authors, source repositories and licenses. Flutter includes the full licenses of shipped packages in NOTICES and the license screen.

- [_fe_analyzer_shared 108.0.0](https://pub.dev/packages/_fe_analyzer_shared/versions/108.0.0)
- [analyzer 14.4.0](https://pub.dev/packages/analyzer/versions/14.4.0)
- [archive 4.3.0](https://pub.dev/packages/archive/versions/4.3.0)
- [args 2.7.0](https://pub.dev/packages/args/versions/2.7.0)
- [async 2.11.0](https://pub.dev/packages/async/versions/2.11.0)
- [boolean_selector 2.1.1](https://pub.dev/packages/boolean_selector/versions/2.1.1)
- [build 4.0.11](https://pub.dev/packages/build/versions/4.0.11)
- [build_config 1.3.3](https://pub.dev/packages/build_config/versions/1.3.3)
- [build_daemon 4.0.2](https://pub.dev/packages/build_daemon/versions/4.0.2)
- [build_runner 2.16.2](https://pub.dev/packages/build_runner/versions/2.16.2)
- [built_collection 5.1.1](https://pub.dev/packages/built_collection/versions/5.1.1)
- [built_value 8.11.0](https://pub.dev/packages/built_value/versions/8.11.0)
- [characters 1.4.1](https://pub.dev/packages/characters/versions/1.4.1)
- [charcode 1.4.0](https://pub.dev/packages/charcode/versions/1.4.0)
- [checked_yaml 2.0.3](https://pub.dev/packages/checked_yaml/versions/2.0.3)
- [cli_util 0.4.2](https://pub.dev/packages/cli_util/versions/0.4.2)
- [clock 1.1.3](https://pub.dev/packages/clock/versions/1.1.3)
- [code_assets 2.1.0](https://pub.dev/packages/code_assets/versions/2.1.0)
- [code_builder 4.10.1](https://pub.dev/packages/code_builder/versions/4.10.1)
- [collection 1.19.1](https://pub.dev/packages/collection/versions/1.19.1)
- [convert 3.1.2](https://pub.dev/packages/convert/versions/3.1.2)
- [cross_file 0.3.5+5](https://pub.dev/packages/cross_file/versions/0.3.5+5)
- [crypto 3.0.8](https://pub.dev/packages/crypto/versions/3.0.8)
- [csslib 1.0.2](https://pub.dev/packages/csslib/versions/1.0.2)
- [dart_style 3.1.13](https://pub.dev/packages/dart_style/versions/3.1.13)
- [drift 2.35.3](https://pub.dev/packages/drift/versions/2.35.3)
- [drift_dev 2.35.2](https://pub.dev/packages/drift_dev/versions/2.35.2)
- [fake_async 1.3.3](https://pub.dev/packages/fake_async/versions/1.3.3)
- [ffi 2.2.0](https://pub.dev/packages/ffi/versions/2.2.0)
- [ffi_leak_tracker 0.1.2](https://pub.dev/packages/ffi_leak_tracker/versions/0.1.2)
- [file 7.0.1](https://pub.dev/packages/file/versions/7.0.1)
- [file_selector_linux 0.9.3+2](https://pub.dev/packages/file_selector_linux/versions/0.9.3+2)
- [file_selector_macos 0.9.4+2](https://pub.dev/packages/file_selector_macos/versions/0.9.4+2)
- [file_selector_platform_interface 2.6.2](https://pub.dev/packages/file_selector_platform_interface/versions/2.6.2)
- [file_selector_windows 0.9.3+4](https://pub.dev/packages/file_selector_windows/versions/0.9.3+4)
- [fixnum 1.1.1](https://pub.dev/packages/fixnum/versions/1.1.1)
- [flutter_launcher_icons 0.14.4](https://pub.dev/packages/flutter_launcher_icons/versions/0.14.4)
- [flutter_lints 6.0.0](https://pub.dev/packages/flutter_lints/versions/6.0.0)
- [flutter_plugin_android_lifecycle 2.0.35](https://pub.dev/packages/flutter_plugin_android_lifecycle/versions/2.0.35)
- [glob 2.1.3](https://pub.dev/packages/glob/versions/2.1.3)
- [graphs 2.3.2](https://pub.dev/packages/graphs/versions/2.3.2)
- [hooks 2.2.0](https://pub.dev/packages/hooks/versions/2.2.0)
- [html 0.15.7](https://pub.dev/packages/html/versions/0.15.7)
- [http 1.6.0](https://pub.dev/packages/http/versions/1.6.0)
- [http_multi_server 3.2.2](https://pub.dev/packages/http_multi_server/versions/3.2.2)
- [http_parser 4.0.2](https://pub.dev/packages/http_parser/versions/4.0.2)
- [image 4.10.1](https://pub.dev/packages/image/versions/4.10.1)
- [image_picker 1.2.4](https://pub.dev/packages/image_picker/versions/1.2.4)
- [image_picker_android 0.8.13+25](https://pub.dev/packages/image_picker_android/versions/0.8.13+25)
- [image_picker_for_web 3.1.1](https://pub.dev/packages/image_picker_for_web/versions/3.1.1)
- [image_picker_ios 0.8.13+9](https://pub.dev/packages/image_picker_ios/versions/0.8.13+9)
- [image_picker_linux 0.2.2](https://pub.dev/packages/image_picker_linux/versions/0.2.2)
- [image_picker_macos 0.2.2+1](https://pub.dev/packages/image_picker_macos/versions/0.2.2+1)
- [image_picker_platform_interface 2.11.2](https://pub.dev/packages/image_picker_platform_interface/versions/2.11.2)
- [image_picker_windows 0.2.2](https://pub.dev/packages/image_picker_windows/versions/0.2.2)
- [intl 0.20.3](https://pub.dev/packages/intl/versions/0.20.3)
- [io 1.0.5](https://pub.dev/packages/io/versions/1.0.5)
- [jni 1.1.1](https://pub.dev/packages/jni/versions/1.1.1)
- [jni_flutter 1.0.4+1](https://pub.dev/packages/jni_flutter/versions/1.0.4+1)
- [jni_util 1.0.0](https://pub.dev/packages/jni_util/versions/1.0.0)
- [json_annotation 4.9.0](https://pub.dev/packages/json_annotation/versions/4.9.0)
- [leak_tracker 11.0.2](https://pub.dev/packages/leak_tracker/versions/11.0.2)
- [leak_tracker_flutter_testing 3.0.10](https://pub.dev/packages/leak_tracker_flutter_testing/versions/3.0.10)
- [leak_tracker_testing 3.0.2](https://pub.dev/packages/leak_tracker_testing/versions/3.0.2)
- [lints 6.1.0](https://pub.dev/packages/lints/versions/6.1.0)
- [logging 1.3.0](https://pub.dev/packages/logging/versions/1.3.0)
- [matcher 0.12.20](https://pub.dev/packages/matcher/versions/0.12.20)
- [material_color_utilities 0.13.0](https://pub.dev/packages/material_color_utilities/versions/0.13.0)
- [meta 1.19.0](https://pub.dev/packages/meta/versions/1.19.0)
- [mime 2.1.0](https://pub.dev/packages/mime/versions/2.1.0)
- [mockito 5.8.1](https://pub.dev/packages/mockito/versions/5.8.1)
- [native_toolchain_c 0.19.5](https://pub.dev/packages/native_toolchain_c/versions/0.19.5)
- [nested 1.0.0](https://pub.dev/packages/nested/versions/1.0.0)
- [network_image_mock 2.1.1](https://pub.dev/packages/network_image_mock/versions/2.1.1)
- [package_config 2.2.0](https://pub.dev/packages/package_config/versions/2.2.0)
- [package_info_plus 10.2.2](https://pub.dev/packages/package_info_plus/versions/10.2.2)
- [package_info_plus_platform_interface 4.1.0](https://pub.dev/packages/package_info_plus_platform_interface/versions/4.1.0)
- [path 1.9.1](https://pub.dev/packages/path/versions/1.9.1)
- [path_provider 2.1.6](https://pub.dev/packages/path_provider/versions/2.1.6)
- [path_provider_android 2.3.1](https://pub.dev/packages/path_provider_android/versions/2.3.1)
- [path_provider_foundation 2.4.1](https://pub.dev/packages/path_provider_foundation/versions/2.4.1)
- [path_provider_linux 2.2.1](https://pub.dev/packages/path_provider_linux/versions/2.2.1)
- [path_provider_platform_interface 2.1.3](https://pub.dev/packages/path_provider_platform_interface/versions/2.1.3)
- [path_provider_windows 2.3.0](https://pub.dev/packages/path_provider_windows/versions/2.3.0)
- [petitparser 7.1.0](https://pub.dev/packages/petitparser/versions/7.1.0)
- [platform 3.1.6](https://pub.dev/packages/platform/versions/3.1.6)
- [plugin_platform_interface 2.1.8](https://pub.dev/packages/plugin_platform_interface/versions/2.1.8)
- [pool 1.5.3](https://pub.dev/packages/pool/versions/1.5.3)
- [posix 6.0.3](https://pub.dev/packages/posix/versions/6.0.3)
- [process 5.0.6](https://pub.dev/packages/process/versions/5.0.6)
- [provider 6.1.5+1](https://pub.dev/packages/provider/versions/6.1.5+1)
- [pub_semver 2.2.0](https://pub.dev/packages/pub_semver/versions/2.2.0)
- [pubspec_parse 1.4.0](https://pub.dev/packages/pubspec_parse/versions/1.4.0)
- [qr 3.0.2](https://pub.dev/packages/qr/versions/3.0.2)
- [qr_flutter 4.1.0](https://pub.dev/packages/qr_flutter/versions/4.1.0)
- [recase 4.1.0](https://pub.dev/packages/recase/versions/4.1.0)
- [record_use 1.1.1](https://pub.dev/packages/record_use/versions/1.1.1)
- [screen_brightness 2.1.11](https://pub.dev/packages/screen_brightness/versions/2.1.11)
- [screen_brightness_android 2.1.6](https://pub.dev/packages/screen_brightness_android/versions/2.1.6)
- [screen_brightness_ios 2.1.4](https://pub.dev/packages/screen_brightness_ios/versions/2.1.4)
- [screen_brightness_macos 2.1.4](https://pub.dev/packages/screen_brightness_macos/versions/2.1.4)
- [screen_brightness_ohos 2.1.4](https://pub.dev/packages/screen_brightness_ohos/versions/2.1.4)
- [screen_brightness_platform_interface 2.1.2](https://pub.dev/packages/screen_brightness_platform_interface/versions/2.1.2)
- [screen_brightness_windows 2.1.2](https://pub.dev/packages/screen_brightness_windows/versions/2.1.2)
- [shared_preferences 2.5.6](https://pub.dev/packages/shared_preferences/versions/2.5.6)
- [shared_preferences_android 2.5.4](https://pub.dev/packages/shared_preferences_android/versions/2.5.4)
- [shared_preferences_foundation 2.5.4](https://pub.dev/packages/shared_preferences_foundation/versions/2.5.4)
- [shared_preferences_linux 2.4.1](https://pub.dev/packages/shared_preferences_linux/versions/2.4.1)
- [shared_preferences_platform_interface 2.4.2](https://pub.dev/packages/shared_preferences_platform_interface/versions/2.4.2)
- [shared_preferences_web 2.4.3](https://pub.dev/packages/shared_preferences_web/versions/2.4.3)
- [shared_preferences_windows 2.4.1](https://pub.dev/packages/shared_preferences_windows/versions/2.4.1)
- [shelf 1.4.1](https://pub.dev/packages/shelf/versions/1.4.1)
- [shelf_web_socket 2.0.1](https://pub.dev/packages/shelf_web_socket/versions/2.0.1)
- [source_gen 4.3.0](https://pub.dev/packages/source_gen/versions/4.3.0)
- [source_span 1.10.0](https://pub.dev/packages/source_span/versions/1.10.0)
- [sqlite3 3.8.0](https://pub.dev/packages/sqlite3/versions/3.8.0)
- [sqlparser 0.45.0](https://pub.dev/packages/sqlparser/versions/0.45.0)
- [stack_trace 1.12.2](https://pub.dev/packages/stack_trace/versions/1.12.2)
- [stream_channel 2.1.4](https://pub.dev/packages/stream_channel/versions/2.1.4)
- [stream_transform 2.1.1](https://pub.dev/packages/stream_transform/versions/2.1.1)
- [string_scanner 1.2.0](https://pub.dev/packages/string_scanner/versions/1.2.0)
- [term_glyph 1.2.1](https://pub.dev/packages/term_glyph/versions/1.2.1)
- [test_api 0.7.12](https://pub.dev/packages/test_api/versions/0.7.12)
- [transparent_image 2.0.1](https://pub.dev/packages/transparent_image/versions/2.0.1)
- [typed_data 1.4.0](https://pub.dev/packages/typed_data/versions/1.4.0)
- [vector_math 2.4.3](https://pub.dev/packages/vector_math/versions/2.4.3)
- [video_player 2.14.1](https://pub.dev/packages/video_player/versions/2.14.1)
- [video_player_android 2.12.2](https://pub.dev/packages/video_player_android/versions/2.12.2)
- [video_player_avfoundation 2.12.3](https://pub.dev/packages/video_player_avfoundation/versions/2.12.3)
- [video_player_platform_interface 6.9.0](https://pub.dev/packages/video_player_platform_interface/versions/6.9.0)
- [video_player_web 2.4.0](https://pub.dev/packages/video_player_web/versions/2.4.0)
- [vm_service 14.2.5](https://pub.dev/packages/vm_service/versions/14.2.5)
- [watcher 1.1.2](https://pub.dev/packages/watcher/versions/1.1.2)
- [web 1.1.1](https://pub.dev/packages/web/versions/1.1.1)
- [web_socket 1.0.1](https://pub.dev/packages/web_socket/versions/1.0.1)
- [web_socket_channel 3.0.3](https://pub.dev/packages/web_socket_channel/versions/3.0.3)
- [win32 6.4.0](https://pub.dev/packages/win32/versions/6.4.0)
- [xdg_directories 1.1.0](https://pub.dev/packages/xdg_directories/versions/1.1.0)
- [xml 7.1.0](https://pub.dev/packages/xml/versions/7.1.0)
- [yaml 3.1.3](https://pub.dev/packages/yaml/versions/3.1.3)
- [yaml_edit 2.2.4](https://pub.dev/packages/yaml_edit/versions/2.2.4)

## Images

Video wallpapers use catalogs from [Aerial Views](https://github.com/theothernt/AerialViews). Clips download from the content providers. The respective rights holders retain the rights to their footage.

The [NASA Astronomy Picture of the Day (APOD)](https://science.nasa.gov/apod/)
online source displays author credits and the original publication link. APOD
includes images by third-party authors; publication on NASA does not automatically
make them freely reusable. [Usage terms and copyright information](https://apod.nasa.gov/apod/lib/about_apod.html).

Bundled seasonal realistic landscapes were created for CuteLauncher using OpenAI image generation. User wallpapers, online-source images, and third-party application icons and banners belong to their respective rights holders.
