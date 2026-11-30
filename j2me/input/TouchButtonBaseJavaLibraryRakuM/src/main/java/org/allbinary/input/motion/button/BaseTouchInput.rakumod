# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_BaseTouchInput;

class org::allbinary::input::motion::button::BaseTouchInput is java::lang::Object {
    has $.jf_commonStrings is rw = Any;
    has $.jf_basicArrayListUtil is rw = Any;

    submethod TWEAK() { $jci_BaseTouchInput or org::allbinary::input::motion::button::BaseTouchInput.jclinit; }

    method jclinit() {
        return if $jci_BaseTouchInput;
        $jci_BaseTouchInput = True;
    }

    method initFields_BaseTouchInput() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_basicArrayListUtil = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0();
        self;
    }
    method jinit_BaseTouchInput_0() {
        self.jinit_Object_0();
        self.initFields_BaseTouchInput();
        self;
    }
    method getList_0() {
        return $!jf_basicArrayListUtil.getImmutableInstance_0();
    }
    method toString_0() {
        return JR.getClass(self).getName_0();
    }
}


JR.register('org::allbinary::input::motion::button::BaseTouchInput', org::allbinary::input::motion::button::BaseTouchInput);

