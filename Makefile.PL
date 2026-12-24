use strict;
use warnings;
use ExtUtils::MakeMaker;

my %params = (
    NAME          => 'Parse::PMFile',
    AUTHOR        => 'Kenichi Ishigaki <ishigaki@cpan.org>',
    VERSION_FROM  => 'lib/Parse/PMFile.pm',
    ABSTRACT_FROM => 'lib/Parse/PMFile.pm',
    LICENSE       => 'perl',
    PREREQ_PM     => {
        'Dumpvalue'  => 0,
        'File::Spec' => 0,
        'JSON::PP'   => '2.00',
        'Safe'       => 0,
        'version'    => '0.83',
    },
    TEST_REQUIRES => {
        'File::Temp' => '0.19', # newdir
        'Test::More' => '0.94',
    },
    META_MERGE => {
        'meta-spec' => { version => 2 },
        dynamic_config => 0,
        resources => {
            repository => {
                type => 'git',
                url  => 'https://github.com/charsbar/Parse-PMFile.git',
                web  => 'https://github.com/charsbar/Parse-PMFile',
            },
        },
    },
);

my $eumm = eval $ExtUtils::MakeMaker::VERSION;
if ($eumm < 6.6303) {
    my $key = $eumm < 6.5503 ? 'PREREQ_PM' : 'BUILD_REQUIRES';
    my $test = delete $params{TEST_REQUIRES};
    $params{$key} = { %{ $params{$key} || {} }, %$test };
}
delete $params{META_MERGE} if $eumm < 6.46;
delete $params{LICENSE}    if $eumm < 6.31;

WriteMakefile(%params);
