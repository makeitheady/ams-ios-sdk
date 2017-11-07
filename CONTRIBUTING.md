# Contributing

When contributing to this repository, please first discuss the change you wish to make via issue,
email, or any other method with the owners of this repository before making a change. 

## Pull Request Process

1. Ensure any install or build dependencies are removed before the end of the layer when doing a 
   build.
2. Update the README.md with details of changes to the interface, this includes new environment 
   variables, exposed ports, useful file locations and container parameters.
3. Increase the version numbers in any examples files and the README.md to the new version that this
   Pull Request would represent. The versioning scheme we use is [Git](https://git-scm.com/).
4. You may merge the Pull Request in once you have the sign-off of two other developers, or if you 
   do not have permission to do that, you may request the second reviewer to merge it for you.

### Branch Structure

All branches will be prefixed with the type of branch: `chore`, `feature`, `bug`; followed by a `/` that describes the specific branch. See the following examples for reference: 

*  `chore/updateREADME`
*  `feature/hotspots`
*  `bug/featuredContentTestsFixed`

### Long-Lived Branches
*  `develop`
*  `master`

All pull requests will merge into the `develop` branch. Once an SDK release is ready, `develop` will be merged to `master` with a version tag.

## Tests

All tests will exist in the testing target. Additionally, all branches pushed to the cloud will run through a CI process to ensure all tests pass before the branch can be merged to `master`.