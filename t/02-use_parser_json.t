#!/usr/bin/env perl

package use_parser_json_test;

use strict;
use warnings;

Wrapt::Data::Parser::JSON::Test->test_use();
Wrapt::Data::Parser::JSON::Test->test_new();
Wrapt::Data::Parser::JSON::Test->done();

1;

package Wrapt::Data::Parser::JSON::Test;

use strict;
use warnings;

use constant MAIN_CLASS => 'Wrapt::Data::Parser::JSON';

use Test::More;

use lib './lib';

sub test_use {
	my $class = MAIN_CLASS();

	use_ok($class);
}

sub test_new {
	my $class = MAIN_CLASS();

	new_ok($class);
}

sub done {
	done_testing();
}

1;

