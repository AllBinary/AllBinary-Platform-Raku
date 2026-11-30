# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::CommandFormInputProcessor;
my $jci_ImmediateCommandFormInputProcessor;

class org::allbinary::game::displayable::canvas::ImmediateCommandFormInputProcessor is org::allbinary::game::displayable::canvas::CommandFormInputProcessor {
    has $.jf_timeHelper is rw = Any;
    has $.jf_gameCommandCanvas is rw = Any;

    submethod TWEAK() { $jci_ImmediateCommandFormInputProcessor or org::allbinary::game::displayable::canvas::ImmediateCommandFormInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_ImmediateCommandFormInputProcessor;
        $jci_ImmediateCommandFormInputProcessor = True;
        org::allbinary::game::displayable::canvas::CommandFormInputProcessor.jclinit;
    }

    method initFields_ImmediateCommandFormInputProcessor() {
        $!jf_timeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(25);
        self;
    }
    method jinit_ImmediateCommandFormInputProcessor_4($gameKeyEventList is copy, $playerInputId is copy, $gameCommandCanvas is copy, $form is copy) {
        self.jinit_CommandFormInputProcessor_4($gameKeyEventList, $playerInputId, $gameCommandCanvas, $form);
        self.initFields_ImmediateCommandFormInputProcessor();
        $!jf_gameCommandCanvas = $gameCommandCanvas;
        self;
    }
    method onPressGameKeyEvent_1($gameKeyEvent is copy) {
        {
            self.org::allbinary::game::displayable::canvas::CommandFormInputProcessor::onPressGameKeyEvent_1($gameKeyEvent);
            if ($!jf_timeHelper.isTimeTNT_0()) {
                self.processInputList_0();
                $!jf_gameCommandCanvas.jf_repaintBehavior.onChangeRepaint_1(self.getCanvas_0());
            }
            CATCH { default {
                my $jcaughtN80465 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80465, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80465;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_gameInputStrings.jf_ON_PRESS_GAME_KEY, $e);
                } else {
                    JR.throw($jcaughtN80465);
                }
            } }
        }
    }
    method onDownGameKeyEvent_1($gameKeyEvent is copy) {
        {
            self.org::allbinary::game::displayable::canvas::CommandFormInputProcessor::onDownGameKeyEvent_1($gameKeyEvent);
            if ($!jf_timeHelper.isTimeTNT_0()) {
                self.processInputList_0();
                $!jf_gameCommandCanvas.jf_repaintBehavior.onChangeRepaint_1(self.getCanvas_0());
            }
            CATCH { default {
                my $jcaughtN80762 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80762, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80762;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_gameInputStrings.jf_ON_DOWN_GAME_KEY, $e);
                } else {
                    JR.throw($jcaughtN80762);
                }
            } }
        }
    }
    method onUpGameKeyEvent_1($gameKeyEvent is copy) {
        {
            self.org::allbinary::game::displayable::canvas::CommandFormInputProcessor::onUpGameKeyEvent_1($gameKeyEvent);
            if ($!jf_timeHelper.isTimeTNT_0()) {
                self.processInputList_0();
                $!jf_gameCommandCanvas.jf_repaintBehavior.onChangeRepaint_1(self.getCanvas_0());
            }
            CATCH { default {
                my $jcaughtN81059 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81059, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81059;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_gameInputStrings.jf_ON_UP_GAME_KEY, $e);
                } else {
                    JR.throw($jcaughtN81059);
                }
            } }
        }
    }
    method onMotionGestureEvent_1($motionGestureEvent is copy) {
        {
            self.org::allbinary::game::displayable::canvas::CommandFormInputProcessor::onMotionGestureEvent_1($motionGestureEvent);
            if ($!jf_timeHelper.isTimeTNT_0()) {
                self.processInputList_0();
                $!jf_gameCommandCanvas.jf_repaintBehavior.onChangeRepaint_1(self.getCanvas_0());
            }
            CATCH { default {
                my $jcaughtN81356 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81356, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81356;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'onMotionGestureEvent', $e);
                } else {
                    JR.throw($jcaughtN81356);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::displayable::canvas::ImmediateCommandFormInputProcessor', org::allbinary::game::displayable::canvas::ImmediateCommandFormInputProcessor);

