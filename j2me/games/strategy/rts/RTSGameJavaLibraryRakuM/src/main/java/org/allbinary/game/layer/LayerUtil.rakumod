# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_LayerUtil;
my $jsf_LayerUtil__HASHTABLE = 'Hashtable: ';

class org::allbinary::game::layer::LayerUtil is java::lang::Object {

    submethod TWEAK() { $jci_LayerUtil or org::allbinary::game::layer::LayerUtil.jclinit; }

    method jclinit() {
        return if $jci_LayerUtil;
        $jci_LayerUtil = True;
    }
    method jsget_HASHTABLE() is rw { $jci_LayerUtil or org::allbinary::game::layer::LayerUtil.jclinit; $jsf_LayerUtil__HASHTABLE }

    method initFields_LayerUtil() {
        self;
    }

    method jinit_LayerUtil_0() {
        self.jinit_Object_0();
        self.initFields_LayerUtil();
        self;
    }
    method toString_4($hashtable is copy, $x is copy, $y is copy, $z is copy) {
        $jci_LayerUtil or org::allbinary::game::layer::LayerUtil.jclinit;
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $positionStrings = JR.c('org::allbinary::math::PositionStrings').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($jsf_LayerUtil__HASHTABLE);
        $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($hashtable));
        $stringBuffer.append_1($commonSeps.jf_SPACE);
        $stringBuffer.append_1($positionStrings.jf_X_LABEL);
        $stringBuffer.appendint_1($x);
        $stringBuffer.append_1($commonSeps.jf_SPACE);
        $stringBuffer.append_1($positionStrings.jf_Y_LABEL);
        $stringBuffer.appendint_1($y);
        $stringBuffer.append_1($commonSeps.jf_SPACE);
        $stringBuffer.append_1($positionStrings.jf_Z_LABEL);
        $stringBuffer.appendint_1($z);
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::layer::LayerUtil', org::allbinary::game::layer::LayerUtil);

