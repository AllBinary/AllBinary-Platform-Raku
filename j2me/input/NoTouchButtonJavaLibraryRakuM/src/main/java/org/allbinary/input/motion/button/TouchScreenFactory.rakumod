# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchScreenFactory;
my $jsf_TouchScreenFactory__SINGLETON = Any;

class org::allbinary::input::motion::button::TouchScreenFactory is java::lang::Object {
    has $.jf_multiTouch is rw = False;
    has $.jf_touch is rw = False;
    has $.jf_touchScreenType is rw = Any;

    submethod TWEAK() { $jci_TouchScreenFactory or org::allbinary::input::motion::button::TouchScreenFactory.jclinit; }

    method jclinit() {
        return if $jci_TouchScreenFactory;
        $jci_TouchScreenFactory = True;
        $jsf_TouchScreenFactory__SINGLETON = JR.c('org::allbinary::input::motion::button::TouchScreenFactory').new.jinit_TouchScreenFactory_0();
    }
    method jsget_SINGLETON() is rw { $jci_TouchScreenFactory or org::allbinary::input::motion::button::TouchScreenFactory.jclinit; $jsf_TouchScreenFactory__SINGLETON }

    method initFields_TouchScreenFactory() {
        $!jf_touchScreenType = JR.c('org::allbinary::input::motion::button::TouchScreenTypesFactory').getInstance_0().jf_NOTOUCH;
        self;
    }
    method jinit_TouchScreenFactory_0() {
        self.jinit_Object_0();
        self.initFields_TouchScreenFactory();
        self;
    }
    method getInstance_0() {
        $jci_TouchScreenFactory or org::allbinary::input::motion::button::TouchScreenFactory.jclinit;
        return $jsf_TouchScreenFactory__SINGLETON;
    }
    method isMultiTouch_0() {
        return $!jf_multiTouch;
    }
    method setTouch_1($touch is copy) {
    }
    method isTouch_0() {
        return $!jf_touch;
    }
    method getTouchScreenType_0() {
        return $!jf_touchScreenType;
    }
}


JR.register('org::allbinary::input::motion::button::TouchScreenFactory', org::allbinary::input::motion::button::TouchScreenFactory);

