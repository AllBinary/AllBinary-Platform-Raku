# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_LayerPlacementTypeFactory;
my $jsf_LayerPlacementTypeFactory__instance = Any;

class org::allbinary::game::layer::LayerPlacementTypeFactory is java::lang::Object {
    has $.jf_MAP is rw = Any;
    has $.jf_LEFT is rw = Any;
    has $.jf_DOWN is rw = Any;
    has $.jf_UP is rw = Any;
    has $.jf_RIGHT is rw = Any;

    submethod TWEAK() { $jci_LayerPlacementTypeFactory or org::allbinary::game::layer::LayerPlacementTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_LayerPlacementTypeFactory;
        $jci_LayerPlacementTypeFactory = True;
        $jsf_LayerPlacementTypeFactory__instance = JR.c('org::allbinary::game::layer::LayerPlacementTypeFactory').new.jinit_LayerPlacementTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_LayerPlacementTypeFactory or org::allbinary::game::layer::LayerPlacementTypeFactory.jclinit; $jsf_LayerPlacementTypeFactory__instance }

    method initFields_LayerPlacementTypeFactory() {
        $!jf_MAP = JR.c('org::allbinary::game::layer::LayerPlacementType').new.jinit_LayerPlacementType_1(JR.c('java::lang::Integer').jsget_MAX_VALUE);
        $!jf_LEFT = JR.c('org::allbinary::game::layer::LayerPlacementType').new.jinit_LayerPlacementType_1(JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_LEFT.getValue_0());
        $!jf_DOWN = JR.c('org::allbinary::game::layer::LayerPlacementType').new.jinit_LayerPlacementType_1(JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_DOWN.getValue_0());
        $!jf_UP = JR.c('org::allbinary::game::layer::LayerPlacementType').new.jinit_LayerPlacementType_1(JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_UP.getValue_0());
        $!jf_RIGHT = JR.c('org::allbinary::game::layer::LayerPlacementType').new.jinit_LayerPlacementType_1(JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_RIGHT.getValue_0());
        self;
    }

    method jinit_LayerPlacementTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_LayerPlacementTypeFactory();
        self;
    }
    method getInstance_0() {
        $jci_LayerPlacementTypeFactory or org::allbinary::game::layer::LayerPlacementTypeFactory.jclinit;
        return $jsf_LayerPlacementTypeFactory__instance;
    }
}


JR.register('org::allbinary::game::layer::LayerPlacementTypeFactory', org::allbinary::game::layer::LayerPlacementTypeFactory);

