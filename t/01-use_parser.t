#!/usr/bin/env perl

package use_parser_test;

use strict;
use warnings;

Wrapt::Data::Parser::Test->test_use();
Wrapt::Data::Parser::Test->test_new();
Wrapt::Data::Parser::Test->done();

1;

package Wrapt::Data::Parser::Test;

use strict;
use warnings;

use constant MAIN_CLASS => 'Wrapt::Data::Parser';

use Test::More;

use lib './lib';

sub test_use {
	my $class = MAIN_CLASS();

	use_ok($class);
}

sub test_new {
	{
		my $parser_id = Wrapt::Data::Parser::YAML_PARSER_ID();
		my $parser_class = 'Wrapt::Data::Parser::YAML';

		my $parser = Wrapt::Data::Parser->new($parser_id);

		my $is_parser_yaml = ((defined($parser)) && ($parser->parser_obj()->isa($parser_class)));

		ok($is_parser_yaml);
	}

	{
		my $parser_id = Wrapt::Data::Parser::JSON_PARSER_ID();
		my $parser_class = 'Wrapt::Data::Parser::JSON';

		my $parser = Wrapt::Data::Parser->new($parser_id);

		my $is_parser_yaml = ((defined($parser)) && ($parser->parser_obj()->isa($parser_class)));

		ok($is_parser_yaml);
	}

	{
		my $parser = Wrapt::Data::Parser->new();

		my $is_parser_valid = (defined($parser));

		ok(! $is_parser_valid);
	}
}

sub done {
	done_testing();
}

1;

