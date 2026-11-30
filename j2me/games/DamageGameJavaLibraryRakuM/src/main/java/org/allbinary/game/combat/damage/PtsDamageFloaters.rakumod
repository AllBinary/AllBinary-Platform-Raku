# Generated Code Do Not Modify
# package org.allbinary.game.combat.damage
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::combat::damage::DamageFloaters;
my $jci_PtsDamageFloaters;
my $jsf_PtsDamageFloaters__basicColorArrayIndexer = Any;

class org::allbinary::game::combat::damage::PtsDamageFloaters is org::allbinary::game::combat::damage::DamageFloaters {
    has $.jf_basicSetColorUtil is rw = Any;
    has $.jf_layerInterface is rw = Any;
    has $.jf_lastDamage is rw = Any;
    has $.jf_lastDamageString is rw = Any;
    has $.jf_lastDamageStringSizeArray is rw = Any;
    has $.jf_circularIndexUtil is rw = Any;
    has $.jf_primitiveLongUtil is rw = Any;
    has $.jf_myRandomFactory is rw = Any;

    submethod TWEAK() { $jci_PtsDamageFloaters or org::allbinary::game::combat::damage::PtsDamageFloaters.jclinit; }

    method jclinit() {
        return if $jci_PtsDamageFloaters;
        $jci_PtsDamageFloaters = True;
        org::allbinary::game::combat::damage::DamageFloaters.jclinit;
        $jsf_PtsDamageFloaters__basicColorArrayIndexer = JR.c('org::allbinary::graphics::color::BasicColorArrayIndexer').new.jinit_BasicColorArrayIndexer_1([JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_RED, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_YELLOW, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLUE,]);
    }
    method jsget_basicColorArrayIndexer() is rw { $jci_PtsDamageFloaters or org::allbinary::game::combat::damage::PtsDamageFloaters.jclinit; $jsf_PtsDamageFloaters__basicColorArrayIndexer }

    method initFields_PtsDamageFloaters() {
        $!jf_basicSetColorUtil = JR.c('org::allbinary::graphics::color::BasicColorSetUtil').getInstance_0();
        $!jf_lastDamage = JR.newArray(5, 0);
        $!jf_lastDamageString = JR.newArray2(5, 0, 0);
        $!jf_lastDamageStringSizeArray = JR.newArray(5, 0);
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(5);
        $!jf_myRandomFactory = JR.c('org::allbinary::game::rand::MyRandomFactory').getInstance_0();
        self;
    }
    method jinit_PtsDamageFloaters_1($layerInterface is copy) {
        self.jinit_DamageFloaters_0();
        self.initFields_PtsDamageFloaters();
        $!jf_primitiveLongUtil = JR.c('org::allbinary::logic::math::PrimitiveLongUtil').createPowerOfTen_1(100000);
        $!jf_layerInterface = $layerInterface;
        my $CHAR_ARRAY = JR.c('org::allbinary::logic::java::character::CharArrayFactory').getInstance_0().getZeroCharArray_0();
        {
            my $index = JR.i32($!jf_lastDamageString.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $!jf_lastDamageString[$index] = $CHAR_ARRAY;
        }
        }
        self;
    }
    method add_1($damage is copy) {
        my $index = $!jf_circularIndexUtil.getIndex_0();
        $!jf_lastDamage[$index] = $damage;
        $!jf_lastDamageString[$index] = $!jf_primitiveLongUtil.getCharArray_1($!jf_lastDamage[$index]);
        $!jf_lastDamageStringSizeArray[$index] = $!jf_primitiveLongUtil.getCurrentTotalDigits_0();
        $!jf_circularIndexUtil.next_0();
    }
    method paint_1($graphics is copy) {
        my $viewPosition = $!jf_layerInterface.getViewPosition_0();
        my $x = $viewPosition.getX_0();
        my $y = $viewPosition.getY_0();
        {
            my $index = JR.i32($!jf_lastDamage.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            if (($!jf_lastDamage[$index] != 0)) {
                my $delta = JR.i32(10 * (JR.i32($index + 2)));
                $!jf_basicSetColorUtil.setBasicColorP_2($graphics, $jsf_PtsDamageFloaters__basicColorArrayIndexer.get_0());
                $graphics.drawChars_6($!jf_lastDamageString[$index], 0, $!jf_lastDamageStringSizeArray[$index], JR.i32($x - $!jf_myRandomFactory.getNextInt_1($delta)), JR.i32($y - $delta), 0);
                $jsf_PtsDamageFloaters__basicColorArrayIndexer.next_0();
            }
            $!jf_lastDamage[$index] = 0;
        }
        }
    }
}


JR.register('org::allbinary::game::combat::damage::PtsDamageFloaters', org::allbinary::game::combat::damage::PtsDamageFloaters);

