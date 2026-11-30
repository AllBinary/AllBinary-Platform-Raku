# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameInputMotionInfo;

class org::allbinary::android::input::motion::GameInputMotionInfo is java::lang::Object {
    has $.jf_MAX_API is rw = 0;
    has $.jf_MAX_POINTERS is rw = 0;

    submethod TWEAK() { $jci_GameInputMotionInfo or org::allbinary::android::input::motion::GameInputMotionInfo.jclinit; }

    method jclinit() {
        return if $jci_GameInputMotionInfo;
        $jci_GameInputMotionInfo = True;
    }

    method initFields_GameInputMotionInfo() {
        self;
    }
    method jinit_GameInputMotionInfo_2($maxApi is copy, $maxPointers is copy) {
        self.jinit_Object_0();
        self.initFields_GameInputMotionInfo();
        $!jf_MAX_API = $maxApi;
        $!jf_MAX_POINTERS = $maxPointers;
        self;
    }
}


JR.register('org::allbinary::android::input::motion::GameInputMotionInfo', org::allbinary::android::input::motion::GameInputMotionInfo);

