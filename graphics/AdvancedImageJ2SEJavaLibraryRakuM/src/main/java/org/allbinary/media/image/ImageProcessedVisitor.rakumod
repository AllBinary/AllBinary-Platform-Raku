# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::image::ImageProcessorInputCompositeInterface;
my $jci_ImageProcessedVisitor;

role org::allbinary::media::image::ImageProcessedVisitor does org::allbinary::media::image::ImageProcessorInputCompositeInterface {
}

class org::allbinary::media::image::ImageProcessedVisitor_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ImageProcessedVisitor;
        $jci_ImageProcessedVisitor = True;
    }
    
}


JR.register('org::allbinary::media::image::ImageProcessedVisitor', org::allbinary::media::image::ImageProcessedVisitor);
JR.register('org::allbinary::media::image::ImageProcessedVisitor_jstatics', org::allbinary::media::image::ImageProcessedVisitor_jstatics);
#jdeclare: visit_3

