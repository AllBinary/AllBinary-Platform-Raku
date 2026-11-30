# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::Animation;
my $jci_PathAnimation;

class org::allbinary::game::layer::PathAnimation is org::allbinary::animation::Animation {
    has $.jf_logUtil is rw = Any;
    has $.jf_linePathAnimation is rw = Any;
    has $.jf_pathFindingLayer is rw = Any;
    has $.jf_allBinaryGameLayerManagerP is rw = Any;
    has $.jf_startColor is rw = Any;
    has $.jf_middleColor is rw = Any;
    has $.jf_endColor is rw = Any;

    submethod TWEAK() { $jci_PathAnimation or org::allbinary::game::layer::PathAnimation.jclinit; }

    method jclinit() {
        return if $jci_PathAnimation;
        $jci_PathAnimation = True;
        org::allbinary::animation::Animation.jclinit;
    }

    method initFields_PathAnimation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_allBinaryGameLayerManagerP = JR.c('org::allbinary::game::layer::AllBinaryGameLayerManager').getNullInstance_0();
        $!jf_startColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_RED;
        $!jf_middleColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLUE;
        $!jf_endColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_GREEN;
        self;
    }
    method jinit_PathAnimation_2($pathFindingLayer is copy, $linePathAnimation is copy) {
        self.jinit_Animation_0();
        self.initFields_PathAnimation();
        $!jf_pathFindingLayer = $pathFindingLayer;
        $!jf_linePathAnimation = $linePathAnimation;
        self;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        $!jf_allBinaryGameLayerManagerP = $allBinaryGameLayerManager;
    }
    method nextFrame_0() {
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        {
            my $waypointBehaviorBase = $!jf_pathFindingLayer.getWaypointBehavior_0();
            if ((($waypointBehaviorBase).defined)) {
                my $geographicMapCellHistory = $waypointBehaviorBase.getCurrentGeographicMapCellHistory_0();
                my $list = $geographicMapCellHistory.getTracked_0();
                my $size = $list.size_0();
                if (($size > 0)) {
                    my $geographicMapCompositeInterface = $!jf_allBinaryGameLayerManagerP;
                    my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
                    my $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
                    my $geographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    my $nextPoint = Any;
                    my $point = Any;
                    my $start = JR.i32($size - 2);
                    {
                        my $index = 0;
                        loop (; ($index < JR.i32($size - 1)); JR.inc('INT', $index, 1)) {
                        if (($index == $start)) {
                            self.setBasicColorP_1($!jf_startColor);
                            self.jf_basicSetColorUtil.setBasicColorP3_3($graphics, self.getBasicColorP_0(), self.getColor_0());
                        } elsif ($geographicMapCellHistory.isVisited_1($geographicMapCellPosition)) {
                            self.setBasicColorP_1($!jf_endColor);
                            self.jf_basicSetColorUtil.setBasicColorP3_3($graphics, self.getBasicColorP_0(), self.getColor_0());
                        } else {
                            self.setBasicColorP_1($!jf_middleColor);
                            self.jf_basicSetColorUtil.setBasicColorP3_3($graphics, self.getBasicColorP_0(), self.getColor_0());
                        }
                        $geographicMapCellPosition = $list.get_1($index);
                        $point = $geographicMapCellPosition.getMidPoint_0();
                        $geographicMapCellPosition = $list.get_1(JR.i32($index + 1));
                        $nextPoint = $geographicMapCellPosition.getMidPoint_0();
                        $!jf_linePathAnimation.paint_4($graphics, $point, $nextPoint, $tiledLayer);
                    }
                    }
                }
            }
            CATCH { default {
                my $jcaughtN76353 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76353, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76353;
            $!jf_logUtil.putF_3('Cleared Target', self, JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0().jf_PAINT);
                } else {
                    JR.throw($jcaughtN76353);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::layer::PathAnimation', org::allbinary::game::layer::PathAnimation);

