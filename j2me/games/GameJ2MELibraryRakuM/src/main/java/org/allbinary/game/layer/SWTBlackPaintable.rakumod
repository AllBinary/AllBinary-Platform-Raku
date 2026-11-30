# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_SWTBlackPaintable;

class org::allbinary::game::layer::SWTBlackPaintable is org::allbinary::graphics::paint::Paintable {
    has $.jf_basicSetColorUtil is rw = Any;
    has $.jf_BLACK is rw = Any;

    submethod TWEAK() { $jci_SWTBlackPaintable or org::allbinary::game::layer::SWTBlackPaintable.jclinit; }

    method jclinit() {
        return if $jci_SWTBlackPaintable;
        $jci_SWTBlackPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_SWTBlackPaintable() {
        $!jf_basicSetColorUtil = JR.c('org::allbinary::graphics::color::BasicColorSetUtil').getInstance_0();
        $!jf_BLACK = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK;
        self;
    }

    method jinit_SWTBlackPaintable_0() {
        self.jinit_Paintable_0();
        self.initFields_SWTBlackPaintable();
        self;
    }
    method paint_1($graphics is copy) {
        $!jf_basicSetColorUtil.setBasicColorP_2($graphics, $!jf_BLACK);
    }
}


JR.register('org::allbinary::game::layer::SWTBlackPaintable', org::allbinary::game::layer::SWTBlackPaintable);

