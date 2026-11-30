# Generated Code Do Not Modify
# package org.allbinary.game.health
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::health::HealthBarAnimation;
my $jci_HealthBarThreedAnimation;

class org::allbinary::game::health::HealthBarThreedAnimation is org::allbinary::game::health::HealthBarAnimation {
    has $.jf_rectangle is rw = Any;
    has $.jf_basicColorFactory is rw = Any;
    has $.jf_object3dProcessor is rw = Any;

    submethod TWEAK() { $jci_HealthBarThreedAnimation or org::allbinary::game::health::HealthBarThreedAnimation.jclinit; }

    method jclinit() {
        return if $jci_HealthBarThreedAnimation;
        $jci_HealthBarThreedAnimation = True;
        org::allbinary::game::health::HealthBarAnimation.jclinit;
    }

    method initFields_HealthBarThreedAnimation() {
        $!jf_basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        $!jf_object3dProcessor = JR.c('org::allbinary::graphics::threed::min3d::renderer::Object3dProcessorUtil').getInstance_0().getInstanceObject3dProcessor_0();
        self;
    }
    method jinit_HealthBarThreedAnimation_2($layerInterface is copy, $location is copy) {
        self.jinit_HealthBarAnimation_2($layerInterface, $location);
        self.initFields_HealthBarThreedAnimation();
        self.jf_basicColor = $!jf_basicColorFactory.jf_GREEN;
        self.jf_colorP = self.jf_basicColor.intValue_0();
        $!jf_rectangle = JR.c('min3d::objectPrimitives::Rectangle').new.jinit_Rectangle_5(0, 0, 1, 1, self.jf_basicColor);
        $!jf_rectangle.setDoubleSidedEnabled_1(True);
        $!jf_rectangle.setNormalsEnabled_1(False);
        $!jf_rectangle.setTexturesEnabled_1(False);
        self;
    }
    method updateColor_0() {
        my $colorBufferList = $!jf_rectangle.getVertices_0().getColor4BufferList_0();
        my $size = $colorBufferList.size_0();
        {
            my $index = $size;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $colorBufferList.set_2($index, self.jf_basicColor);
        }
        }
    }
    method updateSize_0() {
        my $number3dBufferList = $!jf_rectangle.getVertices_0().getPointsOnFacesNumber3dBufferList_0();
        my $width = self.jf_x2;
        my $height = JR.arith('MULTIPLY', self.jf_thickness, 2);
        my $segsH = 1;
        my $segsW = 1;
        my $row = 0;
        my $col = 0;
        my $w = JR.f32(JR.idiv($width, $segsW));
        my $h = JR.f32(JR.idiv($height, $segsH));
        my $width5 = JR.f32(JR.ddiv(JR.f32($width), JR.f32(2.0e0)));
        my $height5 = JR.f32(JR.ddiv(JR.f32($height), JR.f32(2.0e0)));
        my $index = 0;
        {
            $row = 0;
            loop (; ($row <= $segsH); JR.inc('INT', $row, 1)) {
            {
                $col = 0;
                loop (; ($col <= $segsW); JR.inc('INT', $col, 1)) {
                $number3dBufferList.set_4(JR.postInc('INT', $index, 1), JR.f32(JR.f32(JR.f32($col) * $w) - $width5), JR.f32(JR.f32(JR.f32($row) * $h) - $height5), JR.f32(0.0e0));
            }
            }
        }
        }
    }
    method onHealthChange_1($newX2 is copy) {
        self.org::allbinary::game::health::HealthBarAnimation::onHealthChange_1($newX2);
        self.updateColor_0();
        self.updateSize_0();
    }
    method paintThreedXYZ_4($graphics is copy, $x is copy, $y is copy, $z is copy) {
        my $openGLESGraphics = $graphics;
        my $gl = $openGLESGraphics.getGl10_0();
        my $viewPosition = self.jf_allbinaryLayer.getViewPosition_0();
        my $positionNumber3d = $!jf_rectangle.getPosition_0();
        $positionNumber3d.jf_x = (-(JR.f32($viewPosition.getX_0())));
        $positionNumber3d.jf_z = (-(JR.f32($viewPosition.getY_0())));
        $positionNumber3d.jf_y = JR.f32(JR.i32($viewPosition.getZ_0() + self.jf_allbinaryLayer.getHeight_0()));
        $!jf_object3dProcessor.drawObject_2($gl, $!jf_rectangle);
    }
}


JR.register('org::allbinary::game::health::HealthBarThreedAnimation', org::allbinary::game::health::HealthBarThreedAnimation);

