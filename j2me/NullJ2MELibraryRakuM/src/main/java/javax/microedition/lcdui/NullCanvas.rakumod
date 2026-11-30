# Generated Code Do Not Modify
# package javax.microedition.lcdui
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::lcdui::Canvas;
my $jci_NullCanvas;
my $jsf_NullCanvas__NULL_CANVAS = Any;

class javax::microedition::lcdui::NullCanvas is javax::microedition::lcdui::Canvas {

    submethod TWEAK() { $jci_NullCanvas or javax::microedition::lcdui::NullCanvas.jclinit; }

    method jclinit() {
        return if $jci_NullCanvas;
        $jci_NullCanvas = True;
        javax::microedition::lcdui::Canvas.jclinit;
        $jsf_NullCanvas__NULL_CANVAS = JR.c('javax::microedition::lcdui::NullCanvas').new.jinit_NullCanvas_0();
    }
    method jsget_NULL_CANVAS() is rw { $jci_NullCanvas or javax::microedition::lcdui::NullCanvas.jclinit; $jsf_NullCanvas__NULL_CANVAS }

    method initFields_NullCanvas() {
        self;
    }
    method jinit_NullCanvas_0() {
        self.jinit_Canvas_0();
        self.initFields_NullCanvas();
        self;
    }
    method setFullScreenMode_1($mode is copy) {
    }
    method sizeChanged_2($w is copy, $h is copy) {
    }
    method getCommandStack_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isCommand_1($command is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method addCommand_1($command is copy) {
    }
    method removeCommand_1($command is copy) {
    }
    method removeAllCommands_0() {
    }
    method setCommandListener_1($l is copy) {
    }
    method getCustomCommandListener_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isPaused_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method removePauseCommand_0() {
    }
    method pause_0() {
    }
    method unPause_0() {
    }
    method process_0() {
    }
    method paint_1($graphics is copy) {
    }
    method destroy_0() {
    }
    method setPaused_1($isPaused is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method pointerDragged_2($x is copy, $y is copy) {
    }
    method pointerPressed_2($x is copy, $y is copy) {
    }
    method pointerReleased_2($x is copy, $y is copy) {
    }
}


JR.register('javax::microedition::lcdui::NullCanvas', javax::microedition::lcdui::NullCanvas);

