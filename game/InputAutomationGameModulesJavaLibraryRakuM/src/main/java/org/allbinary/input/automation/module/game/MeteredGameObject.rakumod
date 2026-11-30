# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::game::MeteredGameObjectInterface;
my $jci_MeteredGameObject;

class org::allbinary::input::automation::module::game::MeteredGameObject is java::lang::Object does org::allbinary::input::automation::module::game::MeteredGameObjectInterface {
    has $.jf_ratios is rw = Any;
    has $.jf_good is rw = False;
    has $.jf_dropping is rw = False;
    has $.jf_minX is rw = Any;
    has $.jf_maxX is rw = Any;
    has $.jf_y is rw = Any;
    has $.jf_size is rw = Any;
    has $.jf_RATIOS_LABEL is rw = Any;
    has $.jf_IS_GOOD_LABEL is rw = Any;
    has $.jf_IS_DROPPPING_LABEL is rw = Any;

    submethod TWEAK() { $jci_MeteredGameObject or org::allbinary::input::automation::module::game::MeteredGameObject.jclinit; }

    method jclinit() {
        return if $jci_MeteredGameObject;
        $jci_MeteredGameObject = True;
    }

    method initFields_MeteredGameObject() {
        $!jf_good = False;
        $!jf_dropping = False;
        $!jf_RATIOS_LABEL = 'Ratios: ';
        $!jf_IS_GOOD_LABEL = 'isGood: ';
        $!jf_IS_DROPPPING_LABEL = 'isDropping: ';
        self;
    }
    method jinit_MeteredGameObject_4($bufferedImage is copy, $minX is copy, $maxX is copy, $y is copy) {
        self.jinit_Object_0();
        self.initFields_MeteredGameObject();
        self.setRatios_1(JR.newArray($bufferedImage.elems, Any));
        self.setMinX_1($minX);
        self.setMaxX_1($maxX);
        self.setY_1($y);
        self.setSize_1(JR.arith('MINUS', $maxX, $minX));
        {
            my $index = 0;
            loop (; ($index < $bufferedImage.elems); JR.inc('INT', $index, 1)) {
            my $nominator = JR.c('org::allbinary::input::automation::module::game::GraphicsAnalysisUtil').getNominator_4($bufferedImage[$index], self.getMinX_0(), self.getMaxX_0(), self.getY_0());
            self.getRatios_0()[$index] = JR.ddiv($nominator, self.getSize_0());
        }
        }
        if ((self.getRatios_0()[JR.i32($bufferedImage.elems - 1)].doubleValue_0() > JR.d(JR.f32(0.93e0)))) {
            self.setGood_1(True);
        } else {
            self.setGood_1(False);
        }
        if ((self.getRatios_0()[JR.i32($bufferedImage.elems - 1)].doubleValue_0() < self.getRatios_0()[0].doubleValue_0())) {
            self.setDropping_1(True);
        } else {
            self.setDropping_1(False);
        }
        self;
    }
    method isGood_0() {
        return $!jf_good;
    }
    method setGood_1($good is copy) {
        $!jf_good = $good;
    }
    method isDropping_0() {
        return $!jf_dropping;
    }
    method setDropping_1($dropping is copy) {
        $!jf_dropping = $dropping;
    }
    method getRatios_0() {
        return $!jf_ratios;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1($!jf_RATIOS_LABEL);
        {
            my $index = 0;
            loop (; ($index < self.getRatios_0().elems); JR.inc('INT', $index, 1)) {
            $stringBuffer.append_1(self.getRatios_0()[$index].toString_0());
            if (($index < JR.i32(self.getRatios_0().elems - 1))) {
                $stringBuffer.append_1($commonSeps.jf_COMMA_SEP);
            }
        }
        }
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1($!jf_IS_GOOD_LABEL);
        $stringBuffer.appendboolean_1(self.isGood_0());
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1($!jf_IS_DROPPPING_LABEL);
        $stringBuffer.appendboolean_1(self.isDropping_0());
        return $stringBuffer.toString_0();
    }
    method setRatios_1($ratios is copy) {
        $!jf_ratios = $ratios;
    }
    method getMinX_0() {
        return $!jf_minX;
    }
    method setMinX_1($minX is copy) {
        $!jf_minX = $minX;
    }
    method getMaxX_0() {
        return $!jf_maxX;
    }
    method setMaxX_1($maxX is copy) {
        $!jf_maxX = $maxX;
    }
    method getY_0() {
        return $!jf_y;
    }
    method setY_1($y is copy) {
        $!jf_y = $y;
    }
    method getSize_0() {
        return $!jf_size;
    }
    method setSize_1($size is copy) {
        $!jf_size = $size;
    }
}


JR.register('org::allbinary::input::automation::module::game::MeteredGameObject', org::allbinary::input::automation::module::game::MeteredGameObject);

