# Generated Code Do Not Modify
# package org.allbinary.logic.math.vector
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::math::vector::MathVector;
my $jci_XAxisMathVector;

class org::allbinary::logic::math::vector::XAxisMathVector is org::allbinary::logic::math::vector::MathVector {

    submethod TWEAK() { $jci_XAxisMathVector or org::allbinary::logic::math::vector::XAxisMathVector.jclinit; }

    method jclinit() {
        return if $jci_XAxisMathVector;
        $jci_XAxisMathVector = True;
        org::allbinary::logic::math::vector::MathVector.jclinit;
    }

    method initFields_XAxisMathVector() {
        self;
    }
    method jinit_XAxisMathVector_2($magnitudeBasicDecimal is copy, $direction is copy) {
        self.jinit_MathVector_2($magnitudeBasicDecimal, $direction);
        self.initFields_XAxisMathVector();
        self.calculate_0();
        self;
    }
    method calculate_0() {
        my $result = JR.c('org::allbinary::logic::math::vector::YAxisMathVectorUtil').calculate_2(self.getMagnitude_0().getUnscaled_0(), self.getDirection_0());
        self.jf_resultBasicDecimal = JR.c('org::allbinary::logic::math::BasicDecimal').new.jinit_BasicDecimal_1($result);
    }
}


JR.register('org::allbinary::logic::math::vector::XAxisMathVector', org::allbinary::logic::math::vector::XAxisMathVector);

