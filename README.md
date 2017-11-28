# Ronco

AMS SDK to help developers kick start their projects and connect with AMS endpoints.

## Getting Started

These instructions will have the  project up and running on your local machine for development and testing purposes.


### Prerequisites

* Git
* Xcode 9


### Installing

The project lives in BitBucket as a private cocoapod.

To integrate the SDK into your project, run the following command

```
pod 'Ronco', :git => 'git@bitbucket.org:prolificinteractive/ronco.git', :tag => '0.0.1'
```

To become more familiar with how to use the SDK, you may clone the SDK directly and run its sample project found in the `Example` directory.

```
git clone git@bitbucket.org:prolificinteractive/ronco.git
```

### Usage

In order to use the SDK, `import Ronco` in your app delegate. The configuration function takes in an environment provider, debug menu configuration and kill switch configuration objects. The Debug menu and Kill Switch configuration objects are optional.

```
Ronco.configure(environmentProvider: provider,
                debugMenuConfiguration: menuConfig,
                killSwitchConfiguration: killSwitchConfig)
```

## Deployment

* Each SDK version will be tagged in git
* SDK is created as a private cocoapod with versioning

## Contributing

Please read `CONTRIBUTING.md` for the process for submitting pull requests.

## Versioning

We use [Git](https://git-scm.com/) for versioning. For the versions available, see the [branches on this repository](https://bitbucket.org/prolificinteractive/ronco/branches/).

## Authors

* **Jonathan Samudio** - *iOS Lead*
* **Satinder Singh** - *iOS Developer*
* **Photis Patriotis** - *Advisor*
* **Justin Zealand** - *Advisor*
* **Connor Cook** - *API Lead*
* **Linda Buzzi** - *Product Manager*

## License

This project is licensed under the Prolific License - see the `LICENSE.md` file for details

## Acknowledgments

* Thanks to all the contributors who helped make this happen!
* Inspired by internal Prolific members who want to help save time for others
