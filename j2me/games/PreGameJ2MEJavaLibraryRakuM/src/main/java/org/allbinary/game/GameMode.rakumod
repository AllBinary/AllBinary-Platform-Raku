# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameMode;
my $jsf_GameMode__NONE = Any;
my $jsf_GameMode__SERVER = Any;
my $jsf_GameMode__CLIENT = Any;

class org::allbinary::game::GameMode is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_GameMode or org::allbinary::game::GameMode.jclinit; }

    method jclinit() {
        return if $jci_GameMode;
        $jci_GameMode = True;
        $jsf_GameMode__NONE = JR.c('org::allbinary::game::GameMode').new.jinit_GameMode_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_NULL_STRING);
        $jsf_GameMode__SERVER = JR.c('org::allbinary::game::GameMode').new.jinit_GameMode_1('Server');
        $jsf_GameMode__CLIENT = JR.c('org::allbinary::game::GameMode').new.jinit_GameMode_1('Client');
    }
    method jsget_NONE() is rw { $jci_GameMode or org::allbinary::game::GameMode.jclinit; $jsf_GameMode__NONE }
    method jsget_SERVER() is rw { $jci_GameMode or org::allbinary::game::GameMode.jclinit; $jsf_GameMode__SERVER }
    method jsget_CLIENT() is rw { $jci_GameMode or org::allbinary::game::GameMode.jclinit; $jsf_GameMode__CLIENT }

    method initFields_GameMode() {
        $!jf_name = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method jinit_GameMode_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_GameMode();
        self.setName_1($name);
        self;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method getName_0() {
        return $!jf_name;
    }
    method toString_0() {
        return self.getName_0();
    }
}


JR.register('org::allbinary::game::GameMode', org::allbinary::game::GameMode);

