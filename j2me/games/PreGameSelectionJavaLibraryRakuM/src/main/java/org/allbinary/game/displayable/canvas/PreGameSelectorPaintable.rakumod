# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::InitUpdatePaintable;
my $jci_PreGameSelectorPaintable;

class org::allbinary::game::displayable::canvas::PreGameSelectorPaintable is org::allbinary::graphics::paint::InitUpdatePaintable {
    has $.jf_title is rw = Any;
    has $.jf_canvasDrawLineString is rw = Any;
    has $.jf_preGameScrollSelectionForm is rw = Any;

    submethod TWEAK() { $jci_PreGameSelectorPaintable or org::allbinary::game::displayable::canvas::PreGameSelectorPaintable.jclinit; }

    method jclinit() {
        return if $jci_PreGameSelectorPaintable;
        $jci_PreGameSelectorPaintable = True;
        org::allbinary::graphics::paint::InitUpdatePaintable.jclinit;
    }

    method initFields_PreGameSelectorPaintable() {
        self;
    }
    method jinit_PreGameSelectorPaintable_2($title is copy, $preGameScrollSelectionForm is copy) {
        self.jinit_InitUpdatePaintable_0();
        self.initFields_PreGameSelectorPaintable();
        $!jf_title = $title;
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_canvasDrawLineString = JR.c('org::allbinary::graphics::draw::CanvasDrawLineString').new.jinit_CanvasDrawLineString_2($displayInfo.getLastHalfWidth_0(), 0);
        $!jf_preGameScrollSelectionForm = $preGameScrollSelectionForm;
        self;
    }
    method update_0() {
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_canvasDrawLineString = JR.c('org::allbinary::graphics::draw::CanvasDrawLineString').new.jinit_CanvasDrawLineString_2($displayInfo.getLastHalfWidth_0(), 0);
    }
    method paint_1($graphics is copy) {
        $graphics.setColor_1(JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE.intValue_0());
        $!jf_canvasDrawLineString.paint_3($graphics, $!jf_title, 0);
        self.getPreGameSelectionForm_0().paint_1($graphics);
    }
    method getPreGameSelectionForm_0() {
        return $!jf_preGameScrollSelectionForm;
    }
}


JR.register('org::allbinary::game::displayable::canvas::PreGameSelectorPaintable', org::allbinary::game::displayable::canvas::PreGameSelectorPaintable);

