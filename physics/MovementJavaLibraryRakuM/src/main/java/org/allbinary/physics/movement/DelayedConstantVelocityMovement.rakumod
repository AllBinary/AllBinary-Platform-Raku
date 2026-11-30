# Generated Code Do Not Modify
# package org.allbinary.physics.movement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::physics::movement::BasicConstantVelocityMovement;
my $jci_DelayedConstantVelocityMovement;

class org::allbinary::physics::movement::DelayedConstantVelocityMovement is org::allbinary::physics::movement::BasicConstantVelocityMovement {
    has $.jf_timeDelayHelper is rw = Any;

    submethod TWEAK() { $jci_DelayedConstantVelocityMovement or org::allbinary::physics::movement::DelayedConstantVelocityMovement.jclinit; }

    method jclinit() {
        return if $jci_DelayedConstantVelocityMovement;
        $jci_DelayedConstantVelocityMovement = True;
        org::allbinary::physics::movement::BasicConstantVelocityMovement.jclinit;
    }

    method initFields_DelayedConstantVelocityMovement() {
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(60);
        self;
    }
    method jinit_DelayedConstantVelocityMovement_2($basicDecimal is copy, $velocityProperties is copy) {
        self.jinit_BasicConstantVelocityMovement_2($basicDecimal, $velocityProperties);
        self.initFields_DelayedConstantVelocityMovement();
        self;
    }
    method init_3($speedBasicDecimal is copy, $angle is copy, $otherAngle is copy) {
    }
    method process_1($layer is copy) {
        if ($!jf_timeDelayHelper.isTime_1(JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0().jf_startTime)) {
            self.org::allbinary::physics::movement::BasicConstantVelocityMovement::process_1($layer);
        }
    }
}


JR.register('org::allbinary::physics::movement::DelayedConstantVelocityMovement', org::allbinary::physics::movement::DelayedConstantVelocityMovement);

