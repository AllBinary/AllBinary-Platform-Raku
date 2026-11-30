# Generated Code Do Not Modify
# package org.allbinary.graphics.pipeline
use v6.d;
need JR;
need java::lang::Object;
my $jci_RandomTranslation;

class org::allbinary::graphics::pipeline::RandomTranslation is java::lang::Object {

    submethod TWEAK() { $jci_RandomTranslation or org::allbinary::graphics::pipeline::RandomTranslation.jclinit; }

    method jclinit() {
        return if $jci_RandomTranslation;
        $jci_RandomTranslation = True;
    }

    method initFields_RandomTranslation() {
        self;
    }

    method jinit_RandomTranslation_0() {
        self.jinit_Object_0();
        self.initFields_RandomTranslation();
        self;
    }
    method getInstance_2($vector is copy, $howMuch is copy) {
        $jci_RandomTranslation or org::allbinary::graphics::pipeline::RandomTranslation.jclinit;
        my $myRandomFactory = JR.c('org::allbinary::game::rand::MyRandomFactory').getInstance_0();
        my $x = JR.i32(-$myRandomFactory.getNextInt_1($howMuch));
        my $y = $myRandomFactory.getNextInt_1($howMuch);
        my $graphicsPipe = JR.c('org::allbinary::graphics::pipeline::BasicGraphicsPipeline').new.jinit_BasicGraphicsPipeline_1($vector);
        $graphicsPipe.createMatrix_0();
        $graphicsPipe.translate_2($x, $y);
        return $graphicsPipe.getMatrix_0();
    }
}


JR.register('org::allbinary::graphics::pipeline::RandomTranslation', org::allbinary::graphics::pipeline::RandomTranslation);

