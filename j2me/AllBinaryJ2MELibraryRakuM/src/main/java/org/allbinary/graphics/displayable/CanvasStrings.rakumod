# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable
use v6.d;
need JR;
need java::lang::Object;
my $jci_CanvasStrings;
my $jsf_CanvasStrings__instance = Any;

class org::allbinary::graphics::displayable::CanvasStrings is java::lang::Object {
    has $.jf_CONSTRUCTOR is rw = Any;
    has $.jf_PAUSE is rw = Any;
    has $.jf_UN_PAUSE is rw = Any;
    has $.jf_SET_FULL_SCREEN_MODE is rw = Any;
    has $.jf_SIZE_CHANGED is rw = Any;
    has $.jf_SCALED_IMAGES is rw = Any;
    has $.jf_PAINT is rw = Any;
    has $.jf_ON_DISPLAY_CHANGE_EVENT is rw = Any;
    has $.jf_UPDATE_MEASUREMENT is rw = Any;
    has $.jf_FD_WIDTH is rw = Any;
    has $.jf_FD_HEIGHT is rw = Any;
    has $.jf_EMPTY_CHILD_NAME_LIST is rw = Any;
    has $.jf_ABOUT is rw = Any;
    has $.jf_OPTIONS is rw = Any;
    has $.jf_FONT_ATLAS is rw = Any;
    has $.jf_OBJ_MODEL is rw = Any;
    has $.jf_MD2_MODEL is rw = Any;
    has $.jf__PNG is rw = Any;

    submethod TWEAK() { $jci_CanvasStrings or org::allbinary::graphics::displayable::CanvasStrings.jclinit; }

    method jclinit() {
        return if $jci_CanvasStrings;
        $jci_CanvasStrings = True;
        $jsf_CanvasStrings__instance = JR.c('org::allbinary::graphics::displayable::CanvasStrings').new.jinit_CanvasStrings_0();
    }
    method jsget_instance() is rw { $jci_CanvasStrings or org::allbinary::graphics::displayable::CanvasStrings.jclinit; $jsf_CanvasStrings__instance }

    method initFields_CanvasStrings() {
        $!jf_CONSTRUCTOR = 'MyCanvas::MyCanvas';
        $!jf_PAUSE = 'MyCanvas::pause';
        $!jf_UN_PAUSE = 'MyCanvas::unPause';
        $!jf_SET_FULL_SCREEN_MODE = 'setFullScreenMode';
        $!jf_SIZE_CHANGED = 'sizeChanged';
        $!jf_SCALED_IMAGES = 'scaledImages';
        $!jf_PAINT = 'paint';
        $!jf_ON_DISPLAY_CHANGE_EVENT = 'onDisplayChangeEvent';
        $!jf_UPDATE_MEASUREMENT = 'updateMeasurement';
        $!jf_FD_WIDTH = ' font/display width: ';
        $!jf_FD_HEIGHT = ' font/display height: ';
        $!jf_EMPTY_CHILD_NAME_LIST = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
        $!jf_ABOUT = 'About';
        $!jf_OPTIONS = 'Options';
        $!jf_FONT_ATLAS = '/font.png';
        $!jf_OBJ_MODEL = '_obj';
        $!jf_MD2_MODEL = '_md2';
        $!jf__PNG = '.png';
        self;
    }

    method jinit_CanvasStrings_0() {
        self.jinit_Object_0();
        self.initFields_CanvasStrings();
        self;
    }
    method getInstance_0() {
        $jci_CanvasStrings or org::allbinary::graphics::displayable::CanvasStrings.jclinit;
        return $jsf_CanvasStrings__instance;
    }
}


JR.register('org::allbinary::graphics::displayable::CanvasStrings', org::allbinary::graphics::displayable::CanvasStrings);

