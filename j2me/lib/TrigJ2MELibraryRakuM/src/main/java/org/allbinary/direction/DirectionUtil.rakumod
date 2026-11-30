# Generated Code Do Not Modify
# package org.allbinary.direction
use v6.d;
need JR;
need java::lang::Object;
my $jci_DirectionUtil;
my $jsf_DirectionUtil__instance = Any;

class org::allbinary::direction::DirectionUtil is java::lang::Object {
    has $.jf_directionArray is rw = Any;
    has $.jf_directionArray2 is rw = Any;

    submethod TWEAK() { $jci_DirectionUtil or org::allbinary::direction::DirectionUtil.jclinit; }

    method jclinit() {
        return if $jci_DirectionUtil;
        $jci_DirectionUtil = True;
        $jsf_DirectionUtil__instance = JR.c('org::allbinary::direction::DirectionUtil').new.jinit_DirectionUtil_0();
    }
    method jsget_instance() is rw { $jci_DirectionUtil or org::allbinary::direction::DirectionUtil.jclinit; $jsf_DirectionUtil__instance }

    method initFields_DirectionUtil() {
        $!jf_directionArray = JR.newArray(10, Any);
        $!jf_directionArray2 = JR.newArray(10, Any);
        self;
    }
    method getInstance_0() {
        $jci_DirectionUtil or org::allbinary::direction::DirectionUtil.jclinit;
        return $jsf_DirectionUtil__instance;
    }
    method jinit_DirectionUtil_0() {
        self.jinit_Object_0();
        self.initFields_DirectionUtil();
        my $angleFactory = JR.c('org::allbinary::math::AngleFactory').getInstance_0();
        my $directionFactory = JR.c('org::allbinary::direction::DirectionFactory').getInstance_0();
        $!jf_directionArray[$directionFactory.jf_LEFT.getValue_0()] = $angleFactory.jf_LEFT;
        $!jf_directionArray[$directionFactory.jf_RIGHT.getValue_0()] = $angleFactory.jf_RIGHT;
        $!jf_directionArray[$directionFactory.jf_UP.getValue_0()] = $angleFactory.jf_UP;
        $!jf_directionArray[$directionFactory.jf_DOWN.getValue_0()] = $angleFactory.jf_DOWN;
        $!jf_directionArray2[$directionFactory.jf_LEFT.getValue_0()] = $angleFactory.jf_LEFT;
        $!jf_directionArray2[$directionFactory.jf_RIGHT.getValue_0()] = $angleFactory.jf_RIGHT;
        $!jf_directionArray2[$directionFactory.jf_UP.getValue_0()] = $angleFactory.jf_UP;
        $!jf_directionArray2[$directionFactory.jf_DOWN.getValue_0()] = $angleFactory.jf_DOWN;
        self;
    }
    method getAngle_1($direction is copy) {
        return $!jf_directionArray2[$direction.getValue_0()];
    }
    method getFrameAngle_1($direction is copy) {
        return $!jf_directionArray[$direction.getValue_0()];
    }
}


JR.register('org::allbinary::direction::DirectionUtil', org::allbinary::direction::DirectionUtil);

