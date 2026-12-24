#############################################################################
##  PackageInfo.g
#############################################################################
##
##  This file contains package meta data. For additional information on
##  the meaning and correct usage of these fields, please consult the
##  manual of the "Example" package as well as the comments in its
##  PackageInfo.g file.
##
#############################################################################
##
##  This file is part of the LINS package.
##
##  This file's authors include Friedrich Rober.
##
##  Please refer to the COPYRIGHT file for details.
##
##  SPDX-License-Identifier: GPL-2.0-or-later
##
#############################################################################


SetPackageInfo( rec(

PackageName := "LINS",
Subtitle := "provides an algorithm for computing the normal subgroups of a finitely presented group up to some given index bound.",
Version := "0.9.1",
Date := "23/12/2026", # dd/mm/yyyy format
License := "GPL-2.0-or-later",

Persons := [
  rec(
    IsAuthor := true,
    IsMaintainer := false,
    FirstNames := "Friedrich",
    LastName := "Rober",
    #WWWHome := TODO,
    Email := "friedrich.rober@rwth-aachen.de",
    #PostalAddress := TODO,
    #Place := TODO,
    #Institution := TODO,
  ),
  rec(
    LastName := "GAP Team",
    FirstNames := "The",
    IsAuthor := false,
    IsMaintainer := true,
    Email := "support@gap-system.org",
  ),
],

SourceRepository := rec(
    Type := "git",
    URL := "https://github.com/gap-packages/LINS",
),
IssueTrackerURL := Concatenation( ~.SourceRepository.URL, "/issues" ),
PackageWWWHome := "https://gap-packages.github.io/LINS/",
PackageInfoURL := Concatenation( ~.PackageWWWHome, "PackageInfo.g" ),
README_URL     := Concatenation( ~.PackageWWWHome, "README.md" ),
ArchiveURL      := Concatenation( ~.SourceRepository.URL,
                                 "/releases/download/v", ~.Version,
                                 "/", ~.PackageName, "-", ~.Version ),

ArchiveFormats := ".tar.gz",

##  Status information. Currently the following cases are recognized:
##    "accepted"      for successfully refereed packages
##    "submitted"     for packages submitted for the refereeing
##    "deposited"     for packages for which the GAP developers agreed
##                    to distribute them with the core GAP system
##    "dev"           for development versions of packages
##    "other"         for all other packages
##
Status := "deposited",

AbstractHTML   :=  "",

PackageDoc := rec(
  BookName  := "LINS",
  ArchiveURLSubset := ["doc"],
  HTMLStart := "doc/chap0.html",
  PDFFile   := "doc/manual.pdf",
  SixFile   := "doc/manual.six",
  LongTitle := "provides an algorithm for computing the normal subgroups of a finitely presented group up to some given index bound.",
),

Dependencies := rec(
  GAP := ">= 4.12",
  NeededOtherPackages := [  ],
  SuggestedOtherPackages := [ ],
  TestPackages := [ ["cohomolo", "1.6"], ["grape", "4.9"] ],
  ExternalConditions := [ ],
),

AvailabilityTest := ReturnTrue,

TestFile := "tst/testall.g",

Keywords := [ "normal subgroups", "finitely presented groups" ],

));


