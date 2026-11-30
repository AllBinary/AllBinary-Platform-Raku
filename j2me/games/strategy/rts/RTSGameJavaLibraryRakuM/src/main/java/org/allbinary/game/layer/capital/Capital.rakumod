# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital
use v6.d;
need JR;
need java::lang::Object;
my $jci_Capital;

class org::allbinary::game::layer::capital::Capital is java::lang::Object {
    has $.jf_value is rw = 0;

    submethod TWEAK() { $jci_Capital or org::allbinary::game::layer::capital::Capital.jclinit; }

    method jclinit() {
        return if $jci_Capital;
        $jci_Capital = True;
    }

    method initFields_Capital() {
        self;
    }
    method jinit_Capital_0() {
        self.jinit_Object_0();
        self.initFields_Capital();
        self;
    }
    method getTotalMoney_0() {
        return $!jf_value;
    }
    method removeMoney_1($points is copy) {
        $!jf_value = JR.i32($!jf_value - $points);
    }
    method addMoney_1($points is copy) {
        $!jf_value = JR.i32($!jf_value + $points);
    }
}


JR.register('org::allbinary::game::layer::capital::Capital', org::allbinary::game::layer::capital::Capital);

