# Generated Code Do Not Modify
# package org.allbinary.game.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameConfigurationSingleton;
my $jsf_GameConfigurationSingleton__SINGLETON = Any;

class org::allbinary::game::configuration::GameConfigurationSingleton is java::lang::Object {
    has $.jf_list is rw = Any;
    has $.jf_hashtable is rw = Any;

    submethod TWEAK() { $jci_GameConfigurationSingleton or org::allbinary::game::configuration::GameConfigurationSingleton.jclinit; }

    method jclinit() {
        return if $jci_GameConfigurationSingleton;
        $jci_GameConfigurationSingleton = True;
        $jsf_GameConfigurationSingleton__SINGLETON = JR.c('org::allbinary::game::configuration::GameConfigurationSingleton').new.jinit_GameConfigurationSingleton_0();
    }
    method jsget_SINGLETON() is rw { $jci_GameConfigurationSingleton or org::allbinary::game::configuration::GameConfigurationSingleton.jclinit; $jsf_GameConfigurationSingleton__SINGLETON }

    method initFields_GameConfigurationSingleton() {
        self;
    }
    method getInstance_0() {
        $jci_GameConfigurationSingleton or org::allbinary::game::configuration::GameConfigurationSingleton.jclinit;
        return $jsf_GameConfigurationSingleton__SINGLETON;
    }
    method jinit_GameConfigurationSingleton_0() {
        self.jinit_Object_0();
        self.initFields_GameConfigurationSingleton();
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        self;
    }
    method getInstanceByName_1($name is copy) {
        return $!jf_hashtable.get_1($name);
    }
    method getOptionsBasicArrayList_0() {
        return $!jf_list;
    }
    method add_1($gameConfiguration is copy) {
        $!jf_list.add_1($gameConfiguration);
    }
    method getHashtable_0() {
        return $!jf_hashtable;
    }
}


JR.register('org::allbinary::game::configuration::GameConfigurationSingleton', org::allbinary::game::configuration::GameConfigurationSingleton);

