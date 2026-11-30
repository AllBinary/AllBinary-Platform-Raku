# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayer;
need org::allbinary::view::event::ViewPositionEventListenerInterface;
need org::allbinary::image::opengles::OpenGLSurfaceChangedInterface;
my $jci_AllBinaryGameLayer;

class org::allbinary::game::layer::AllBinaryGameLayer is org::allbinary::layer::AllBinaryLayer does org::allbinary::view::event::ViewPositionEventListenerInterface does org::allbinary::image::opengles::OpenGLSurfaceChangedInterface {
    has $.jf_commonStrings is rw = Any;
    has $.jf_basicSetColorUtil is rw = Any;
    has $.jf_RED is rw = Any;
    has $.jf_paintable is rw = Any;
    has $.jf_gameKeyEventList is rw = Any;

    submethod TWEAK() { $jci_AllBinaryGameLayer or org::allbinary::game::layer::AllBinaryGameLayer.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryGameLayer;
        $jci_AllBinaryGameLayer = True;
        org::allbinary::layer::AllBinaryLayer.jclinit;
    }

    method initFields_AllBinaryGameLayer() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_basicSetColorUtil = JR.c('org::allbinary::graphics::color::BasicColorSetUtil').getInstance_0();
        $!jf_RED = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_RED;
        $!jf_paintable = self.createPaintable_0();
        $!jf_gameKeyEventList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method createPaintable_0() {
        $jci_AllBinaryGameLayer or org::allbinary::game::layer::AllBinaryGameLayer.jclinit;
        if (JR.c('org::allbinary::game::layer::SWTUtil').jsget_isSWT) {
            return JR.c('org::allbinary::game::layer::SWTBlackPaintable').new.jinit_SWTBlackPaintable_0();
        }
        return JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
    }
    method jinit_AllBinaryGameLayer_3($name is copy, $layerInfo is copy, $viewPosition is copy) {
        self.jinit_AllBinaryLayer_3($name, $layerInfo, $viewPosition);
        self.initFields_AllBinaryGameLayer();
        self;
    }
    method set_1($gl is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method move_0() {
    }
    method getGameKeyEventList_0() {
        return $!jf_gameKeyEventList;
    }
    method processInput_1($allBinaryLayerManager is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method processTick_1($allBinaryLayerManager is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onViewPositionChangeEvent_0() {
        self.onChangeEvent_1(self.jf_viewPositionEvent);
    }
    method onChangeEvent_1($layerManagerEvent is copy) {
        if (JR.c('org::allbinary::game::layer::GameLayerUtil').isOnScreen_1(self)) {
            self.setVisible_1(True);
        } else {
            self.setVisible_1(False);
        }
    }
    method paintFirst_1($graphics is copy) {
        $!jf_paintable.paint_1($graphics);
    }
    method paintDebug_1($graphics is copy) {
        my $viewPosition = self.getViewPosition_0();
        my $viewX = $viewPosition.getX_0();
        my $viewY = $viewPosition.getY_0();
        $!jf_basicSetColorUtil.setBasicColorP_2($graphics, $!jf_RED);
        $graphics.drawRect_4($viewX, $viewY, self.getWidth_0(), self.getHeight_0());
    }
    method setWidth_1($width is copy) {
        self.org::allbinary::layer::AllBinaryLayer::setLayerWidth_1($width);
        self.setHalfWidth_1(JR.shr($width, 1));
    }
    method setHeight_1($height is copy) {
        self.org::allbinary::layer::AllBinaryLayer::setLayerHeight_1($height);
        self.setHalfHeight_1(JR.shr($height, 1));
    }
}


JR.register('org::allbinary::game::layer::AllBinaryGameLayer', org::allbinary::game::layer::AllBinaryGameLayer);

