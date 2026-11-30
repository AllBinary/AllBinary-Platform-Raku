# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_GeographicMapCellHistory;
my $jsf_GeographicMapCellHistory__NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = Any;

class org::allbinary::media::graphics::geography::map::GeographicMapCellHistory is java::lang::Object does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_booleanFactory is rw = Any;
    has $.jf_list is rw = Any;
    has $.jf_visitedList is rw = Any;
    has $.jf_MISSED_INFO is rw = Any;
    has $.jf_animation is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_totalVisited is rw = 0;
    has $.jf_halfWidth is rw = 0;
    has $.jf_fontHeight is rw = 0;
    has $.jf_RED is rw = 0;

    submethod TWEAK() { $jci_GeographicMapCellHistory or org::allbinary::media::graphics::geography::map::GeographicMapCellHistory.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapCellHistory;
        $jci_GeographicMapCellHistory = True;
        $jsf_GeographicMapCellHistory__NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = JR.newArray(0, Any);
    }
    method jsget_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY() is rw { $jci_GeographicMapCellHistory or org::allbinary::media::graphics::geography::map::GeographicMapCellHistory.jclinit; $jsf_GeographicMapCellHistory__NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY }

    method initFields_GeographicMapCellHistory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_booleanFactory = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0();
        $!jf_MISSED_INFO = 'Missed';
        $!jf_animation = JR.c('org::allbinary::animation::text::TextAnimation').new.jinit_TextAnimation_2($!jf_MISSED_INFO, JR.c('org::allbinary::animation::AnimationBehavior').getInstance_0());
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_halfWidth = 0;
        $!jf_fontHeight = 0;
        $!jf_RED = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_RED.intValue_0();
        self;
    }
    method jinit_GeographicMapCellHistory_0() {
        self.jinit_Object_0();
        self.initFields_GeographicMapCellHistory();
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_visitedList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self.init_0();
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_fontHeight = $font.getHeight_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method getTotalVisited_0() {
        return $!jf_totalVisited;
    }
    method getTotalNotVisited_0() {
        return JR.i32(self.getSize_0() - $!jf_totalVisited);
    }
    method getSize_0() {
        return $!jf_list.size_0();
    }
    method trackAll_1($list is copy) {
        my $size = $list.size_0();
        $!jf_list.ensureCapacity_1($size);
        $!jf_visitedList.ensureCapacity_1($size);
        my $geographicMapCellPosition = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $geographicMapCellPosition = $list.get_1($index);
            self.track_1($geographicMapCellPosition);
        }
        }
    }
    method track_1($geographicMapCellPosition is copy) {
        if ((!$!jf_list.contains_1($geographicMapCellPosition))) {
            $!jf_list.add_1($geographicMapCellPosition);
            $!jf_visitedList.add_1($!jf_booleanFactory.jf_FALSE);
        }
    }
    method getTracked_0() {
        return $!jf_list;
    }
    method getVisited_0() {
        return $!jf_visitedList;
    }
    method getAfterIfNotLast_1($geographicMapCellPosition is copy) {
        my $localList = $!jf_list;
        my $index = $localList.indexOf_1($geographicMapCellPosition);
        if (($localList.size_0() > JR.i32($index + 1))) {
            return $localList.get_1(JR.i32($index + 1));
        }
        return $geographicMapCellPosition;
    }
    method getFirstUnvisited_0() {
        my $localList = $!jf_list;
        my $localVisitedList = $!jf_visitedList;
        my $size = $localVisitedList.size_0();
        my $value = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $value = $!jf_visitedList.get_1($index);
            if ((JR.same($value, $!jf_booleanFactory.jf_FALSE))) {
                return $localList.get_1($index);
            }
        }
        }
        return $localList.get_1(0);
    }
    method getFirstUnvisitedIndex_0() {
        my $localVisitedList = $!jf_visitedList;
        my $size = $localVisitedList.size_0();
        my $value = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $value = $!jf_visitedList.get_1($index);
            if ((JR.same($value, $!jf_booleanFactory.jf_FALSE))) {
                return $index;
            }
        }
        }
        return 0;
    }
    method getInPathButNotTracked_1($pathList is copy) {
        my $inPathButNotTrackedList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $localList = $!jf_list;
        my $size = $pathList.size_0();
        my $geographicMapCellPosition = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $geographicMapCellPosition = $pathList.get_1($index);
            if ((!$localList.contains_1($geographicMapCellPosition))) {
                $inPathButNotTrackedList.add_1($geographicMapCellPosition);
            }
        }
        }
        return $inPathButNotTrackedList;
    }
    method isVisited_1($geographicMapCellPosition is copy) {
        my $index = $!jf_list.indexOf_1($geographicMapCellPosition);
        if (($index != JR.i32(-1))) {
            my $value = $!jf_visitedList.get_1($index);
            if ((JR.same($value, $!jf_booleanFactory.jf_TRUE))) {
                return True;
            }
        } else {
        }
        return False;
    }
    method visit_1($geographicMapCellPosition is copy) {
        my $index = $!jf_list.indexOf_1($geographicMapCellPosition);
        my $value = Any;
        if (($index != JR.i32(-1))) {
            $value = $!jf_visitedList.get_1($index);
            my $TRUE = $!jf_booleanFactory.jf_TRUE;
            if ((!JR.same($value, $TRUE))) {
                $!jf_visitedList.set_2($index, $TRUE);
                JR.inc('INT', $!jf_totalVisited, 1);
                return True;
            }
        } else {
        }
        return False;
    }
    method isAllVisited_0() {
        if (($!jf_totalVisited == JR.i32(self.getSize_0() - 1))) {
            return True;
        } else {
            return False;
        }
    }
    method isAllVisited2_0() {
        if (($!jf_totalVisited == self.getSize_0())) {
            return True;
        } else {
            return False;
        }
    }
    method isPortionVisited_1($basicDecimal is copy) {
        my $size = self.getSize_0();
        my $numberRequired = JR.idiv((JR.shl($size, $basicDecimal.getScaledFactor_0())), JR.i32($basicDecimal.getUnscaled_0()));
        my $numberNotVisited = JR.i32(JR.i32(self.getSize_0() - 1) - $!jf_totalVisited);
        if ((JR.i32($size - $numberNotVisited) > $numberRequired)) {
            return True;
        } else {
            return False;
        }
    }
    method reset_0() {
        my $localVisitedList = $!jf_visitedList;
        my $localFalseBoolean = $!jf_booleanFactory.jf_FALSE;
        my $size = $localVisitedList.size_0();
        {
            my $index = JR.i32($size - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $localVisitedList.set_2($index, $localFalseBoolean);
        }
        }
        $!jf_totalVisited = 0;
    }
    method paintNotVisitedRelativeToPoint_3($graphics is copy, $tiledLayer is copy, $point is copy) {
        my $x = JR.i32($point.getX_0() - $tiledLayer.getXP_0());
        my $y = JR.i32($point.getY_0() - $tiledLayer.getYP_0());
        if (($!jf_halfWidth == 0)) {
            $!jf_halfWidth = (JR.shr($graphics.getFont_0().stringWidth_1($!jf_MISSED_INFO), 1));
        }
        my $height = JR.i32(2 * $!jf_fontHeight);
        $!jf_animation.paintXY_3($graphics, JR.i32($x + $!jf_halfWidth), JR.i32($y + ($height)));
    }
    method paintNotVisited_2($graphics is copy, $geographicMapInterface is copy) {
        {
            $!jf_myFontProcessor.process_1($graphics);
            $graphics.setColor_1($!jf_RED);
            my $localVisitedList = $!jf_visitedList;
            my $size = $localVisitedList.size_0();
            my $geographicMapCellPosition = Any;
            my $isCellVisitedBoolean = Any;
            {
                my $index = $size;
                loop (; (JR.inc('INT', $index, -1) >= 0); ) {
                $geographicMapCellPosition = $!jf_list.get_1($index);
                $isCellVisitedBoolean = $localVisitedList.get_1($index);
                if ((!$isCellVisitedBoolean.booleanValue_0())) {
                    self.paintNotVisitedRelativeToPoint_3($graphics, $geographicMapInterface.getAllBinaryTiledLayer_0(), $geographicMapCellPosition.getPoint_0());
                }
            }
            }
            CATCH { default {
                my $jcaughtN78077 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78077, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78077;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'paintNotVisited', $e);
                } else {
                    JR.throw($jcaughtN78077);
                }
            } }
        }
    }
    method init_0() {
        $!jf_list.clear_0();
        $!jf_visitedList.clear_0();
        $!jf_totalVisited = 0;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::GeographicMapCellHistory', org::allbinary::media::graphics::geography::map::GeographicMapCellHistory);

