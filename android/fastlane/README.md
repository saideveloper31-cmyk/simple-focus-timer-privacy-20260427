fastlane documentation
----

# Installation

Make sure you have the latest version of the Xcode command line tools installed:

```sh
xcode-select --install
```

For _fastlane_ installation instructions, see [Installing _fastlane_](https://docs.fastlane.tools/#installing-fastlane)

# Available Actions

## Android

### android generate_metadata_only

```sh
[bundle exec] fastlane android generate_metadata_only
```

store_metadata と README_STORE.md を生成（アップロードなし）

### android upload_all

```sh
[bundle exec] fastlane android upload_all
```

全メタデータを更新し、必要時のみスクリーンショットをアップロード

### android upload_new

```sh
[bundle exec] fastlane android upload_new
```



### android upload_update

```sh
[bundle exec] fastlane android upload_update
```



----

This README.md is auto-generated and will be re-generated every time [_fastlane_](https://fastlane.tools) is run.

More information about _fastlane_ can be found on [fastlane.tools](https://fastlane.tools).

The documentation of _fastlane_ can be found on [docs.fastlane.tools](https://docs.fastlane.tools).
