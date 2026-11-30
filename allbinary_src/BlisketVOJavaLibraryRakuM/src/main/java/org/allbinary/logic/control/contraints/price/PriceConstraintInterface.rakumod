# Generated Code Do Not Modify
# package org.allbinary.logic.control.contraints.price
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::contraints::MinMaxDoubleConstraintInterface;
my $jci_PriceConstraintInterface;

role org::allbinary::logic::control::contraints::price::PriceConstraintInterface does org::allbinary::logic::control::contraints::MinMaxDoubleConstraintInterface {
}

class org::allbinary::logic::control::contraints::price::PriceConstraintInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PriceConstraintInterface;
        $jci_PriceConstraintInterface = True;
    }
}


JR.register('org::allbinary::logic::control::contraints::price::PriceConstraintInterface', org::allbinary::logic::control::contraints::price::PriceConstraintInterface);
JR.register('org::allbinary::logic::control::contraints::price::PriceConstraintInterface_jstatics', org::allbinary::logic::control::contraints::price::PriceConstraintInterface_jstatics);

