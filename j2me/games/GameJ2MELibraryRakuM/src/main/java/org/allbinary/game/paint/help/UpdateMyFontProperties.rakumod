# Generated Code Do Not Modify
# package org.allbinary.game.paint.help
use v6.d;
need JR;
need java::lang::Object;
my $jci_UpdateMyFontProperties;

class org::allbinary::game::paint::help::UpdateMyFontProperties is java::lang::Object {
    has $.jf_actionStringArray is rw = Any;
    has $.jf_keymappingBeginWidthArray is rw = Any;
    has $.jf_actionStringDeltaXArray is rw = Any;
    has $.jf_inputDeltaXArray is rw = Any;
    has $.jf_sepArray is rw = Any;
    has $.jf_sepWidthArray is rw = Any;
    has $.jf_charHeight is rw = 0;

    submethod TWEAK() { $jci_UpdateMyFontProperties or org::allbinary::game::paint::help::UpdateMyFontProperties.jclinit; }

    method jclinit() {
        return if $jci_UpdateMyFontProperties;
        $jci_UpdateMyFontProperties = True;
    }

    method initFields_UpdateMyFontProperties() {
        $!jf_actionStringArray = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getArrayInstance_0();
        $!jf_keymappingBeginWidthArray = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY;
        $!jf_actionStringDeltaXArray = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY;
        $!jf_inputDeltaXArray = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY_ARRAY;
        $!jf_sepArray = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_ONE_EMPTY_STRING_ARRAY_OF_ARRAYS;
        $!jf_sepWidthArray = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY_ARRAY;
        self;
    }

    method jinit_UpdateMyFontProperties_0() {
        self.jinit_Object_0();
        self.initFields_UpdateMyFontProperties();
        self;
    }
}


JR.register('org::allbinary::game::paint::help::UpdateMyFontProperties', org::allbinary::game::paint::help::UpdateMyFontProperties);

