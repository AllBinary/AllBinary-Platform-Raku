# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchScreenTypesFactory;
my $jsf_TouchScreenTypesFactory__instance = Any;

class org::allbinary::input::motion::button::TouchScreenTypesFactory is java::lang::Object {
    has $.jf_FINGER is rw = Any;
    has $.jf_NOTOUCH is rw = Any;
    has $.jf_STYLUS is rw = Any;
    has $.jf_UNDEFINED is rw = Any;

    submethod TWEAK() { $jci_TouchScreenTypesFactory or org::allbinary::input::motion::button::TouchScreenTypesFactory.jclinit; }

    method jclinit() {
        return if $jci_TouchScreenTypesFactory;
        $jci_TouchScreenTypesFactory = True;
        $jsf_TouchScreenTypesFactory__instance = JR.c('org::allbinary::input::motion::button::TouchScreenTypesFactory').new.jinit_TouchScreenTypesFactory_0();
    }
    method jsget_instance() is rw { $jci_TouchScreenTypesFactory or org::allbinary::input::motion::button::TouchScreenTypesFactory.jclinit; $jsf_TouchScreenTypesFactory__instance }

    method initFields_TouchScreenTypesFactory() {
        $!jf_FINGER = JR.c('org::allbinary::input::motion::button::TouchScreenType').new.jinit_TouchScreenType_1('Finger');
        $!jf_NOTOUCH = JR.c('org::allbinary::input::motion::button::TouchScreenType').new.jinit_TouchScreenType_1('No Touch');
        $!jf_STYLUS = JR.c('org::allbinary::input::motion::button::TouchScreenType').new.jinit_TouchScreenType_1('Stylus');
        $!jf_UNDEFINED = JR.c('org::allbinary::input::motion::button::TouchScreenType').new.jinit_TouchScreenType_1('Undefined');
        self;
    }

    method jinit_TouchScreenTypesFactory_0() {
        self.jinit_Object_0();
        self.initFields_TouchScreenTypesFactory();
        self;
    }
    method getInstance_0() {
        $jci_TouchScreenTypesFactory or org::allbinary::input::motion::button::TouchScreenTypesFactory.jclinit;
        return $jsf_TouchScreenTypesFactory__instance;
    }
}


JR.register('org::allbinary::input::motion::button::TouchScreenTypesFactory', org::allbinary::input::motion::button::TouchScreenTypesFactory);

