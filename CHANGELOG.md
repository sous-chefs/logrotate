# logrotate Cookbook CHANGELOG

This file is used to list changes made in each version of the logrotate cookbook

Standardise files with files in sous-chefs/repo-management
Standardise files with files in sous-chefs/repo-management

## [3.1.0](https://github.com/sous-chefs/logrotate/compare/v3.0.33...v3.1.0) (2026-12-23)


### Features

* configure rotation days and compression arguments ([#235](https://github.com/sous-chefs/logrotate/issues/235)) ([be486e7](https://github.com/sous-chefs/logrotate/commit/be486e7379a418767813e7dd7d3f3991cdd3ea96))
* expand rotation intervals, path handling and global include controls ([#233](https://github.com/sous-chefs/logrotate/issues/233)) ([c8afc79](https://github.com/sous-chefs/logrotate/commit/c8afc79b2780f9fdb4388e38d6c2801babe04cb4))

## [3.0.33](https://github.com/sous-chefs/logrotate/compare/v3.0.32...v3.0.33) (2026-12-21)


### Bug Fixes

* **ci:** grant PR title validation access ([d4f0cfb](https://github.com/sous-chefs/logrotate/commit/d4f0cfb3e768595a56983850b945a5d722da63a8))

## [3.0.32](https://github.com/sous-chefs/logrotate/compare/v3.0.31...v3.0.32) (2026-08-16)


### Bug Fixes

* **ci:** Update workflows to use release pipeline ([#210](https://github.com/sous-chefs/logrotate/issues/210)) ([b133ef8](https://github.com/sous-chefs/logrotate/commit/b133ef8f50e6d71f6d430f283181188dee1f0782))
* stop tracking Policyfile.lock.json ([#226](https://github.com/sous-chefs/logrotate/issues/226)) ([35d0a54](https://github.com/sous-chefs/logrotate/commit/35d0a54d1582e66be4d9e361cf0fa9958f70ae3f))

## [3.0.31](https://github.com/sous-chefs/logrotate/compare/3.0.30...v3.0.31) (2025-10-15)


### Bug Fixes

* **ci:** Update workflows to use release pipeline ([#210](https://github.com/sous-chefs/logrotate/issues/210)) ([b133ef8](https://github.com/sous-chefs/logrotate/commit/b133ef8f50e6d71f6d430f283181188dee1f0782))

## 3.0.30 - *2025-09-04*

Standardise files with files in sous-chefs/repo-management

## 3.0.27 - *2024-11-18*

Standardise files with files in sous-chefs/repo-management

## 3.0.26 - *2024-07-15*

Standardise files with files in sous-chefs/repo-management

## 3.0.25 - *2024-05-06*

No notable changes

## 3.0.24 - *2024-05-06*

No notable changes

## 3.0.23 - *2023-09-28*

No notable changes

## 3.0.22 - *2023-09-04*

No notable changes

## 3.0.21 - *2023-07-10*

No notable changes

## 3.0.20 - *2023-05-17*

No notable changes

## 3.0.19 - *2023-04-07*

Standardise files with files in sous-chefs/repo-management

## 3.0.18 - *2023-04-01*

No notable changes

## 3.0.17 - *2023-04-01*

No notable changes

## 3.0.16 - *2023-04-01*

Standardise files with files in sous-chefs/repo-management

## 3.0.15 - *2023-03-02*

No notable changes

## 3.0.14 - *2023-02-27*

Standardise files with files in sous-chefs/repo-management

## 3.0.13 - *2023-02-16*

Standardise files with files in sous-chefs/repo-management

## 3.0.11 - *2023-02-14*

Standardise files with files in sous-chefs/repo-management

## 3.0.10 - *2022-12-06*

Standardise files with files in sous-chefs/repo-management

## 3.0.9 - *2022-02-17*

Standardise files with files in sous-chefs/repo-management

## 3.0.8 - *2022-02-08*

Remove delivery folder

## 3.0.7 - *2022-02-01*

Update tested platforms

## 3.0.6 - *2022-01-14*

Do not sort options as the order can be important

## 3.0.5 - *2021-11-03*

Add CentOS Stream 8 to CI pipeline

## 3.0.4 - *2021-08-30*

Standardise files with files in sous-chefs/repo-management

## 3.0.3 - *2021-06-01*

Standardise files with files in sous-chefs/repo-management

## 3.0.2 - *2021-05-12*

Fix passing options to global path declarations

## 3.0.1 - *2021-05-12*

* Update chef_version to >= 15.3 to require unifed_mode works

## 3.0.0 - *2021-05-10*

* Replace recipes and attributes with Chef 17 compliant resources
  * Remove attributes
  * Remove recipes
  * Replace default recipe with package and global resource
  * Enable unified_mode on all resources.

## 2.3.0 - *2021-02-10*

* Sous Chefs Adoption
* Fix cookstyle issues
* mdl and yamlint fixes
* Audit kitchen platforms

## 2.2.3 (2020-06-02)

* Remove opensuse platform from metadata.rb as it's no longer valid - [@tas50](https://github.com/tas50)
* Don't fail on deprecated properties - [@tas50](https://github.com/tas50)
* Require Chef 12.15+ - [@tas50](https://github.com/tas50)
* Standardise files with files in chef-cookbooks/repo-management - [@xorimabot](https://github.com/xorimabot)
* Resolved deprecations to provide Chef Infra Client 16 compatibility - [@xorimabot](https://github.com/xorimabot)
* Resolved cookstyle error: resources/app.rb:17:1 warning: `ChefDeprecations/ResourceUsesOnlyResourceName`

## 2.2.2 (2019-10-01)

* Update build badge with chef-cookbooks namespace - [@jasonwbarnett](https://github.com/jasonwbarnett)
* Use our standard delivery config and stop testing with Foodcritic - [@tas50](https://github.com/tas50)
* Switch the maintainer over to Chef Software - [@tas50](https://github.com/tas50)
* Remove deprecated metadata fields - [@tas50](https://github.com/tas50)
* Remove ChefSpec matchers that are autogenerated now - [@tas50](https://github.com/tas50)
* Use Ubuntu 18.04 in the specs not 16.04 - [@tas50](https://github.com/tas50)
* Update the kitchen configs with the latest platforms - [@tas50](https://github.com/tas50)
* Add updated testing.md and contributing.md files - [@tas50](https://github.com/tas50)

## 2.2.1 (2019-10-01)

* Avoid deprecation warnings in the chefspecs - [@tas50](https://github.com/tas50)
* Resolve foodcritic license warning - [@tas50](https://github.com/tas50)
* There's no need to define a default action in a custom resource - [@tas50](https://github.com/tas50)
* Move templates out of default dir and remove node name - [@tas50](https://github.com/tas50)
* Remove the mention of Ruby 2.0 in the contributing docs - [@tas50](https://github.com/tas50)
* Add initial kitchen-dokken config - [@tas50](https://github.com/tas50)
* Use our standard chefignore file - [@tas50](https://github.com/tas50)
* Rename fake recipe to test and definitions -> resources - [@tas50](https://github.com/tas50)
* Convert to inspec from serverspec - [@tas50](https://github.com/tas50)
* Remove the default test kitchen suite since global includes it - [@tas50](https://github.com/tas50)
* Remove references to the definition from the metadata - [@tas50](https://github.com/tas50)
* Expand platforms we test on in Test Kitchen - [@tas50](https://github.com/tas50)
* Remove unused prep recipe - [@tas50](https://github.com/tas50)
* Add suse platforms to the metadata now that we test them - [@tas50](https://github.com/tas50)
* Format readme and remove references to the definition - [@tas50](https://github.com/tas50)
* Fix alignment for multiple scripts - [@shoekstra](https://github.com/shoekstra)
* Ignore FC109 - [@shoekstra](https://github.com/shoekstra)
* Update /var/log/btmp default permissions - [@jasonwbarnett](https://github.com/jasonwbarnett)

## 2.2.0

* The `compat_resource` dependency was removed. This means we now require Chef 12.5 or higher. It also means we now better support Chef 13.
* The global configuration now supports scripts.
* The package install action (upgrade by default) is now configurable via an attribute.
* The development environment now more closely follows modern cookbook practices.
* ChefSpec matcher now correctly calls ChefSpec.define_matcher.

## 2.1.0

* Restore `cookbook` parameter for `logrotate_app` resource due to popular demand.
* Add a `template_name` parameter to replace the 1.x `template` parameter. The name `template` can't be used inside a resource without conflicting with an attribute of the same name.
* Fix exception when `options` specified as a string rather than an array

## 2.0.0

* Convert the logrotate_app definition to a resource
* Accept all options included in logrotate 3.9.2
* The `cookbook` parameter to `logrotate_app` is no longer accepted.

## 1.9.2

* Fix deprecation warnings from ChefSpec

## 1.9.1

* Fixes regression in the sharedscripts logrotate_app parameter (Bug #69)

## 1.9.0

* All configuration options from the logrotate 3.8.8 manual page can be used by the global configuration and the logrotate_app definition.
* Berkshelf is no longer a development dependency of the logrotate cookbook.
* Rubocop lint failures have been resolved.

## 1.8.0

* `su` parameter now supported in global config.
* firstaction and lastaction attributes documented in the README
* rotate attribute documented in the README
* Use hash-rocket syntax in rspec matcher to maintain 1.9 support.

## 1.7.0

* Use `raise` rather than Application.fatal! to prevent killing a daemonized chef-client
* Chefspec matcher for logrotate_app definition
* Support the following options: compressoptions, maxage, shred/shredcycles, extension, tabooext
* Add Solaris support

## 1.6.0

* Fix documentation error
* Support for options "compresscmd", "uncompresscmd", "compressext"
* Allow nodateext as parameter for logrotate_app definition
* Move to chefspec ~> 3.0

## 1.5.0

* Fix missing end tag in template
* Don't re-initialize constants.
* Fix rubocop finding
* Allow to use maxsize parameter.
* Allow to use dateyesterday option.
* Allow to use su parameter.
* Allows use of the dateformat parameter.
* Loosen test-kitchen version constraint
* Add rvm files to gitignore

## 1.4.0

* Raise Exception when adding more than one invalid option
* Do not duplicate template entires for multiple paths
* Update logrotate_app params to accept arrays and strings
* Add ability to choose file mode for logrotate template

## 1.3.0

* Add optional `frequency` and `rotate` params when defined globally
* Use `Array` instead of `respond_to?(:each)`
* Change `logrotate.d` config file mode to `0644`
* Add `minsize`
* Fix README typo that suggested the opposite action
* Add `olddir` option
* Add `dateext` ability

## 1.2.2

* Add firstaction/lastaction ability to logrotate
* Argument error in `logrotate_app` definition

## 1.2.0

* Add the ability to manage the global logrotate configuration

## 1.1.0

* Logrotate size parameter

## 1.0.2

* Add support for pre-/post-rotate commands
* Update log rotate for more flexibility of rotate options
* "Create" isn't a mandatory option
