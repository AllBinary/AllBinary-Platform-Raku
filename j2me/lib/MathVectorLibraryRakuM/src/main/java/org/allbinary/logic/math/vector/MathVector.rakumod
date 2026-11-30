# Generated Code Do Not Modify
# package org.allbinary.logic.math.vector
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::math::vector::MathVectorInterface;
my $jci_MathVector;

class org::allbinary::logic::math::vector::MathVector is java::lang::Object does org::allbinary::logic::math::vector::MathVectorInterface {
    has $.jf_magnitudeBasicDecimal is rw = Any;
    has $.jf_direction is rw = 0;
    has $.jf_resultBasicDecimal is rw = Any;

    submethod TWEAK() { $jci_MathVector or org::allbinary::logic::math::vector::MathVector.jclinit; }

    method jclinit() {
        return if $jci_MathVector;
        $jci_MathVector = True;
    }

    method initFields_MathVector() {
        self;
    }
    method jinit_MathVector_2($magnitudeBasicDecimal is copy, $direction is copy) {
        self.jinit_Object_0();
        self.initFields_MathVector();
        $!jf_magnitudeBasicDecimal = $magnitudeBasicDecimal;
        $!jf_direction = $direction;
        self;
    }
    method getMagnitude_0() {
        return $!jf_magnitudeBasicDecimal;
    }
    method getDirection_0() {
        return $!jf_direction;
    }
    method getResult_0() {
        return $!jf_resultBasicDecimal;
    }
}


JR.register('org::allbinary::logic::math::vector::MathVector', org::allbinary::logic::math::vector::MathVector);

