# Changelog

All notable changes to this project will be documented in this file.

## [8.35.0](https://github.com/openvoxproject/openvox/tree/8.35.0) (2026-12-31)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.34.0...8.35.0)

**Fixed bugs:**

- \[Backport 8.x\] Fix `puppet resource service` on FreeBSD [\#861](https://github.com/OpenVoxProject/openvox/pull/861) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] Recognize aarch64, ppc64le and riscv64 as RPM architectures [\#856](https://github.com/OpenVoxProject/openvox/pull/856) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

**Security fixes:**

- \[Backport 8.x\] Refuse autoload names with a parent directory [\#878](https://github.com/OpenVoxProject/openvox/pull/878) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

**Closed issues:**

- \[Bug\]: yum and dnf package providers mishandle the architecture on aarch64, ppc64le and s390x [\#853](https://github.com/OpenVoxProject/openvox/issues/853)
- Spec teardown stubs Dir.entries after every example, which makes the JRuby spec job slow [\#844](https://github.com/OpenVoxProject/openvox/issues/844)
- exec node terminus description links to the wrong docs page [\#843](https://github.com/OpenVoxProject/openvox/issues/843)
- Spec teardown rebuilds $LOAD\_PATH after every example, which makes the Windows spec jobs slow [\#841](https://github.com/OpenVoxProject/openvox/issues/841)
- Regenerate the man pages when preparing a release [\#832](https://github.com/OpenVoxProject/openvox/issues/832)
- `puppet config print --section server` ignores `[server]` for environment\_timeout, static\_catalogs and rich\_data [\#710](https://github.com/OpenVoxProject/openvox/issues/710)
- Broken docs.openvoxproject.org links throughout the repo [\#608](https://github.com/OpenVoxProject/openvox/issues/608)
- Broken link to HTTP API Index [\#600](https://github.com/OpenVoxProject/openvox/issues/600)

**Merged pull requests:**

- Promote openfact 5.7.5 into 8.x [\#874](https://github.com/OpenVoxProject/openvox/pull/874) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Promote puppet-runtime 2026.12.21.1 into 8.x [\#866](https://github.com/OpenVoxProject/openvox/pull/866) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Fix apt-mark manual call for purged packages [\#865](https://github.com/OpenVoxProject/openvox/pull/865) ([alaunay](https://github.com/alaunay))
- Promote puppet-runtime 2026.12.11.1 into 8.x [\#859](https://github.com/OpenVoxProject/openvox/pull/859) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] fix: replace 'Puppet Master' wording in macOS postinstall message [\#855](https://github.com/OpenVoxProject/openvox/pull/855) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Update JRuby 9.4 test cells to 9.4.z [\#850](https://github.com/OpenVoxProject/openvox/pull/850) ([Sharpie](https://github.com/Sharpie))
- Regenerate the man pages that are out of date on 8.x [\#834](https://github.com/OpenVoxProject/openvox/pull/834) ([miharp](https://github.com/miharp))
- \[Backport 8.x\] build\(deps-dev\): update webmock requirement from ~\> 3.0 to ~\> 4.0 [\#833](https://github.com/OpenVoxProject/openvox/pull/833) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Promote puppet-runtime 2026.12.01.1 into 8.x [\#823](https://github.com/OpenVoxProject/openvox/pull/823) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] Fix pool\_spec failures with addressable 2.10.0 [\#819](https://github.com/OpenVoxProject/openvox/pull/819) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

## [8.34.0](https://github.com/openvoxproject/openvox/tree/8.34.0) (2026-11-19)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.33.1...8.34.0)

**Security fixes:**

- Promote puppet-runtime 2026.11.19.1 into 8.x [\#804](https://github.com/OpenVoxProject/openvox/pull/804) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

## [8.33.1](https://github.com/openvoxproject/openvox/tree/8.33.1) (2026-11-18)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.33.0...8.33.1)

**Fixed bugs:**

- Promote openfact 5.7.4 into 8.x [\#801](https://github.com/OpenVoxProject/openvox/pull/801) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] Fix Puppet::Type.clear\_misses and make type registry / loader lookups thread-safe [\#799](https://github.com/OpenVoxProject/openvox/pull/799) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] Honor --clear-sources in the gem provider's latest check [\#798](https://github.com/OpenVoxProject/openvox/pull/798) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

**Merged pull requests:**

- Promote puppet-runtime 2026.11.17.1 into 8.x [\#797](https://github.com/OpenVoxProject/openvox/pull/797) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Test that puppetserver can load the vendored multi\_json [\#773](https://github.com/OpenVoxProject/openvox/pull/773) ([miharp](https://github.com/miharp))
- Take the FIPS provider from puppet-runtime [\#716](https://github.com/OpenVoxProject/openvox/pull/716) ([nmburgan](https://github.com/nmburgan))

## [8.33.0](https://github.com/openvoxproject/openvox/tree/8.33.0) (2026-11-13)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.32.0...8.33.0)

**Implemented enhancements:**

- \[Backport 8.x\] Add the PowerShell task shim adapted from pxp-agent [\#784](https://github.com/OpenVoxProject/openvox/pull/784) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

**Fixed bugs:**

- \[Backport 8.x\] Fix OpenBSD package branch handling [\#791](https://github.com/OpenVoxProject/openvox/pull/791) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Fix `puppet-resource_api` gem dependency [\#733](https://github.com/OpenVoxProject/openvox/pull/733) ([alexjfisher](https://github.com/alexjfisher))

**Merged pull requests:**

- Promote puppet-runtime 2026.11.12.1 into 8.x [\#787](https://github.com/OpenVoxProject/openvox/pull/787) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] Remove packaging configuration for Ubuntu 25.04 [\#775](https://github.com/OpenVoxProject/openvox/pull/775) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Update OpenVox 8 Ruby unit test matrix to drop test cells with marginal utility [\#770](https://github.com/OpenVoxProject/openvox/pull/770) ([Sharpie](https://github.com/Sharpie))

## [8.32.0](https://github.com/openvoxproject/openvox/tree/8.32.0) (2026-11-03)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.31.2...8.32.0)

**Security fixes:**

- Read event data hashes with the stringifying converter [\#766](https://github.com/OpenVoxProject/openvox/pull/766) ([nmburgan](https://github.com/nmburgan))

**Closed issues:**

- \[Bug\]: gem provider ignores `--clear-sources` in the `ensure => latest` check, so the resource changes on every run [\#759](https://github.com/OpenVoxProject/openvox/issues/759)

## [8.31.2](https://github.com/openvoxproject/openvox/tree/8.31.2) (2026-10-29)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.31.1...8.31.2)

**Security fixes:**

- Promote puppet-runtime 2026.10.28.1 into 8.x [\#757](https://github.com/OpenVoxProject/openvox/pull/757) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

**Merged pull requests:**

- Promote puppet-runtime 2026.10.23.1 into 8.x [\#747](https://github.com/OpenVoxProject/openvox/pull/747) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

## [8.31.1](https://github.com/openvoxproject/openvox/tree/8.31.1) (2026-10-21)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.31.0...8.31.1)

**Security fixes:**

- Promote puppet-runtime 2026.10.21.1 into 8.x [\#735](https://github.com/OpenVoxProject/openvox/pull/735) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

## [8.31.0](https://github.com/openvoxproject/openvox/tree/8.31.0) (2026-10-13)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.30.0...8.31.0)

**Implemented enhancements:**

- \[Backport 8.x\] Port Puppet::Util::Json to the json 3 API [\#721](https://github.com/OpenVoxProject/openvox/pull/721) ([miharp](https://github.com/miharp))

**Merged pull requests:**

- Promote puppet-runtime 2026.10.12.2 into 8.x [\#723](https://github.com/OpenVoxProject/openvox/pull/723) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

## [8.30.0](https://github.com/openvoxproject/openvox/tree/8.30.0) (2026-10-07)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.29.0...8.30.0)

**Fixed bugs:**

- \[Bug\]: use of "server\_list" \(instead of server\) throws an error [\#658](https://github.com/OpenVoxProject/openvox/issues/658)
- \[Bug\]: Ruby crashes on child side of fork pre-exec macOS 26 \(Tahoe\) [\#538](https://github.com/OpenVoxProject/openvox/issues/538)
- \[Backport 8.x\] Pin json below 3 to unblock CI [\#676](https://github.com/OpenVoxProject/openvox/pull/676) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[backport 8.x\] fix: `Deferred` resolution of Puppet-language functions \(e.g. mocks in tests\) failing due to lack of `:global_scope` [\#671](https://github.com/OpenVoxProject/openvox/pull/671) ([griggi-ws](https://github.com/griggi-ws))
- \[Backport 8.x\] print "Loading facts" just once [\#663](https://github.com/OpenVoxProject/openvox/pull/663) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

**Closed issues:**

- json 3.0.0 breaks Puppet::Util::Json and the test suite [\#654](https://github.com/OpenVoxProject/openvox/issues/654)

**Merged pull requests:**

- \[Backport 8.x\] Skip the tests that need jruby-openssl in FIPS mode [\#714](https://github.com/OpenVoxProject/openvox/pull/714) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Promote openfact 5.7.2 into 8.x [\#711](https://github.com/OpenVoxProject/openvox/pull/711) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Promote puppet-runtime 2026.09.29.1 into 8.x [\#704](https://github.com/OpenVoxProject/openvox/pull/704) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] Kill the forked agent run if it outlives runtimeout [\#698](https://github.com/OpenVoxProject/openvox/pull/698) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] Wait for certificates in the forked child, not in the daemon [\#697](https://github.com/OpenVoxProject/openvox/pull/697) ([nmburgan](https://github.com/nmburgan))
- openfact: Update 5.7.0 -\> 5.7.1 [\#678](https://github.com/OpenVoxProject/openvox/pull/678) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] Proper markdown for alias reference documentation. [\#650](https://github.com/OpenVoxProject/openvox/pull/650) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

## [8.29.0](https://github.com/openvoxproject/openvox/tree/8.29.0) (2026-09-04)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.28.1...8.29.0)

**Implemented enhancements:**

- openfact: Allow 6.x [\#578](https://github.com/OpenVoxProject/openvox/pull/578) ([bastelfreak](https://github.com/bastelfreak))

**Fixed bugs:**

- \[Bug\]: Sometimes Error "This 'if' statement has no effect", sometimes not [\#542](https://github.com/OpenVoxProject/openvox/issues/542)
- \[Bug\]: Centralized filebucket not working properly [\#367](https://github.com/OpenVoxProject/openvox/issues/367)
- \[Bug\]: lines in file resource content looking like a checksum throws an error [\#169](https://github.com/OpenVoxProject/openvox/issues/169)
- \[Backport 8.x\] Fix excessive reads of /proc/mounts [\#621](https://github.com/OpenVoxProject/openvox/pull/621) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] Report errors when renewing a certificate fails [\#611](https://github.com/OpenVoxProject/openvox/pull/611) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] fix: Pacman provider uses unrecognized option '--update' [\#565](https://github.com/OpenVoxProject/openvox/pull/565) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

**Security fixes:**

- Promote puppet-runtime 2026.09.02.1 into 8.x [\#629](https://github.com/OpenVoxProject/openvox/pull/629) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

**Closed issues:**

- \[Deprecation\] Replace `puppet master` Terminology in User-Facing Docs/Help [\#347](https://github.com/OpenVoxProject/openvox/issues/347)
- \[Deprecation\] Fine-Grained `filetimeout` Control [\#345](https://github.com/OpenVoxProject/openvox/issues/345)
- \[Deprecation\] Data-Binding Settings [\#338](https://github.com/OpenVoxProject/openvox/issues/338)
- \[Deprecation\] `file { content => <checksum> }` Filebucket Retrieval Behavior [\#335](https://github.com/OpenVoxProject/openvox/issues/335)
- \[Deprecation\] `Puppet::Indirector::Hiera` Terminus [\#332](https://github.com/OpenVoxProject/openvox/issues/332)

**Merged pull requests:**

- \[Backport 8.x\] puppet generate: print module directory when types are missing [\#618](https://github.com/OpenVoxProject/openvox/pull/618) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] Fix a small typo in the markdown docs \(redux\) [\#606](https://github.com/OpenVoxProject/openvox/pull/606) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Remove unloadable CC-BY-1.0 RDoc template and generator [\#588](https://github.com/OpenVoxProject/openvox/pull/588) ([silug](https://github.com/silug))
- \[Backport 8.x\] Set `PUPPET_EXTRA_OPTS` variable to empty [\#561](https://github.com/OpenVoxProject/openvox/pull/561) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

## [8.28.1](https://github.com/openvoxproject/openvox/tree/8.28.1) (2026-07-07)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.28.0...8.28.1)

**Fixed bugs:**

- \[Bug\]: ca\_refresh\_interval is not respected — agent refreshes CA on every run when server responds 304 [\#435](https://github.com/OpenVoxProject/openvox/issues/435)
- \[Bug\]: Puppet 8 introduced a regex node definition regression [\#14](https://github.com/OpenVoxProject/openvox/issues/14)
- \[Backport 8.x\] Update ca\_last\_update/crl\_last\_update on HTTP 304 [\#526](https://github.com/OpenVoxProject/openvox/pull/526) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] Copy input mtime to files generated by puppet generate types [\#523](https://github.com/OpenVoxProject/openvox/pull/523) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] Fix regex node lookup regression from PUP-11515 [\#515](https://github.com/OpenVoxProject/openvox/pull/515) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] Tolerate concurrent creation of directories [\#507](https://github.com/OpenVoxProject/openvox/pull/507) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

**Closed issues:**

- \[Deprecation\] `Puppet::SSL::Certificate` Class [\#344](https://github.com/OpenVoxProject/openvox/issues/344)
- \[Deprecation\] PAL Script Evaluation APIs [\#343](https://github.com/OpenVoxProject/openvox/issues/343)
- \[Deprecation\] `source_permissions` File Parameter [\#340](https://github.com/OpenVoxProject/openvox/issues/340)
- \[Deprecation\] `pluginsync` Setting [\#339](https://github.com/OpenVoxProject/openvox/issues/339)
- \[Deprecation\] `configprint` Setting [\#337](https://github.com/OpenVoxProject/openvox/issues/337)
- \[Deprecation\] `regsubst()` Encoding Argument [\#336](https://github.com/OpenVoxProject/openvox/issues/336)

**Merged pull requests:**

- Promote puppet-resource\_api 1.9.2 into 8.x [\#527](https://github.com/OpenVoxProject/openvox/pull/527) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Promote puppet-resource\_api 1.9.1 into 8.x [\#518](https://github.com/OpenVoxProject/openvox/pull/518) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] Fix handling of Puppet::Pops serialization issues [\#514](https://github.com/OpenVoxProject/openvox/pull/514) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Promote puppet-runtime 2026.06.24.1 into 8.x [\#501](https://github.com/OpenVoxProject/openvox/pull/501) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Add arm64 support to acceptance 8.x [\#499](https://github.com/OpenVoxProject/openvox/pull/499) ([jpartlow](https://github.com/jpartlow))
- Add jruby 9.4.15 to CI [\#487](https://github.com/OpenVoxProject/openvox/pull/487) ([bastelfreak](https://github.com/bastelfreak))

## [8.28.0](https://github.com/openvoxproject/openvox/tree/8.28.0) (2026-06-10)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.27.0...8.28.0)

**Implemented enhancements:**

- Backport: Add Platform definitions for Fedora 44 to 8.x [\#459](https://github.com/OpenVoxProject/openvox/pull/459) ([Sharpie](https://github.com/Sharpie))

**Fixed bugs:**

- \[Backport 8.x\] Fix File.open Ruby 3.2 regression in FileSystem::Uniquefile [\#478](https://github.com/OpenVoxProject/openvox/pull/478) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- \[Backport 8.x\] Manage group members on EL 10 without libuser [\#477](https://github.com/OpenVoxProject/openvox/pull/477) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

**Merged pull requests:**

- Promote puppet-runtime 2026.06.09.1 into 8.x [\#480](https://github.com/OpenVoxProject/openvox/pull/480) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

## [8.27.0](https://github.com/openvoxproject/openvox/tree/8.27.0) (2026-05-15)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.26.2...8.27.0)

**Fixed bugs:**

- avoid badly anchored regular expression [\#414](https://github.com/OpenVoxProject/openvox/pull/414) ([corporate-gadfly](https://github.com/corporate-gadfly))

**Merged pull requests:**

- 8.x Backport: Fix rubocop 1.86.2 lint [\#448](https://github.com/OpenVoxProject/openvox/pull/448) ([Sharpie](https://github.com/Sharpie))
- Promote puppet-runtime 2026.05.11.1 into 8.x [\#439](https://github.com/OpenVoxProject/openvox/pull/439) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Promote openfact 5.6.1 into 8.x [\#438](https://github.com/OpenVoxProject/openvox/pull/438) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Promote puppet-runtime 2026.05.07.1 into 8.x [\#430](https://github.com/OpenVoxProject/openvox/pull/430) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Changes to prepare for 8.x branching [\#425](https://github.com/OpenVoxProject/openvox/pull/425) ([nmburgan](https://github.com/nmburgan))
- Add release version check and stop trying to bump to an RC version [\#413](https://github.com/OpenVoxProject/openvox/pull/413) ([nmburgan](https://github.com/nmburgan))

## [8.26.2](https://github.com/openvoxproject/openvox/tree/8.26.2) (2026-04-18)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.26.1...8.26.2)

**Fixed bugs:**

- \[Bug\]: `provides puppet-agent` uses bare major version, breaking `>= x.y.z` dependency constraints \(e.g. foreman-installer\) [\#406](https://github.com/OpenVoxProject/openvox/issues/406)
- Revert "Add syslog as a runtime dependency" [\#410](https://github.com/OpenVoxProject/openvox/pull/410) ([nmburgan](https://github.com/nmburgan))
- \(\#406\) packaging: Set Maj.Min.Patch version as `provides` instead of major one [\#407](https://github.com/OpenVoxProject/openvox/pull/407) ([bastelfreak](https://github.com/bastelfreak))

**Merged pull requests:**

- Promote puppet-runtime 2026.04.17.1 [\#411](https://github.com/OpenVoxProject/openvox/pull/411) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- .gitignore: Ignore /acceptance/.vendor [\#408](https://github.com/OpenVoxProject/openvox/pull/408) ([bastelfreak](https://github.com/bastelfreak))

## [8.26.1](https://github.com/openvoxproject/openvox/tree/8.26.1) (2026-04-15)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.26.0...8.26.1)

**Merged pull requests:**

- Promote puppet-runtime 2026.04.15.1 [\#404](https://github.com/OpenVoxProject/openvox/pull/404) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Add signoff to promote action [\#402](https://github.com/OpenVoxProject/openvox/pull/402) ([nmburgan](https://github.com/nmburgan))
- Add syslog as a runtime dependency [\#400](https://github.com/OpenVoxProject/openvox/pull/400) ([nmburgan](https://github.com/nmburgan))
- acceptance: add hiera-eyaml v5 backend test [\#399](https://github.com/OpenVoxProject/openvox/pull/399) ([nmburgan](https://github.com/nmburgan))
- avoid command injection risk [\#398](https://github.com/OpenVoxProject/openvox/pull/398) ([corporate-gadfly](https://github.com/corporate-gadfly))

## [8.26.0](https://github.com/openvoxproject/openvox/tree/8.26.0) (2026-04-14)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.25.0...8.26.0)

**Implemented enhancements:**

- \[Feature request\]: file resource should support etag [\#328](https://github.com/OpenVoxProject/openvox/issues/328)
- \[Feature request\]: Provide SLES16 packages [\#246](https://github.com/OpenVoxProject/openvox/issues/246)
- Add a renew\_cert subcommand to puppet ssl [\#363](https://github.com/OpenVoxProject/openvox/pull/363) ([jay7x](https://github.com/jay7x))
- Make regsubst\(\) sensitive-aware [\#354](https://github.com/OpenVoxProject/openvox/pull/354) ([cocker-cc](https://github.com/cocker-cc))
- Feature: file etag support [\#329](https://github.com/OpenVoxProject/openvox/pull/329) ([C24-AK](https://github.com/C24-AK))
- Add environment parameter to the package resource type [\#321](https://github.com/OpenVoxProject/openvox/pull/321) ([C24-AK](https://github.com/C24-AK))

**Fixed bugs:**

- \[Bug\]: OpenVox Agent on SuSE 15.5 fails with `version 'GLIBC_2.34' not found` [\#226](https://github.com/OpenVoxProject/openvox/issues/226)
- fix: puppet module install should honor manage\_file\_permissions=false [\#362](https://github.com/OpenVoxProject/openvox/pull/362) ([dotconfig404](https://github.com/dotconfig404))
- unbreak OpenBSD package handling. [\#316](https://github.com/OpenVoxProject/openvox/pull/316) ([buzzdeee](https://github.com/buzzdeee))
- Use usermod\(8\) on OpenBSD to unbreak password management [\#294](https://github.com/OpenVoxProject/openvox/pull/294) ([klemensn](https://github.com/klemensn))

**Merged pull requests:**

- Promote openfact 5.6.0 [\#387](https://github.com/OpenVoxProject/openvox/pull/387) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Promote puppet-runtime 2026.04.09.1 [\#386](https://github.com/OpenVoxProject/openvox/pull/386) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- fix: skip SHA1 CSR signing test when OpenSSL doesn't support it [\#378](https://github.com/OpenVoxProject/openvox/pull/378) ([silug](https://github.com/silug))
- fix: stub SRV DNS in ca\_server session spec [\#377](https://github.com/OpenVoxProject/openvox/pull/377) ([silug](https://github.com/silug))
- Fix acceptance tests for systemd PrivateTmp compatibility [\#376](https://github.com/OpenVoxProject/openvox/pull/376) ([nmburgan](https://github.com/nmburgan))
- Fix acceptance tests for systemd PrivateTmp compatibility [\#375](https://github.com/OpenVoxProject/openvox/pull/375) ([nmburgan](https://github.com/nmburgan))
- Add libffi-devel to Windows setup script [\#373](https://github.com/OpenVoxProject/openvox/pull/373) ([nmburgan](https://github.com/nmburgan))
- Promote puppet-runtime 2026.04.05.1 [\#372](https://github.com/OpenVoxProject/openvox/pull/372) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Restore the legend of help help help help help [\#364](https://github.com/OpenVoxProject/openvox/pull/364) ([nmburgan](https://github.com/nmburgan))
- Fixes for Ruby 4.0 compatibility [\#311](https://github.com/OpenVoxProject/openvox/pull/311) ([silug](https://github.com/silug))

## [8.25.0](https://github.com/openvoxproject/openvox/tree/8.25.0) (2026-02-17)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.24.2...8.25.0)

**Implemented enhancements:**

- \[Feature request\]: environment parameter for package resource [\#298](https://github.com/OpenVoxProject/openvox/issues/298)
- Add Ubuntu 26.04 support [\#315](https://github.com/OpenVoxProject/openvox/pull/315) ([bastelfreak](https://github.com/bastelfreak))
- Reduce OpenSSL monkey patch to only calling set\_params [\#308](https://github.com/OpenVoxProject/openvox/pull/308) ([ekohl](https://github.com/ekohl))
- Remove monkey patch to remove daemonize [\#307](https://github.com/OpenVoxProject/openvox/pull/307) ([ekohl](https://github.com/ekohl))
- Add SLES 16 ARM64 support [\#306](https://github.com/OpenVoxProject/openvox/pull/306) ([bastelfreak](https://github.com/bastelfreak))
- Add SLES16 [\#302](https://github.com/OpenVoxProject/openvox/pull/302) ([sbernhard](https://github.com/sbernhard))
- Drop multi\_json support [\#293](https://github.com/OpenVoxProject/openvox/pull/293) ([ekohl](https://github.com/ekohl))
- Do not explicitly disable SSLv3 [\#287](https://github.com/OpenVoxProject/openvox/pull/287) ([smortex](https://github.com/smortex))
- feat: add `{debian13,ubuntu24.04,ubuntu25.04}-armhf` platform configs [\#286](https://github.com/OpenVoxProject/openvox/pull/286) ([Gitii](https://github.com/Gitii))

**Fixed bugs:**

- \[Bug\]: OpenVox Agent fails/gets deactivated after update with theforeman-puppet [\#279](https://github.com/OpenVoxProject/openvox/issues/279)
- Include missing EC2 stub request [\#272](https://github.com/OpenVoxProject/openvox/pull/272) ([eciii](https://github.com/eciii))

**Merged pull requests:**

- Promote puppet-runtime 2026.02.16.1 [\#324](https://github.com/OpenVoxProject/openvox/pull/324) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Promote openfact 5.4.0 [\#322](https://github.com/OpenVoxProject/openvox/pull/322) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Promote puppet-runtime 2026.02.06.1 [\#313](https://github.com/OpenVoxProject/openvox/pull/313) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- puppet-runtime: Update 2025.12.05.1-\>2026.01.30.1 [\#305](https://github.com/OpenVoxProject/openvox/pull/305) ([bastelfreak](https://github.com/bastelfreak))
- Promote openssl-fips 2025.12.17.1 [\#284](https://github.com/OpenVoxProject/openvox/pull/284) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Update promotion action [\#283](https://github.com/OpenVoxProject/openvox/pull/283) ([nmburgan](https://github.com/nmburgan))

## [8.24.2](https://github.com/openvoxproject/openvox/tree/8.24.2) (2025-12-15)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.24.1...8.24.2)

**Fixed bugs:**

- \[Bug\]: Version 8.24.0 fails with Error: Could not find a suitable provider for augeas [\#262](https://github.com/OpenVoxProject/openvox/issues/262)

**Merged pull requests:**

- Promote openfact 5.2.1 [\#277](https://github.com/OpenVoxProject/openvox/pull/277) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Relax version requirements for some default gems [\#275](https://github.com/OpenVoxProject/openvox/pull/275) ([nmburgan](https://github.com/nmburgan))

## [8.24.1](https://github.com/openvoxproject/openvox/tree/8.24.1) (2025-12-05)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.24.0...8.24.1)

**Fixed bugs:**

- \[Bug\]: sysctl augeas broken after upgrade to Version 8.24.0 [\#264](https://github.com/OpenVoxProject/openvox/issues/264)
- \[Bug\]: Augeas broken since openvox 8.24.0, missing augeas/facade [\#263](https://github.com/OpenVoxProject/openvox/issues/263)

**Merged pull requests:**

- Promote puppet-runtime 2025.12.05.1 [\#266](https://github.com/OpenVoxProject/openvox/pull/266) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Update augeas test to detect provider failure [\#265](https://github.com/OpenVoxProject/openvox/pull/265) ([nmburgan](https://github.com/nmburgan))
- Add dbus feature [\#261](https://github.com/OpenVoxProject/openvox/pull/261) ([ananace](https://github.com/ananace))

## [8.24.0](https://github.com/openvoxproject/openvox/tree/8.24.0) (2025-12-04)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.23.1...8.24.0)

**Implemented enhancements:**

- Loosen some gem dependencies for new versions and update minitar usage [\#242](https://github.com/OpenVoxProject/openvox/pull/242) ([nmburgan](https://github.com/nmburgan))
- Create execution\_wrapper.bat to allow Choria to work with Windows [\#222](https://github.com/OpenVoxProject/openvox/pull/222) ([cmcgarvey1](https://github.com/cmcgarvey1))
- feat: add opkg package management support for TurrisOS [\#221](https://github.com/OpenVoxProject/openvox/pull/221) ([VILJkid](https://github.com/VILJkid))
- Add jruby-9.4.14.0 to CI matrix [\#210](https://github.com/OpenVoxProject/openvox/pull/210) ([bastelfreak](https://github.com/bastelfreak))

**Fixed bugs:**

- \[Bug\]: `implementation` is just a local fact [\#220](https://github.com/OpenVoxProject/openvox/issues/220)
- \[Bug\]: puppet apply warns about missing client certificates [\#21](https://github.com/OpenVoxProject/openvox/issues/21)

**Merged pull requests:**

- Promote openfact 5.2.0 [\#258](https://github.com/OpenVoxProject/openvox/pull/258) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Promote openfact 6a26ce51cf65f7cc325330c40922e9556651cf35 [\#257](https://github.com/OpenVoxProject/openvox/pull/257) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Use PR for promotion action [\#255](https://github.com/OpenVoxProject/openvox/pull/255) ([nmburgan](https://github.com/nmburgan))
- Use token when checking out repo [\#254](https://github.com/OpenVoxProject/openvox/pull/254) ([nmburgan](https://github.com/nmburgan))
- Add promote action [\#253](https://github.com/OpenVoxProject/openvox/pull/253) ([nmburgan](https://github.com/nmburgan))
- Update release automation [\#252](https://github.com/OpenVoxProject/openvox/pull/252) ([nmburgan](https://github.com/nmburgan))
- add note about server\_list precedence [\#251](https://github.com/OpenVoxProject/openvox/pull/251) ([binford2k](https://github.com/binford2k))
- Fix description of `source` since `yum` allows it now [\#249](https://github.com/OpenVoxProject/openvox/pull/249) ([binford2k](https://github.com/binford2k))
- include "local" facts in facts output [\#240](https://github.com/OpenVoxProject/openvox/pull/240) ([binford2k](https://github.com/binford2k))
- Correct homepage in gemspec [\#223](https://github.com/OpenVoxProject/openvox/pull/223) ([ekohl](https://github.com/ekohl))
- CI: Build gem for each PR & Move packaging checks to global config & Windows: Run one spec file per CPU core [\#216](https://github.com/OpenVoxProject/openvox/pull/216) ([bastelfreak](https://github.com/bastelfreak))
- Add switch for uploading to S3 [\#212](https://github.com/OpenVoxProject/openvox/pull/212) ([nmburgan](https://github.com/nmburgan))
- Update acceptance workflow for changed beaker acceptance [\#209](https://github.com/OpenVoxProject/openvox/pull/209) ([jpartlow](https://github.com/jpartlow))
- `yum` package provider: add `assumeyes` to `yum check-update` [\#188](https://github.com/OpenVoxProject/openvox/pull/188) ([SvenVD-be](https://github.com/SvenVD-be))
- Prevents spurious clientcert warnings in serverless mode [\#22](https://github.com/OpenVoxProject/openvox/pull/22) ([binford2k](https://github.com/binford2k))

## [8.23.1](https://github.com/openvoxproject/openvox/tree/8.23.1) (2025-09-08)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.23.0...8.23.1)

**Fixed bugs:**

- Fix how we find the version library [\#203](https://github.com/OpenVoxProject/openvox/pull/203) ([nmburgan](https://github.com/nmburgan))

**Merged pull requests:**

- Promote puppet-runtime 2025.09.08.1 [\#204](https://github.com/OpenVoxProject/openvox/pull/204) ([nmburgan](https://github.com/nmburgan))
- Test for r10k failure condition [\#202](https://github.com/OpenVoxProject/openvox/pull/202) ([nmburgan](https://github.com/nmburgan))

## [8.23.0](https://github.com/openvoxproject/openvox/tree/8.23.0) (2025-09-07)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.22.0...8.23.0)

- This is our first release where MacOS and Windows agents are built entirely in GitHub Actions!
- MacOS x86_64 is now supported
- The MacOS agents now work on all currently supported MacOS versions (13, 14, and 15). No need for separate packages!
- The openvox-agent repo, which was the repo used for building the openvox-agent packages, has now been integrated into this openvox repo under the 'packaging' directory. This will allow us to have fewer steps in the build process and tag changes more cleanly, rather than having to tag two separate repos. Note that for releases prior to this one, the changelog in this file refers only to the changes to openvox itself and not packaging changes. For example, 8.22.1 was released to fix an unintentional service renaming issue and details are in the openvox-agent repo. At some point, we may try to integrate the two changelogs.
- This release contains a large number of dependencies bumps. Most are not security related, but many dependencies were lagging for a long time. See [this PR](https://github.com/OpenVoxProject/puppet-runtime/pull/35) for details.
- A patch for Augeas to address [CVE-2025-2588](https://github.com/advisories/GHSA-hxwj-c5vw-fwgp)

**Implemented enhancements:**

- Respect systemd's RUNTIME\_DIRECTORY environment variable [\#165](https://github.com/OpenVoxProject/openvox/pull/165) ([ekohl](https://github.com/ekohl))

**Fixed bugs:**

- treat windows service accounts as case insensitive [\#172](https://github.com/OpenVoxProject/openvox/pull/172) ([binford2k](https://github.com/binford2k))
- Ensure confdir exists [\#171](https://github.com/OpenVoxProject/openvox/pull/171) ([binford2k](https://github.com/binford2k))

**Merged pull requests:**

- Promote puppet-runtime 2025.09.04.1 [\#191](https://github.com/OpenVoxProject/openvox/pull/191) ([nmburgan](https://github.com/nmburgan))
- Merge openvox-agent vanagon repo [\#186](https://github.com/OpenVoxProject/openvox/pull/186) ([austb](https://github.com/austb))

## [8.22.0](https://github.com/openvoxproject/openvox/tree/8.22.0) (2025-08-23)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.21.1...8.22.0)

## [8.21.1](https://github.com/openvoxproject/openvox/tree/8.21.1) (2025-07-23)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.21.0...8.21.1)

**Fixed bugs:**

- Make passing invalid options to install.rb fatal [\#156](https://github.com/OpenVoxProject/openvox/pull/156) ([ekohl](https://github.com/ekohl))

**Merged pull requests:**

- Revert "Mark some failing 8.3 Windows tests as pending" [\#159](https://github.com/OpenVoxProject/openvox/pull/159) ([ekohl](https://github.com/ekohl))
- \(maint\) Drop debian-10 from testing matrix [\#152](https://github.com/OpenVoxProject/openvox/pull/152) ([jpartlow](https://github.com/jpartlow))

## [8.21.0](https://github.com/openvoxproject/openvox/tree/8.21.0) (2025-07-09)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.20.0...8.21.0)

**Implemented enhancements:**

- Remove facter from install.rb [\#147](https://github.com/OpenVoxProject/openvox/pull/147) ([ekohl](https://github.com/ekohl))

## [8.20.0](https://github.com/openvoxproject/openvox/tree/8.20.0) (2025-06-27)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.19.2...8.20.0)

**Implemented enhancements:**

- Switch from facter to openfact [\#142](https://github.com/OpenVoxProject/openvox/pull/142) ([smortex](https://github.com/smortex))
- \(PUP-12083\) Update soft limit warning for fact value & name length [\#137](https://github.com/OpenVoxProject/openvox/pull/137) ([bastelfreak](https://github.com/bastelfreak))

**Fixed bugs:**

- Maintain consistent JSON formatting  [\#132](https://github.com/OpenVoxProject/openvox/pull/132) ([bastelfreak](https://github.com/bastelfreak))

**Merged pull requests:**

- cleanup gem metadata after Perforce-\>OpenVoxProject migration [\#140](https://github.com/OpenVoxProject/openvox/pull/140) ([smortex](https://github.com/smortex))

## [8.19.2](https://github.com/openvoxproject/openvox/tree/8.19.2) (2025-06-06)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.19.1...8.19.2)

**Fixed bugs:**

- server\_facts: Switch implementation-\>serverimplementation [\#107](https://github.com/OpenVoxProject/openvox/pull/107) ([binford2k](https://github.com/binford2k))
- Reflect Ruby 3.4 stack trace changes [\#100](https://github.com/OpenVoxProject/openvox/pull/100) ([ekohl](https://github.com/ekohl))
- Add base64 as gem dependencies for Ruby 3.4 [\#98](https://github.com/OpenVoxProject/openvox/pull/98) ([ekohl](https://github.com/ekohl))
- Add racc gem dependency [\#89](https://github.com/OpenVoxProject/openvox/pull/89) ([ekohl](https://github.com/ekohl))

## [8.19.1](https://github.com/openvoxproject/openvox/tree/8.19.1) (2025-06-03)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.19.0...8.19.1)

**Fixed bugs:**

- Fix invalid gemspec in AIO package [\#91](https://github.com/OpenVoxProject/openvox/pull/91) ([smortex](https://github.com/smortex))

## [8.19.0](https://github.com/openvoxproject/openvox/tree/8.19.0) (2025-05-30)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.18.1...8.19.0)

**Implemented enhancements:**

- Add `implementation` fact to agent and server. [\#63](https://github.com/OpenVoxProject/openvox/pull/63) ([ffrank](https://github.com/ffrank))

**Fixed bugs:**

- Replace `erase` with `remove`, since it's no longer supported with DNF5 [\#68](https://github.com/OpenVoxProject/openvox/pull/68) ([Stricken1670](https://github.com/Stricken1670))



\* *This Changelog was automatically generated by [github_changelog_generator](https://github.com/github-changelog-generator/github-changelog-generator)*
