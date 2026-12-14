#!/usr/bin/env perl

package Wrapt::Data::Parser::YAML;

use strict;
use warnings;

use fields qw();

use base qw(Wrapt::Data::Parser::Abstract);

# Parser implementation (aka an external parser class doing all real job) factory (implementation).
sub _parser_factory {
	my $parser_obj = undef;

	# TODO: implement a factory functionality to switch YAML parser implementations explicitly.
	use YAML::PP;

	$parser_obj = YAML::PP->new();

	return $parser_obj;
}

# Parse the contents of the file (implementation).
sub parse_file {
	my $self = shift();
	my $filename = shift();

	my $data = undef;
	
	# TODO: more checks maybe (like, do we actually have this file)?
	my $is_filename_valid = ($filename);

	unless ($is_filename_valid) {
		warn "Invalid filename to parse: '${filename}'.";

		return undef;
	}

	# TODO: make this functionality dependant on a specific parser class we use if we are to support more parser class variants.
	my $parser_obj = $self->_parser_obj();

	$data = $parser_obj->load_file($filename);

	my $is_data_valid = (defined($data));

	unless ($is_data_valid) {
		warn "Invalid data returned from parser implementation object.";

		return undef;
	}
	
	return $data;
}

1;

