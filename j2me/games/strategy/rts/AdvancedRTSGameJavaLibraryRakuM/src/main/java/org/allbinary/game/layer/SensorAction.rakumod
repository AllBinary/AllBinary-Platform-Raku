# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_SensorAction;

class org::allbinary::game::layer::SensorAction is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_SensorAction or org::allbinary::game::layer::SensorAction.jclinit; }

    method jclinit() {
        return if $jci_SensorAction;
        $jci_SensorAction = True;
    }

    method initFields_SensorAction() {
        self;
    }
    method jinit_SensorAction_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_SensorAction();
        $!jf_name = $name;
        self;
    }
}


JR.register('org::allbinary::game::layer::SensorAction', org::allbinary::game::layer::SensorAction);

