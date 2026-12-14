#!/usr/bin/perl
# extgen's iOS packaging sets no minimum version, so the library gets the one of the installed SDK ("built for newer iOS version" when a
# game links it). This puts 15.0, GameMaker's own, on both configure lines. Runs after extgen; running it twice does no harm.
use strict; use warnings; use FindBin;
my $f = "$FindBin::Bin/../../source/GMSDLGamepad_gml/extensions/GMSDLGamepad/source/cmake/apple_mobile/extgen_xcframework_package.cmake";
open(my $i, '<:raw', $f) or die "$f: $!"; local $/; my $t = <$i>; close $i;
$t =~ s/^([ \t]*)(-DCMAKE_OSX_SYSROOT=\$\{SDK_(?:DEVICE|SIM)\}(\r?\n))(?![ \t]*-DCMAKE_OSX_DEPLOYMENT_TARGET)/$1$2$1-DCMAKE_OSX_DEPLOYMENT_TARGET=15.0$3/mg;
my $n = () = $t =~ /-DCMAKE_OSX_DEPLOYMENT_TARGET=15\.0/g;
die "patch_ios_min: $n configure lines instead of 2, extgen has changed\n" if $n != 2;
# SDL's names stay inside the library
unless ($t =~ /hide_ios_names/) {
    $t =~ s{^# ---- create xcframework\r?\n}{# ---- GMSDLGamepad: SDL's names stay inside the library (third_party/hide_ios_names.sh)\nexecute_process(COMMAND /bin/bash "\${CMAKE_CURRENT_LIST_DIR}/../../third_party/hide_ios_names.sh" "\${DEV_LIB}" \${SIM_LIB} RESULT_VARIABLE rh)\nif(NOT rh EQUAL 0)\n  message(FATAL_ERROR "hide_ios_names.sh failed")\nendif()\n\n$&}m
        or die "patch_ios_min: no place for hide_ios_names.sh, extgen has changed\n";
}
open(my $o, '>:raw', $f) or die "$f: $!"; print $o $t; close $o;
print "iOS minimum 15.0 set\n";
