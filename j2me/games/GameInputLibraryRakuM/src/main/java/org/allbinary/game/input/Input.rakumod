# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_Input;

class org::allbinary::game::input::Input is java::lang::Object {
    has $.jf_id is rw = 0;
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_Input or org::allbinary::game::input::Input.jclinit; }

    method jclinit() {
        return if $jci_Input;
        $jci_Input = True;
    }

    method initFields_Input() {
        $!jf_name = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method jinit_Input_2($id is copy, $name is copy) {
        self.jinit_Object_0();
        self.initFields_Input();
        self.setId_1($id);
        self.setName_1($name);
        self;
    }
    method getId_0() {
        return $!jf_id;
    }
    method setId_1($key is copy) {
        $!jf_id = $key;
    }
    method getName_0() {
        return $!jf_name;
    }
    method setName_1($keyName is copy) {
        $!jf_name = $keyName;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Name: ');
        $stringBuffer.append_1(self.getName_0());
        $stringBuffer.append_1(' Id: ');
        $stringBuffer.appendint_1(self.getId_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::input::Input', org::allbinary::game::input::Input);

