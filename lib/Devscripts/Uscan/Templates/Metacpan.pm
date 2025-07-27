package Devscripts::Uscan::Templates::Metacpan;

use strict;

sub transform {
    my $watchSource = shift;
    delete $watchSource->{template};
    $watchSource->{mode}   = 'metacpan';
    $watchSource->{source} = delete $watchSource->{dist};
    die 'Missing Dist' unless $watchSource->{source};
    $watchSource->{matchingpattern}
      ||= "https://cpan.metacpan.org/.*$watchSource->{source}-\@ANY_VERSION@";
    return $watchSource;
}

1;
