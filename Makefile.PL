#!/usr/bin/env perl

package Wrapt::Data::Parser::Makefile;

use strict;
use warnings;

use ExtUtils::MakeMaker;

WriteMakefile(
	'NAME' => 'Wrapt::Data::Parser',
	'VERSION_FROM' => 'lib/Wrapt/Data/Parser.pm',
	'PREREQ_PM' => {
		'Wrapt::Common::Obj' => '>= 0.6.0',
		'YAML::PP' => 0
	}
);

1;

