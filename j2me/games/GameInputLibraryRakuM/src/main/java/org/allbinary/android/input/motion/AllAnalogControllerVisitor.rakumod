# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::input::motion::AnalogControllerVisitor;
my $jci_AllAnalogControllerVisitor;

class org::allbinary::android::input::motion::AllAnalogControllerVisitor is org::allbinary::android::input::motion::AnalogControllerVisitor {

    submethod TWEAK() { $jci_AllAnalogControllerVisitor or org::allbinary::android::input::motion::AllAnalogControllerVisitor.jclinit; }

    method jclinit() {
        return if $jci_AllAnalogControllerVisitor;
        $jci_AllAnalogControllerVisitor = True;
        org::allbinary::android::input::motion::AnalogControllerVisitor.jclinit;
    }

    method initFields_AllAnalogControllerVisitor() {
        self;
    }

    method jinit_AllAnalogControllerVisitor_0() {
        self.jinit_AnalogControllerVisitor_0();
        self.initFields_AllAnalogControllerVisitor();
        self;
    }
    method process_2($allbinaryLayerManager is copy, $analogLocationInputProcessor is copy) {
        my $analogLocationInputList = JR.c('org::allbinary::game::input::analog::AnalogLocationInputFactory').getInstance_0().getList_0();
        my $analogLocationInput = Any;
        {
            my $index = JR.i32($analogLocationInputList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $analogLocationInput = $analogLocationInputList.get_1($index);
            $analogLocationInputProcessor.process_2($allbinaryLayerManager, $analogLocationInput);
        }
        }
    }
}


JR.register('org::allbinary::android::input::motion::AllAnalogControllerVisitor', org::allbinary::android::input::motion::AllAnalogControllerVisitor);

