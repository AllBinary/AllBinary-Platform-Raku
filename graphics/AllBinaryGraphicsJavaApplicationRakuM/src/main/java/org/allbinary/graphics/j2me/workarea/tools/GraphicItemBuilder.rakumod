# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
use v6.d;
need JR;
need java::lang::Object;
my $jci_GraphicItemBuilder;

class org::allbinary::graphics::j2me::workarea::tools::GraphicItemBuilder is java::lang::Object {

    submethod TWEAK() { $jci_GraphicItemBuilder or org::allbinary::graphics::j2me::workarea::tools::GraphicItemBuilder.jclinit; }

    method jclinit() {
        return if $jci_GraphicItemBuilder;
        $jci_GraphicItemBuilder = True;
    }

    method initFields_GraphicItemBuilder() {
        self;
    }
    method jinit_GraphicItemBuilder_0() {
        self.jinit_Object_0();
        self.initFields_GraphicItemBuilder();
        self;
    }
    method getInstance_1($node is copy) {
        $jci_GraphicItemBuilder or org::allbinary::graphics::j2me::workarea::tools::GraphicItemBuilder.jclinit;
        my $graphicItemName = $node.getNodeName_0();
        if (($graphicItemName.compareTo_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil').getInstance_0().jf_LINES) == 0)) {
            return JR.c('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem').new.jinit_LinesGraphicItem_1($node);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Graphic Item Does Not Exist: ') ~ JR.s($graphicItemName))));
        }
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::tools::GraphicItemBuilder', org::allbinary::graphics::j2me::workarea::tools::GraphicItemBuilder);

