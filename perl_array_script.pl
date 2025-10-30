#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Create an array with some initial values
my @array = (10, 20, 30, 40, 50);

print "Original array: @array\n";

# Manipulate the array: add elements
push @array, 60;
print "After adding 60: @array\n";

# Manipulate the array: remove an element
my $removed = pop @array;
print "Removed element: $removed\n";
print "Array after pop: @array\n";

# Manipulate the array: shift an element
my $shifted = shift @array;
print "Shifted element: $shifted\n";
print "Array after shift: @array\n";

# Manipulate the array: unshift an element
unshift @array, 5;
print "After unshifting 5: @array\n";

# Manipulate the array: sort it
@array = sort { $a <=> $b } @array;
print "Sorted array: @array\n";

# Manipulate the array: shuffle it
@array = shuffle(@array);
print "Shuffled array: @array\n";

# Generate a random filename
my $random_filename = "array_output_" . int(rand(10000)) . ".txt";

# Write the final array to the random filename
open my $fh, '>', $random_filename or die "Could not open file '$random_filename' $!";
print $fh "Final array: @array\n";
close $fh;

print "Array has been saved to $random_filename\n";