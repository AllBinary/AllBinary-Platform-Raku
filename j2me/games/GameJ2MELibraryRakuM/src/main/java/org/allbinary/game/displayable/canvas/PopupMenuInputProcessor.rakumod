# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::BasicMenuInputProcessor;
my $jci_PopupMenuInputProcessor;

class org::allbinary::game::displayable::canvas::PopupMenuInputProcessor is org::allbinary::game::displayable::canvas::BasicMenuInputProcessor {
    has $.jf_rectangleCollisionUtil is rw = Any;
    has $.jf_CLICK_DELAY is rw = 0;
    has $.jf_clickTimeHelper is rw = Any;
    has $.jf_rectangle is rw = Any;

    submethod TWEAK() { $jci_PopupMenuInputProcessor or org::allbinary::game::displayable::canvas::PopupMenuInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_PopupMenuInputProcessor;
        $jci_PopupMenuInputProcessor = True;
        org::allbinary::game::displayable::canvas::BasicMenuInputProcessor.jclinit;
    }

    method initFields_PopupMenuInputProcessor() {
        $!jf_rectangleCollisionUtil = JR.c('org::allbinary::math::RectangleCollisionUtil').getInstance_0();
        $!jf_CLICK_DELAY = 120;
        $!jf_clickTimeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1($!jf_CLICK_DELAY);
        self;
    }
    method jinit_PopupMenuInputProcessor_4($gameKeyEventList is copy, $playerInputId is copy, $gameCanvas is copy, $rectangle is copy) {
        self.jinit_BasicMenuInputProcessor_3($gameKeyEventList, $playerInputId, $gameCanvas);
        self.initFields_PopupMenuInputProcessor();
        $!jf_rectangle = $rectangle;
        self;
    }
    method init_1($rectangle is copy) {
        $!jf_rectangle = $rectangle;
    }
    method processInput_1($key is copy) {
        if (($key == JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_STAR)) {
            my $gameCanvas = self.getCanvas_0();
            $gameCanvas.toggleMenu_0();
            return 1;
        }
        return 0;
    }
    method processInputList_0() {
        {
            my $motionInputsIndex = self.processMotionInputs_0();
            my $list = self.getGameKeyEventList_0();
            my $size = $list.size_0();
            my $key = 0;
            my $gameKeyEvent = Any;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $gameKeyEvent = $list.jf_objectArray[$index];
                if ((($gameKeyEvent).defined)) {
                    $key = $gameKeyEvent.getKey_0();
                    if ((self.processInput_1($key) == 1)) {
                        last;
                    }
                }
            }
            }
            self.clear_0();
            if ((($size > 0) || ($motionInputsIndex >= 0))) {
                return 1;
            } else {
                return JR.i32(-1);
            }
            CATCH { default {
                my $jcaughtN82625 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82625, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82625;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, JR.c('org::allbinary::game::input::GameInputStrings').getInstance_0().jf_PROCESS_INPUT, $e);
            return JR.i32(-1);
                } else {
                    JR.throw($jcaughtN82625);
                }
            } }
        }
    }
    method processMotionInputs_0() {
        my $lastIndex = JR.i32(self.jf_motionGestureEventList.size_0() - 1);
        if (($lastIndex >= 0)) {
            my $motionGestureEvent = self.jf_motionGestureEventList.jf_objectArray[$lastIndex];
            self.processMotionInput_1($motionGestureEvent);
        }
        self.jf_motionGestureEventList.clear_0();
        return $lastIndex;
    }
    method processMotionInput_1($motionGestureEvent is copy) {
        if ((!($motionGestureEvent).defined)) {
            self.jf_logUtil.putF_3('Exception: Bug', self, self.jf_gameInputStrings.jf_PROCESS_MOTION_INPUT);
            return;
        }
        my $touchMotionGestureFactory = JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0();
        my $motionGestureInput = $motionGestureEvent.getMotionGesture_0();
        if ((JR.same($motionGestureInput, $touchMotionGestureFactory.jf_RELEASED))) {
            my $point = $motionGestureEvent.getCurrentPoint_0();
            my $rectPoint = $!jf_rectangle.getPoint_0();
            if ($!jf_rectangleCollisionUtil.isInside_6($rectPoint.getX_0(), $rectPoint.getY_0(), JR.i32($!jf_rectangle.getMaxX_0() + 20), $!jf_rectangle.getMaxY_0(), $point.getX_0(), $point.getY_0())) {
                if ($!jf_clickTimeHelper.isTimeTNT_0()) {
                    my $gameCanvas = self.getCanvas_0();
                    $gameCanvas.toggleMenu_0();
                }
            }
        }
    }
}


JR.register('org::allbinary::game::displayable::canvas::PopupMenuInputProcessor', org::allbinary::game::displayable::canvas::PopupMenuInputProcessor);

