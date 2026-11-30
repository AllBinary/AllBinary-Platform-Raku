# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchScreenType;

class org::allbinary::input::motion::button::TouchScreenType is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_TouchScreenType or org::allbinary::input::motion::button::TouchScreenType.jclinit; }

    method jclinit() {
        return if $jci_TouchScreenType;
        $jci_TouchScreenType = True;
    }

    method initFields_TouchScreenType() {
        self;
    }
    method jinit_TouchScreenType_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_TouchScreenType();
        $!jf_name = $name;
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
    method toString_0() {
        return self.getName_0();
    }
}


JR.register('org::allbinary::input::motion::button::TouchScreenType', org::allbinary::input::motion::button::TouchScreenType);

