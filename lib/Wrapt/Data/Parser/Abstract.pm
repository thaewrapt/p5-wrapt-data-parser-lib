#!/usr/bin/env perl

package Wrapt::Data::Parser::Abstract;

use strict;
use warnings;

use fields qw(_parser_obj);

use base qw(Wrapt::Common::Obj);

# Constructor.
sub new {
	my $self = shift();
	
	my $parser_obj = $self->_parser_factory();

	my $is_parser_obj_valid = (defined($parser_obj));

	unless ($is_parser_obj_valid) {
		warn "Could not get a valid 'parser_obj' from external parser factory.";

		return undef;
	}

	$self = $self->SUPER::new(@_);

	$self->_parser_obj($parser_obj);

	return $self;
}

# Parser implementation (aka an external parser class doing all real job) factory (abstract).
sub _parser_factory {
	my $self = shift();

	return $self->_abstract_method();
}

# Getter/setter for internal users.
sub _parser_obj {
	my $self = shift();
	my $field = '_parser_obj';
	my $value = shift();

	return $self->_field_value($field, $value);
}

# Read-only for external parties.
sub parser_obj {
	my $self = shift();

	return $self->_parser_obj();
}

# Parse the contents of the file (abstract).
sub parse_file {
	my $self = shift();

	return $self->_abstract_method();
}

# Parse the contents of the string (abstract).
sub parse_string {
	my $self = shift();

	return $self->_abstract_method();
}

1;

