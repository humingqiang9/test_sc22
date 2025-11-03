#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Create an array with some initial values
my @array = (1..10);

print "Original array: " . join(", ", @array) . "\n";

# Manipulate the array: reverse, add elements, sort
@array = reverse @array;
print "Reversed array: " . join(", ", @array) . "\n";

push @array, (11, 12, 13);
print "After adding elements: " . join(", ", @array) . "\n";

@array = sort { $a <=> $b } @array;
print "Sorted array: " . join(", ", @array) . "\n";

# Generate a random filename
my $random_filename = "array_output_" . int(rand(10000)) . ".txt";

# Write the final array to the random filename
open my $fh, '>', $random_filename or die "Cannot open $random_filename: $!";
print $fh join(", ", @array);
close $fh;

print "Final array saved to: $random_filename\n";