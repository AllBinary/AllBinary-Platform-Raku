# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_ActivityFractureControllerUtilFactory;

class org::allbinary::game::input::ActivityFractureControllerUtilFactory is java::lang::Object {

    submethod TWEAK() { $jci_ActivityFractureControllerUtilFactory or org::allbinary::game::input::ActivityFractureControllerUtilFactory.jclinit; }

    method jclinit() {
        return if $jci_ActivityFractureControllerUtilFactory;
        $jci_ActivityFractureControllerUtilFactory = True;
    }

    method initFields_ActivityFractureControllerUtilFactory() {
        self;
    }

    method jinit_ActivityFractureControllerUtilFactory_0() {
        self.jinit_Object_0();
        self.initFields_ActivityFractureControllerUtilFactory();
        self;
    }
    method getInstance_0() {
        $jci_ActivityFractureControllerUtilFactory or org::allbinary::game::input::ActivityFractureControllerUtilFactory.jclinit;
        my $SDK_VERSION = JR.c('org::allbinary::android::AndroidInfoFactory').getInstance_0().getVersion_0();
        if (($SDK_VERSION <= 8)) {
            return JR.c('org::allbinary::game::input::AndroidAPI1KeyFactory').getInstance_0();
        } elsif (($SDK_VERSION <= 11)) {
            return JR.c('org::allbinary::game::input::AndroidAPI9KeyFactory').getInstance_0();
        } else {
            return JR.c('org::allbinary::game::input::AndroidAPI12KeyFactory').getAPI12Instance_0();
        }
    }
}


JR.register('org::allbinary::game::input::ActivityFractureControllerUtilFactory', org::allbinary::game::input::ActivityFractureControllerUtilFactory);

