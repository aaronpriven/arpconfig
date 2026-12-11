#!/usr/bin/env perl

use strict;
use warnings;
use Text::CSV_XS;

my ($csv_file, $tsv_file) = @ARGV;

die "Usage: $0 input.csv output.tsv\n"
    unless defined $csv_file && defined $tsv_file;

my $csv = Text::CSV_XS->new({
    binary => 1,
    auto_diag => 1,
});

open my $in_fh, '<:encoding(utf8)', $csv_file
    or die "Cannot open '$csv_file': $!";

open my $out_fh, '>:encoding(utf8)', $tsv_file
    or die "Cannot open '$tsv_file': $!";

while (my $row = $csv->getline($in_fh)) {
    print {$out_fh} join("\t", @$row), "\n";
}

close $in_fh;
close $out_fh;

print "Converted '$csv_file' to '$tsv_file'\n";
