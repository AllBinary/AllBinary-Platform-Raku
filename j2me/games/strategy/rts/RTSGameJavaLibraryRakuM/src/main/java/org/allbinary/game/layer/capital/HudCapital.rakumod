# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::capital::Capital;
my $jci_HudCapital;

class org::allbinary::game::layer::capital::HudCapital is org::allbinary::game::layer::capital::Capital {
    has $.jf_capitalGraphic is rw = Any;

    submethod TWEAK() { $jci_HudCapital or org::allbinary::game::layer::capital::HudCapital.jclinit; }

    method jclinit() {
        return if $jci_HudCapital;
        $jci_HudCapital = True;
        org::allbinary::game::layer::capital::Capital.jclinit;
    }

    method initFields_HudCapital() {
        self;
    }
    method jinit_HudCapital_1($moneyGraphic is copy) {
        self.jinit_Capital_0();
        self.initFields_HudCapital();
        $!jf_capitalGraphic = $moneyGraphic;
        self;
    }
    method removeMoney_1($points is copy) {
        self.org::allbinary::game::layer::capital::Capital::removeMoney_1($points);
        $!jf_capitalGraphic.reduce_1($points);
    }
    method getTotalMoney_0() {
        return $!jf_capitalGraphic.get_0();
    }
    method addMoney_1($points is copy) {
        self.org::allbinary::game::layer::capital::Capital::addMoney_1($points);
        $!jf_capitalGraphic.add_1($points);
    }
}


JR.register('org::allbinary::game::layer::capital::HudCapital', org::allbinary::game::layer::capital::HudCapital);

