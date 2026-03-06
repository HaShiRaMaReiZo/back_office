# Back Office Application

* Decentralization of processes
* Control over owner-book collection
* Digitalization to the mobile application

# Install
Before run app, open terminal and run this command first
```bash
flutter pub run build_runner build  --delete-conflicting-outputs
```

# Environment Variables
| Name | Type | Value | Description |  
|--|--|--|--|  
| SERVER_URL | string | https://app-be.r2omm.xyz \| https://test-be.r2omm.xyz | Server URL mostly used as base URL. |
| IMAGE_URL  | string | https://app.r2omm.info  \| https://test.r2omm.info | Image URL mostly used for pic and docs |
| LOG_LEVEL | string | info \| warning \| error \| debug \| nothing \| verbose \| wtf | |
| IS_PROD | bool | | Is production build? |

E.g.
`flutter run --dart-define=SERVER_URL=http://test-be.r2omm.xyz --dart-define=LOG_LEVEL=info --dart-define=IS_PROD=false`


# Flavors
This project has two dimensions: "co" and "env" dimension; and four flavors: "r2o" and "smgf" for "co", and "dev" and "prod" for "env" dimensions. To run/build the project your need to specify the flavor that you want.
q
E.g. `flutter run --flavor=r2odev`

Notice that "env" must comes after "co".

# Usage

* Run dev enviroment  
    ```shell
    flutter run  lib/main.dart --flavor=r2odev
    ```

* Run prod environment
    ```shell
    flutter run lib/main.dart 
    --dart-define=SERVER_URL=https://app-be.r2omm.xyz
    --dart-define=IMG_URL=https://app.r2omm.info
    --dart-define=IS_PROD=true --flavor=r2oprod
    ```

# Manual build

* Dev environment
    ```shell
     flutter build apk --release -t lib/main.dart --flavor=r2odev
    ```

* Prod environment
    ```shell
     flutter build apk --release -t lib/main.dart --flavor=r2oprod
     --dart-define=SERVER_URL=https://app-be.r2omm.xyz
     --dart-define=IMG_URL=https://app.r2omm.info
     --dart-define=IS_PROD=true 
    ```
    