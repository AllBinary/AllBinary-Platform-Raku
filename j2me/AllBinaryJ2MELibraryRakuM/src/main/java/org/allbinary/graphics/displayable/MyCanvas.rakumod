# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::lcdui::Canvas;
need org::allbinary::graphics::displayable::DisplayableInterface;
need org::allbinary::graphics::displayable::command::MyCommandInterface;
my $jci_MyCanvas;

class org::allbinary::graphics::displayable::MyCanvas is javax::microedition::lcdui::Canvas does org::allbinary::graphics::displayable::DisplayableInterface does org::allbinary::graphics::displayable::command::MyCommandInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_canvasStrings is rw = Any;
    has $.jf_stringUtil is rw = Any;
    has $.jf_displayInfo is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_childNameList is rw = Any;
    has $.jf_commandStack is rw = Any;
    has $.jf_commandListener is rw = Any;
    has $.jf_paused is rw = False;
    has $.jf_touchME is rw = Any;

    submethod TWEAK() { $jci_MyCanvas or org::allbinary::graphics::displayable::MyCanvas.jclinit; }

    method jclinit() {
        return if $jci_MyCanvas;
        $jci_MyCanvas = True;
        javax::microedition::lcdui::Canvas.jclinit;
    }

    method initFields_MyCanvas() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_canvasStrings = JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0();
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_commandListener = JR.c('javax::microedition::lcdui::NullCommandListener').jsget_NULL_COMMAND_LISTENER;
        $!jf_touchME = JR.c('org::allbinary::input::TouchJ2ME').new.jinit_TouchJ2ME_0();
        self;
    }
    method jinit_MyCanvas_2($name is copy, $childNameList is copy) {
        self.jinit_Canvas_0();
        self.initFields_MyCanvas();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_CONSTRUCTOR, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        $!jf_displayInfo.update_2(self, $!jf_canvasStrings.jf_CONSTRUCTOR);
        $!jf_name = $name;
        $!jf_childNameList = $childNameList;
        $!jf_commandStack = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createStack_0();
        self;
    }
    method getWidth_0() {
        return self.javax::microedition::lcdui::Canvas::getWidth_0();
    }
    method getHeight_0() {
        return self.javax::microedition::lcdui::Canvas::getHeight_0();
    }
    method setFullScreenMode_1($mode is copy) {
        self.javax::microedition::lcdui::Canvas::setFullScreenMode_1($mode);
        $!jf_displayInfo.update_2(self, $!jf_canvasStrings.jf_SET_FULL_SCREEN_MODE);
    }
    method sizeChanged_2($w is copy, $h is copy) {
        $!jf_displayInfo.update_2(self, $!jf_canvasStrings.jf_SIZE_CHANGED);
    }
    method getCommandStack_0() {
        return $!jf_commandStack;
    }
    method isCommand_1($command is copy) {
        return $!jf_commandStack.contains_1($command);
    }
    method addCommand_1($command is copy) {
        if ((!$!jf_commandStack.contains_1($command))) {
            $!jf_commandStack.push_1($command);
            self.javax::microedition::lcdui::Canvas::addCommand_1($command);
        }
    }
    method removeCommand_1($command is copy) {
        $!jf_commandStack.removeElement_1($command);
        self.javax::microedition::lcdui::Canvas::removeCommand_1($command);
    }
    method removeAllCommands_0() {
        my $size = $!jf_commandStack.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            self.javax::microedition::lcdui::Canvas::removeCommand_1($!jf_commandStack.pop_0());
        }
        }
    }
    method setCommandListener_1($l is copy) {
        self.javax::microedition::lcdui::Canvas::setCommandListener_1($l);
        $!jf_commandListener = $l;
    }
    method getCustomCommandListener_0() {
        return $!jf_commandListener;
    }
    method isPaused_0() {
        return $!jf_paused;
    }
    method removePauseCommand_0() {
        self.removeCommand_1(JR.c('org::allbinary::graphics::displayable::command::MyCommandsFactory').getInstance_0().jf_PAUSE_COMMAND);
    }
    method pause_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_canvasStrings.jf_PAUSE);
        self.removePauseCommand_0();
        self.addCommand_1(JR.c('org::allbinary::graphics::displayable::command::MyCommandsFactory').getInstance_0().jf_RESUME_COMMAND);
        self.setPaused_1(True);
    }
    method unPause_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_canvasStrings.jf_UN_PAUSE);
        self.removeCommand_1(JR.c('org::allbinary::graphics::displayable::command::MyCommandsFactory').getInstance_0().jf_RESUME_COMMAND);
        self.addCommand_1(JR.c('org::allbinary::graphics::displayable::command::MyCommandsFactory').getInstance_0().jf_PAUSE_COMMAND);
        self.setPaused_1(False);
    }
    method process_0() {
        $!jf_displayInfo.process_0();
    }
    method paint_1($graphics is copy) {
    }
    method draw_1($graphics is copy) {
    }
    method hasChild_1($displayable is copy) {
        return $!jf_childNameList.contains_1($displayable.jf_name);
    }
    method destroy_0() {
        $!jf_logUtil.putF_3('Destroyed MyCanvas', self, 'destroy');
    }
    method setPaused_1($isPaused is copy) {
        $!jf_paused = $isPaused;
    }
    method keyPressedByDevice_2($keyCode is copy, $deviceId is copy) {
    }
    method keyRepeatedByDevice_2($keyCode is copy, $deviceId is copy) {
    }
    method keyReleasedByDevice_2($keyCode is copy, $deviceId is copy) {
    }
    method pointerDragged_2($x is copy, $y is copy) {
        $!jf_touchME.pointerDragged_2($x, $y);
    }
    method pointerPressed_2($x is copy, $y is copy) {
        $!jf_touchME.pointerPressed_2($x, $y);
    }
    method pointerReleased_2($x is copy, $y is copy) {
        $!jf_touchME.pointerReleased_2($x, $y);
    }
    method nextSong_3($nextSongSound is copy, $leftVolume is copy, $rightVolume is copy) {
    }
}


JR.register('org::allbinary::graphics::displayable::MyCanvas', org::allbinary::graphics::displayable::MyCanvas);

