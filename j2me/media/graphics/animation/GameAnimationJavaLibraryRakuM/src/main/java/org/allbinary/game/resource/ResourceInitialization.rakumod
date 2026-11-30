# Generated Code Do Not Modify
# package org.allbinary.game.resource
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::init::Init;
my $jci_ResourceInitialization;

class org::allbinary::game::resource::ResourceInitialization is org::allbinary::init::Init {

    submethod TWEAK() { $jci_ResourceInitialization or org::allbinary::game::resource::ResourceInitialization.jclinit; }

    method jclinit() {
        return if $jci_ResourceInitialization;
        $jci_ResourceInitialization = True;
        org::allbinary::init::Init.jclinit;
    }

    method initFields_ResourceInitialization() {
        self;
    }

    method jinit_ResourceInitialization_0() {
        self.jinit_Init_0();
        self.initFields_ResourceInitialization();
        self;
    }
}


JR.register('org::allbinary::game::resource::ResourceInitialization', org::allbinary::game::resource::ResourceInitialization);

