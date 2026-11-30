# Generated Code Do Not Modify
# package org.allbinary.game.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::paint::ColorFillBasePaintable;
my $jci_ColorFillPaintable;

class org::allbinary::game::paint::ColorFillPaintable is org::allbinary::game::paint::ColorFillBasePaintable {
    has $.jf_displayInfoSingleton is rw = Any;

    submethod TWEAK() { $jci_ColorFillPaintable or org::allbinary::game::paint::ColorFillPaintable.jclinit; }

    method jclinit() {
        return if $jci_ColorFillPaintable;
        $jci_ColorFillPaintable = True;
        org::allbinary::game::paint::ColorFillBasePaintable.jclinit;
    }

    method initFields_ColorFillPaintable() {
        $!jf_displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        self;
    }
    method jinit_ColorFillPaintable_1($basicColor is copy) {
        self.jinit_ColorFillBasePaintable_1($basicColor);
        self.initFields_ColorFillPaintable();
        self;
    }
    method paint_1($graphics is copy) {
        $graphics.setColor_1(self.jf_colorP);
        $graphics.fillRect_4(0, 0, $!jf_displayInfoSingleton.getLastWidth_0(), $!jf_displayInfoSingleton.getLastHeight_0());
    }
}


JR.register('org::allbinary::game::paint::ColorFillPaintable', org::allbinary::game::paint::ColorFillPaintable);

