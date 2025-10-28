#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Текст для поиска email-адресов
my $text = 'Contact us at admin@example.com or support@company.org for assistance. You can also reach john.doe+newsletter@domain.co.uk';

# Регулярное выражение для поиска email-адресов
my @emails = $text =~ /[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/g;

# Создание файла со случайным именем и сохранение найденных email-адресов
my ($fh, $filename) = tempfile(SUFFIX => '.txt', UNLINK => 0);
print $fh "Found emails:\n";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close $fh;

print "Emails saved to: $filename\n";