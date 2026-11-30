# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
my $jci_PickedUpLayerTypeFactory;
my $jsf_PickedUpLayerTypeFactory__instance = Any;

class org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory is java::lang::Object {
    has $.jf_NONE is rw = Any;
    has $.jf_BEAM is rw = Any;
    has $.jf_MINE is rw = Any;
    has $.jf_PROJECTILE is rw = Any;
    has $.jf_ENHANCEMENT is rw = Any;
    has $.jf_MORPH is rw = Any;
    has $.jf_PART is rw = Any;
    has $.jf_HEAL is rw = Any;
    has $.jf_LIFE is rw = Any;
    has $.jf_POINTS is rw = Any;

    submethod TWEAK() { $jci_PickedUpLayerTypeFactory or org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_PickedUpLayerTypeFactory;
        $jci_PickedUpLayerTypeFactory = True;
        $jsf_PickedUpLayerTypeFactory__instance = JR.c('org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory').new.jinit_PickedUpLayerTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_PickedUpLayerTypeFactory or org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory.jclinit; $jsf_PickedUpLayerTypeFactory__instance }

    method initFields_PickedUpLayerTypeFactory() {
        $!jf_NONE = JR.c('org::allbinary::game::layer::pickup::PickedUpLayerType').new.jinit_PickedUpLayerType_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_NULL_STRING);
        $!jf_BEAM = JR.c('org::allbinary::game::layer::pickup::PickedUpLayerType').new.jinit_PickedUpLayerType_1('BEAM');
        $!jf_MINE = JR.c('org::allbinary::game::layer::pickup::PickedUpLayerType').new.jinit_PickedUpLayerType_1('MINE');
        $!jf_PROJECTILE = JR.c('org::allbinary::game::layer::pickup::PickedUpLayerType').new.jinit_PickedUpLayerType_1('PROJECTILE');
        $!jf_ENHANCEMENT = JR.c('org::allbinary::game::layer::pickup::PickedUpLayerType').new.jinit_PickedUpLayerType_1('Enhancement');
        $!jf_MORPH = JR.c('org::allbinary::game::layer::pickup::PickedUpLayerType').new.jinit_PickedUpLayerType_1('Morph');
        $!jf_PART = JR.c('org::allbinary::game::layer::pickup::PickedUpLayerType').new.jinit_PickedUpLayerType_1('Part');
        $!jf_HEAL = JR.c('org::allbinary::game::layer::pickup::PickedUpLayerType').new.jinit_PickedUpLayerType_1('Heal');
        $!jf_LIFE = JR.c('org::allbinary::game::layer::pickup::PickedUpLayerType').new.jinit_PickedUpLayerType_1('Life');
        $!jf_POINTS = JR.c('org::allbinary::game::layer::pickup::PickedUpLayerType').new.jinit_PickedUpLayerType_1('Points');
        self;
    }

    method jinit_PickedUpLayerTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_PickedUpLayerTypeFactory();
        self;
    }
    method getInstance_0() {
        $jci_PickedUpLayerTypeFactory or org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory.jclinit;
        return $jsf_PickedUpLayerTypeFactory__instance;
    }
}


JR.register('org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory', org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory);

