# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::game::MeteredGameObject;
need org::allbinary::input::automation::module::game::MagicGameObjectInterface;
my $jci_MagicGameObject;

class org::allbinary::input::automation::module::game::MagicGameObject is org::allbinary::input::automation::module::game::MeteredGameObject does org::allbinary::input::automation::module::game::MagicGameObjectInterface {
    has $.jf_MP_LABEL is rw = Any;

    submethod TWEAK() { $jci_MagicGameObject or org::allbinary::input::automation::module::game::MagicGameObject.jclinit; }

    method jclinit() {
        return if $jci_MagicGameObject;
        $jci_MagicGameObject = True;
        org::allbinary::input::automation::module::game::MeteredGameObject.jclinit;
    }

    method initFields_MagicGameObject() {
        $!jf_MP_LABEL = 'MP:';
        self;
    }
    method jinit_MagicGameObject_4($bufferedImage is copy, $minX is copy, $maxX is copy, $y is copy) {
        self.jinit_MeteredGameObject_4($bufferedImage, $minX, $maxX, $y);
        self.initFields_MagicGameObject();
        self;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        $stringBuffer.append_1($!jf_MP_LABEL);
        $stringBuffer.append_1(self.org::allbinary::input::automation::module::game::MeteredGameObject::toString_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::input::automation::module::game::MagicGameObject', org::allbinary::input::automation::module::game::MagicGameObject);

