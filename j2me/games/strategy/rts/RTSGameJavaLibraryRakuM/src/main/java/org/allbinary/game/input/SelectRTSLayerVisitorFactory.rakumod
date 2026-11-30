# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::SelectRTSLayerVisitorFactoryInterface;
my $jci_SelectRTSLayerVisitorFactory;
my $jsf_SelectRTSLayerVisitorFactory__instance = Any;

class org::allbinary::game::input::SelectRTSLayerVisitorFactory is java::lang::Object does org::allbinary::game::input::SelectRTSLayerVisitorFactoryInterface {

    submethod TWEAK() { $jci_SelectRTSLayerVisitorFactory or org::allbinary::game::input::SelectRTSLayerVisitorFactory.jclinit; }

    method jclinit() {
        return if $jci_SelectRTSLayerVisitorFactory;
        $jci_SelectRTSLayerVisitorFactory = True;
        $jsf_SelectRTSLayerVisitorFactory__instance = JR.c('org::allbinary::game::input::SelectRTSLayerVisitorFactory').new.jinit_SelectRTSLayerVisitorFactory_0();
    }
    method jsget_instance() is rw { $jci_SelectRTSLayerVisitorFactory or org::allbinary::game::input::SelectRTSLayerVisitorFactory.jclinit; $jsf_SelectRTSLayerVisitorFactory__instance }

    method initFields_SelectRTSLayerVisitorFactory() {
        self;
    }
    method getInstance_0() {
        $jci_SelectRTSLayerVisitorFactory or org::allbinary::game::input::SelectRTSLayerVisitorFactory.jclinit;
        return $jsf_SelectRTSLayerVisitorFactory__instance;
    }
    method jinit_SelectRTSLayerVisitorFactory_0() {
        self.jinit_Object_0();
        self.initFields_SelectRTSLayerVisitorFactory();
        self;
    }
    method create_1($selectedRTSLayersPlayerGameInput is copy) {
        return JR.c('org::allbinary::game::input::SelectRTSLayerVisitor').new.jinit_SelectRTSLayerVisitor_0();
    }
}


JR.register('org::allbinary::game::input::SelectRTSLayerVisitorFactory', org::allbinary::game::input::SelectRTSLayerVisitorFactory);

