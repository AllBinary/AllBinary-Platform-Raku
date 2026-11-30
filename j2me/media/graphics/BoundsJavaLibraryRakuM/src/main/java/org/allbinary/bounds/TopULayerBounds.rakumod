# Generated Code Do Not Modify
# package org.allbinary.bounds
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::bounds::LayerBounds;
my $jci_TopULayerBounds;

class org::allbinary::bounds::TopULayerBounds is org::allbinary::bounds::LayerBounds {

    submethod TWEAK() { $jci_TopULayerBounds or org::allbinary::bounds::TopULayerBounds.jclinit; }

    method jclinit() {
        return if $jci_TopULayerBounds;
        $jci_TopULayerBounds = True;
        org::allbinary::bounds::LayerBounds.jclinit;
    }

    method initFields_TopULayerBounds() {
        self;
    }
    method jinit_TopULayerBounds_1($rectangle is copy) {
        self.jinit_LayerBounds_1($rectangle);
        self.initFields_TopULayerBounds();
        self;
    }
    method visit_1($boundsVisitorInterface is copy) {
        if (($boundsVisitorInterface.getX_0() > self.jf_rectangle.getMaxX_0())) {
            $boundsVisitorInterface.maxX_0();
        }
        if (($boundsVisitorInterface.getX_0() < self.jf_rectangle.getPoint_0().getX_0())) {
            $boundsVisitorInterface.minX_0();
        }
        if (($boundsVisitorInterface.getY_0() < self.jf_rectangle.getPoint_0().getY_0())) {
            $boundsVisitorInterface.minY_0();
        }
    }
}


JR.register('org::allbinary::bounds::TopULayerBounds', org::allbinary::bounds::TopULayerBounds);

