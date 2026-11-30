# Generated Code Do Not Modify
# package org.allbinary.game.physics.friction
use v6.d;
need JR;
need java::lang::Object;
my $jci_FrictionData;
my $jsf_FrictionData__FRICTION_DENOMINATOR = 100;

class org::allbinary::game::physics::friction::FrictionData is java::lang::Object {

    submethod TWEAK() { $jci_FrictionData or org::allbinary::game::physics::friction::FrictionData.jclinit; }

    method jclinit() {
        return if $jci_FrictionData;
        $jci_FrictionData = True;
    }
    method jsget_FRICTION_DENOMINATOR() is rw { $jci_FrictionData or org::allbinary::game::physics::friction::FrictionData.jclinit; $jsf_FrictionData__FRICTION_DENOMINATOR }

    method initFields_FrictionData() {
        self;
    }
    method jinit_FrictionData_0() {
        self.jinit_Object_0();
        self.initFields_FrictionData();
        self;
    }
    method getFrictionDenominator_0() {
        $jci_FrictionData or org::allbinary::game::physics::friction::FrictionData.jclinit;
        return $jsf_FrictionData__FRICTION_DENOMINATOR;
    }
}


JR.register('org::allbinary::game::physics::friction::FrictionData', org::allbinary::game::physics::friction::FrictionData);

