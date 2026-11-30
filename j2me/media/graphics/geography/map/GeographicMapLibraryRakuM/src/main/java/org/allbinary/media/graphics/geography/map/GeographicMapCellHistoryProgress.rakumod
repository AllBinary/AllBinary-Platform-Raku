# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::GeographicMapCellHistoryProgressBase;
my $jci_GeographicMapCellHistoryProgress;

class org::allbinary::media::graphics::geography::map::GeographicMapCellHistoryProgress is org::allbinary::media::graphics::geography::map::GeographicMapCellHistoryProgressBase {
    has $.jf_totalVisitedArray is rw = Any;
    has $.jf_geographicMapCellHistoryArray is rw = Any;

    submethod TWEAK() { $jci_GeographicMapCellHistoryProgress or org::allbinary::media::graphics::geography::map::GeographicMapCellHistoryProgress.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapCellHistoryProgress;
        $jci_GeographicMapCellHistoryProgress = True;
        org::allbinary::media::graphics::geography::map::GeographicMapCellHistoryProgressBase.jclinit;
    }

    method initFields_GeographicMapCellHistoryProgress() {
        $!jf_totalVisitedArray = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY;
        $!jf_geographicMapCellHistoryArray = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellHistory').jsget_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY;
        self;
    }
    method jinit_GeographicMapCellHistoryProgress_1($geographicMapCellHistoryArray is copy) {
        self.jinit_GeographicMapCellHistoryProgressBase_0();
        self.initFields_GeographicMapCellHistoryProgress();
        $!jf_geographicMapCellHistoryArray = $geographicMapCellHistoryArray;
        self.init_0();
        self;
    }
    method init_0() {
        $!jf_totalVisitedArray = JR.newArray($!jf_geographicMapCellHistoryArray.elems, 0);
    }
    method isAnyProgress_0() {
        my $isProgressing = False;
        my $size = $!jf_geographicMapCellHistoryArray.elems;
        my $currentTotalVisited = 0;
        my $totalVisited = 0;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $totalVisited = $!jf_geographicMapCellHistoryArray[$index].getTotalVisited_0();
            $currentTotalVisited = $!jf_totalVisitedArray[$index];
            if (($currentTotalVisited < $totalVisited)) {
                $isProgressing = True;
                $!jf_totalVisitedArray[$index] = $totalVisited;
            }
        }
        }
        return $isProgressing;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::GeographicMapCellHistoryProgress', org::allbinary::media::graphics::geography::map::GeographicMapCellHistoryProgress);

