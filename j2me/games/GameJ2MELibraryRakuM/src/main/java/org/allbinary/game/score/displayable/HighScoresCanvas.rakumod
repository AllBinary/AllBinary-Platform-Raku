# Generated Code Do Not Modify
# package org.allbinary.game.score.displayable
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::GameCommandCanvas;
need org::allbinary::game::score::HighScoresResultsListener;
my $jci_HighScoresCanvas;
my $jsf_HighScoresCanvas__NAME = 'HighScoresCanvas';

class org::allbinary::game::score::displayable::HighScoresCanvas is org::allbinary::game::displayable::canvas::GameCommandCanvas does org::allbinary::game::score::HighScoresResultsListener {
    has $.jf_paintable is rw = Any;
    has $.jf_highScoreCommandsFactory is rw = Any;
    has $.jf_waitPaintable is rw = Any;
    has $.jf_highScoresPaintable is rw = Any;
    has $.jf_highScoresFactoryInterface is rw = Any;
    has $.jf_colorFillPaintable is rw = Any;
    has $.jf_highScoresHelper is rw = Any;
    has $.jf_gameInfo is rw = Any;
    has $.jf_highScoresCanvasInputProcessor is rw = Any;
    has $.jf_currentCommand is rw = Any;
    has $.jf_hasPainted is rw = False;

    submethod TWEAK() { $jci_HighScoresCanvas or org::allbinary::game::score::displayable::HighScoresCanvas.jclinit; }

    method jclinit() {
        return if $jci_HighScoresCanvas;
        $jci_HighScoresCanvas = True;
        org::allbinary::game::displayable::canvas::GameCommandCanvas.jclinit;
    }
    method jsget_NAME() is rw { $jci_HighScoresCanvas or org::allbinary::game::score::displayable::HighScoresCanvas.jclinit; $jsf_HighScoresCanvas__NAME }

