# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_AnalogControllerVisitor;

class org::allbinary::android::input::motion::AnalogControllerVisitor is java::lang::Object {

    submethod TWEAK() { $jci_AnalogControllerVisitor or org::allbinary::android::input::motion::AnalogControllerVisitor.jclinit; }

    method jclinit() {
        return if $jci_AnalogControllerVisitor;
        $jci_AnalogControllerVisitor = True;
    }

    method initFields_AnalogControllerVisitor() {
        self;
    }

    method jinit_AnalogControllerVisitor_0() {
        self.jinit_Object_0();
        self.initFields_AnalogControllerVisitor();
        self;
    }
    method process_2($allbinaryLayerManager is copy, $analogLocationInputProcessor is copy) {
    }
}


JR.register('org::allbinary::android::input::motion::AnalogControllerVisitor', org::allbinary::android::input::motion::AnalogControllerVisitor);

