# Generated Code Do Not Modify
# package org.allbinary.ag.game.vector
use v6.d;
need JR;
need java::lang::Object;
my $jci_HealthVectorData;
my $jsf_HealthVectorData__points = Any;

class org::allbinary::ag::game::vector::HealthVectorData is java::lang::Object {

    submethod TWEAK() { $jci_HealthVectorData or org::allbinary::ag::game::vector::HealthVectorData.jclinit; }

    method jclinit() {
        return if $jci_HealthVectorData;
        $jci_HealthVectorData = True;
        $jsf_HealthVectorData__points = [[[2, 1,], [3, 2,], [3, 2,], [4, 1,], [4, 1,], [5, 1,], [5, 1,], [6, 2,], [6, 2,], [6, 3,], [6, 3,], [3, 6,], [3, 6,], [0, 3,], [0, 3,], [0, 2,], [0, 2,], [1, 1,], [1, 1,], [2, 1,], [1000, 1000,],],];
    }
    method jsget_points() is rw { $jci_HealthVectorData or org::allbinary::ag::game::vector::HealthVectorData.jclinit; $jsf_HealthVectorData__points }

    method initFields_HealthVectorData() {
        self;
    }

    method jinit_HealthVectorData_0() {
        self.jinit_Object_0();
        self.initFields_HealthVectorData();
        self;
    }
}


JR.register('org::allbinary::ag::game::vector::HealthVectorData', org::allbinary::ag::game::vector::HealthVectorData);

