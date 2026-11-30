# Generated Code Do Not Modify
# package org.allbinary.device
use v6.d;
need JR;
need java::lang::Object;
my $jci_LoadTextures;

class org::allbinary::device::LoadTextures is java::lang::Object {

    submethod TWEAK() { $jci_LoadTextures or org::allbinary::device::LoadTextures.jclinit; }

    method jclinit() {
        return if $jci_LoadTextures;
        $jci_LoadTextures = True;
    }

    method initFields_LoadTextures() {
        self;
    }

    method jinit_LoadTextures_0() {
        self.jinit_Object_0();
        self.initFields_LoadTextures();
        self;
    }
    method load_1($gl is copy) {
    }
}


JR.register('org::allbinary::device::LoadTextures', org::allbinary::device::LoadTextures);

