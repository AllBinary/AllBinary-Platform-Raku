# Generated Code Do Not Modify
# package org.allbinary.graphics.pipeline
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::pipeline::BasicGraphicsPipeline;
my $jci_GraphicsPipeline;

class org::allbinary::graphics::pipeline::GraphicsPipeline is org::allbinary::graphics::pipeline::BasicGraphicsPipeline {

    submethod TWEAK() { $jci_GraphicsPipeline or org::allbinary::graphics::pipeline::GraphicsPipeline.jclinit; }

    method jclinit() {
        return if $jci_GraphicsPipeline;
        $jci_GraphicsPipeline = True;
        org::allbinary::graphics::pipeline::BasicGraphicsPipeline.jclinit;
    }

    method initFields_GraphicsPipeline() {
        self;
    }
    method jinit_GraphicsPipeline_1($points is copy) {
        self.jinit_BasicGraphicsPipeline_1($points);
        self.initFields_GraphicsPipeline();
        self;
    }
    method rotateTheta_1($aTheta is copy) {
        my $newVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $size = self.jf_pointBasicArrayList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $secondPoint = self.jf_pointBasicArrayList.get_1($index);
            my $secondX = (((JR.d($secondPoint.getX_0()) * JR.c('java::lang::Math').cos_1($aTheta))) - ((JR.d($secondPoint.getY_0()) * JR.c('java::lang::Math').sin_1($aTheta))));
            my $secondY = (((JR.d($secondPoint.getX_0()) * JR.c('java::lang::Math').sin_1($aTheta))) + ((JR.d($secondPoint.getY_0()) * JR.c('java::lang::Math').cos_1($aTheta))));
            my $point = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2((JR.d2i($secondX)), (JR.d2i($secondY)));
            $newVector.add_1($point);
        }
        }
        self.jf_pointBasicArrayList = $newVector;
    }
}


JR.register('org::allbinary::graphics::pipeline::GraphicsPipeline', org::allbinary::graphics::pipeline::GraphicsPipeline);

