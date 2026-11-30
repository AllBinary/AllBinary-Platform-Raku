# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::j2me::workarea::tools::GraphicsItemInterfaceFactoryInterface;
my $jci_SelectionToolFactory;

class org::allbinary::graphics::j2me::workarea::tools::SelectionToolFactory is java::lang::Object does org::allbinary::graphics::j2me::workarea::tools::GraphicsItemInterfaceFactoryInterface {

    submethod TWEAK() { $jci_SelectionToolFactory or org::allbinary::graphics::j2me::workarea::tools::SelectionToolFactory.jclinit; }

    method jclinit() {
        return if $jci_SelectionToolFactory;
        $jci_SelectionToolFactory = True;
    }

    method initFields_SelectionToolFactory() {
        self;
    }

    method jinit_SelectionToolFactory_0() {
        self.jinit_Object_0();
        self.initFields_SelectionToolFactory();
        self;
    }
    method getInstance_1($canvasJPanel is copy) {
        return JR.c('org::allbinary::graphics::j2me::workarea::tools::SelectionTool').new.jinit_SelectionTool_1($canvasJPanel);
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::tools::SelectionToolFactory', org::allbinary::graphics::j2me::workarea::tools::SelectionToolFactory);

