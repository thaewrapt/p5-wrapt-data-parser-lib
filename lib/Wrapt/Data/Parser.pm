#!/usr/bin/env perl

package Wrapt::Data::Parser;

use strict;
use warnings;

our $VERSION = '0.6.2';

use fields qw(_parser_obj);

use base qw(Wrapt::Common::Obj);

use constant YAML_PARSER_ID => 1;
use constant JSON_PARSER_ID => 2;

sub new {
	my $self = shift();
	my $parser_id = shift();

	# FIXME: better validation and test cases
	my $parser_id_is_valid = ($parser_id);

	unless ($parser_id_is_valid) {
		warn "Invalid parser_id: '${parser_id}'.";

		return undef;
	}

	my $parser_obj = _parser_factory($parser_id);

	my $is_parser_obj_valid = (defined($parser_obj));

	unless ($is_parser_obj_valid) {
		warn "Could not get a valid 'parser_obj' from parser factory.";

		return undef;
	}

	$self = $self->SUPER::new(@_);

	$self->_parser_obj($parser_obj);

	return $self;
}

sub _parser_factory {
	my $parser_obj = undef;

	my $parser_id = shift();

	if ($parser_id == YAML_PARSER_ID()) {
		use Wrapt::Data::Parser::YAML;

		$parser_obj = Wrapt::Data::Parser::YAML->new(@_);
	}
	elsif ($parser_id == JSON_PARSER_ID()) {
		use Wrapt::Data::Parser::JSON;

		$parser_obj = Wrapt::Data::Parser::JSON->new(@_);
	}
	else {
		warn "Unsupported parser_id '${parser_id}'.";

		return undef;
	}

	return $parser_obj;
}

# Getter/setter for internal users
sub _parser_obj {
	my $self = shift();
	my $field = '_parser_obj';
	my $value = shift();

	return $self->_field_value($field, $value);
}

# Read-only for external parties
sub parser_obj {
	my $self = shift();

	return $self->_parser_obj();
}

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

	my $parser_obj = $self->_parser_obj();

	$data = $parser_obj->parse_file($filename);

	my $is_data_valid = (defined($data));

	unless ($is_data_valid) {
		warn "Invalid data returned from parser object.";

		return undef;
	}

	return $data;
}

sub parse_string {
	my $self = shift();
	my $string = shift();

	my $data = undef;

	my $is_string_valid = defined($string);

	unless ($is_string_valid) {
		warn "Invalid string to parse: '${string}'.";

		return undef;
	}

	my $parser_obj = $self->_parser_obj();

	$data = $parser_obj->parse_string($string);

	my $is_data_valid = (defined($data));

	unless ($is_data_valid) {
		warn "Invalid data returned from parser object.";

		return undef;
	}

	return $data;
}

1;

