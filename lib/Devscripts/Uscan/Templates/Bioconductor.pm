package Devscripts::Uscan::Templates::Bioconductor;

use strict;

sub transform {
    my $watchSource = shift;
    delete $watchSource->{template};
    my $package = delete $watchSource->{package};

    die 'Missing Dist' unless $package;

    $watchSource->{source}          ||= "https://bioconductor.org/packages/$package";
    $watchSource->{compression}     ||= 'xz';
    $watchSource->{dversionmangle}  ||= 's/\+dfsg[0-9]*//g';
    $watchSource->{repack}          ||= 'yes';
    $watchSource->{repacksuffix}    ||= '+dfsg';

    return $watchSource;
}

1;
