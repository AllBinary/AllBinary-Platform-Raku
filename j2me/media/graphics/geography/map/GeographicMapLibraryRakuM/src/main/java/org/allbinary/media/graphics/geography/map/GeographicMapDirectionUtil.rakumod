# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_GeographicMapDirectionUtil;
my $jsf_GeographicMapDirectionUtil__instance = Any;

class org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil is java::lang::Object {
    has $.jf_MESSAGE is rw = Any;
    has $.jf_ERROR is rw = Any;
    has $.jf_EQUAL is rw = Any;

    submethod TWEAK() { $jci_GeographicMapDirectionUtil or org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapDirectionUtil;
        $jci_GeographicMapDirectionUtil = True;
        $jsf_GeographicMapDirectionUtil__instance = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil').new.jinit_GeographicMapDirectionUtil_0();
    }
    method jsget_instance() is rw { $jci_GeographicMapDirectionUtil or org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil.jclinit; $jsf_GeographicMapDirectionUtil__instance }

    method initFields_GeographicMapDirectionUtil() {
        $!jf_MESSAGE = 'Cell Position should have been cached!!!';
        $!jf_ERROR = 'Error: ';
        $!jf_EQUAL = ' == ';
        self;
    }
    method getInstance_0() {
        $jci_GeographicMapDirectionUtil or org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil.jclinit;
        return $jsf_GeographicMapDirectionUtil__instance;
    }
    method jinit_GeographicMapDirectionUtil_0() {
        self.jinit_Object_0();
        self.initFields_GeographicMapDirectionUtil();
        self;
    }
    method getDirectionFromCellPositionToAdjacentCellPosition_2($fromGeographicMapCellPosition is copy, $toGeographicMapCellPosition is copy) {
        my $fromColumn = $fromGeographicMapCellPosition.getColumn_0();
        my $fromRow = $fromGeographicMapCellPosition.getRow_0();
        my $goColumn = $toGeographicMapCellPosition.getColumn_0();
        my $goRow = $toGeographicMapCellPosition.getRow_0();
        my $directionFactory = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0();
        if ((JR.i32($fromColumn - 1) == $goColumn)) {
            return $directionFactory.jf_LEFT;
        } elsif ((JR.i32($fromColumn + 1) == $goColumn)) {
            return $directionFactory.jf_RIGHT;
        } elsif ((JR.i32($fromRow - 1) == $goRow)) {
            return $directionFactory.jf_UP;
        } elsif ((JR.i32($fromRow + 1) == $goRow)) {
            return $directionFactory.jf_DOWN;
        } elsif ((JR.same($fromGeographicMapCellPosition, $toGeographicMapCellPosition))) {
            return $directionFactory.jf_NO_DIRECTION;
        } elsif ((($fromRow == $goRow) && ($fromColumn == $goColumn))) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_MESSAGE));
        }
        return $directionFactory.jf_NOT_BORDERED_WITH;
    }
    method getEightDirectionFromCellPositionToAdjacentCellPosition_2($fromGeographicMapCellPosition is copy, $toGeographicMapCellPosition is copy) {
        my $fromColumn = $fromGeographicMapCellPosition.getColumn_0();
        my $fromRow = $fromGeographicMapCellPosition.getRow_0();
        my $goColumn = $toGeographicMapCellPosition.getColumn_0();
        my $goRow = $toGeographicMapCellPosition.getRow_0();
        my $directionFactory = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0();
        if (($fromRow == $goRow)) {
            if ((JR.i32($fromColumn - 1) == $goColumn)) {
                return $directionFactory.jf_LEFT;
            } elsif ((JR.i32($fromColumn + 1) == $goColumn)) {
                return $directionFactory.jf_RIGHT;
            }
        } elsif ((JR.i32($fromRow - 1) == $goRow)) {
            if (($fromColumn == $goColumn)) {
                return $directionFactory.jf_UP;
            }
            if ((JR.i32($fromColumn - 1) == $goColumn)) {
                return $directionFactory.jf_UP_LEFT;
            } elsif ((JR.i32($fromColumn + 1) == $goColumn)) {
                return $directionFactory.jf_UP_RIGHT;
            }
        } elsif ((JR.i32($fromRow + 1) == $goRow)) {
            if (($fromColumn == $goColumn)) {
                return $directionFactory.jf_DOWN;
            }
            if ((JR.i32($fromColumn - 1) == $goColumn)) {
                return $directionFactory.jf_DOWN_LEFT;
            } elsif ((JR.i32($fromColumn + 1) == $goColumn)) {
                return $directionFactory.jf_DOWN_RIGHT;
            }
        } elsif ((JR.same($fromGeographicMapCellPosition, $toGeographicMapCellPosition))) {
            return $directionFactory.jf_NO_DIRECTION;
        } elsif ((($fromRow == $goRow) && ($fromColumn == $goColumn))) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_MESSAGE));
        }
        return $directionFactory.jf_NOT_BORDERED_WITH;
    }
    method getDirectionFromCellPositionToCellPosition_2($fromGeographicMapCellPosition is copy, $toGeographicMapCellPosition is copy) {
        my $fromColumn = $fromGeographicMapCellPosition.getColumn_0();
        my $fromRow = $fromGeographicMapCellPosition.getRow_0();
        my $goColumn = $toGeographicMapCellPosition.getColumn_0();
        my $goRow = $toGeographicMapCellPosition.getRow_0();
        my $directionFactory = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0();
        if (($fromColumn > $goColumn)) {
            return $directionFactory.jf_LEFT;
        } elsif (($fromColumn < $goColumn)) {
            return $directionFactory.jf_RIGHT;
        } elsif (($fromRow > $goRow)) {
            return $directionFactory.jf_UP;
        } elsif (($fromRow < $goRow)) {
            return $directionFactory.jf_DOWN;
        }
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $string = $stringMaker.append_1(JR.c('org::allbinary::graphics::CellPosition').toStringCellPosition_1($fromGeographicMapCellPosition)).append_1(' == ').append_1(JR.c('org::allbinary::graphics::CellPosition').toStringCellPosition_1($toGeographicMapCellPosition)).toString_0();
        $stringMaker.delete_2(0, $stringMaker.length_0());
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($stringMaker.append_1('Error: ').append_1($string).toString_0()));
    }
    method getEightDirectionFromCellPositionToCellPosition_2($fromGeographicMapCellPosition is copy, $toGeographicMapCellPosition is copy) {
        my $fromColumn = $fromGeographicMapCellPosition.getColumn_0();
        my $fromRow = $fromGeographicMapCellPosition.getRow_0();
        my $goColumn = $toGeographicMapCellPosition.getColumn_0();
        my $goRow = $toGeographicMapCellPosition.getRow_0();
        my $directionFactory = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0();
        if ((JR.same($fromGeographicMapCellPosition, $toGeographicMapCellPosition))) {
            return $directionFactory.jf_NO_DIRECTION;
        } elsif (($fromRow == $goRow)) {
            if (($fromColumn > $goColumn)) {
                return $directionFactory.jf_LEFT;
            } elsif (($fromColumn < $goColumn)) {
                return $directionFactory.jf_RIGHT;
            }
        } elsif (($fromRow > $goRow)) {
            if (($fromColumn > $goColumn)) {
                return $directionFactory.jf_UP_LEFT;
            } elsif (($fromColumn < $goColumn)) {
                return $directionFactory.jf_UP_RIGHT;
            } elsif (($fromColumn == $goColumn)) {
                return $directionFactory.jf_UP;
            }
        } elsif (($fromRow < $goRow)) {
            if (($fromColumn > $goColumn)) {
                return $directionFactory.jf_DOWN_LEFT;
            } elsif (($fromColumn < $goColumn)) {
                return $directionFactory.jf_DOWN_RIGHT;
            } elsif (($fromColumn == $goColumn)) {
                return $directionFactory.jf_DOWN;
            }
        }
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_ERROR);
        $stringBuffer.append_1(JR.c('org::allbinary::graphics::CellPosition').toStringCellPosition_1($fromGeographicMapCellPosition));
        $stringBuffer.append_1($!jf_EQUAL);
        $stringBuffer.append_1(JR.c('org::allbinary::graphics::CellPosition').toStringCellPosition_1($toGeographicMapCellPosition));
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($stringBuffer.toString_0()));
    }
}


JR.register('org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil', org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil);

