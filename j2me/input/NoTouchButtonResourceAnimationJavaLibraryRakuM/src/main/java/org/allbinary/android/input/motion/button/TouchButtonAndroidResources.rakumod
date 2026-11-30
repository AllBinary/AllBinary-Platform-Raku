# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::init::Init;
my $jci_TouchButtonAndroidResources;

class org::allbinary::android::input::motion::button::TouchButtonAndroidResources is org::allbinary::init::Init {

    submethod TWEAK() { $jci_TouchButtonAndroidResources or org::allbinary::android::input::motion::button::TouchButtonAndroidResources.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonAndroidResources;
        $jci_TouchButtonAndroidResources = True;
        org::allbinary::init::Init.jclinit;
    }

    method initFields_TouchButtonAndroidResources() {
        self;
    }

    method jinit_TouchButtonAndroidResources_0() {
        self.jinit_Init_0();
        self.initFields_TouchButtonAndroidResources();
        self;
    }
    method init_0() {
    }
}


JR.register('org::allbinary::android::input::motion::button::TouchButtonAndroidResources', org::allbinary::android::input::motion::button::TouchButtonAndroidResources);

