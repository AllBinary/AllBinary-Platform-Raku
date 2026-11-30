# Generated Code Do Not Modify
# package org.allbinary.game.physics.velocity
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::physics::velocity::VelocityBehaviorBase;
my $jci_NoDragVelocityBehavior;
my $jsf_NoDragVelocityBehavior__instance = Any;

class org::allbinary::game::physics::velocity::NoDragVelocityBehavior is org::allbinary::game::physics::velocity::VelocityBehaviorBase {

    submethod TWEAK() { $jci_NoDragVelocityBehavior or org::allbinary::game::physics::velocity::NoDragVelocityBehavior.jclinit; }

    method jclinit() {
        return if $jci_NoDragVelocityBehavior;
        $jci_NoDragVelocityBehavior = True;
        org::allbinary::game::physics::velocity::VelocityBehaviorBase.jclinit;
        $jsf_NoDragVelocityBehavior__instance = JR.c('org::allbinary::game::physics::velocity::NoDragVelocityBehavior').new.jinit_NoDragVelocityBehavior_0();
    }
    method jsget_instance() is rw { $jci_NoDragVelocityBehavior or org::allbinary::game::physics::velocity::NoDragVelocityBehavior.jclinit; $jsf_NoDragVelocityBehavior__instance }

    method initFields_NoDragVelocityBehavior() {
        self;
    }

    method jinit_NoDragVelocityBehavior_0() {
        self.jinit_VelocityBehaviorBase_0();
        self.initFields_NoDragVelocityBehavior();
        self;
    }
}


JR.register('org::allbinary::game::physics::velocity::NoDragVelocityBehavior', org::allbinary::game::physics::velocity::NoDragVelocityBehavior);

