# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_VectorExplosionType;

class org::allbinary::animation::VectorExplosionType is java::lang::Object {

    submethod TWEAK() { $jci_VectorExplosionType or org::allbinary::animation::VectorExplosionType.jclinit; }

    method jclinit() {
        return if $jci_VectorExplosionType;
        $jci_VectorExplosionType = True;
    }

    method initFields_VectorExplosionType() {
        self;
    }

    method jinit_VectorExplosionType_0() {
        self.jinit_Object_0();
        self.initFields_VectorExplosionType();
        self;
    }
}


JR.register('org::allbinary::animation::VectorExplosionType', org::allbinary::animation::VectorExplosionType);

