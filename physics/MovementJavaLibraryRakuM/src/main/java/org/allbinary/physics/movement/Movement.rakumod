# Generated Code Do Not Modify
# package org.allbinary.physics.movement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::physics::movement::MovementInterface;
my $jci_Movement;

class org::allbinary::physics::movement::Movement is java::lang::Object does org::allbinary::physics::movement::MovementInterface {

    submethod TWEAK() { $jci_Movement or org::allbinary::physics::movement::Movement.jclinit; }

    method jclinit() {
        return if $jci_Movement;
        $jci_Movement = True;
    }

    method initFields_Movement() {
        self;
    }
    method jinit_Movement_0() {
        self.jinit_Object_0();
        self.initFields_Movement();
        self;
    }
    method init_3($speedBasicDecimal is copy, $angle is copy, $otherAngle is copy) {
    }
    method process_1($layer is copy) {
    }
    method stop_0() {
    }
}


JR.register('org::allbinary::physics::movement::Movement', org::allbinary::physics::movement::Movement);

