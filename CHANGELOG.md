# Changelog

All notable changes to this project will be documented in this file.

## [9.6.0](https://github.com/openvoxproject/openvox/tree/9.6.0) (2026-12-31)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.5.0...9.6.0)

**Implemented enhancements:**

- Switch pacman provider to use os.family [\#838](https://github.com/OpenVoxProject/openvox/pull/838) ([binford2k](https://github.com/binford2k))
- Support Amazon Linux 2027 in the dnf providers [\#749](https://github.com/OpenVoxProject/openvox/pull/749) ([vchepkov](https://github.com/vchepkov))

**Fixed bugs:**

- Make the Amazon Linux provider rules effective [\#872](https://github.com/OpenVoxProject/openvox/pull/872) ([vchepkov](https://github.com/vchepkov))
- Check for root on each call in RunMode [\#870](https://github.com/OpenVoxProject/openvox/pull/870) ([miharp](https://github.com/miharp))
- Fix `puppet resource service` on FreeBSD [\#860](https://github.com/OpenVoxProject/openvox/pull/860) ([smortex](https://github.com/smortex))
- Recognize aarch64, ppc64le and riscv64 as RPM architectures [\#854](https://github.com/OpenVoxProject/openvox/pull/854) ([miharp](https://github.com/miharp))
- Fix `package` on Fedora 44 by ignoring unexpected `Upgrades` DNF5 header [\#681](https://github.com/OpenVoxProject/openvox/pull/681) ([nsballmann](https://github.com/nsballmann))

**Security fixes:**

- Refuse autoload names with a parent directory [\#877](https://github.com/OpenVoxProject/openvox/pull/877) ([Sharpie](https://github.com/Sharpie))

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

- Promote openfact 6.3.0 into main [\#875](https://github.com/OpenVoxProject/openvox/pull/875) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Exclude Gemfile.lock from the gem [\#869](https://github.com/OpenVoxProject/openvox/pull/869) ([msuozzo](https://github.com/msuozzo))
- Promote puppet-runtime 2026.12.21.1 into main [\#867](https://github.com/OpenVoxProject/openvox/pull/867) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Fix apt-mark manual call for purged packages [\#864](https://github.com/OpenVoxProject/openvox/pull/864) ([alaunay](https://github.com/alaunay))
- Promote puppet-runtime 2026.12.11.1 into main [\#858](https://github.com/OpenVoxProject/openvox/pull/858) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Point the ENC links at the external nodes page [\#848](https://github.com/OpenVoxProject/openvox/pull/848) ([miharp](https://github.com/miharp))
- Regenerate the man page, references and puppet.pot that carry stale docs links [\#831](https://github.com/OpenVoxProject/openvox/pull/831) ([miharp](https://github.com/miharp))
- fix: replace 'Puppet Master' wording in macOS postinstall message [\#826](https://github.com/OpenVoxProject/openvox/pull/826) ([silug](https://github.com/silug))
- docs: fix PAL example that used removed evaluate\_script\_string [\#825](https://github.com/OpenVoxProject/openvox/pull/825) ([silug](https://github.com/silug))
- docs: drop stale --configprint references [\#824](https://github.com/OpenVoxProject/openvox/pull/824) ([silug](https://github.com/silug))
- Promote puppet-runtime 2026.12.01.1 into main [\#822](https://github.com/OpenVoxProject/openvox/pull/822) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Unblock fips server tests [\#811](https://github.com/OpenVoxProject/openvox/pull/811) ([nmburgan](https://github.com/nmburgan))
- Fix remaining puppet.com and broken docs links [\#810](https://github.com/OpenVoxProject/openvox/pull/810) ([miharp](https://github.com/miharp))
- Resolve environment.conf-overridable settings in the requested section [\#717](https://github.com/OpenVoxProject/openvox/pull/717) ([miharp](https://github.com/miharp))
- Fix failing specs when test host uses base service provider [\#649](https://github.com/OpenVoxProject/openvox/pull/649) ([jcharaoui](https://github.com/jcharaoui))
- Fix user provider specs [\#604](https://github.com/OpenVoxProject/openvox/pull/604) ([jcharaoui](https://github.com/jcharaoui))
- remove SHA1 fallback from CertificateSigner [\#381](https://github.com/OpenVoxProject/openvox/pull/381) ([silug](https://github.com/silug))
- Generate the reference from the runmode [\#292](https://github.com/OpenVoxProject/openvox/pull/292) ([ekohl](https://github.com/ekohl))
- cleaner local facts filter [\#250](https://github.com/OpenVoxProject/openvox/pull/250) ([binford2k](https://github.com/binford2k))

## [9.5.0](https://github.com/openvoxproject/openvox/tree/9.5.0) (2026-11-19)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.4.1...9.5.0)

**Security fixes:**

- Promote puppet-runtime 2026.11.19.1 into main [\#805](https://github.com/OpenVoxProject/openvox/pull/805) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

## [9.4.1](https://github.com/openvoxproject/openvox/tree/9.4.1) (2026-11-18)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.4.0...9.4.1)

**Fixed bugs:**

- Promote openfact 6.2.3 into main [\#794](https://github.com/OpenVoxProject/openvox/pull/794) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Build the gemspec's file list without changing directory [\#793](https://github.com/OpenVoxProject/openvox/pull/793) ([nmburgan](https://github.com/nmburgan))
- Honor --clear-sources in the gem provider's latest check [\#764](https://github.com/OpenVoxProject/openvox/pull/764) ([miharp](https://github.com/miharp))
- Fix Puppet::Type.clear\_misses and make type registry / loader lookups thread-safe [\#739](https://github.com/OpenVoxProject/openvox/pull/739) ([vkusnopuknul](https://github.com/vkusnopuknul))

**Merged pull requests:**

- JRuby spec fixes [\#800](https://github.com/OpenVoxProject/openvox/pull/800) ([nmburgan](https://github.com/nmburgan))
- Promote puppet-runtime 2026.11.17.1 into main [\#796](https://github.com/OpenVoxProject/openvox/pull/796) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Remove packaging configuration for Fedora 42 [\#776](https://github.com/OpenVoxProject/openvox/pull/776) ([Sharpie](https://github.com/Sharpie))
- Take the FIPS provider from puppet-runtime [\#715](https://github.com/OpenVoxProject/openvox/pull/715) ([nmburgan](https://github.com/nmburgan))

## [9.4.0](https://github.com/openvoxproject/openvox/tree/9.4.0) (2026-11-13)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.3.0...9.4.0)

**Implemented enhancements:**

- Add the PowerShell task shim adapted from pxp-agent [\#780](https://github.com/OpenVoxProject/openvox/pull/780) ([nmburgan](https://github.com/nmburgan))
- Use shared promote workflow [\#771](https://github.com/OpenVoxProject/openvox/pull/771) ([bastelfreak](https://github.com/bastelfreak))
- Add openvox-agent builds for Fedora 45 [\#750](https://github.com/OpenVoxProject/openvox/pull/750) ([Sharpie](https://github.com/Sharpie))

**Fixed bugs:**

- Fix OpenBSD package branch handling [\#774](https://github.com/OpenVoxProject/openvox/pull/774) ([buzzdeee](https://github.com/buzzdeee))

**Merged pull requests:**

- Promote puppet-runtime 2026.11.12.1 into main [\#786](https://github.com/OpenVoxProject/openvox/pull/786) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Update OpenVox 9 Ruby unit test matrix to drop test cells with marginal utility [\#769](https://github.com/OpenVoxProject/openvox/pull/769) ([Sharpie](https://github.com/Sharpie))
- Remove packaging configuration for Ubuntu 25.04 [\#768](https://github.com/OpenVoxProject/openvox/pull/768) ([Sharpie](https://github.com/Sharpie))

## [9.3.0](https://github.com/openvoxproject/openvox/tree/9.3.0) (2026-11-03)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.2.1...9.3.0)

**Security fixes:**

- Read event data hashes with the stringifying converter [\#765](https://github.com/OpenVoxProject/openvox/pull/765) ([nmburgan](https://github.com/nmburgan))

**Closed issues:**

- \[Bug\]: gem provider ignores `--clear-sources` in the `ensure => latest` check, so the resource changes on every run [\#759](https://github.com/OpenVoxProject/openvox/issues/759)

## [9.2.1](https://github.com/openvoxproject/openvox/tree/9.2.1) (2026-10-23)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.2.0...9.2.1)

**Security fixes:**

- Promote puppet-runtime 2026.10.23.1 into main [\#746](https://github.com/OpenVoxProject/openvox/pull/746) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

## [9.2.0](https://github.com/openvoxproject/openvox/tree/9.2.0) (2026-10-22)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.1.1...9.2.0)

**Security fixes:**

- Promote puppet-runtime 2026.10.22.1 into main [\#743](https://github.com/OpenVoxProject/openvox/pull/743) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

## [9.1.1](https://github.com/openvoxproject/openvox/tree/9.1.1) (2026-10-21)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.1.0...9.1.1)

**Security fixes:**

- Promote puppet-runtime 2026.10.21.1 into main [\#734](https://github.com/OpenVoxProject/openvox/pull/734) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

## [9.1.0](https://github.com/openvoxproject/openvox/tree/9.1.0) (2026-10-13)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.0.0...9.1.0)

**Implemented enhancements:**

- Port Puppet::Util::Json to the json 3 API [\#706](https://github.com/OpenVoxProject/openvox/pull/706) ([miharp](https://github.com/miharp))

**Closed issues:**

- json 3.0.0 breaks Puppet::Util::Json and the test suite [\#654](https://github.com/OpenVoxProject/openvox/issues/654)

**Merged pull requests:**

- Promote puppet-runtime 2026.10.12.2 into main [\#722](https://github.com/OpenVoxProject/openvox/pull/722) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Add redhatfips-10-x86\_64 platform and remove outdated comments [\#707](https://github.com/OpenVoxProject/openvox/pull/707) ([nmburgan](https://github.com/nmburgan))
- Fix documentation for default disabled reports [\#701](https://github.com/OpenVoxProject/openvox/pull/701) ([ekohl](https://github.com/ekohl))

## [9.0.0](https://github.com/openvoxproject/openvox/tree/9.0.0) (2026-10-02)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.0.0-rc4...9.0.0)

**Fixed bugs:**

- \[Bug\]: Ruby crashes on child side of fork pre-exec macOS 26 \(Tahoe\) [\#538](https://github.com/OpenVoxProject/openvox/issues/538)

**Merged pull requests:**

- Skip the tests that need jruby-openssl in FIPS mode [\#696](https://github.com/OpenVoxProject/openvox/pull/696) ([nmburgan](https://github.com/nmburgan))

## [9.0.0-rc4](https://github.com/openvoxproject/openvox/tree/9.0.0-rc4) (2026-09-29)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.0.0-rc3...9.0.0-rc4)

**Fixed bugs:**

- openfact: Update 6.2.0 -\> 6.2.1 [\#692](https://github.com/OpenVoxProject/openvox/pull/692) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

**Merged pull requests:**

- Promote puppet-runtime 2026.09.29.1 into main [\#694](https://github.com/OpenVoxProject/openvox/pull/694) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

## [9.0.0-rc3](https://github.com/openvoxproject/openvox/tree/9.0.0-rc3) (2026-09-25)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.0.0-rc2...9.0.0-rc3)

**Fixed bugs:**

- packaging: ensure every systemd-distro get a service file [\#688](https://github.com/OpenVoxProject/openvox/pull/688) ([bastelfreak](https://github.com/bastelfreak))

## [9.0.0-rc2](https://github.com/openvoxproject/openvox/tree/9.0.0-rc2) (2026-09-25)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.0.0-rc1...9.0.0-rc2)

**Implemented enhancements:**

- openfact: update 6.1.0 -\> 6.2.0 [\#677](https://github.com/OpenVoxProject/openvox/pull/677) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Promote openfact 6.1.0 into main [\#668](https://github.com/OpenVoxProject/openvox/pull/668) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

**Fixed bugs:**

- \[Bug\]: use of "server\_list" \(instead of server\) throws an error [\#658](https://github.com/OpenVoxProject/openvox/issues/658)
- Wait for certificates in the forked child, not in the daemon [\#683](https://github.com/OpenVoxProject/openvox/pull/683) ([silug](https://github.com/silug))
- Only require the server setting when no explicit server is given [\#659](https://github.com/OpenVoxProject/openvox/pull/659) ([silug](https://github.com/silug))
- print "Loading facts" just once [\#656](https://github.com/OpenVoxProject/openvox/pull/656) ([bastelfreak](https://github.com/bastelfreak))
- Pin json below 3 to unblock CI [\#655](https://github.com/OpenVoxProject/openvox/pull/655) ([miharp](https://github.com/miharp))
- Install the service defaults file on Debian [\#645](https://github.com/OpenVoxProject/openvox/pull/645) ([jcharaoui](https://github.com/jcharaoui))
- Do not swallow RunTimeoutError while collecting facts [\#643](https://github.com/OpenVoxProject/openvox/pull/643) ([silug](https://github.com/silug))
- Kill the forked agent run if it outlives runtimeout [\#642](https://github.com/OpenVoxProject/openvox/pull/642) ([silug](https://github.com/silug))

**Merged pull requests:**

- puppet-runtime: Update 2026.09.02.1 -\> 2026.09.24.1 [\#684](https://github.com/OpenVoxProject/openvox/pull/684) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Accept ca\_server and report\_server without server when running as root [\#661](https://github.com/OpenVoxProject/openvox/pull/661) ([silug](https://github.com/silug))
- Document --environment in puppet agent help [\#653](https://github.com/OpenVoxProject/openvox/pull/653) ([miharp](https://github.com/miharp))
- Fix systemd unreferenced variable warning on Debian [\#644](https://github.com/OpenVoxProject/openvox/pull/644) ([jcharaoui](https://github.com/jcharaoui))
- Increase delay affordance in waitforlock test [\#641](https://github.com/OpenVoxProject/openvox/pull/641) ([jcharaoui](https://github.com/jcharaoui))

## [9.0.0-rc1](https://github.com/openvoxproject/openvox/tree/9.0.0-rc1) (2026-09-04)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.0.0-beta2...9.0.0-rc1)

**Breaking changes:**

- raise ArgumentError for root when server is unset [\#623](https://github.com/OpenVoxProject/openvox/pull/623) ([corporate-gadfly](https://github.com/corporate-gadfly))
- refactor\(service/systemd\): remove Debian SysVInit compatibility fallback [\#562](https://github.com/OpenVoxProject/openvox/pull/562) ([TheMeier](https://github.com/TheMeier))

**Implemented enhancements:**

- feat: add multi platform builds [\#607](https://github.com/OpenVoxProject/openvox/pull/607) ([rwaffen](https://github.com/rwaffen))
- rubocop: cleanup formatting and whitespace [\#594](https://github.com/OpenVoxProject/openvox/pull/594) ([bastelfreak](https://github.com/bastelfreak))

**Fixed bugs:**

- \[Bug\]: Sometimes Error "This 'if' statement has no effect", sometimes not [\#542](https://github.com/OpenVoxProject/openvox/issues/542)
- Fix excessive reads of /proc/mounts [\#620](https://github.com/OpenVoxProject/openvox/pull/620) ([jenxie](https://github.com/jenxie))
- puppet generate: print module directory when types are missing [\#617](https://github.com/OpenVoxProject/openvox/pull/617) ([Sharpie](https://github.com/Sharpie))
- Report errors when renewing a certificate fails [\#610](https://github.com/OpenVoxProject/openvox/pull/610) ([jay7x](https://github.com/jay7x))

**Security fixes:**

- Promote puppet-runtime 2026.09.02.1 into main [\#628](https://github.com/OpenVoxProject/openvox/pull/628) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

**Merged pull requests:**

- puppet node: redeclare to identical values is a `notice` not a warning. [\#626](https://github.com/OpenVoxProject/openvox/pull/626) ([jcpunk](https://github.com/jcpunk))
- fix links to point to docs.openvoxproject.org [\#609](https://github.com/OpenVoxProject/openvox/pull/609) ([corporate-gadfly](https://github.com/corporate-gadfly))
- Fix a small typo in the markdown docs \(redux\) [\#603](https://github.com/OpenVoxProject/openvox/pull/603) ([jcharaoui](https://github.com/jcharaoui))
- Update filebucket content acceptance tests for literal checksum semantics [\#602](https://github.com/OpenVoxProject/openvox/pull/602) ([silug](https://github.com/silug))
- Request report storage explicitly in cached-catalog drift test [\#598](https://github.com/OpenVoxProject/openvox/pull/598) ([silug](https://github.com/silug))
- Compare facterversion against installed facter in acceptance test [\#597](https://github.com/OpenVoxProject/openvox/pull/597) ([silug](https://github.com/silug))
- Migrate lookup acceptance tests to Hiera 5 data providers [\#596](https://github.com/OpenVoxProject/openvox/pull/596) ([silug](https://github.com/silug))

## [9.0.0-beta2](https://github.com/openvoxproject/openvox/tree/9.0.0-beta2) (2026-08-05)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.0.0-beta1...9.0.0-beta2)

**Breaking changes:**

- puppet-runtime: update 2026.07.16.1-\>2026.08.04.1 / removed java keystores [\#593](https://github.com/OpenVoxProject/openvox/pull/593) ([bastelfreak](https://github.com/bastelfreak))
- Remove zone\_core module [\#592](https://github.com/OpenVoxProject/openvox/pull/592) ([bastelfreak](https://github.com/bastelfreak))
- Update vendored modules to latest versions [\#589](https://github.com/OpenVoxProject/openvox/pull/589) ([bastelfreak](https://github.com/bastelfreak))
- Change reports default from "store" to "none" [\#583](https://github.com/OpenVoxProject/openvox/pull/583) ([Sharpie](https://github.com/Sharpie))
- openfact: Require 6.x [\#577](https://github.com/OpenVoxProject/openvox/pull/577) ([bastelfreak](https://github.com/bastelfreak))
- Promote openfact 6.0.0 into main [\#575](https://github.com/OpenVoxProject/openvox/pull/575) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Remove data-binding settings [\#385](https://github.com/OpenVoxProject/openvox/pull/385) ([silug](https://github.com/silug))
- Remove hiera indirector [\#384](https://github.com/OpenVoxProject/openvox/pull/384) ([silug](https://github.com/silug))
- Allow file content that looks like a checksum. [\#170](https://github.com/OpenVoxProject/openvox/pull/170) ([jeremie-pierson](https://github.com/jeremie-pierson))

**Implemented enhancements:**

- Replace deprecated `--force-yes` `apt-get` option [\#560](https://github.com/OpenVoxProject/openvox/pull/560) ([jay7x](https://github.com/jay7x))
- Update CFPropertyList requirement from \>= 3.0.6, \< 4 to ~\> 4.0 [\#509](https://github.com/OpenVoxProject/openvox/pull/509) ([dependabot[bot]](https://github.com/apps/dependabot))

**Fixed bugs:**

- \[Bug\]: Centralized filebucket not working properly [\#367](https://github.com/OpenVoxProject/openvox/issues/367)
- \[Bug\]: lines in file resource content looking like a checksum throws an error [\#169](https://github.com/OpenVoxProject/openvox/issues/169)
- fix: Pacman provider uses unrecognized option '--update' [\#451](https://github.com/OpenVoxProject/openvox/pull/451) ([fmichea](https://github.com/fmichea))
- Fix filebucket REST terminus to support request.server [\#368](https://github.com/OpenVoxProject/openvox/pull/368) ([mdechiaro](https://github.com/mdechiaro))
- fix: `Deferred` resolution of Puppet-language functions \(e.g. mocks in tests\) failing due to lack of `:global_scope` [\#350](https://github.com/OpenVoxProject/openvox/pull/350) ([griggi-ws](https://github.com/griggi-ws))

**Closed issues:**

- \[Deprecation\] Replace `puppet master` Terminology in User-Facing Docs/Help [\#347](https://github.com/OpenVoxProject/openvox/issues/347)
- \[Deprecation\] Data-Binding Settings [\#338](https://github.com/OpenVoxProject/openvox/issues/338)
- \[Deprecation\] `file { content => <checksum> }` Filebucket Retrieval Behavior [\#335](https://github.com/OpenVoxProject/openvox/issues/335)
- \[Deprecation\] `Puppet::Indirector::Hiera` Terminus [\#332](https://github.com/OpenVoxProject/openvox/issues/332)

**Merged pull requests:**

- Remove setup.ps1 Cygwin setup script [\#591](https://github.com/OpenVoxProject/openvox/pull/591) ([Sharpie](https://github.com/Sharpie))
- Remove unloadable CC-BY-1.0 RDoc template and generator [\#587](https://github.com/OpenVoxProject/openvox/pull/587) ([silug](https://github.com/silug))
- Document cross-node read exposure of a central filebucket [\#585](https://github.com/OpenVoxProject/openvox/pull/585) ([silug](https://github.com/silug))
- Update JRuby 10.1 test cell to 10.1.1.0 [\#584](https://github.com/OpenVoxProject/openvox/pull/584) ([Sharpie](https://github.com/Sharpie))
- Add man page validation to CI [\#580](https://github.com/OpenVoxProject/openvox/pull/580) ([silug](https://github.com/silug))
- Address review feedback from \#530 [\#579](https://github.com/OpenVoxProject/openvox/pull/579) ([silug](https://github.com/silug))
- Remove bashism from pre/post-install scripts [\#573](https://github.com/OpenVoxProject/openvox/pull/573) ([sideeffect42](https://github.com/sideeffect42))
- Update URLs in default config files [\#572](https://github.com/OpenVoxProject/openvox/pull/572) ([jcharaoui](https://github.com/jcharaoui))
- Improve manpage reproducibility [\#570](https://github.com/OpenVoxProject/openvox/pull/570) ([jcharaoui](https://github.com/jcharaoui))
- Fix a small typo in the markdown docs [\#569](https://github.com/OpenVoxProject/openvox/pull/569) ([jcharaoui](https://github.com/jcharaoui))
- Validate that the catalog is compiled for this node [\#568](https://github.com/OpenVoxProject/openvox/pull/568) ([binford2k](https://github.com/binford2k))
- User resource pw provider: Switches a couple commands to the safer array syntax [\#567](https://github.com/OpenVoxProject/openvox/pull/567) ([binford2k](https://github.com/binford2k))
- Set `PUPPET_EXTRA_OPTS` variable to empty [\#559](https://github.com/OpenVoxProject/openvox/pull/559) ([corporate-gadfly](https://github.com/corporate-gadfly))
- Promote puppet-runtime 2026.07.16.1 into main [\#553](https://github.com/OpenVoxProject/openvox/pull/553) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Rebrand Puppet -\> OpenVox and fix links [\#530](https://github.com/OpenVoxProject/openvox/pull/530) ([silug](https://github.com/silug))
- Fix "translates custom oids to their long name" test [\#488](https://github.com/OpenVoxProject/openvox/pull/488) ([anthonyryan1](https://github.com/anthonyryan1))
- Replace 'master' terminology with 'server' [\#348](https://github.com/OpenVoxProject/openvox/pull/348) ([silug](https://github.com/silug))

## [9.0.0-beta1](https://github.com/openvoxproject/openvox/tree/9.0.0-beta1) (2026-07-15)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.0.0-alpha2...9.0.0-beta1)

**Breaking changes:**

- More secure default server setting [\#536](https://github.com/OpenVoxProject/openvox/pull/536) ([corporate-gadfly](https://github.com/corporate-gadfly))
- Raise minimum Ruby version to 3.2.0 [\#442](https://github.com/OpenVoxProject/openvox/pull/442) ([silug](https://github.com/silug))
- Remove legacy PAL script eval APIs [\#393](https://github.com/OpenVoxProject/openvox/pull/393) ([silug](https://github.com/silug))
- Remove regsubst encoding argument [\#391](https://github.com/OpenVoxProject/openvox/pull/391) ([silug](https://github.com/silug))
- Remove pluginsync setting [\#389](https://github.com/OpenVoxProject/openvox/pull/389) ([silug](https://github.com/silug))
- Remove configprint setting [\#374](https://github.com/OpenVoxProject/openvox/pull/374) ([silug](https://github.com/silug))

**Fixed bugs:**

- \[Bug\]: ca\_refresh\_interval is not respected — agent refreshes CA on every run when server responds 304 [\#435](https://github.com/OpenVoxProject/openvox/issues/435)
- \[Bug\]: Puppet 8 introduced a regex node definition regression [\#14](https://github.com/OpenVoxProject/openvox/issues/14)
- Update ca\_last\_update/crl\_last\_update on HTTP 304 [\#524](https://github.com/OpenVoxProject/openvox/pull/524) ([bastelfreak](https://github.com/bastelfreak))
- Copy input mtime to files generated by puppet generate types [\#522](https://github.com/OpenVoxProject/openvox/pull/522) ([silug](https://github.com/silug))
- Tolerate concurrent creation of directories [\#506](https://github.com/OpenVoxProject/openvox/pull/506) ([Sharpie](https://github.com/Sharpie))
- Fix handling of Puppet::Pops serialization issues [\#502](https://github.com/OpenVoxProject/openvox/pull/502) ([seanmil](https://github.com/seanmil))
- Fix regex node lookup regression from PUP-11515 [\#481](https://github.com/OpenVoxProject/openvox/pull/481) ([corporate-gadfly](https://github.com/corporate-gadfly))

**Closed issues:**

- \[Deprecation\] Fine-Grained `filetimeout` Control [\#345](https://github.com/OpenVoxProject/openvox/issues/345)
- \[Deprecation\] `Puppet::SSL::Certificate` Class [\#344](https://github.com/OpenVoxProject/openvox/issues/344)
- \[Deprecation\] PAL Script Evaluation APIs [\#343](https://github.com/OpenVoxProject/openvox/issues/343)
- \[Deprecation\] `source_permissions` File Parameter [\#340](https://github.com/OpenVoxProject/openvox/issues/340)
- \[Deprecation\] `pluginsync` Setting [\#339](https://github.com/OpenVoxProject/openvox/issues/339)
- \[Deprecation\] `configprint` Setting [\#337](https://github.com/OpenVoxProject/openvox/issues/337)
- \[Deprecation\] `regsubst()` Encoding Argument [\#336](https://github.com/OpenVoxProject/openvox/issues/336)

**Merged pull requests:**

- CI: Speed up JRuby and Windows spec runs [\#525](https://github.com/OpenVoxProject/openvox/pull/525) ([silug](https://github.com/silug))
- Add arm64 support to acceptance [\#495](https://github.com/OpenVoxProject/openvox/pull/495) ([jpartlow](https://github.com/jpartlow))
- Remove filetimeout deprecation warning [\#419](https://github.com/OpenVoxProject/openvox/pull/419) ([silug](https://github.com/silug))
- Remove source\_permissions deprecation warning [\#418](https://github.com/OpenVoxProject/openvox/pull/418) ([silug](https://github.com/silug))
- add runtime deprecation warnings to Puppet::Util ENV wrappers [\#417](https://github.com/OpenVoxProject/openvox/pull/417) ([silug](https://github.com/silug))

## [9.0.0-alpha2](https://github.com/openvoxproject/openvox/tree/9.0.0-alpha2) (2026-06-10)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/9.0.0-alpha1...9.0.0-alpha2)

**Breaking changes:**

- return to preprocessing deferred functions by default [\#462](https://github.com/OpenVoxProject/openvox/pull/462) ([binford2k](https://github.com/binford2k))
- Decouple :posix feature from :syslog library check [\#458](https://github.com/OpenVoxProject/openvox/pull/458) ([silug](https://github.com/silug))
- remove pe\_serverversion fact [\#397](https://github.com/OpenVoxProject/openvox/pull/397) ([corporate-gadfly](https://github.com/corporate-gadfly))

**Implemented enhancements:**

- Add windows-msys2-x64 build for OpenVox 9 [\#468](https://github.com/OpenVoxProject/openvox/pull/468) ([Sharpie](https://github.com/Sharpie))

**Fixed bugs:**

- Manage group members on EL 10 without libuser [\#476](https://github.com/OpenVoxProject/openvox/pull/476) ([Sharpie](https://github.com/Sharpie))
- Fix File.open Ruby 3.2 regression in FileSystem::Uniquefile [\#450](https://github.com/OpenVoxProject/openvox/pull/450) ([JonasVerhofste](https://github.com/JonasVerhofste))

**Merged pull requests:**

- Promote puppet-runtime 2026.06.09.1 into main [\#479](https://github.com/OpenVoxProject/openvox/pull/479) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- CI: Use bot account for backports [\#472](https://github.com/OpenVoxProject/openvox/pull/472) ([bastelfreak](https://github.com/bastelfreak))
- Add JRuby 10.0.5.0 and 10.1.0.0 to test matrix [\#463](https://github.com/OpenVoxProject/openvox/pull/463) ([silug](https://github.com/silug))

## [8.28.1](https://github.com/openvoxproject/openvox/tree/8.28.1) (2026-07-07)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.28.0...8.28.1)

**Fixed bugs:**

- \[Bug\]: ca\_refresh\_interval is not respected — agent refreshes CA on every run when server responds 304 [\#435](https://github.com/OpenVoxProject/openvox/issues/435)
- \[Bug\]: Puppet 8 introduced a regex node definition regression [\#14](https://github.com/OpenVoxProject/openvox/issues/14)

**Closed issues:**

- \[Deprecation\] `Puppet::SSL::Certificate` Class [\#344](https://github.com/OpenVoxProject/openvox/issues/344)
- \[Deprecation\] PAL Script Evaluation APIs [\#343](https://github.com/OpenVoxProject/openvox/issues/343)
- \[Deprecation\] `source_permissions` File Parameter [\#340](https://github.com/OpenVoxProject/openvox/issues/340)
- \[Deprecation\] `pluginsync` Setting [\#339](https://github.com/OpenVoxProject/openvox/issues/339)
- \[Deprecation\] `configprint` Setting [\#337](https://github.com/OpenVoxProject/openvox/issues/337)
- \[Deprecation\] `regsubst()` Encoding Argument [\#336](https://github.com/OpenVoxProject/openvox/issues/336)

## [8.28.0](https://github.com/openvoxproject/openvox/tree/8.28.0) (2026-06-10)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.27.0...8.28.0)

**Implemented enhancements:**

- Add platform definitions for Fedora 44 [\#455](https://github.com/OpenVoxProject/openvox/pull/455) ([Sharpie](https://github.com/Sharpie))
- Promote openfact 5.6.1 into main [\#436](https://github.com/OpenVoxProject/openvox/pull/436) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))

**Fixed bugs:**

- avoid badly anchored regular expression [\#414](https://github.com/OpenVoxProject/openvox/pull/414) ([corporate-gadfly](https://github.com/corporate-gadfly))

**Merged pull requests:**

- Promote puppet-runtime 2026.05.20.1 into main [\#453](https://github.com/OpenVoxProject/openvox/pull/453) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Switch from puppet-strings to openvox-strings [\#434](https://github.com/OpenVoxProject/openvox/pull/434) ([tuxmea](https://github.com/tuxmea))
- Update acceptance defaults and descriptions for OpenVox 9 [\#431](https://github.com/OpenVoxProject/openvox/pull/431) ([nmburgan](https://github.com/nmburgan))
- Promote puppet-runtime 2026.05.07.1 into main [\#429](https://github.com/OpenVoxProject/openvox/pull/429) ([OpenVoxProjectBot](https://github.com/OpenVoxProjectBot))
- Change branch name in promote workflow [\#428](https://github.com/OpenVoxProject/openvox/pull/428) ([nmburgan](https://github.com/nmburgan))
- Changes to prepare for 8.x branching [\#425](https://github.com/OpenVoxProject/openvox/pull/425) ([nmburgan](https://github.com/nmburgan))
- Add release version check and stop trying to bump to an RC version [\#413](https://github.com/OpenVoxProject/openvox/pull/413) ([nmburgan](https://github.com/nmburgan))

## [8.27.0](https://github.com/openvoxproject/openvox/tree/8.27.0) (2026-05-15)

[Full Changelog](https://github.com/openvoxproject/openvox/compare/8.26.2...8.27.0)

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
- Create execution\_wrapper.bat to allow Choria to work with Windows [\#222](https://github.com/OpenVoxProject/openvox/pull/222) ([magarvo](https://github.com/magarvo))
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
