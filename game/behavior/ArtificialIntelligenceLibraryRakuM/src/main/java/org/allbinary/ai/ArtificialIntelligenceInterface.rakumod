# Generated Code Do Not Modify
# package org.allbinary.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::IdentifierInterface;
my $jci_ArtificialIntelligenceInterface;

role org::allbinary::ai::ArtificialIntelligenceInterface does org::allbinary::graphics::IdentifierInterface {
}

class org::allbinary::ai::ArtificialIntelligenceInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ArtificialIntelligenceInterface;
        $jci_ArtificialIntelligenceInterface = True;
    }
    
}


JR.register('org::allbinary::ai::ArtificialIntelligenceInterface', org::allbinary::ai::ArtificialIntelligenceInterface);
JR.register('org::allbinary::ai::ArtificialIntelligenceInterface_jstatics', org::allbinary::ai::ArtificialIntelligenceInterface_jstatics);
#jdeclare: processAI_1

