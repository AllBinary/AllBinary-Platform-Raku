# Generated Code Do Not Modify
# package javax.microedition.lcdui
use v6.d;
need JR;
need java::lang::Object;
my $jci_ChoiceGroupImageFactory;
my $jsf_ChoiceGroupImageFactory__instance = Any;

class javax::microedition::lcdui::ChoiceGroupImageFactory is java::lang::Object {
    has $.jf_multiOff is rw = Any;
    has $.jf_multiOn is rw = Any;
    has $.jf_radioOff is rw = Any;
    has $.jf_radioOn is rw = Any;
    has $.jf_midpUtil is rw = Any;
    has $.jf_imgMultiOffO is rw = Any;
    has $.jf_imgMultiOnO is rw = Any;
    has $.jf_imgRadioOffO is rw = Any;
    has $.jf_imgRadioOnO is rw = Any;
    has $.jf_imgMultiOff is rw = Any;
    has $.jf_imgMultiOn is rw = Any;
    has $.jf_imgRadioOff is rw = Any;
    has $.jf_imgRadioOn is rw = Any;
    has $.jf_imageArray is rw = Any;

    submethod TWEAK() { $jci_ChoiceGroupImageFactory or javax::microedition::lcdui::ChoiceGroupImageFactory.jclinit; }

    method jclinit() {
        return if $jci_ChoiceGroupImageFactory;
        $jci_ChoiceGroupImageFactory = True;
        $jsf_ChoiceGroupImageFactory__instance = JR.c('javax::microedition::lcdui::ChoiceGroupImageFactory').new.jinit_ChoiceGroupImageFactory_0();
    }
    method jsget_instance() is rw { $jci_ChoiceGroupImageFactory or javax::microedition::lcdui::ChoiceGroupImageFactory.jclinit; $jsf_ChoiceGroupImageFactory__instance }

