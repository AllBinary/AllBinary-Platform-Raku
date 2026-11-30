# Generated Code Do Not Modify
# package org.allbinary.graphics.threed
use v6.d;
need JR;
need java::lang::Object;
my $jci_RatioProcessor;

class org::allbinary::graphics::threed::RatioProcessor is java::lang::Object {

    submethod TWEAK() { $jci_RatioProcessor or org::allbinary::graphics::threed::RatioProcessor.jclinit; }

    method jclinit() {
        return if $jci_RatioProcessor;
        $jci_RatioProcessor = True;
    }

    method initFields_RatioProcessor() {
        self;
    }

    method jinit_RatioProcessor_0() {
        self.jinit_Object_0();
        self.initFields_RatioProcessor();
        self;
    }
    method setCustom_3($width is copy, $height is copy, $ratio is copy) {
    }
}


JR.register('org::allbinary::graphics::threed::RatioProcessor', org::allbinary::graphics::threed::RatioProcessor);

