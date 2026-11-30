# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::SelectionHudPaintable;
my $jci_MultiSelectPaintable;

class org::allbinary::game::layer::MultiSelectPaintable is org::allbinary::game::layer::SelectionHudPaintable {
    has $.jf_rootNameList is rw = Any;
    has $.jf_totalCharArray is rw = Any;
    has $.jf_rootNamesString is rw = Any;
    has $.jf_TOTAL is rw = Any;
    has $.jf_backgroundColor is rw = 0;
    has $.jf_totalWidth is rw = 0;
    has $.jf_textLine2Y is rw = 0;

    submethod TWEAK() { $jci_MultiSelectPaintable or org::allbinary::game::layer::MultiSelectPaintable.jclinit; }

    method jclinit() {
        return if $jci_MultiSelectPaintable;
        $jci_MultiSelectPaintable = True;
        org::allbinary::game::layer::SelectionHudPaintable.jclinit;
    }

    method initFields_MultiSelectPaintable() {
        $!jf_rootNameList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_totalCharArray = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_CHAR_ARRAY;
        $!jf_rootNamesString = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_TOTAL = 'Total Selected: ';
        $!jf_backgroundColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_GREY.intValue_0();
        self;
    }
    method jinit_MultiSelectPaintable_0() {
        self.jinit_SelectionHudPaintable_0();
        self.initFields_MultiSelectPaintable();
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        self.org::allbinary::game::layer::SelectionHudPaintable::updateMeasurement_1($graphics);
        my $font = $graphics.getFont_0();
        $!jf_totalWidth = $font.stringWidth_1($!jf_TOTAL);
        $!jf_textLine2Y = (JR.arith('PLUS', self.jf_y, $font.getHeight_0()));
    }
    method update_1($list is copy) {
        self.clear_0();
        my $size = $list.size_0();
        $!jf_totalCharArray = self.getPrimitiveLongUtil_0().getCharArray_1($size);
        {
            my $index = JR.i32($list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $rtsLayer = $list.get_1($index);
            if ((!$!jf_rootNameList.contains_1($rtsLayer.getRootName_0()))) {
                $!jf_rootNameList.add_1($rtsLayer.getRootName_0());
            }
        }
        }
        my $COMMA_SEP = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COMMA_SEP;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        {
            my $index = JR.i32($!jf_rootNameList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $rootName = $!jf_rootNameList.get_1($index);
            $stringBuffer.append_1($rootName);
            if (($index != 0)) {
                $stringBuffer.append_1($COMMA_SEP);
            }
        }
        }
        $!jf_rootNamesString = $stringBuffer.toString_0();
    }
    method clear_0() {
        $!jf_rootNameList.clear_0();
    }
    method paint_1($graphics is copy) {
        $graphics.setColor_1($!jf_backgroundColor);
        $graphics.drawRect_4(self.getX_0(), self.jf_y, self.getWidth_0(), self.getHeight_0());
        $graphics.setColor_1(self.getColor_0());
        $graphics.drawString_4($!jf_TOTAL, self.jf_textX, self.jf_y, 0);
        $graphics.drawChars_6($!jf_totalCharArray, 0, self.getPrimitiveLongUtil_0().getCurrentTotalDigits_0(), JR.arith('PLUS', self.jf_textX, $!jf_totalWidth), self.jf_y, 0);
        $graphics.drawString_4($!jf_rootNamesString, self.jf_textX, $!jf_textLine2Y, 0);
    }
}


JR.register('org::allbinary::game::layer::MultiSelectPaintable', org::allbinary::game::layer::MultiSelectPaintable);

