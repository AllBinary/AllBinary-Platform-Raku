# Generated Code Do Not Modify
# package org.allbinary.logic.control.contraints.size
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::contraints::size::TwoDimensionalConstraintInterface;
my $jci_TwoDimensionalConstraint;

class org::allbinary::logic::control::contraints::size::TwoDimensionalConstraint is java::lang::Object does org::allbinary::logic::control::contraints::size::TwoDimensionalConstraintInterface {
    has $.jf_widthSizeConstraintInterface is rw = Any;
    has $.jf_heightSizeConstraintInterface is rw = Any;

    submethod TWEAK() { $jci_TwoDimensionalConstraint or org::allbinary::logic::control::contraints::size::TwoDimensionalConstraint.jclinit; }

    method jclinit() {
        return if $jci_TwoDimensionalConstraint;
        $jci_TwoDimensionalConstraint = True;
    }

    method initFields_TwoDimensionalConstraint() {
        self;
    }
    method jinit_TwoDimensionalConstraint_1($node is copy) {
        self.jinit_Object_0();
        self.initFields_TwoDimensionalConstraint();
        self;
    }
    method getHeight_0() {
        return $!jf_heightSizeConstraintInterface;
    }
    method getWidth_0() {
        return $!jf_widthSizeConstraintInterface;
    }
    method setHeight_1($heightSizeConstraintInterface is copy) {
        $!jf_heightSizeConstraintInterface = $heightSizeConstraintInterface;
    }
    method setWidth_1($widthSizeConstraintInterface is copy) {
        $!jf_widthSizeConstraintInterface = $widthSizeConstraintInterface;
    }
}


JR.register('org::allbinary::logic::control::contraints::size::TwoDimensionalConstraint', org::allbinary::logic::control::contraints::size::TwoDimensionalConstraint);

