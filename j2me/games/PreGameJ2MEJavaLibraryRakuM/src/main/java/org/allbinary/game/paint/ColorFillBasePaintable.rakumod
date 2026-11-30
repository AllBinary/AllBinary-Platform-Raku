# Generated Code Do Not Modify
# package org.allbinary.game.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
need org::allbinary::graphics::color::ColorCompositeInterface;
my $jci_ColorFillBasePaintable;

class org::allbinary::game::paint::ColorFillBasePaintable is org::allbinary::graphics::paint::Paintable does org::allbinary::graphics::color::ColorCompositeInterface {
    has $.jf_basicColor is rw = Any;
    has $.jf_colorP is rw = 0;

    submethod TWEAK() { $jci_ColorFillBasePaintable or org::allbinary::game::paint::ColorFillBasePaintable.jclinit; }

    method jclinit() {
        return if $jci_ColorFillBasePaintable;
        $jci_ColorFillBasePaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_ColorFillBasePaintable() {
        $!jf_basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE;
        self;
    }
    method jinit_ColorFillBasePaintable_1($basicColor is copy) {
        self.jinit_Paintable_0();
        self.initFields_ColorFillBasePaintable();
        self.setBasicColorP_1($basicColor);
        self;
    }
    method setBasicColorP_1($basicColor is copy) {
        $!jf_basicColor = $basicColor;
        self.setColor_1(self.getBasicColorP_0().intValue_0());
    }
    method getBasicColorP_0() {
        return $!jf_basicColor;
    }
    method getColor_0() {
        return $!jf_colorP;
    }
    method setColor_1($color is copy) {
        $!jf_colorP = $color;
    }
    method paint_1($graphics is copy) {
    }
}


JR.register('org::allbinary::game::paint::ColorFillBasePaintable', org::allbinary::game::paint::ColorFillBasePaintable);

