# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::BasicMenuInputProcessor;
my $jci_CommandFormInputProcessor;

class org::allbinary::game::displayable::canvas::CommandFormInputProcessor is org::allbinary::game::displayable::canvas::BasicMenuInputProcessor {
    has $.jf_MOTION_GESTURE_SOURCE_ID is rw = 0;
    has $.jf_CLICK_DELAY is rw = 0;
    has $.jf_clickTimeHelper is rw = Any;
    has $.jf_DOUBLE_CLICK_DELAY is rw = 0;
    has $.jf_doubleClickTimeHelper is rw = Any;
    has $.jf_isSingleKeyProcessing is rw = False;
    has $.jf_form is rw = Any;
    has $.jf_hasPressed is rw = False;
    has $.jf_PROCESS_COMMAND is rw = Any;
    has $.jf_NAME_LABEL is rw = Any;

    submethod TWEAK() { $jci_CommandFormInputProcessor or org::allbinary::game::displayable::canvas::CommandFormInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_CommandFormInputProcessor;
        $jci_CommandFormInputProcessor = True;
        org::allbinary::game::displayable::canvas::BasicMenuInputProcessor.jclinit;
    }

    method initFields_CommandFormInputProcessor() {
        $!jf_MOTION_GESTURE_SOURCE_ID = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0().jf_MOTION_GESTURE_SOURCE_ID;
        $!jf_CLICK_DELAY = 150;
        $!jf_clickTimeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1($!jf_CLICK_DELAY);
        $!jf_DOUBLE_CLICK_DELAY = 1200;
        $!jf_doubleClickTimeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1($!jf_DOUBLE_CLICK_DELAY);
        $!jf_isSingleKeyProcessing = JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').getInstance_0().isSingleKeyProcessing_0();
        $!jf_hasPressed = False;
        $!jf_PROCESS_COMMAND = 'processCommand';
        $!jf_NAME_LABEL = ' ScrollSelectionForm: ';
        self;
    }
    method jinit_CommandFormInputProcessor_4($gameKeyEventList is copy, $playerInputId is copy, $gameCanvas is copy, $form is copy) {
        self.jinit_BasicMenuInputProcessor_3($gameKeyEventList, $playerInputId, $gameCanvas);
        self.initFields_CommandFormInputProcessor();
        $!jf_form = $form;
        self;
    }
    method processInput_1($key is copy) {
        if (((((JR.same($key, JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT)) || (JR.same($key, JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT))) || (JR.same($key, JR.c('javax::microedition::lcdui::Canvas').jsget_UP))) || (JR.same($key, JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN)))) {
            JR.c('org::allbinary::media::audio::PrimaryPlayerQueueFactory').getInstance_0().add_1(JR.c('org::allbinary::media::audio::SelectSound').getInstance_0());
            $!jf_form.processInputKey_1($key);
            return 1;
        } elsif (($key == JR.c('javax::microedition::lcdui::Canvas').jsget_FIRE)) {
            JR.c('org::allbinary::media::audio::PrimaryPlayerQueueFactory').getInstance_0().add_1(JR.c('org::allbinary::media::audio::SelectSound').getInstance_0());
            return self.processCommand_0();
        }
        return 0;
    }
    method processCommand_0() {
        my $commandCurrentSelectionForm = $!jf_form;
        my $command = $commandCurrentSelectionForm.getSelectedCommand_0();
        self.jf_logUtil.putF_3($command.toString_0(), self, $!jf_PROCESS_COMMAND);
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $openGLFeatureFactory = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0();
        if (((JR.c('org::allbinary::game::layer::SWTUtil').jsget_isSWT && $features.isFeature_1($openGLFeatureFactory.jf_OPENGL)) && (!JR.same($command, JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0().jf_EXIT_COMMAND)))) {
            JR.c('org::allbinary::game::displayable::canvas::CommandRunnable').new.jinit_CommandRunnable_2(self, $command).run_0();
        } else {
            JR.c('org::allbinary::thread::PrimaryThreadPool').getInstance_0().runTask_1(JR.c('org::allbinary::game::displayable::canvas::CommandRunnable').new.jinit_CommandRunnable_2(self, $command));
        }
        if ((JR.same($command, JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0().jf_QUIT_COMMAND))) {
            return JR.i32(-1);
        } else {
            return 1;
        }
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
                $key = $gameKeyEvent.getKey_0();
                if (($gameKeyEvent.getSourceId_0() != $!jf_MOTION_GESTURE_SOURCE_ID)) {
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
                my $jcaughtN83324 = JR.caught($_);
                if (JR.instanceOf($jcaughtN83324, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN83324;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_gameInputStrings.jf_PROCESS_INPUT, $e);
            return JR.i32(-1);
                } else {
                    JR.throw($jcaughtN83324);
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
        my $touchMotionGestureFactory = JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0();
        my $motionGestureInput = $motionGestureEvent.getMotionGesture_0();
        if ((JR.same($motionGestureInput, $touchMotionGestureFactory.jf_RELEASED))) {
            my $point = $motionGestureEvent.getCurrentPoint_0();
            if ($!jf_form.isInForm_1($point)) {
                my $index = $!jf_form.getSelectedIndexForPoint_1($point);
                if (($index != JR.i32(-1))) {
                    JR.c('org::allbinary::media::audio::PrimaryPlayerQueueFactory').getInstance_0().add_1(JR.c('org::allbinary::media::audio::SelectSound').getInstance_0());
                    if (($index == $!jf_form.getSelectedIndex_0())) {
                        if ($!jf_clickTimeHelper.isTimeTNT_0()) {
                            self.processCommand_0();
                        }
                    } else {
                        $!jf_form.setSelectedIndex_1($index);
                    }
                } else {
                }
            }
            if ($!jf_hasPressed) {
                if ((!$!jf_doubleClickTimeHelper.isTimeTNT_0())) {
                    self.jf_logUtil.putF_3('Double Press', self, self.jf_gameInputStrings.jf_PROCESS_MOTION_INPUT);
                    self.processCommand_0();
                }
                $!jf_doubleClickTimeHelper.jf_delay = $!jf_DOUBLE_CLICK_DELAY;
                $!jf_doubleClickTimeHelper.setStartTimeTNT_0();
            }
            $!jf_hasPressed = False;
        } elsif ((JR.same($motionGestureInput, $touchMotionGestureFactory.jf_PRESSED))) {
            $!jf_doubleClickTimeHelper.jf_delay = 0;
            $!jf_hasPressed = True;
        }
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.org::allbinary::game::displayable::canvas::BasicMenuInputProcessor::toString_0()).append_1($!jf_NAME_LABEL).append_1($!jf_form.toString_0()).toString_0();
    }
}


JR.register('org::allbinary::game::displayable::canvas::CommandFormInputProcessor', org::allbinary::game::displayable::canvas::CommandFormInputProcessor);

