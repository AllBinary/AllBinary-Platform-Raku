# Generated Code Do Not Modify
# package org.allbinary.game.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameConfigurationTextInput;
my $jsf_GameConfigurationTextInput__hashtable = Any;
my $jsf_GameConfigurationTextInput__SIMULATOR_IP = Any;
my $jsf_GameConfigurationTextInput__SIMULATOR_PORT = Any;

class org::allbinary::game::configuration::GameConfigurationTextInput is java::lang::Object {
    has $.jf_label is rw = Any;
    has $.jf_text is rw = Any;

    submethod TWEAK() { $jci_GameConfigurationTextInput or org::allbinary::game::configuration::GameConfigurationTextInput.jclinit; }

    method jclinit() {
        return if $jci_GameConfigurationTextInput;
        $jci_GameConfigurationTextInput = True;
        $jsf_GameConfigurationTextInput__hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        $jsf_GameConfigurationTextInput__SIMULATOR_IP = JR.c('org::allbinary::game::configuration::GameConfigurationTextInput').new.jinit_GameConfigurationTextInput_2('IP: ', '192.168.1.3');
        $jsf_GameConfigurationTextInput__SIMULATOR_PORT = JR.c('org::allbinary::game::configuration::GameConfigurationTextInput').new.jinit_GameConfigurationTextInput_2('Port: ', '8010');
    }
    method jsget_hashtable() is rw { $jci_GameConfigurationTextInput or org::allbinary::game::configuration::GameConfigurationTextInput.jclinit; $jsf_GameConfigurationTextInput__hashtable }
    method jsget_SIMULATOR_IP() is rw { $jci_GameConfigurationTextInput or org::allbinary::game::configuration::GameConfigurationTextInput.jclinit; $jsf_GameConfigurationTextInput__SIMULATOR_IP }
    method jsget_SIMULATOR_PORT() is rw { $jci_GameConfigurationTextInput or org::allbinary::game::configuration::GameConfigurationTextInput.jclinit; $jsf_GameConfigurationTextInput__SIMULATOR_PORT }

    method initFields_GameConfigurationTextInput() {
        $!jf_label = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_text = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method jinit_GameConfigurationTextInput_2($label is copy, $text is copy) {
        self.jinit_Object_0();
        self.initFields_GameConfigurationTextInput();
        self.setText_1($text);
        self.setLabel_1($label);
        $jsf_GameConfigurationTextInput__hashtable.put_2(self.getLabel_0(), self);
        self;
    }
    method update_1($textField is copy) {
        $jci_GameConfigurationTextInput or org::allbinary::game::configuration::GameConfigurationTextInput.jclinit;
        my $anyType = $textField.getLabel_0();
        my $gameConfigurationTextInput = $jsf_GameConfigurationTextInput__hashtable.get_1($anyType);
        $gameConfigurationTextInput.setText_1($textField.getString_0());
    }
    method setText_1($text is copy) {
        $!jf_text = $text;
    }
    method getText_0() {
        return $!jf_text;
    }
    method setLabel_1($label is copy) {
        $!jf_label = $label;
    }
    method getLabel_0() {
        return $!jf_label;
    }
    method getHashtable_0() {
        $jci_GameConfigurationTextInput or org::allbinary::game::configuration::GameConfigurationTextInput.jclinit;
        return $jsf_GameConfigurationTextInput__hashtable;
    }
}


JR.register('org::allbinary::game::configuration::GameConfigurationTextInput', org::allbinary::game::configuration::GameConfigurationTextInput);

