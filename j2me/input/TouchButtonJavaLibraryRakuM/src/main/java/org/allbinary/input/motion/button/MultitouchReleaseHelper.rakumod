# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::ReleaseHelper;
my $jci_MultitouchReleaseHelper;

class org::allbinary::input::motion::button::MultitouchReleaseHelper is org::allbinary::input::motion::button::ReleaseHelper {

    submethod TWEAK() { $jci_MultitouchReleaseHelper or org::allbinary::input::motion::button::MultitouchReleaseHelper.jclinit; }

    method jclinit() {
        return if $jci_MultitouchReleaseHelper;
        $jci_MultitouchReleaseHelper = True;
        org::allbinary::input::motion::button::ReleaseHelper.jclinit;
    }

    method initFields_MultitouchReleaseHelper() {
        self;
    }
    method jinit_MultitouchReleaseHelper_1($touchButtonRecognizer is copy) {
        self.jinit_ReleaseHelper_1($touchButtonRecognizer);
        self.initFields_MultitouchReleaseHelper();
        self;
    }
    method release_2($touchButtonInput is copy, $deviceId is copy) {
        my $cancelTouchButtonInput = JR.c('org::allbinary::input::motion::button::CancelTouchButtonInputFactory').getInstance_0().getCancel_1($touchButtonInput);
        my $nextTouchButtonInput = Any;
        my $gameKeyEvent = Any;
        {
            my $index = JR.i32(self.jf_touchButtonRecognizer.jf_currentlyPressedTouchButtonSingleton.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $nextTouchButtonInput = self.jf_touchButtonRecognizer.jf_currentlyPressedTouchButtonSingleton.get_1($index);
            if ((JR.same($cancelTouchButtonInput, $nextTouchButtonInput))) {
                $gameKeyEvent = $nextTouchButtonInput.getGameKeyEvent_0();
                self.jf_touchButtonRecognizer.jf_upGameKeyEventHandler.fireEvent_1($gameKeyEvent);
                self.jf_touchButtonRecognizer.jf_upGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent);
                self.jf_touchButtonRecognizer.jf_currentlyPressedTouchButtonSingleton.removeAt_1($index);
            }
        }
        }
    }
}


JR.register('org::allbinary::input::motion::button::MultitouchReleaseHelper', org::allbinary::input::motion::button::MultitouchReleaseHelper);

