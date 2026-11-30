# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_LayerPlacer;

class org::allbinary::game::layer::LayerPlacer is java::lang::Object {
    has $.jf_enumerationUtil is rw = Any;
    has $.jf_layerInterfaceVisitor is rw = Any;
    has $.jf_dimension is rw = Any;

    submethod TWEAK() { $jci_LayerPlacer or org::allbinary::game::layer::LayerPlacer.jclinit; }

    method jclinit() {
        return if $jci_LayerPlacer;
        $jci_LayerPlacer = True;
    }

    method initFields_LayerPlacer() {
        $!jf_enumerationUtil = JR.c('org::allbinary::util::EnumerationUtil').getInstance_0();
        self;
    }
    method jinit_LayerPlacer_2($layerInterfaceVisitor is copy, $dimension is copy) {
        self.jinit_Object_0();
        self.initFields_LayerPlacer();
        $!jf_layerInterfaceVisitor = $layerInterfaceVisitor;
        $!jf_dimension = $dimension;
        self;
    }
    method processList_1($list is copy) {
        my $size = $list.size_0();
        my $layerPlacementInterface = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $layerPlacementInterface = $list.jf_objectArray[$index];
            self.process_1($layerPlacementInterface);
        }
        }
    }
    method process_1($layerPlacementInterface is copy) {
        my $relativePoint = self.getPoint_1($layerPlacementInterface);
        my $layerInterfaceFactory = JR.c('org::allbinary::layer::LayerInterfaceFactory').getInstance_0();
        my $hashtable = $layerPlacementInterface.getInstance_0();
        my $enumeration = $hashtable.keys_0();
        my $point = Any;
        my $layerHashtable = Any;
        my $x = 0;
        my $y = 0;
        my $z = 0;
        my $layerInterface = Any;
        while ($!jf_enumerationUtil.hasMoreElements_1($enumeration)) {
            $point = $!jf_enumerationUtil.nextElement_1($enumeration);
            $layerHashtable = $hashtable.get_1($point);
            $x = JR.i32($point.getX_0() + $relativePoint.getX_0());
            $y = JR.i32($point.getY_0() + $relativePoint.getY_0());
            $z = JR.i32($point.getZ_0() + $relativePoint.getZ_0());
            $layerInterface = $layerInterfaceFactory.getNexInstance_4($layerHashtable, $x, $y, $z);
            $!jf_layerInterfaceVisitor.visit_1($layerInterface);
        }
    }
    method getPoint_1($layerPlacementInterface is copy) {
        my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
        my $layerPlacementType = $layerPlacementInterface.getLayerType_0();
        if ((JR.same($layerPlacementType, JR.c('org::allbinary::game::layer::LayerPlacementTypeFactory').getInstance_0().jf_MAP))) {
            my $width = $layerPlacementInterface.getWidth_0();
            my $height = $layerPlacementInterface.getHeight_0();
            my $x = (JR.idiv((JR.i32($!jf_dimension.getX_0() - $width)), 2));
            my $y = (JR.idiv((JR.i32($!jf_dimension.getY_0() - $height)), 2));
            return $pointFactory.createXY_2($x, $y);
        } elsif ((JR.same($layerPlacementType, JR.c('org::allbinary::game::layer::LayerPlacementTypeFactory').getInstance_0().jf_UP))) {
            my $width = $layerPlacementInterface.getWidth_0();
            my $height = $layerPlacementInterface.getHeight_0();
            my $x = (JR.idiv((JR.i32($!jf_dimension.getX_0() - $width)), 2));
            my $y = JR.i32(-$height);
            return $pointFactory.createXY_2($x, $y);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('PlacementType Not Recognized'));
        }
    }
}


JR.register('org::allbinary::game::layer::LayerPlacer', org::allbinary::game::layer::LayerPlacer);

