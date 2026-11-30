# Generated Code Do Not Modify
# package org.allbinary.game.physics
use v6.d;
need JR;
need java::lang::Object;
my $jci_FrictionProperties;

class org::allbinary::game::physics::FrictionProperties is java::lang::Object {

    submethod TWEAK() { $jci_FrictionProperties or org::allbinary::game::physics::FrictionProperties.jclinit; }

    method jclinit() {
        return if $jci_FrictionProperties;
        $jci_FrictionProperties = True;
    }

    method initFields_FrictionProperties() {
        self;
    }
    method jinit_FrictionProperties_0() {
        self.jinit_Object_0();
        self.initFields_FrictionProperties();
        self;
    }
    method friction_2($velocityProperties is copy, $nominator is copy) {
        JR.c('org::allbinary::game::physics::velocity::DragVelocityBehavior').jsget_instance.reduce_3($velocityProperties, $nominator, JR.c('org::allbinary::game::physics::friction::FrictionData').getFrictionDenominator_0());
    }
}


JR.register('org::allbinary::game::physics::FrictionProperties', org::allbinary::game::physics::FrictionProperties);

