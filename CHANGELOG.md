# CHANGELOG - GAP package SmallClassNr

## 1.8.1 (2026-12-20)

### Changed
- Restructured the group data.

## 1.8.0 (2026-12-13)

### Changed
- Now requires GAP version >= 4.17.
- `TransGrp` IDs of degrees 32 and 48 are now available.
- Janitorial changes.

## 1.7.3 (2026-11-27)

### Changed
- Reworked the `IdClassNr` identification for many groups.
- Janitorial changes.

## 1.7.2 (2026-09-24)

### Changed
- Improved various generating sets.
- Changed the `IdClassNr` identification for a few groups.

## 1.7.1 (2026-09-09)

### Added
- `IteratorSmallClassNrGroups` can now be given the option `AsPermGroup`.

### Changed
- Janitorial changes.

### Fixed
- External IDs can no longer be overwritten.

## 1.7.0 (2026-08-14)

### Added
- A complete, but as of yet **unverified** classification of the groups of
  class numbers 15 to 20 (by T. Breuer) can now be loaded using
  `LoadUnverifiedSmallClassNrGroups()` (which replaces the old command
  `LoadIncompleteSmallClassNrGroups()`).

### Changed
- `IdClassNr` is now even faster for most groups, and no longer relies on
  `IdGroup` / `SmallGrp`.
- Now requires GAP version >= 4.15.
- Updated installation instructions.
- Janitorial changes.

## 1.6.0 (2026-07-29)

### Added
- An **incomplete** classification of the groups of class numbers 15 to 20 can
  now be loaded using `LoadIncompleteSmallClassNrGroups()`.

### Changed
- `IdClassNr` is now (much) more efficient.
- The `SmallGrp` package is now a suggested package, as `IdClassNr` works much
  faster if `IdGroup` is available.
- Changed various generating sets.
- Janitorial changes.

## 1.5.1 (2026-05-11)

### Changed
- `makedoc.g` now works when called from outside the package directory.

## 1.5.0 (2026-04-05)

### Added
- Added option `AsPermGroup`, which can be given to `SmallClassNrGroup`,
  `AllSmallClassNrGroups` and `OneSmallClassNrGroup`, to return groups as
  PermGroups even if they are soluble.
- Added functionality to convert `IdClassNr` to IDs used by other group
  libraries:
  * The Small Groups Library (provided by the SmallGrp package).
  * The Library of Finite Perfect Groups.
  * The Primitive Permutation Groups Library (provided by the PrimGrp package).
  * The Library of Transitive Groups (provided by the TransGrp package).
  * The ATLAS of Group Representations (provided by the AtlasRep package).
- Precomputed group sizes are now stored for all groups in the library, and are
  used to more efficiently determine `IdClassNr` for a given group.

### Changed
- Improved the documentation.
- Expanded the test suite.
- Renamed `CHANGES.md` to `CHANGELOG.md`.
- Janitorial changes.

## 1.4.3 (2025-11-13)

### Changed
- Improved references in the documentation.

### Fixed
- Fixed faulty URLs in the documentation.

## 1.4.2 (2025-10-11)

### Changed
- Updated licence text to latest version (by @jamesjer).
- Updated installation instructions in manual.
- Janitorial changes.

## 1.4.1 (2025-09-13)

### Changed
- Package tests no longer require the PrimGrp, SmallGrp and TransGrp packages.
- Janitorial changes.

## 1.4.0 (2025-09-09)

### Changed
- Now requires GAP version >= 4.14.
- Improved manual.
- Janitorial changes.

## 1.3.0 (2024-12-26)

### Added
- Added missing group with 14 conjugacy classes of order 104 (reported by
  Thomas Breuer).
- `NrSmallClassNrGroups` can now take extra parameters, like the functions
  `OneSmallClassNrGroup` and `AllSmallClassNrGroups`.

### Changed
- Janitorial changes.

## 1.2.2 (2024-12-05)

### Changed
- Small janitorial changes.

## 1.2.1 (2024-11-27)

### Changed
- Small janitorial changes.

## 1.2.0 (2024-09-21)

### Added
- Added `IdClassNr` attribute.
- `SmallClassNrGroup` now accepts a pair `[ k, i ]` as input in addition to `k`
  and `i` as separate parameters.
- For groups created using `SmallClassNrGroup`:
  * The `NrConjugacyClasses` and `IdClassNr` attributes will automatically be
    set.
  * PcGroups now explicitly have their Pcgs recognised as a SpecialPcgs.
  * PermGroups now automatically have their generating set recognised as both a
    `SmallGeneratingSet` and a `MinimalGeneratingSet`.
  * The size of PermGroups is no longer automatically set.

### Changed
- Dropped support for GAP versions < 4.11.
- Manual slightly expanded.
- Small janitorial changes.

## 1.1.1 (2023-04-19)

### Changed
- Removed GAPDoc and AutoDoc as dependencies.
- Small janitorial changes.

## 1.1.0 (2022-09-07)

### Added
- Added `IteratorSmallClassNrGroups`.
- More freedom in supplying arguments to `AllSmallClassNrGroups` and
  `OneSmallClassNrGroup`.

## 1.0.0 (2022-08-04)

### Added
- Initial release.
