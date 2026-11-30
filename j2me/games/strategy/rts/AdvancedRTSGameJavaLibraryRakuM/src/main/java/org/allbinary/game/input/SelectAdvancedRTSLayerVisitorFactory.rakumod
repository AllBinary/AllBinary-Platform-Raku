# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::SelectRTSLayerVisitorFactoryInterface;
my $jci_SelectAdvancedRTSLayerVisitorFactory;
my $jsf_SelectAdvancedRTSLayerVisitorFactory__instance = Any;

class org::allbinary::game::input::SelectAdvancedRTSLayerVisitorFactory is java::lang::Object does org::allbinary::game::input::SelectRTSLayerVisitorFactoryInterface {

    submethod TWEAK() { $jci_SelectAdvancedRTSLayerVisitorFactory or org::allbinary::game::input::SelectAdvancedRTSLayerVisitorFactory.jclinit; }

    method jclinit() {
        return if $jci_SelectAdvancedRTSLayerVisitorFactory;
        $jci_SelectAdvancedRTSLayerVisitorFactory = True;
        $jsf_SelectAdvancedRTSLayerVisitorFactory__instance = JR.c('org::allbinary::game::input::SelectAdvancedRTSLayerVisitorFactory').new.jinit_SelectAdvancedRTSLayerVisitorFactory_0();
    }
    method jsget_instance() is rw { $jci_SelectAdvancedRTSLayerVisitorFactory or org::allbinary::game::input::SelectAdvancedRTSLayerVisitorFactory.jclinit; $jsf_SelectAdvancedRTSLayerVisitorFactory__instance }

    method initFields_SelectAdvancedRTSLayerVisitorFactory() {
        self;
    }
    method getInstance_0() {
        $jci_SelectAdvancedRTSLayerVisitorFactory or org::allbinary::game::input::SelectAdvancedRTSLayerVisitorFactory.jclinit;
        return $jsf_SelectAdvancedRTSLayerVisitorFactory__instance;
    }
    method jinit_SelectAdvancedRTSLayerVisitorFactory_0() {
        self.jinit_Object_0();
        self.initFields_SelectAdvancedRTSLayerVisitorFactory();
        self;
    }
    method create_1($selectedRTSLayersPlayerGameInput is copy) {
        return JR.c('org::allbinary::game::input::SelectAdvancedRTSLayerVisitor').new.jinit_SelectAdvancedRTSLayerVisitor_1($selectedRTSLayersPlayerGameInput);
    }
}


JR.register('org::allbinary::game::input::SelectAdvancedRTSLayerVisitorFactory', org::allbinary::game::input::SelectAdvancedRTSLayerVisitorFactory);

