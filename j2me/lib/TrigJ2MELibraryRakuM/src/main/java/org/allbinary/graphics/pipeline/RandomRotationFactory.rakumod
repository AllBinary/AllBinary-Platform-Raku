# Generated Code Do Not Modify
# package org.allbinary.graphics.pipeline
use v6.d;
need JR;
need java::lang::Object;
my $jci_RandomRotationFactory;
my $jsf_RandomRotationFactory__instance = Any;

class org::allbinary::graphics::pipeline::RandomRotationFactory is java::lang::Object {
    has $.jf_myRandomFactory is rw = Any;
    has $.jf_angleFactory is rw = Any;

    submethod TWEAK() { $jci_RandomRotationFactory or org::allbinary::graphics::pipeline::RandomRotationFactory.jclinit; }

    method jclinit() {
        return if $jci_RandomRotationFactory;
        $jci_RandomRotationFactory = True;
        $jsf_RandomRotationFactory__instance = JR.c('org::allbinary::graphics::pipeline::RandomRotationFactory').new.jinit_RandomRotationFactory_0();
    }
    method jsget_instance() is rw { $jci_RandomRotationFactory or org::allbinary::graphics::pipeline::RandomRotationFactory.jclinit; $jsf_RandomRotationFactory__instance }

    method initFields_RandomRotationFactory() {
        $!jf_myRandomFactory = JR.c('org::allbinary::game::rand::MyRandomFactory').getInstance_0();
        $!jf_angleFactory = JR.c('org::allbinary::math::AngleFactory').getInstance_0();
        self;
    }

    method jinit_RandomRotationFactory_0() {
        self.jinit_Object_0();
        self.initFields_RandomRotationFactory();
        self;
    }
    method getInstance_0() {
        $jci_RandomRotationFactory or org::allbinary::graphics::pipeline::RandomRotationFactory.jclinit;
        return $jsf_RandomRotationFactory__instance;
    }
    method getInstanceList_2($vector is copy, $howMuch is copy) {
        my $graphicsPipe = JR.c('org::allbinary::graphics::pipeline::BasicGraphicsPipeline').new.jinit_BasicGraphicsPipeline_1($vector);
        $graphicsPipe.createMatrix_0();
        $graphicsPipe.rotateToAngle_1($!jf_angleFactory.getAt_1(self.getNextRandomAngle_1($howMuch)));
        return $graphicsPipe.getMatrix_0();
    }
    method getNextRandomAngle_1($howMuch is copy) {
        return $!jf_myRandomFactory.getNextInt_1(JR.i32($howMuch * 10));
    }
}


JR.register('org::allbinary::graphics::pipeline::RandomRotationFactory', org::allbinary::graphics::pipeline::RandomRotationFactory);

