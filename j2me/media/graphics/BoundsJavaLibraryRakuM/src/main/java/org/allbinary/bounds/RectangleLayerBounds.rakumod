# Generated Code Do Not Modify
# package org.allbinary.bounds
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::bounds::LayerBounds;
my $jci_RectangleLayerBounds;

class org::allbinary::bounds::RectangleLayerBounds is org::allbinary::bounds::LayerBounds {

    submethod TWEAK() { $jci_RectangleLayerBounds or org::allbinary::bounds::RectangleLayerBounds.jclinit; }

    method jclinit() {
        return if $jci_RectangleLayerBounds;
        $jci_RectangleLayerBounds = True;
        org::allbinary::bounds::LayerBounds.jclinit;
    }

    method initFields_RectangleLayerBounds() {
        self;
    }
    method jinit_RectangleLayerBounds_1($rectangle is copy) {
        self.jinit_LayerBounds_1($rectangle);
        self.initFields_RectangleLayerBounds();
        self;
    }
    method visit_1($boundsVisitorInterface is copy) {
        if (($boundsVisitorInterface.getX_0() > self.jf_rectangle.getMaxX_0())) {
            $boundsVisitorInterface.maxX_0();
        }
        if (($boundsVisitorInterface.getY_0() > self.jf_rectangle.getMaxY_0())) {
            $boundsVisitorInterface.maxY_0();
        }
        if (($boundsVisitorInterface.getX_0() < self.jf_rectangle.getPoint_0().getX_0())) {
            $boundsVisitorInterface.minX_0();
        }
        if (($boundsVisitorInterface.getY_0() < self.jf_rectangle.getPoint_0().getY_0())) {
            $boundsVisitorInterface.minY_0();
        }
    }
}


JR.register('org::allbinary::bounds::RectangleLayerBounds', org::allbinary::bounds::RectangleLayerBounds);

