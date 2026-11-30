# Generated Code Do Not Modify
# package org.allbinary.physics.movement
use v6.d;
need JR;
need java::lang::Object;
my $jci_NoMovementFactory;
my $jsf_NoMovementFactory__instance = Any;

class org::allbinary::physics::movement::NoMovementFactory is java::lang::Object {
    has $.jf_movement is rw = Any;

    submethod TWEAK() { $jci_NoMovementFactory or org::allbinary::physics::movement::NoMovementFactory.jclinit; }

    method jclinit() {
        return if $jci_NoMovementFactory;
        $jci_NoMovementFactory = True;
        $jsf_NoMovementFactory__instance = JR.c('org::allbinary::physics::movement::NoMovementFactory').new.jinit_NoMovementFactory_0();
    }
    method jsget_instance() is rw { $jci_NoMovementFactory or org::allbinary::physics::movement::NoMovementFactory.jclinit; $jsf_NoMovementFactory__instance }

    method initFields_NoMovementFactory() {
        $!jf_movement = JR.c('org::allbinary::physics::movement::Movement').new.jinit_Movement_0();
        self;
    }

    method jinit_NoMovementFactory_0() {
        self.jinit_Object_0();
        self.initFields_NoMovementFactory();
        self;
    }
    method getInstance_0() {
        $jci_NoMovementFactory or org::allbinary::physics::movement::NoMovementFactory.jclinit;
        return $jsf_NoMovementFactory__instance;
    }
    method getMovmentInstance_0() {
        return $!jf_movement;
    }
}


JR.register('org::allbinary::physics::movement::NoMovementFactory', org::allbinary::physics::movement::NoMovementFactory);

