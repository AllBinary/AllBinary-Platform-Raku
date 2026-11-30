# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview.placement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::behavior::topview::placement::TileMapPlacementVisitor;
my $jci_PropsTileMapPlacementVisitor;

class org::allbinary::game::behavior::topview::placement::PropsTileMapPlacementVisitor is org::allbinary::game::behavior::topview::placement::TileMapPlacementVisitor {
    has $.jf_logUtil is rw = Any;
    has $.jf_randomFactory is rw = Any;

    submethod TWEAK() { $jci_PropsTileMapPlacementVisitor or org::allbinary::game::behavior::topview::placement::PropsTileMapPlacementVisitor.jclinit; }

    method jclinit() {
        return if $jci_PropsTileMapPlacementVisitor;
        $jci_PropsTileMapPlacementVisitor = True;
        org::allbinary::game::behavior::topview::placement::TileMapPlacementVisitor.jclinit;
    }

    method initFields_PropsTileMapPlacementVisitor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_randomFactory = JR.c('org::allbinary::game::rand::MyRandomFactory').getInstance_0();
        self;
    }

    method jinit_PropsTileMapPlacementVisitor_0() {
        self.jinit_TileMapPlacementVisitor_0();
        self.initFields_PropsTileMapPlacementVisitor();
        self;
    }
    method visit_2($lastMap is copy, $mapData is copy) {
        my $layerIndex = 0;
        my $tileLayer = ($lastMap.getLayer_1($layerIndex));
        my $mapArray = $tileLayer.getMapArray_0();
        my $size = $mapData.elems;
        my $size2 = $mapData[0].elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            {
                my $index2 = 0;
                loop (; ($index2 < $size2); JR.inc('INT', $index2, 1)) {
                if ((JR.same($mapArray[$index][$index2], 14))) {
                } else {
                    self.visit2_4($mapArray, $mapData, $index, $index2);
                }
                if ((JR.irem($index, 7) == 0)) {
                    if ((JR.same($mapArray[$index][$index2], 19))) {
                        my $randomInt = $!jf_randomFactory.getAbsoluteNextIntAllowZero_1(3);
                        if (($randomInt == 0)) {
                            $mapData[$index][$index2] = 1;
                        } elsif (($randomInt == 1)) {
                            $mapData[$index][$index2] = 81;
                        } elsif (($randomInt == 2)) {
                            $mapData[$index][$index2] = 97;
                        }
                    } elsif ((JR.same($mapArray[$index][$index2], 17))) {
                        my $randomInt = $!jf_randomFactory.getAbsoluteNextIntAllowZero_1(3);
                        if (($randomInt == 0)) {
                            $mapData[$index][$index2] = 17;
                        } elsif (($randomInt == 1)) {
                            $mapData[$index][$index2] = 81;
                        } elsif (($randomInt == 2)) {
                            $mapData[$index][$index2] = 97;
                        }
                    }
                }
                if ((JR.irem($index2, 7) == 0)) {
                    if ((JR.same($mapArray[$index][$index2], 34))) {
                        my $randomInt = $!jf_randomFactory.getAbsoluteNextIntAllowZero_1(4);
                        if (($randomInt == 0)) {
                            $mapData[$index][$index2] = 33;
                        } elsif (($randomInt == 1)) {
                            $mapData[$index][$index2] = 65;
                        } elsif (($randomInt == 2)) {
                            $mapData[$index][$index2] = 81;
                        } elsif (($randomInt == 3)) {
                            $mapData[$index][$index2] = 97;
                        }
                    }
                }
            }
            }
        }
        }
    }
    method visit2_4($mapArray is copy, $mapData is copy, $index is copy, $index2 is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $countX = 0;
        my $countY = 0;
        my $index3 = JR.i32($index - 1);
        {
            my $index4 = JR.i32($index2 - 1);
            loop (; ($index4 > 0); JR.inc('INT', $index4, -1)) {
            JR.inc('INT', $index3, -1);
            if ((($index3 < 0) || ($index4 < 0))) {
                return;
            }
            if (((!JR.same($mapArray[$index3][$index4], 14)) || (!JR.same($mapData[$index3][$index4], 0)))) {
                if ((($countX > 10) && ($countY > 10))) {
                    {
                        my $index5 = JR.i32($index3 + 1);
                        loop (; ($index5 < JR.i32($index - 1)); JR.inc('INT', $index5, 1)) {
                        {
                            my $index6 = JR.i32($index4 + 1);
                            loop (; ($index6 < JR.i32($index2 - 1)); JR.inc('INT', $index6, 1)) {
                            if (((!JR.same($mapArray[$index5][$index6], 14)) || (!JR.same($mapData[$index5][$index6], 0)))) {
                                return;
                            }
                        }
                        }
                    }
                    }
                    my $x = JR.i32($index - (JR.idiv($countX, 2)));
                    my $y = JR.i32($index2 - (JR.idiv($countY, 2)));
                    if ((((($x >= 0) && ($y >= 0)) && ($x < $mapData.elems)) && ($y < $mapData[0].elems))) {
                    }
                }
                return;
            }
            JR.inc('INT', $countY, 1);
            JR.inc('INT', $countX, 1);
        }
        }
    }
}


JR.register('org::allbinary::game::behavior::topview::placement::PropsTileMapPlacementVisitor', org::allbinary::game::behavior::topview::placement::PropsTileMapPlacementVisitor);

