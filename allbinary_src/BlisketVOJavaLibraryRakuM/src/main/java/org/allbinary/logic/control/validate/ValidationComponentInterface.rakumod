# Generated Code Do Not Modify
# package org.allbinary.logic.control.validate
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::TransformInterface;
need org::allbinary::logic::control::validate::ValidationInterface;
my $jci_ValidationComponentInterface;

role org::allbinary::logic::control::validate::ValidationComponentInterface does org::allbinary::logic::visual::transform::TransformInterface does org::allbinary::logic::control::validate::ValidationInterface {
}

class org::allbinary::logic::control::validate::ValidationComponentInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ValidationComponentInterface;
        $jci_ValidationComponentInterface = True;
    }
}


JR.register('org::allbinary::logic::control::validate::ValidationComponentInterface', org::allbinary::logic::control::validate::ValidationComponentInterface);
JR.register('org::allbinary::logic::control::validate::ValidationComponentInterface_jstatics', org::allbinary::logic::control::validate::ValidationComponentInterface_jstatics);

