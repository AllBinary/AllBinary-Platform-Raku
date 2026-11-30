# Generated Code Do Not Modify
# package org.allbinary.logic.control.contraints.size
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::contraints::MinMaxIntConstraintInterface;
my $jci_SizeConstraintInterface;

role org::allbinary::logic::control::contraints::size::SizeConstraintInterface does org::allbinary::logic::control::contraints::MinMaxIntConstraintInterface {
}

class org::allbinary::logic::control::contraints::size::SizeConstraintInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_SizeConstraintInterface;
        $jci_SizeConstraintInterface = True;
    }
}


JR.register('org::allbinary::logic::control::contraints::size::SizeConstraintInterface', org::allbinary::logic::control::contraints::size::SizeConstraintInterface);
JR.register('org::allbinary::logic::control::contraints::size::SizeConstraintInterface_jstatics', org::allbinary::logic::control::contraints::size::SizeConstraintInterface_jstatics);

