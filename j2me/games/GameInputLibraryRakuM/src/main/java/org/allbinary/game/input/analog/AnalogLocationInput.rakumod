# Generated Code Do Not Modify
# package org.allbinary.game.input.analog
use v6.d;
need JR;
need java::lang::Object;
my $jci_AnalogLocationInput;
my $jsf_AnalogLocationInput__NULL_ANALOG_LOCATION_INPUT = Any;

class org::allbinary::game::input::analog::AnalogLocationInput is java::lang::Object {
    has $.jf_playerId is rw = 0;
    has $.jf_customGPoint is rw = Any;
    has $.jf_rz is rw = 0;
    has $.jf_rightTrigger is rw = 0;
    has $.jf_leftTrigger is rw = 0;

    submethod TWEAK() { $jci_AnalogLocationInput or org::allbinary::game::input::analog::AnalogLocationInput.jclinit; }

    method jclinit() {
        return if $jci_AnalogLocationInput;
        $jci_AnalogLocationInput = True;
        $jsf_AnalogLocationInput__NULL_ANALOG_LOCATION_INPUT = JR.c('org::allbinary::game::input::analog::AnalogLocationInput').new.jinit_AnalogLocationInput_1(JR.i32(-1));
    }
    method jsget_NULL_ANALOG_LOCATION_INPUT() is rw { $jci_AnalogLocationInput or org::allbinary::game::input::analog::AnalogLocationInput.jclinit; $jsf_AnalogLocationInput__NULL_ANALOG_LOCATION_INPUT }

    method initFields_AnalogLocationInput() {
        self;
    }
    method jinit_AnalogLocationInput_1($playerId is copy) {
        self.jinit_Object_0();
        self.initFields_AnalogLocationInput();
        $!jf_playerId = $playerId;
        $!jf_customGPoint = JR.c('org::allbinary::graphics::CustomGPoint').new.jinit_CustomGPoint_3(0, 0, 0);
        self;
    }
    method getPlayerId_0() {
        return $!jf_playerId;
    }
    method getCustomGPoint_0() {
        return $!jf_customGPoint;
    }
    method getRz_0() {
        return $!jf_rz;
    }
    method setRz_1($rz is copy) {
        $!jf_rz = $rz;
    }
    method getRightTrigger_0() {
        return $!jf_rightTrigger;
    }
    method setRightTrigger_1($rightTrigger is copy) {
        $!jf_rightTrigger = $rightTrigger;
    }
    method getLeftTrigger_0() {
        return $!jf_leftTrigger;
    }
    method setLeftTrigger_1($leftTrigger is copy) {
        $!jf_leftTrigger = $leftTrigger;
    }
}


JR.register('org::allbinary::game::input::analog::AnalogLocationInput', org::allbinary::game::input::analog::AnalogLocationInput);

