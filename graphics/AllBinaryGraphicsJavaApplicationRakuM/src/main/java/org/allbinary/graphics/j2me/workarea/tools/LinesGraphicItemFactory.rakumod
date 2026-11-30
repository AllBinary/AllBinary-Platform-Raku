# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::j2me::workarea::tools::GraphicsItemInterfaceFactoryInterface;
my $jci_LinesGraphicItemFactory;

class org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItemFactory is java::lang::Object does org::allbinary::graphics::j2me::workarea::tools::GraphicsItemInterfaceFactoryInterface {

    submethod TWEAK() { $jci_LinesGraphicItemFactory or org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItemFactory.jclinit; }

    method jclinit() {
        return if $jci_LinesGraphicItemFactory;
        $jci_LinesGraphicItemFactory = True;
    }

    method initFields_LinesGraphicItemFactory() {
        self;
    }

    method jinit_LinesGraphicItemFactory_0() {
        self.jinit_Object_0();
        self.initFields_LinesGraphicItemFactory();
        self;
    }
    method getInstance_1($canvasJPanel is copy) {
        return JR.c('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem').new.jinit_LinesGraphicItem_0();
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItemFactory', org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItemFactory);

