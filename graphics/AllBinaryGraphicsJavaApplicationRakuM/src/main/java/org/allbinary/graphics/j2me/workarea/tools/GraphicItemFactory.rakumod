# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
use v6.d;
need JR;
need java::lang::Object;
my $jci_GraphicItemFactory;
my $jsf_GraphicItemFactory__instance = Any;

class org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory is java::lang::Object {
    has $.jf_graphicItems is rw = Any;
    has $.jf_DEFAULT is rw = Any;

    submethod TWEAK() { $jci_GraphicItemFactory or org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory.jclinit; }

    method jclinit() {
        return if $jci_GraphicItemFactory;
        $jci_GraphicItemFactory = True;
        $jsf_GraphicItemFactory__instance = JR.c('org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory').new.jinit_GraphicItemFactory_0();
    }
    method jsget_instance() is rw { $jci_GraphicItemFactory or org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory.jclinit; $jsf_GraphicItemFactory__instance }

    method initFields_GraphicItemFactory() {
        $!jf_DEFAULT = JR.c('org::allbinary::graphics::j2me::workarea::tools::SelectionToolFactory').new.jinit_SelectionToolFactory_0();
        self;
    }
    method getInstance_0() {
        $jci_GraphicItemFactory or org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory.jclinit;
        return $jsf_GraphicItemFactory__instance;
    }
    method jinit_GraphicItemFactory_0() {
        self.jinit_Object_0();
        self.initFields_GraphicItemFactory();
        $!jf_graphicItems = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $!jf_graphicItems.put_2(JR.c('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem').getStaticName_0(), JR.c('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItemFactory').new.jinit_LinesGraphicItemFactory_0());
        self;
    }
    multi method getInstance_1($itemName is copy where { !.defined || $_ ~~ Str }) {
        my $graphicsItemInterfaceFactoryInterface = $!jf_graphicItems.get_1($itemName);
        if ((!($graphicsItemInterfaceFactoryInterface).defined)) {
            $graphicsItemInterfaceFactoryInterface = $!jf_DEFAULT;
        }
        return $graphicsItemInterfaceFactoryInterface;
    }
    multi method getInstance_1($graphicItemNodeList is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::util::BasicArrayList')) }) {
        my $numberOfItems = $graphicItemNodeList.size_0();
        my $graphicItemHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        if (JR.c('org::allbinary::log::LOGGING').contains_1(JR.c('org::allbinary::log::LOGGING').jsget_MENUEVENT)) {
        }
        {
            my $index = 0;
            loop (; ($index < $numberOfItems); JR.inc('INT', $index, 1)) {
            my $graphicItem = JR.c('org::allbinary::graphics::j2me::workarea::tools::GraphicItemBuilder').getInstance_1($graphicItemNodeList.get_1($index));
            $graphicItemHashMap.put_2($graphicItem.getTreeNode_0(), $graphicItem);
        }
        }
        return $graphicItemHashMap;
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory', org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory);

