# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_PaintableLayerComposite;

class org::allbinary::game::layer::PaintableLayerComposite is org::allbinary::graphics::paint::Paintable {
    has $.jf_paintableArray is rw = Any;

    submethod TWEAK() { $jci_PaintableLayerComposite or org::allbinary::game::layer::PaintableLayerComposite.jclinit; }

    method jclinit() {
        return if $jci_PaintableLayerComposite;
        $jci_PaintableLayerComposite = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_PaintableLayerComposite() {
        self;
    }
    method jinit_PaintableLayerComposite_1($paintableArray is copy) {
        self.jinit_Paintable_0();
        self.initFields_PaintableLayerComposite();
        $!jf_paintableArray = $paintableArray;
        self;
    }
    method paint_1($graphics is copy) {
        {
            my $index = $!jf_paintableArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_paintableArray[$index].paint_1($graphics);
        }
        }
    }
    method paintThreed_1($graphics is copy) {
        my $paintableInterface = Any;
        {
            my $index = $!jf_paintableArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $paintableInterface = $!jf_paintableArray[$index];
            $paintableInterface.paintThreed_1($graphics);
        }
        }
    }
}


JR.register('org::allbinary::game::layer::PaintableLayerComposite', org::allbinary::game::layer::PaintableLayerComposite);

