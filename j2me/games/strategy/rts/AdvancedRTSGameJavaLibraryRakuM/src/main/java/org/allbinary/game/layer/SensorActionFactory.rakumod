# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_SensorActionFactory;
my $jsf_SensorActionFactory__instance = Any;

class org::allbinary::game::layer::SensorActionFactory is java::lang::Object {
    has $.jf_ATTACK is rw = Any;
    has $.jf_EVADE is rw = Any;

    submethod TWEAK() { $jci_SensorActionFactory or org::allbinary::game::layer::SensorActionFactory.jclinit; }

    method jclinit() {
        return if $jci_SensorActionFactory;
        $jci_SensorActionFactory = True;
        $jsf_SensorActionFactory__instance = JR.c('org::allbinary::game::layer::SensorActionFactory').new.jinit_SensorActionFactory_0();
    }
    method jsget_instance() is rw { $jci_SensorActionFactory or org::allbinary::game::layer::SensorActionFactory.jclinit; $jsf_SensorActionFactory__instance }

    method initFields_SensorActionFactory() {
        $!jf_ATTACK = JR.c('org::allbinary::game::layer::SensorAction').new.jinit_SensorAction_1('Attack');
        $!jf_EVADE = JR.c('org::allbinary::game::layer::SensorAction').new.jinit_SensorAction_1('Evade');
        self;
    }
    method getInstance_0() {
        $jci_SensorActionFactory or org::allbinary::game::layer::SensorActionFactory.jclinit;
        return $jsf_SensorActionFactory__instance;
    }
    method jinit_SensorActionFactory_0() {
        self.jinit_Object_0();
        self.initFields_SensorActionFactory();
        self;
    }
}


JR.register('org::allbinary::game::layer::SensorActionFactory', org::allbinary::game::layer::SensorActionFactory);

