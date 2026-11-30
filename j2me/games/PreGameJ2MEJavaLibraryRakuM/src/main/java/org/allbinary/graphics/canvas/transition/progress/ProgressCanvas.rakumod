# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::RunnableCanvas;
need org::allbinary::graphics::paint::PaintableInterface;
need org::allbinary::graphics::font::UpdateMyFontInterface;
need org::allbinary::canvas::Processor;
my $jci_ProgressCanvas;
my $jci_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1;

class org::allbinary::graphics::canvas::transition::progress::ProgressCanvas is org::allbinary::canvas::RunnableCanvas does org::allbinary::graphics::paint::PaintableInterface does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_hasPainted is rw = False;
    has $.jf_backgroundBasicColor is rw = Any;
    has $.jf_GAUGE_PAINTABLE is rw = Any;
    has $.jf_maxValue is rw = 0e0;
    has $.jf_gauge is rw = Any;
    has $.jf_TEXT is rw = Any;
    has $.jf_updateMyFontProcessor is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_allbinaryMidlet is rw = Any;
    has $.jf_value is rw = 0e0;
    has $.jf_text is rw = Any;
    has $.jf_background is rw = False;
    has $.jf_paintable is rw = Any;
    has $.jf_inProgress is rw = False;
    has $.jf_IN_GAME_PROCESSOR is rw = Any;
    has $.jf_inGameProcessor is rw = Any;
    has $.jf_progressEndListener is rw = Any;
    has $.jf_backgroundLabel is rw = Any;
    has $.jf_START_BACKGROUND is rw = Any;
    has $.jf_ADD_PORTION is rw = Any;
    has $.jf_ADD_EARLY_PORTION is rw = Any;

    submethod TWEAK() { $jci_ProgressCanvas or org::allbinary::graphics::canvas::transition::progress::ProgressCanvas.jclinit; }

    method jclinit() {
        return if $jci_ProgressCanvas;
        $jci_ProgressCanvas = True;
        org::allbinary::canvas::RunnableCanvas.jclinit;
    }

    method initFields_ProgressCanvas() {
        $!jf_GAUGE_PAINTABLE = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressPaintable').new.jinit_ProgressPaintable_1(self);
        $!jf_maxValue = JR.f32(100.0e0);
        $!jf_TEXT = self.jf_commonStrings.jf_LOADING;
        $!jf_updateMyFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
        $!jf_allbinaryMidlet = JR.c('org::allbinary::midlet::AllBinaryMidlet').getNullInstance_0();
        $!jf_text = $!jf_TEXT;
        $!jf_background = True;
        $!jf_paintable = $!jf_GAUGE_PAINTABLE;
        $!jf_inProgress = False;
        $!jf_IN_GAME_PROCESSOR = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1').new.jinit_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_0();
        $!jf_inGameProcessor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        $!jf_progressEndListener = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressEndListener').jsget_instance;
        $!jf_backgroundLabel = 'Background AI Game Loading...';
        $!jf_START_BACKGROUND = 'startBackground';
        $!jf_ADD_PORTION = 'addPortion';
        $!jf_ADD_EARLY_PORTION = 'addEarlyPortion';
        self;
    }
    method jinit_ProgressCanvas_3($title is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_RunnableCanvas_3(JR.c('javax::microedition::lcdui::NullCommandListener').jsget_NULL_COMMAND_LISTENER, JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0().jf_EMPTY_CHILD_NAME_LIST, False);
        self.initFields_ProgressCanvas();
        $!jf_backgroundBasicColor = $backgroundBasicColor;
        $!jf_gauge = JR.c('org::allbinary::graphics::form::item::ABCustomGaugeItem').new.jinit_ABCustomGaugeItem_5(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.d2i($!jf_maxValue), 0, $backgroundBasicColor, $foregroundBasicColor);
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_gauge.setHeight_1(JR.i32($font.getHeight_0() + 2));
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method init_1($gameMidlet is copy) {
        $!jf_allbinaryMidlet = $gameMidlet;
    }
    method update_1($graphics is copy) {
    }
    method initCommands_1($cmdListener is copy) {
    }
    method getMaxValue_0() {
        return $!jf_maxValue;
    }
    method start_0() {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_START_METHOD_NAME);
        self.setBackground_1(True);
        $!jf_gauge.setHeight_1(30);
        $!jf_gauge.setLabel_1(self.jf_commonStrings.jf_PLEASE_WAIT);
        self.setText_1($!jf_TEXT);
        self.setValue_1(0);
        $!jf_inGameProcessor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        $!jf_paintable = $!jf_GAUGE_PAINTABLE;
        $!jf_inProgress = True;
    }
    method startBackground_1($background is copy) {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, $!jf_START_BACKGROUND);
        self.setBackground_1($background);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
        $!jf_gauge.setLabel_1($!jf_backgroundLabel);
        self.setText_1($!jf_TEXT);
        self.setValue_1(0);
        $!jf_inGameProcessor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        $!jf_paintable = $!jf_GAUGE_PAINTABLE;
    }
    method endActual_0() {
        $!jf_allbinaryMidlet.commandAction_2(JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0().jf_SHOW_GAME_CANVAS, JR.c('javax::microedition::lcdui::NullCanvas').jsget_NULL_CANVAS);
        $!jf_inProgress = False;
        self.inGame_0();
    }
    method inGame_0() {
        $!jf_progressEndListener.onEndEvent_0();
        $!jf_inGameProcessor = $!jf_IN_GAME_PROCESSOR;
    }
    method end_0() {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_END_METHOD_NAME);
        $!jf_gauge.setValue_1(self.getMaxValue_0());
        self.endActual_0();
        $!jf_paintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
    }
    method endFromInitialLazyLoadingComplete_0() {
        $!jf_progressEndListener.onEndEvent_0();
        $!jf_gauge.setValue_1(self.getMaxValue_0());
        $!jf_inGameProcessor = $!jf_IN_GAME_PROCESSOR;
    }
    method isInGame_0() {
        if ((JR.same($!jf_inGameProcessor, $!jf_IN_GAME_PROCESSOR))) {
            return True;
        }
        return False;
    }
    method endIfPaintedSinceStart_0() {
    }
    method addEarlyPortion_3($value is copy, $text is copy, $index is copy) {
        self.setText_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($text).append_1(JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1($index).toString_0()).toString_0());
        $!jf_gauge.setValue_1(($!jf_gauge.getValue_0() + JR.f32(JR.ddiv(self.getMaxValue_0(), JR.f32($value)))));
    }
    method addPortion_3($value is copy, $text is copy, $index is copy) {
        self.setText_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($text).append_1(JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1($index).toString_0()).toString_0());
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($!jf_text, self, $!jf_ADD_PORTION);
        $!jf_gauge.setValue_1(($!jf_gauge.getValue_0() + JR.f32(JR.ddiv(self.getMaxValue_0(), JR.f32($value)))));
    }
    method addNormalPortion_2($value is copy, $text is copy) {
        if ((!JR.same($!jf_text, $text))) {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($text, self, $!jf_ADD_PORTION);
        }
        self.setText_1($text);
        $!jf_gauge.setValue_1(($!jf_gauge.getValue_0() + JR.f32(JR.ddiv(self.getMaxValue_0(), JR.f32($value)))));
    }
    method setValue_1($value is copy) {
        $!jf_value = JR.f32($value);
        $!jf_gauge.setValue_1(JR.f32($value));
    }
    method paint_1($graphics is copy) {
        $!jf_paintable.paint_1($graphics);
    }
    method paint2_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        $graphics.setColor_1($!jf_backgroundBasicColor.intValue_0());
        $graphics.fillRect_4(0, 0, self.jf_displayInfo.getLastWidth_0(), self.jf_displayInfo.getLastHeight_0());
        $!jf_gauge.paintXY_3($graphics, 0, 0);
        $!jf_hasPainted = True;
    }
    method paintThreed_1($graphics is copy) {
    }
    method getValue_0() {
        return $!jf_value;
    }
    method setText_1($text is copy) {
        $!jf_text = $text;
    }
    method getText_0() {
        return $!jf_text;
    }
    method setBackground_1($background is copy) {
        $!jf_background = $background;
    }
    method isBackground_0() {
        return $!jf_background;
    }
}

class org::allbinary::graphics::canvas::transition::progress::ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 is org::allbinary::canvas::Processor {
    has $.jf_pathFindingThreadPool is rw = Any;

    submethod TWEAK() { $jci_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 or org::allbinary::graphics::canvas::transition::progress::ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1.jclinit; }

    method jclinit() {
        return if $jci_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1;
        $jci_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1() {
        self;
    }
        method jinit_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_0() {
            self.jinit_Processor_0();
            self.initFields_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1();
            $!jf_pathFindingThreadPool = JR.c('org::allbinary::thread::PathFindingThreadPool').getInstance_0();
            self;
        }
        method process_0() {
            $!jf_pathFindingThreadPool.runAPriorityTask_0();
        }
}


JR.register('org::allbinary::graphics::canvas::transition::progress::ProgressCanvas', org::allbinary::graphics::canvas::transition::progress::ProgressCanvas);
JR.register('org::allbinary::graphics::canvas::transition::progress::ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1', org::allbinary::graphics::canvas::transition::progress::ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1);

