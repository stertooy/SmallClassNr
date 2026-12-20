SetPackageInfo( rec(

PackageName := "SmallClassNr",
Subtitle := "Library of finite groups with small class number",
Version := "1.8.0",
Date := "13/12/2026",
License := "GPL-2.0-or-later",

Persons := [
    rec(
        IsAuthor := true,
        IsMaintainer := true,
        FirstNames := "Sam",
        LastName := "Tertooy",
        GitHubUsername := "stertooy",
        WWWHome := "https://stertooy.github.io/",
        Email := "sam.tertooy@kuleuven.be",
        PostalAddress := """
            Wiskunde
            KU Leuven, Kulak Kortrijk Campus
            Etienne Sabbelaan 53
            8500 Kortrijk
            Belgium
        """,
        Place := "Kortrijk, Belgium",
        Institution := "KU Leuven, Kulak Kortrijk Campus"
    ),
],

SourceRepository := rec(
    Type := "git",
    URL := Concatenation(
        "https://github.com/",
        ~.Persons[ 1 ].GitHubUsername,
        "/",
        ~.PackageName
    )
),
SupportEmail := ~.Persons[1].Email,

IssueTrackerURL := Concatenation( ~.SourceRepository.URL, "/issues" ),
PackageWWWHome  := Concatenation( ~.Persons[ 1 ].WWWHome, ~.PackageName ),
PackageInfoURL  := Concatenation( ~.PackageWWWHome, "/PackageInfo.g" ),
README_URL      := Concatenation( ~.PackageWWWHome, "/README.md" ),
ArchiveURL      := Concatenation(
    ~.SourceRepository.URL,
    "/releases/download/v", ~.Version,
    "/", ~.PackageName, "-", ~.Version
),

ArchiveFormats := ".tar.gz",

AbstractHTML := """
    The SmallClassNr package provides access to finite groups with small class
    number. Currently, the package contains all finite groups of class number
    at most 20.
""",

PackageDoc := rec(
    BookName  := ~.PackageName,
    ArchiveURLSubset := [ "doc" ],
    HTMLStart := "doc/chap0_mj.html",
    PDFFile   := "doc/manual.pdf",
    SixFile   := "doc/manual.six",
    LongTitle := ~.Subtitle
),

Dependencies := rec(
    GAP := ">= 4.17",
    NeededOtherPackages := [],
    SuggestedOtherPackages := []
),

Extensions := [
    rec(
        needed := [ [ "smallgrp", "1.7.0" ] ],
        testfiles := [ "tst/idgroup.tst" ],
        filename := "lib/empty.g"
    ),
    rec(
        needed := [ [ "primgrp", "5.0.1" ] ],
        testfiles := [ "tst/primgrp.tst" ],
        filename := "lib/empty.g"
    ),
    rec(
        needed := [ [ "transgrp", "3.6.5" ] ],
        testfiles := [ "tst/transgrp.tst" ],
        filename := "lib/empty.g"
    ),
    rec(
        needed := [ [ "perfgrp", "1.0.0" ] ],
        testfiles := [ "tst/perfgrp.tst" ],
        filename := "lib/empty.g"
    ),
    rec(
        needed := [ [ "atlasrep", "2.1.12" ] ],
        testfiles := [ "tst/atlasname.tst" ],
        filename := "lib/empty.g"
    ),
],

TestFile := "tst/testall.g",

) );
