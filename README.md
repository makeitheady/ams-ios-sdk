# AMS-SDK

AMS SDK to help developers kick start their projects and connect with AMS endpoints.

## Getting Started

These instructions will have the  project up and running on your local machine for development and testing purposes.


### Prerequisites

* Git
* Xcode 9


### Installing

The project lives in BitBucket as a private cocoapod.

To integrate the SDK into your project, add the following to your podfile.


```
source 'https://github.com/CocoaPods/Specs.git'
source 'ssh://git@bitbucket.org/prolificinteractive/pibrary-ios.git'

pod 'AMS_SDK', :git => 'git@bitbucket.org:prolificinteractive/ams-sdk.git'

```


To become more familiar with how to use the SDK, you may clone the SDK directly and run its sample project found in the `Example` directory.


```
git clone git@bitbucket.org:prolificinteractive/ams-sdk.git
```


## Usage

In order to use the SDK, `import AMS_SDK` in your app delegate. The configuration function takes in an environment provider, debug menu configuration and kill switch configuration objects. The Debug menu and Kill Switch configuration objects are optional.


```
AmsSDK.configure(environmentProvider: provider,
                debugMenuConfiguration: menuConfig,
                killSwitchConfiguration: killSwitchConfig)
```


### Environment Provider

The environment provider contains alls of the api environments of the application. These are the environments that will be available to switch between in the debug menu. Initializing an environment provider will need the initial current environment and the collection of available environments.


```
let provider = EnvironmentProvider(currentEnvironment: staging,
                                   availableEnvironments: [development, staging, release])
```

An `APIEnvironment` object consists of the display name to show in the debug menu, AMS secret used for the lookahead feature and the base url of the environment.


```
let staging = APIEnvironment(name: "Staging",
                             secret: "5787f3c473c2985438d0d4687085c4403c2d1cbe",
                             baseURL: URL(string: "https://staging.ams.prolific.io")!)

```


### Debug Menu configuration

The debug menu utilizes [Yoshi](https://github.com/prolificinteractive/Yoshi) to display the content. While initializing, the enableDateSelector and enableEnvironmentSwitcher parameters are optional and enable the features in the debug menu. Additional menu items can be added to the debug menu if custom items are desired. Finally, a list of invocations are used to invoke the debug menu.


```
let menuConfig = DebugMenuConfiguration(enableDateSelector: true,
                                        enableEnvironmentSwitcher: true,
                                        additionalMenuItems: [],
                                        invocations: [.shakeMotionGesture])
```


### Kill Switch Configuration

The kill switch configuration is initialized with the application's window typically found in the app delegate. The endpoint of the kill switch is also needed and is relative to the current api environment. s


```
let killSwitchConfig = KillSwitchConfiguration(window: window,
                                               endpoint: "/killswitch/status/demo/ios",
                                               delegate: nil)
```


Once the kill switch configuration is passed into the SDK configuration method, the SDK needs to know when to check the application status.


```
func applicationWillEnterForeground(_ application: UIApplication) {
    AmsSDK.checkAppStatus() { (error) in
        print(error)
    }
}
```


The SDK's `checkAppStatus` method can be called anywhere however we recommend that it is called in the app delegate upon `didFinishLaunchingWithOptions` and `applicationWillEnterForeground`

### Network Requests

A network provider is provided to allow developers access to make network requests. The network provider is automatically synced up with the environment provider.


```
func getAllContent(completion: @escaping (Result<Content>) -> ()) {
  AmsSDK.request(endpoint: "/v1/demo/all.json", completion: completion)
}
```


## Deployment

* Each SDK version will be tagged in git
* SDK is created as a private cocoapod with versioning

## Contributing

Please read `CONTRIBUTING.md` for the process for submitting pull requests.

## Versioning

We use [Git](https://git-scm.com/) for versioning. For the versions available, see the [branches on this repository](https://bitbucket.org/prolificinteractive/ams-sdk/branches/).

## Authors

* **Jonathan Samudio** - *iOS Lead*
* **Malinka Seneviratne** - *iOS Developer*
* **Photis Patriotis** - *Advisor*
* **Justin Zealand** - *Advisor*
* **Connor Cook** - *API Lead*
* **Linda Buzzi** - *Product Manager*

## License

This project is licensed under the Prolific License - see the `LICENSE.md` file for details

## Acknowledgments

* Thanks to all the contributors who helped make this happen!
* Inspired by internal Prolific members who want to help save time for others
