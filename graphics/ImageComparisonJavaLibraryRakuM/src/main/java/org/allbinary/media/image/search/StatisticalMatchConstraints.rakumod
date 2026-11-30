# Generated Code Do Not Modify
# package org.allbinary.media.image.search
use v6.d;
need JR;
need java::lang::Object;
my $jci_StatisticalMatchConstraints;

class org::allbinary::media::image::search::StatisticalMatchConstraints is java::lang::Object {

    submethod TWEAK() { $jci_StatisticalMatchConstraints or org::allbinary::media::image::search::StatisticalMatchConstraints.jclinit; }

    method jclinit() {
        return if $jci_StatisticalMatchConstraints;
        $jci_StatisticalMatchConstraints = True;
    }

    method initFields_StatisticalMatchConstraints() {
        self;
    }
    method jinit_StatisticalMatchConstraints_0() {
        self.jinit_Object_0();
        self.initFields_StatisticalMatchConstraints();
        self;
    }
}


JR.register('org::allbinary::media::image::search::StatisticalMatchConstraints', org::allbinary::media::image::search::StatisticalMatchConstraints);