    method initFields_HighScoresCanvas() {
        $!jf_paintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_highScoreCommandsFactory = JR.c('org::allbinary::game::score::HighScoreCommandsFactory').getInstance_0();
        $!jf_waitPaintable = JR.c('org::allbinary::graphics::paint::SimpleTextPaintable').new.jinit_SimpleTextPaintable_2(self.jf_commonStrings.jf_PLEASE_WAIT_FOR_SERVER, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE);
        $!jf_highScoresHelper = JR.c('org::allbinary::game::score::HighScoresHelperBase').new.jinit_HighScoresHelperBase_0();
        $!jf_currentCommand = $!jf_highScoreCommandsFactory.jf_HIGH_SCORE_COMMANDS[0];
        $!jf_hasPainted = False;
        self;
    }
    method jinit_HighScoresCanvas_6($commandListener is copy, $allBinaryGameLayerManager is copy, $gameInfo is copy, $paintable is copy, $highScoresFactoryInterface is copy, $highScoresCanvasInputProcessorFactoryInterface is copy) {
        self.jinit_GameCommandCanvas_4($commandListener, $jsf_HighScoresCanvas__NAME, $allBinaryGameLayerManager.getBackgroundBasicColor_0(), $allBinaryGameLayerManager.getForegroundBasicColor_0());
        self.initFields_HighScoresCanvas();
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        $!jf_highScoresPaintable = $paintable;
        $!jf_highScoresFactoryInterface = $highScoresFactoryInterface;
        $!jf_highScoresCanvasInputProcessor = $highScoresCanvasInputProcessorFactoryInterface.getInstance_1(self);
        $!jf_gameInfo = $gameInfo;
        $!jf_waitPaintable.setBasicColorP_1($allBinaryGameLayerManager.getForegroundBasicColor_0());
        self.getHighScoresPaintable_0().setBasicColorP_1($allBinaryGameLayerManager.getForegroundBasicColor_0());
        $!jf_colorFillPaintable = JR.c('org::allbinary::game::paint::ColorFillPaintableFactory').getInstance_0().getInstance_2($allBinaryGameLayerManager.getBackgroundBasicColor_0(), False);
        if (($!jf_highScoresHelper.getHighScoresArray_0().elems == JR.c('org::allbinary::game::score::NoHighScoresFactory').getInstance_0().jf_NO_HIGH_SCORES.elems)) {
            self.setPaintable_1($!jf_waitPaintable);
        } else {
            self.jf_logUtil.putF_3('Show HighScores that are already loaded', self, self.jf_commonStrings.jf_CONSTRUCTOR);
            self.updateCommand_1($!jf_currentCommand);
            self.setPaintable_1(self.getHighScoresPaintable_0());
        }
        JR.c('org::allbinary::thread::SecondaryThreadPool').getInstance_0().runTask_1(JR.c('org::allbinary::game::score::displayable::HighScoreRunnable').new.jinit_HighScoreRunnable_1(self));
        self;
    }
    method initCommands_1($cmdListener is copy) {
        self.removeAllCommands_0();
        self.addCommand_1(JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0().jf_CLOSE_AND_SHOW_GAME_CANVAS);
        self.setCommandListener_1($cmdListener);
    }
    method open_0() {
        self.org::allbinary::game::displayable::canvas::GameCommandCanvas::open_0();
        $!jf_highScoresCanvasInputProcessor.open_0();
    }
    method close_0() {
        self.org::allbinary::game::displayable::canvas::GameCommandCanvas::close_0();
        $!jf_highScoresCanvasInputProcessor.close_0();
    }
    method paint_1($graphics is copy) {
        $!jf_colorFillPaintable.paint_1($graphics);
        $!jf_paintable.paint_1($graphics);
        if ((!JR.same($!jf_waitPaintable, $!jf_paintable))) {
            $!jf_highScoresCanvasInputProcessor.paint_1($graphics);
        }
        self.org::allbinary::game::displayable::canvas::GameCommandCanvas::paint_1($graphics);
        $!jf_hasPainted = True;
    }
    method executeUpdate_0() {
        {
            $!jf_highScoresFactoryInterface.fetchHighScores_2(self.getGameInfo_0(), self);
            CATCH { default {
                my $jcaughtN85928 = JR.caught($_);
                if (JR.instanceOf($jcaughtN85928, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN85928;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_UPDATE, $e);
                } else {
                    JR.throw($jcaughtN85928);
                }
            } }
        }
    }
    method getHighScoresPaintable_0() {
        return $!jf_highScoresPaintable;
    }
    method setHighScoresArray_1($highScoresArray is copy) {
        {
            if ((($highScoresArray).defined)) {
                self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_commonStrings.jf_START).appendint_1($highScoresArray.elems).toString_0(), self, 'setHighScoresArray');
            } else {
                self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'setHighScoresArray');
            }
            $!jf_highScoresHelper.setHighScoresArray_1($highScoresArray);
            self.updateCommand_1($!jf_currentCommand);
            self.setPaintable_1(self.getHighScoresPaintable_0());
            CATCH { default {
                my $jcaughtN86155 = JR.caught($_);
                if (JR.instanceOf($jcaughtN86155, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN86155;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_UPDATE, $e);
                } else {
                    JR.throw($jcaughtN86155);
                }
            } }
        }
    }
    method updateCommand_1($command is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_commonStrings.jf_START).append_1(self.jf_stringUtil.toString_1($command)).toString_0(), self, self.jf_commonStrings.jf_UPDATE);
        my $gameCommandsFactory = JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0();
        if ($!jf_highScoreCommandsFactory.isHighScoreCommand_1($command)) {
            my $index = $!jf_highScoreCommandsFactory.getIndex_1($command);
            my $nextIndex = JR.i32($index + 1);
            my $highScoresArray = $!jf_highScoresHelper.getHighScoresArray_0();
            if (($nextIndex >= $highScoresArray.elems)) {
                $nextIndex = 0;
            }
            if (($highScoresArray.elems > 0)) {
                self.getHighScoresPaintable_0().setHighScores_1($highScoresArray[$index]);
            } else {
                self.getHighScoresPaintable_0().setHighScores_1(JR.c('org::allbinary::game::score::NullHighScoresSingletonFactory').getInstance_0());
            }
            if (($index != $nextIndex)) {
                self.removeAllCommands_0();
                self.addCommand_1($gameCommandsFactory.jf_CLOSE_AND_SHOW_GAME_CANVAS);
                self.addCommand_1($!jf_highScoreCommandsFactory.jf_HIGH_SCORE_COMMANDS[$nextIndex]);
            }
        }
        $!jf_currentCommand = $command;
        self.close_0();
        self.org::allbinary::game::displayable::canvas::GameCommandCanvas::initMenu_0();
        self.open_0();
        self.jf_repaintBehavior.onChangeRepaint_1(self);
    }
    method getGameInfo_0() {
        return $!jf_gameInfo;
    }
    method setPaintable_1($paintable is copy) {
        $!jf_paintable = $paintable;
        self.jf_repaintBehavior.onChangeRepaint_1(self);
    }
}


JR.register('org::allbinary::game::score::displayable::HighScoresCanvas', org::allbinary::game::score::displayable::HighScoresCanvas);

