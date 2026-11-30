# Generated Code Do Not Modify
# package org.allbinary.logic.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_MathData;
my $jsf_MathData__instance = Any;

class org::allbinary::logic::math::MathData is java::lang::Object {
    has $.jf_EQUALS is rw = Any;
    has $.jf_PLUS is rw = Any;
    has $.jf_GREATER_THAN is rw = Any;
    has $.jf_MINUS is rw = Any;
    has $.jf_DIVIDE is rw = Any;
    has $.jf_MULTIPLY is rw = Any;

    submethod TWEAK() { $jci_MathData or org::allbinary::logic::math::MathData.jclinit; }

    method jclinit() {
        return if $jci_MathData;
        $jci_MathData = True;
        $jsf_MathData__instance = JR.c('org::allbinary::logic::math::MathData').new.jinit_MathData_0();
    }
    method jsget_instance() is rw { $jci_MathData or org::allbinary::logic::math::MathData.jclinit; $jsf_MathData__instance }

    method initFields_MathData() {
        $!jf_PLUS = '+';
        $!jf_GREATER_THAN = '>';
        self;
    }
    method getInstance_0() {
        $jci_MathData or org::allbinary::logic::math::MathData.jclinit;
        return $jsf_MathData__instance;
    }
    method jinit_MathData_0() {
        self.jinit_Object_0();
        self.initFields_MathData();
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_EQUALS = $commonSeps.jf_EQUALS;
        $!jf_MINUS = $commonSeps.jf_DASH;
        $!jf_DIVIDE = $commonSeps.jf_FORWARD_SLASH;
        $!jf_MULTIPLY = JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_STAR;
        self;
    }
}


JR.register('org::allbinary::logic::math::MathData', org::allbinary::logic::math::MathData);

