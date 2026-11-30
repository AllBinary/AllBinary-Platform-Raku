# Generated Code Do Not Modify
# package org.allbinary.direction
use v6.d;
need JR;
need java::lang::Object;
my $jci_DirectionFactory;
my $jsf_DirectionFactory__instance = Any;

class org::allbinary::direction::DirectionFactory is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_LEFT is rw = Any;
    has $.jf_RIGHT is rw = Any;
    has $.jf_DOWN is rw = Any;
    has $.jf_UP is rw = Any;
    has $.jf_UP_LEFT is rw = Any;
    has $.jf_UP_RIGHT is rw = Any;
    has $.jf_DOWN_LEFT is rw = Any;
    has $.jf_DOWN_RIGHT is rw = Any;
    has $.jf_NOT_BORDERED_WITH is rw = Any;
    has $.jf_NO_DIRECTION is rw = Any;
    has $.jf_TOP is rw = Any;
    has $.jf_BOTTOM is rw = Any;
    has $.jf_ALL_DIRECTION is rw = Any;

    submethod TWEAK() { $jci_DirectionFactory or org::allbinary::direction::DirectionFactory.jclinit; }

    method jclinit() {
        return if $jci_DirectionFactory;
        $jci_DirectionFactory = True;
        $jsf_DirectionFactory__instance = JR.c('org::allbinary::direction::DirectionFactory').new.jinit_DirectionFactory_0();
    }
    method jsget_instance() is rw { $jci_DirectionFactory or org::allbinary::direction::DirectionFactory.jclinit; $jsf_DirectionFactory__instance }

    method initFields_DirectionFactory() {
        $!jf_NAME = 'DIRECTION';
        $!jf_LEFT = JR.c('org::allbinary::direction::Direction').new.jinit_Direction_4(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_LEFT, 'WEST', 0, 1);
        $!jf_RIGHT = JR.c('org::allbinary::direction::Direction').new.jinit_Direction_4(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_RIGHT, 'EAST', 1, 0);
        $!jf_DOWN = JR.c('org::allbinary::direction::Direction').new.jinit_Direction_4(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_DOWN, 'SOUTH', 2, 0);
        $!jf_UP = JR.c('org::allbinary::direction::Direction').new.jinit_Direction_4(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_UP, 'NORTH', 3, 0);
        $!jf_NOT_BORDERED_WITH = JR.c('org::allbinary::direction::Direction').new.jinit_Direction_4('NOT_BORDERED_WITH', 'NOT_BORDERED_WITH', 8, 0);
        $!jf_NO_DIRECTION = JR.c('org::allbinary::direction::Direction').new.jinit_Direction_4('NO_DIRECTION', 'NO_DIRECTION', 9, 0);
        $!jf_TOP = JR.c('org::allbinary::direction::Direction').new.jinit_Direction_4('TOP', 'TOP', 10, 0);
        $!jf_BOTTOM = JR.c('org::allbinary::direction::Direction').new.jinit_Direction_4('BOTTOM', 'BOTTOM', 11, 0);
        $!jf_ALL_DIRECTION = JR.c('org::allbinary::direction::Direction').new.jinit_Direction_4('ALL_DIRECTION', 'ALL_DIRECTION', 12, 0);
        self;
    }
    method getInstance_0() {
        $jci_DirectionFactory or org::allbinary::direction::DirectionFactory.jclinit;
        return $jsf_DirectionFactory__instance;
    }
    method jinit_DirectionFactory_0() {
        self.jinit_Object_0();
        self.initFields_DirectionFactory();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_UP_LEFT = JR.c('org::allbinary::direction::Direction').new.jinit_Direction_4('UP LEFT', $stringBuffer.append_1($!jf_UP.getOtherName_0()).append_1($commonSeps.jf_SPACE).append_1($!jf_LEFT.getOtherName_0()).toString_0(), 4, 0);
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $!jf_UP_RIGHT = JR.c('org::allbinary::direction::Direction').new.jinit_Direction_4('UP RIGHT', $stringBuffer.append_1($!jf_UP.getOtherName_0()).append_1($commonSeps.jf_SPACE).append_1($!jf_RIGHT.getOtherName_0()).toString_0(), 5, 0);
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $!jf_DOWN_LEFT = JR.c('org::allbinary::direction::Direction').new.jinit_Direction_4('DOWN LEFT', $stringBuffer.append_1($!jf_DOWN.getOtherName_0()).append_1($commonSeps.jf_SPACE).append_1($!jf_LEFT.getOtherName_0()).toString_0(), 6, 0);
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $!jf_DOWN_RIGHT = JR.c('org::allbinary::direction::Direction').new.jinit_Direction_4('DOWN RIGHT', $stringBuffer.append_1($!jf_DOWN.getOtherName_0()).append_1($commonSeps.jf_SPACE).append_1($!jf_RIGHT.getOtherName_0()).toString_0(), 7, 0);
        self;
    }
}


JR.register('org::allbinary::direction::DirectionFactory', org::allbinary::direction::DirectionFactory);

