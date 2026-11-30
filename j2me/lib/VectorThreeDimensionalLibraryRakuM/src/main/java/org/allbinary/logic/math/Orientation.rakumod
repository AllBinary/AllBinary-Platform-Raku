# Generated Code Do Not Modify
# package org.allbinary.logic.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_Orientation;
my $jsf_Orientation__NONE = Any;
my $jsf_Orientation__SINGLETON = Any;

class org::allbinary::logic::math::Orientation is java::lang::Object {
    has $.jf_yaw is rw = Any;
    has $.jf_pitch is rw = Any;
    has $.jf_roll is rw = Any;

    submethod TWEAK() { $jci_Orientation or org::allbinary::logic::math::Orientation.jclinit; }

    method jclinit() {
        return if $jci_Orientation;
        $jci_Orientation = True;
        $jsf_Orientation__NONE = JR.c('org::allbinary::logic::math::Orientation').new.jinit_Orientation_3(0, 0, 0);
        $jsf_Orientation__SINGLETON = JR.c('org::allbinary::logic::math::Orientation').new.jinit_Orientation_3(0, 0, 0);
    }
    method jsget_NONE() is rw { $jci_Orientation or org::allbinary::logic::math::Orientation.jclinit; $jsf_Orientation__NONE }
    method jsget_SINGLETON() is rw { $jci_Orientation or org::allbinary::logic::math::Orientation.jclinit; $jsf_Orientation__SINGLETON }

    method initFields_Orientation() {
        $!jf_yaw = JR.c('org::allbinary::logic::math::BasicDecimal').new.jinit_BasicDecimal_1(0);
        $!jf_pitch = JR.c('org::allbinary::logic::math::BasicDecimal').new.jinit_BasicDecimal_1(0);
        $!jf_roll = JR.c('org::allbinary::logic::math::BasicDecimal').new.jinit_BasicDecimal_1(0);
        self;
    }
    method getInstance_3($yaw is copy, $pitch is copy, $roll is copy) {
        $jci_Orientation or org::allbinary::logic::math::Orientation.jclinit;
        $jsf_Orientation__SINGLETON.jf_yaw.setint_1($yaw);
        $jsf_Orientation__SINGLETON.jf_pitch.setint_1($pitch);
        $jsf_Orientation__SINGLETON.jf_roll.setint_1($roll);
        return $jsf_Orientation__SINGLETON;
    }
    method jinit_Orientation_3($yaw is copy, $pitch is copy, $roll is copy) {
        self.jinit_Object_0();
        self.initFields_Orientation();
        $!jf_yaw.setint_1($yaw);
        $!jf_pitch.setint_1($pitch);
        $!jf_roll.setint_1($roll);
        self;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Y: ');
        $stringBuffer.append_1($!jf_yaw.toString_0());
        $stringBuffer.append_1(' P: ');
        $stringBuffer.append_1($!jf_pitch.toString_0());
        $stringBuffer.append_1(' R: ');
        $stringBuffer.append_1($!jf_roll.toString_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::math::Orientation', org::allbinary::logic::math::Orientation);

