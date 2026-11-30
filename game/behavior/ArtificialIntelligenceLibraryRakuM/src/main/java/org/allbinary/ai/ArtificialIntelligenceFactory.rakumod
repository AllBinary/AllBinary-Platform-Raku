# Generated Code Do Not Modify
# package org.allbinary.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::ai::ArtificialIntelligenceFactoryInterface;
my $jci_ArtificialIntelligenceFactory;

class org::allbinary::ai::ArtificialIntelligenceFactory is java::lang::Object does org::allbinary::ai::ArtificialIntelligenceFactoryInterface {

    submethod TWEAK() { $jci_ArtificialIntelligenceFactory or org::allbinary::ai::ArtificialIntelligenceFactory.jclinit; }

    method jclinit() {
        return if $jci_ArtificialIntelligenceFactory;
        $jci_ArtificialIntelligenceFactory = True;
    }

    method initFields_ArtificialIntelligenceFactory() {
        self;
    }

    method jinit_ArtificialIntelligenceFactory_0() {
        self.jinit_Object_0();
        self.initFields_ArtificialIntelligenceFactory();
        self;
    }
    method getInstance_1($anyType is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::ai::ArtificialIntelligenceFactory', org::allbinary::ai::ArtificialIntelligenceFactory);

