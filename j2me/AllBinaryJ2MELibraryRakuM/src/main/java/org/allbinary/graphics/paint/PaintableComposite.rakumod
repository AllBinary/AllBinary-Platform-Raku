# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_PaintableComposite;

class org::allbinary::graphics::paint::PaintableComposite is org::allbinary::graphics::paint::Paintable {
    has $.jf_paintableArray is rw = Any;

    submethod TWEAK() { $jci_PaintableComposite or org::allbinary::graphics::paint::PaintableComposite.jclinit; }

    method jclinit() {
        return if $jci_PaintableComposite;
        $jci_PaintableComposite = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_PaintableComposite() {
        self;
    }
    method jinit_PaintableComposite_1($paintableArray is copy) {
        self.jinit_Paintable_0();
        self.initFields_PaintableComposite();
        $!jf_paintableArray = $paintableArray;
        self;
    }
    method paint_1($graphics is copy) {
        {
            my $index = JR.i32($!jf_paintableArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $!jf_paintableArray[$index].paint_1($graphics);
        }
        }
    }
    method paintThreed_1($graphics is copy) {
        {
            my $index = JR.i32($!jf_paintableArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $!jf_paintableArray[$index].paintThreed_1($graphics);
        }
        }
    }
}


JR.register('org::allbinary::graphics::paint::PaintableComposite', org::allbinary::graphics::paint::PaintableComposite);

