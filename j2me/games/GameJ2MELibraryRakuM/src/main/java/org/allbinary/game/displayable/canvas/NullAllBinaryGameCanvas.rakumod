# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface;
my $jci_NullAllBinaryGameCanvas;
my $jsf_NullAllBinaryGameCanvas__NULL_ALLBINARY_GAME_CANVAS = Any;

class org::allbinary::game::displayable::canvas::NullAllBinaryGameCanvas is java::lang::Object does org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface {

    submethod TWEAK() { $jci_NullAllBinaryGameCanvas or org::allbinary::game::displayable::canvas::NullAllBinaryGameCanvas.jclinit; }

    method jclinit() {
        return if $jci_NullAllBinaryGameCanvas;
        $jci_NullAllBinaryGameCanvas = True;
        $jsf_NullAllBinaryGameCanvas__NULL_ALLBINARY_GAME_CANVAS = JR.c('org::allbinary::game::displayable::canvas::NullAllBinaryGameCanvas').new.jinit_NullAllBinaryGameCanvas_0();
    }
    method jsget_NULL_ALLBINARY_GAME_CANVAS() is rw { $jci_NullAllBinaryGameCanvas or org::allbinary::game::displayable::canvas::NullAllBinaryGameCanvas.jclinit; $jsf_NullAllBinaryGameCanvas__NULL_ALLBINARY_GAME_CANVAS }

    method initFields_NullAllBinaryGameCanvas() {
        self;
    }

    method jinit_NullAllBinaryGameCanvas_0() {
        self.jinit_Object_0();
        self.initFields_NullAllBinaryGameCanvas();
        self;
    }
    method getLayerManager_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method addCommand_1($cmd is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getHeight_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getWidth_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method removeCommand_1($cmd is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setCommandListener_1($l is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::game::displayable::canvas::NullAllBinaryGameCanvas', org::allbinary::game::displayable::canvas::NullAllBinaryGameCanvas);

