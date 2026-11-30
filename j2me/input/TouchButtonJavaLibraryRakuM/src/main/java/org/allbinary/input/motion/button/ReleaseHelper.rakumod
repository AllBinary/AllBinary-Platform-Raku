# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_ReleaseHelper;

class org::allbinary::input::motion::button::ReleaseHelper is java::lang::Object {
    has $.jf_touchButtonRecognizer is rw = Any;

    submethod TWEAK() { $jci_ReleaseHelper or org::allbinary::input::motion::button::ReleaseHelper.jclinit; }

    method jclinit() {
        return if $jci_ReleaseHelper;
        $jci_ReleaseHelper = True;
    }

    method initFields_ReleaseHelper() {
        self;
    }
    method jinit_ReleaseHelper_1($touchButtonRecognizer is copy) {
        self.jinit_Object_0();
        self.initFields_ReleaseHelper();
        $!jf_touchButtonRecognizer = $touchButtonRecognizer;
        self;
    }
    method release_2($touchButtonInput is copy, $deviceId is copy) {
        my $nextTouchButtonInput = Any;
        my $gameKeyEvent = Any;
        {
            my $index = JR.i32($!jf_touchButtonRecognizer.jf_currentlyPressedTouchButtonSingleton.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $nextTouchButtonInput = $!jf_touchButtonRecognizer.jf_currentlyPressedTouchButtonSingleton.get_1($index);
            $gameKeyEvent = $nextTouchButtonInput.getGameKeyEvent_0();
            $!jf_touchButtonRecognizer.jf_upGameKeyEventHandler.fireEvent_1($gameKeyEvent);
            $!jf_touchButtonRecognizer.jf_upGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent);
            $!jf_touchButtonRecognizer.jf_currentlyPressedTouchButtonSingleton.removeAt_1($index);
        }
        }
    }
}


JR.register('org::allbinary::input::motion::button::ReleaseHelper', org::allbinary::input::motion::button::ReleaseHelper);

