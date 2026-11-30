# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_Driver;
my $jsf_Driver__NULL_DRIVER = Any;

class org::allbinary::game::layer::Driver is java::lang::Object {
    has $.jf_turnSpeed is rw = Any;
    has $.jf_trackPathSelectionSkill is rw = Any;
    has $.jf_aggression is rw = Any;

    submethod TWEAK() { $jci_Driver or org::allbinary::game::layer::Driver.jclinit; }

    method jclinit() {
        return if $jci_Driver;
        $jci_Driver = True;
        $jsf_Driver__NULL_DRIVER = JR.c('org::allbinary::game::layer::Driver').new.jinit_Driver_3(JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(0), JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(0), JR.c('org::allbinary::game::layer::Aggression').new.jinit_Aggression_3(JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(0), JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(0), JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(0)));
    }
    method jsget_NULL_DRIVER() is rw { $jci_Driver or org::allbinary::game::layer::Driver.jclinit; $jsf_Driver__NULL_DRIVER }

    method initFields_Driver() {
        $!jf_turnSpeed = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(0);
        $!jf_trackPathSelectionSkill = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(0);
        self;
    }
    method jinit_Driver_3($turnSpeed is copy, $trackPathSelectionSkill is copy, $aggression is copy) {
        self.jinit_Object_0();
        self.initFields_Driver();
        self.setTurnSpeed_1($turnSpeed);
        self.setTrackPathSelectionSkill_1($trackPathSelectionSkill);
        $!jf_aggression = $aggression;
        self;
    }
    method getTurnSpeed_0() {
        return $!jf_turnSpeed;
    }
    method setTurnSpeed_1($turnSpeed is copy) {
        $!jf_turnSpeed = $turnSpeed;
    }
    method getTrackPathSelectionSkill_0() {
        return $!jf_trackPathSelectionSkill;
    }
    method setTrackPathSelectionSkill_1($trackPathSelectionSkill is copy) {
        $!jf_trackPathSelectionSkill = $trackPathSelectionSkill;
    }
    method getAggression_0() {
        return $!jf_aggression;
    }
    method setAggression_1($aggression is copy) {
        $!jf_aggression = $aggression;
    }
}


JR.register('org::allbinary::game::layer::Driver', org::allbinary::game::layer::Driver);

