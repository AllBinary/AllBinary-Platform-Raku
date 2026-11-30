# Generated Code Do Not Modify
# package org.allbinary.game.ag.vector
use v6.d;
need JR;
need java::lang::Object;
my $jci_MineVectorData;
my $jsf_MineVectorData__points = Any;

class org::allbinary::game::ag::vector::MineVectorData is java::lang::Object {

    submethod TWEAK() { $jci_MineVectorData or org::allbinary::game::ag::vector::MineVectorData.jclinit; }

    method jclinit() {
        return if $jci_MineVectorData;
        $jci_MineVectorData = True;
        $jsf_MineVectorData__points = [[[10, 5,], [2, 6,], [1000, 1000,], [2, 2,], [10, 9,], [1000, 1000,], [10, 2,], [2, 9,], [1000, 1000,], [2, 5,], [10, 6,], [1000, 1000,], [7, 9,], [5, 2,], [1000, 1000,], [7, 2,], [5, 9,], [1000, 1000,],],];
    }
    method jsget_points() is rw { $jci_MineVectorData or org::allbinary::game::ag::vector::MineVectorData.jclinit; $jsf_MineVectorData__points }

    method initFields_MineVectorData() {
        self;
    }
    method jinit_MineVectorData_0() {
        self.jinit_Object_0();
        self.initFields_MineVectorData();
        self;
    }
}


JR.register('org::allbinary::game::ag::vector::MineVectorData', org::allbinary::game::ag::vector::MineVectorData);

