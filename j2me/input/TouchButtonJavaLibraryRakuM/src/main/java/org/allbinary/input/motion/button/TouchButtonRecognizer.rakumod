# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchButtonRecognizer;

class org::allbinary::input::motion::button::TouchButtonRecognizer is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_rectangleCollisionUtil is rw = Any;
    has $.jf_upGameKeyEventHandler is rw = Any;
    has $.jf_downGameKeyEventHandler is rw = Any;
    has $.jf_lastPressedTouchButtonInput is rw = Any;
    has $.jf_currentlyPressedTouchButtonSingleton is rw = Any;
    has $.jf_releaseHelper is rw = Any;

    submethod TWEAK() { $jci_TouchButtonRecognizer or org::allbinary::input::motion::button::TouchButtonRecognizer.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonRecognizer;
        $jci_TouchButtonRecognizer = True;
    }

    method initFields_TouchButtonRecognizer() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_rectangleCollisionUtil = JR.c('org::allbinary::math::RectangleCollisionUtil').getInstance_0();
        $!jf_upGameKeyEventHandler = JR.c('org::allbinary::game::input::event::UpGameKeyEventHandler').getInstance_0();
        $!jf_downGameKeyEventHandler = JR.c('org::allbinary::game::input::event::DownGameKeyEventHandler').getInstance_0();
        $!jf_lastPressedTouchButtonInput = JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().jf_NONE;
        $!jf_currentlyPressedTouchButtonSingleton = JR.c('org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton').getInstance_0();
        self;
    }
    method jinit_TouchButtonRecognizer_0() {
        self.jinit_Object_0();
        self.initFields_TouchButtonRecognizer();
        if (JR.c('org::allbinary::input::motion::button::TouchScreenFactory').getInstance_0().isMultiTouch_0()) {
            $!jf_releaseHelper = JR.c('org::allbinary::input::motion::button::MultitouchReleaseHelper').new.jinit_MultitouchReleaseHelper_1(self);
        } else {
            $!jf_releaseHelper = JR.c('org::allbinary::input::motion::button::ReleaseHelper').new.jinit_ReleaseHelper_1(self);
        }
        self;
    }
    method processRelease_2($touchButtonInput is copy, $deviceId is copy) {
        $!jf_releaseHelper.release_2($touchButtonInput, $deviceId);
        my $gameKeyEvent = $touchButtonInput.getGameKeyEvent_0();
        $!jf_upGameKeyEventHandler.fireEvent_1($gameKeyEvent);
        $!jf_upGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent);
        $!jf_currentlyPressedTouchButtonSingleton.remove_1($touchButtonInput);
    }
    method releaseTouchButtonInput_3($x is copy, $y is copy, $deviceId is copy) {
        my $touchButtonInput = $!jf_lastPressedTouchButtonInput;
        if ($!jf_currentlyPressedTouchButtonSingleton.contains_1($touchButtonInput)) {
            $!jf_lastPressedTouchButtonInput = JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().jf_NONE;
            self.processRelease_2($touchButtonInput, $deviceId);
            return True;
        } else {
            my $list = JR.c('org::allbinary::input::motion::button::TouchButtonFactory').getInstance_0().getList_0();
            my $rectangle = Any;
            my $point = Any;
            my $touchButton = Any;
            {
                my $index = JR.i32($list.size_0() - 1);
                loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
                $touchButton = $list.jf_objectArray[$index];
                $rectangle = $touchButton.getRectangle_0();
                $point = $rectangle.getPoint_0();
                if ($!jf_rectangleCollisionUtil.isInside_6($point.getX_0(), $point.getY_0(), $rectangle.getMaxX_0(), $rectangle.getMaxY_0(), $x, $y)) {
                    $touchButtonInput = $touchButton.getTouchButtonInput_0();
                    self.processRelease_2($touchButtonInput, $deviceId);
                    return True;
                }
            }
            }
        }
        return False;
    }
    method pressTouchButtonInput_3($x is copy, $y is copy, $deviceId is copy) {
        my $list = JR.c('org::allbinary::input::motion::button::TouchButtonFactory').getInstance_0().getList_0();
        my $rectangle = Any;
        my $point = Any;
        my $touchButton = Any;
        my $touchButtonInput = Any;
        my $gameKeyEvent = Any;
        {
            my $index = JR.i32($list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $touchButton = $list.jf_objectArray[$index];
            $rectangle = $touchButton.getRectangle_0();
            $point = $rectangle.getPoint_0();
            if ($!jf_rectangleCollisionUtil.isInside_6($point.getX_0(), $point.getY_0(), $rectangle.getMaxX_0(), $rectangle.getMaxY_0(), $x, $y)) {
                $touchButtonInput = $touchButton.getTouchButtonInput_0();
                if ((!$!jf_currentlyPressedTouchButtonSingleton.contains_1($touchButtonInput))) {
                    $!jf_releaseHelper.release_2($touchButtonInput, $deviceId);
                    $!jf_lastPressedTouchButtonInput = $touchButtonInput;
                    $!jf_currentlyPressedTouchButtonSingleton.add_1($touchButtonInput);
                    $gameKeyEvent = $touchButtonInput.getGameKeyEvent_0();
                    $!jf_downGameKeyEventHandler.fireEvent_1($gameKeyEvent);
                    $!jf_downGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent);
                }
                return True;
            }
        }
        }
        return False;
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonRecognizer', org::allbinary::input::motion::button::TouchButtonRecognizer);

