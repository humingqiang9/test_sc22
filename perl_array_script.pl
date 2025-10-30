#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Crear un array con valores iniciales
my @array = (10, 20, 30, 40, 50);

print "Array original: @array\n";

# Agregar un nuevo elemento al array
push @array, 60;
print "Después de agregar 60: @array\n";

# Eliminar el primer elemento
shift @array;
print "Después de eliminar el primer elemento: @array\n";

# Invertir el array
@array = reverse @array;
print "Después de invertir: @array\n";

# Mezclar aleatoriamente los elementos del array
@array = shuffle @array;
print "Después de mezclar: @array\n";

# Calcular la suma de los elementos
my $suma = 0;
$suma += $_ for @array;
print "Suma de los elementos: $suma\n";

# Guardar el array final en un archivo con nombre aleatorio
my @caracteres = ('a'..'z', 'A'..'Z', '0'..'9');
my $nombre_aleatorio = join '', map { $caracteres[rand @caracteres] } 1..12;
my $nombre_archivo = $nombre_aleatorio . ".txt";

open my $fh, '>', $nombre_archivo or die "No se pudo abrir el archivo '$nombre_archivo': $!";
print $fh "Array final: @array\n";
print $fh "Suma de los elementos: $suma\n";
close $fh;

print "El array final ha sido guardado en el archivo: $nombre_archivo\n";