    method initFields_ChoiceGroupImageFactory() {
        $!jf_multiOff = [JR.i8(JR.i32(-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, JR.i8(JR.i32(-12)), JR.i8(JR.i32(-117)), 0, 0, 0, 6, 80, 76, 84, 69, JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-57)), 75, JR.i8(JR.i32(-33)), JR.i8(JR.i32(-8)), 0, 0, 0, 30, 73, 68, 65, 84, 120, JR.i8(JR.i32(-38)), 99, 96, 96, 96, 96, 12, 101, JR.i8(JR.i32(-8)), JR.i8(JR.i32(-51)), JR.i8(JR.i32(-32)), JR.i8(JR.i32(-64)), 32, JR.i8(JR.i32(-64)), JR.i8(JR.i32(-60)), JR.i8(JR.i32(-64)), JR.i8(JR.i32(-64)), JR.i8(JR.i32(-128)), 11, 51, JR.i8(JR.i32(-122)), 50, JR.i8(JR.i32(-4)), 6, 0, 63, 116, 3, 1, 53, JR.i8(JR.i32(-108)), 39, JR.i8(JR.i32(-26)), 0, 0, 0, 0, 73, 69, 78, 68, JR.i8(JR.i32(-82)), 66, 96, JR.i8(JR.i32(-126)),];
        $!jf_multiOn = [JR.i8(JR.i32(-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, JR.i8(JR.i32(-12)), JR.i8(JR.i32(-117)), 0, 0, 0, 12, 80, 76, 84, 69, JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), 106, 106, 106, 2, 2, 2, 106, JR.i8(JR.i32(-103)), 14, JR.i8(JR.i32(-47)), 0, 0, 0, 53, 73, 68, 65, 84, 120, JR.i8(JR.i32(-38)), 99, 96, 96, 124, JR.i8(JR.i32(-64)), JR.i8(JR.i32(-16)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-77)), 3, JR.i8(JR.i32(-45)), 65, JR.i8(JR.i32(-111)), 15, 76, 12, 108, 12, 76, 12, JR.i8(JR.i32(-4)), 12, 76, 12, 18, 12, 76, JR.i8(JR.i32(-68)), 127, 24, JR.i8(JR.i32(-104)), 126, 45, 96, 96, JR.i8(JR.i32(-7)), JR.i8(JR.i32(-11)), JR.i8(JR.i32(-109)), JR.i8(JR.i32(-127)), JR.i8(JR.i32(-23)), JR.i8(JR.i32(-65)), 3, 3, JR.i8(JR.i32(-29)), 127, JR.i8(JR.i32(-122)), JR.i8(JR.i32(-113)), 0, 5, 37, 12, JR.i8(JR.i32(-34)), 1, JR.i8(JR.i32(-99)), JR.i8(JR.i32(-83)), 100, 0, 0, 0, 0, 73, 69, 78, 68, JR.i8(JR.i32(-82)), 66, 96, JR.i8(JR.i32(-126)),];
        $!jf_radioOff = [JR.i8(JR.i32(-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, JR.i8(JR.i32(-44)), JR.i8(JR.i32(-62)), JR.i8(JR.i32(-97)), JR.i8(JR.i32(-75)), 0, 0, 0, 9, 80, 76, 84, 69, JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), 106, 106, 106, JR.i8(JR.i32(-44)), 13, JR.i8(JR.i32(-1)), JR.i8(JR.i32(-24)), 0, 0, 0, 42, 73, 68, 65, 84, 120, JR.i8(JR.i32(-38)), 99, 96, 90, JR.i8(JR.i32(-59)), JR.i8(JR.i32(-64)), 32, JR.i8(JR.i32(-63)), 48, JR.i8(JR.i32(-127)), 65, JR.i8(JR.i32(-127)), 65, JR.i8(JR.i32(-127)), 41, JR.i8(JR.i32(-127)), JR.i8(JR.i32(-31)), 5, 19, 3, 3, 3, 50, 102, 80, 96, 80, 96, JR.i8(JR.i32(-6)), JR.i8(JR.i32(-63)), 80, JR.i8(JR.i32(-64)), JR.i8(JR.i32(-64)), JR.i8(JR.i32(-76)), JR.i8(JR.i32(-118)), 1, 0, 113, 24, 5, 61, 73, JR.i8(JR.i32(-68)), JR.i8(JR.i32(-100)), 98, 0, 0, 0, 0, 73, 69, 78, 68, JR.i8(JR.i32(-82)), 66, 96, JR.i8(JR.i32(-126)),];
        $!jf_radioOn = [JR.i8(JR.i32(-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, JR.i8(JR.i32(-44)), JR.i8(JR.i32(-62)), JR.i8(JR.i32(-97)), JR.i8(JR.i32(-75)), 0, 0, 0, 12, 80, 76, 84, 69, JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), 106, 106, 106, 2, 2, 2, 106, JR.i8(JR.i32(-103)), 14, JR.i8(JR.i32(-47)), 0, 0, 0, 50, 73, 68, 65, 84, 120, JR.i8(JR.i32(-38)), 5, JR.i8(JR.i32(-63)), 65, 13, 0, 32, 12, 4, JR.i8(JR.i32(-63)), JR.i8(JR.i32(-19)), JR.i8(JR.i32(-11)), JR.i8(JR.i32(-117)), 1, 18, 68, JR.i8(JR.i32(-100)), 10, 52, 19, 94, 72, 64, 17, 101, JR.i8(JR.i32(-122)), 44, JR.i8(JR.i32(-44)), JR.i8(JR.i32(-29)), 98, JR.i8(JR.i32(-52)), 89, 77, JR.i8(JR.i32(-102)), 40, 2, 85, JR.i8(JR.i32(-95)), JR.i8(JR.i32(-73)), JR.i8(JR.i32(-63)), JR.i8(JR.i32(-104)), JR.i8(JR.i32(-63)), 37, JR.i8(JR.i32(-117)), 15, JR.i8(JR.i32(-40)), 119, 10, 41, 78, 26, JR.i8(JR.i32(-79)), 59, 0, 0, 0, 0, 73, 69, 78, 68, JR.i8(JR.i32(-82)), 66, 96, JR.i8(JR.i32(-126)),];
        $!jf_midpUtil = JR.c('org::allbinary::MIDPUtil').getInstance_0();
        $!jf_imgMultiOffO = $!jf_midpUtil.createImageFromByteArray_3($!jf_multiOff, 0, $!jf_multiOff.elems);
        $!jf_imgMultiOnO = $!jf_midpUtil.createImageFromByteArray_3($!jf_multiOn, 0, $!jf_multiOn.elems);
        $!jf_imgRadioOffO = $!jf_midpUtil.createImageFromByteArray_3($!jf_radioOff, 0, $!jf_radioOff.elems);
        $!jf_imgRadioOnO = $!jf_midpUtil.createImageFromByteArray_3($!jf_radioOn, 0, $!jf_radioOn.elems);
        $!jf_imgMultiOff = $!jf_imgMultiOffO;
        $!jf_imgMultiOn = $!jf_imgMultiOnO;
        $!jf_imgRadioOff = $!jf_imgRadioOffO;
        $!jf_imgRadioOn = $!jf_imgRadioOnO;
        $!jf_imageArray = [$!jf_imgMultiOff, $!jf_imgMultiOn, $!jf_imgRadioOff, $!jf_imgRadioOn,];
        self;
    }

    method jinit_ChoiceGroupImageFactory_0() {
        self.jinit_Object_0();
        self.initFields_ChoiceGroupImageFactory();
        self;
    }
    method getInstance_0() {
        $jci_ChoiceGroupImageFactory or javax::microedition::lcdui::ChoiceGroupImageFactory.jclinit;
        return $jsf_ChoiceGroupImageFactory__instance;
    }
    method getImageArray_0() {
        return $!jf_imageArray;
    }
    method init_1($imageArray is copy) {
        $!jf_imgMultiOff = $imageArray[0];
        $!jf_imageArray[0] = $!jf_imgMultiOff;
        $!jf_imgMultiOn = $imageArray[1];
        $!jf_imageArray[1] = $!jf_imgMultiOn;
        $!jf_imgRadioOff = $imageArray[2];
        $!jf_imageArray[2] = $!jf_imgRadioOff;
        $!jf_imgRadioOn = $imageArray[3];
        $!jf_imageArray[3] = $!jf_imgRadioOn;
    }
}


JR.register('javax::microedition::lcdui::ChoiceGroupImageFactory', javax::microedition::lcdui::ChoiceGroupImageFactory);

