# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlatformKeyFactory;
my $jsf_PlatformKeyFactory__instance = Any;

class org::allbinary::game::input::PlatformKeyFactory is java::lang::Object {
    has $.jf_androidKeyFactory is rw = Any;

    submethod TWEAK() { $jci_PlatformKeyFactory or org::allbinary::game::input::PlatformKeyFactory.jclinit; }

    method jclinit() {
        return if $jci_PlatformKeyFactory;
        $jci_PlatformKeyFactory = True;
        $jsf_PlatformKeyFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_PlatformKeyFactory or org::allbinary::game::input::PlatformKeyFactory.jclinit; $jsf_PlatformKeyFactory__instance }

    method initFields_PlatformKeyFactory() {
        $!jf_androidKeyFactory = JR.c('org::allbinary::game::input::ActivityFractureControllerUtilFactory').getInstance_0();
        self;
    }

    method jinit_PlatformKeyFactory_0() {
        self.jinit_Object_0();
        self.initFields_PlatformKeyFactory();
        self;
    }
    method getInstance_0() {
        $jci_PlatformKeyFactory or org::allbinary::game::input::PlatformKeyFactory.jclinit;
        if ((JR.same($jsf_PlatformKeyFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_PlatformKeyFactory__instance = JR.c('org::allbinary::game::input::PlatformKeyFactory').new.jinit_PlatformKeyFactory_0();
        }
        return $jsf_PlatformKeyFactory__instance;
    }
    method getString_1($keyCode is copy) {
        return JR.c('org::allbinary::game::input::AndroidGameKey').getString_1($keyCode);
    }
    method isSubmission_1($input is copy) {
        return $!jf_androidKeyFactory.isSubmission_1($input);
    }
    method isDelete_1($input is copy) {
        return $!jf_androidKeyFactory.isDelete_1($input);
    }
    method isBackSpace_1($input is copy) {
        return $!jf_androidKeyFactory.isBackSpace_1($input);
    }
    method isLeft_1($input is copy) {
        return $!jf_androidKeyFactory.isLeft_1($input);
    }
    method isRight_1($input is copy) {
        return $!jf_androidKeyFactory.isRight_1($input);
    }
    method isUp_1($input is copy) {
        return $!jf_androidKeyFactory.isUp_1($input);
    }
    method isDown_1($input is copy) {
        return $!jf_androidKeyFactory.isDown_1($input);
    }
    method isEnter_1($input is copy) {
        return $!jf_androidKeyFactory.isEnter_1($input);
    }
}


JR.register('org::allbinary::game::input::PlatformKeyFactory', org::allbinary::game::input::PlatformKeyFactory);

