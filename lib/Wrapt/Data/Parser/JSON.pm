#!/usr/bin/env perl

package Wrapt::Data::Parser::JSON;

use strict;
use warnings;

use fields qw();

use base qw(Wrapt::Data::Parser::Abstract);

# Parser implementation (aka an external parser class doing all real job) factory (implementation).
sub _parser_factory {
	my $parser_obj = undef;

	# TODO: implement a factory functionality to switch parser implementations explicitly.
	use JSON::Parse;

	$parser_obj = JSON::Parse->new();
	$parser_obj->warn_only(1);

	return $parser_obj;
}

# Parse the contents of the file (implementation).
sub parse_file {
	my $self = shift();
	my $filename = shift();

	my $data = undef;
	
	# TODO: more checks maybe (like, do we actually have this file)?
	my $is_filename_valid = ($filename);

	if ($is_filename_valid) {
		# TODO: make this functionality dependant on a specific parser class we use if we are to support more parser class variants.
		my $parser_obj = $self->_parser_obj();

		my $is_parser_obj_valid = defined($parser_obj);

		if ($is_parser_obj_valid) {
			$data = $parser_obj->read($filename);

			my $is_data_valid = (defined($data));

			unless ($is_data_valid) {
				warn "Invalid data returned from parser implementation object.";
			}
		}
		else {
			warn "Invalid parser implementation object, can't parse a file.";
		}
	}
	else {
		warn "Invalid filename to parse: '${filename}'.";
	}

	return $data;
}

# Parse the string (implementation).
sub parse_string {
	my $self = shift();
	my $string = shift();

	my $data = undef;

	my $is_string_valid = defined($string);

	if ($is_string_valid) {
		# TODO: make this functionality dependant on a specific parser class we use if we are to support more parser class variants.
		my $parser_obj = $self->_parser_obj();

		my $is_parser_obj_valid = defined($parser_obj);

		if ($is_parser_obj_valid) {
			$data = $parser_obj->parse($string);

			my $is_data_valid = (defined($data));

			unless ($is_data_valid) {
				warn "Invalid data returned from parser implementation object.";
			}
		}
		else {
			warn "Invalid parser implementation object, can't parse a file.";
		}
	}
	else {
		warn "Invalid string to parse: '${string}'.";
	}

	return $data;
}

1;

