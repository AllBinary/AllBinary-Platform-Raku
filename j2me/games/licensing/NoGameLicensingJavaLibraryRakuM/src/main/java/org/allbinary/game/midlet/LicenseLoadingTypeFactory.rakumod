# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseLoadingTypeFactory;
my $jsf_LicenseLoadingTypeFactory__instance = Any;

class org::allbinary::game::midlet::LicenseLoadingTypeFactory is java::lang::Object {
    has $.jf_INITIAL_LOADING is rw = Any;
    has $.jf_GAME_START is rw = Any;
    has $.jf_LOGIN is rw = Any;
    has $.jf_OTHER is rw = Any;

    submethod TWEAK() { $jci_LicenseLoadingTypeFactory or org::allbinary::game::midlet::LicenseLoadingTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_LicenseLoadingTypeFactory;
        $jci_LicenseLoadingTypeFactory = True;
        $jsf_LicenseLoadingTypeFactory__instance = JR.c('org::allbinary::game::midlet::LicenseLoadingTypeFactory').new.jinit_LicenseLoadingTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_LicenseLoadingTypeFactory or org::allbinary::game::midlet::LicenseLoadingTypeFactory.jclinit; $jsf_LicenseLoadingTypeFactory__instance }

    method initFields_LicenseLoadingTypeFactory() {
        $!jf_INITIAL_LOADING = JR.c('org::allbinary::game::midlet::LicenseLoadingType').new.jinit_LicenseLoadingType_1('Initial Loading');
        $!jf_GAME_START = JR.c('org::allbinary::game::midlet::LicenseLoadingType').new.jinit_LicenseLoadingType_1('Game Start');
        $!jf_LOGIN = JR.c('org::allbinary::game::midlet::LicenseLoadingType').new.jinit_LicenseLoadingType_1('Login');
        $!jf_OTHER = JR.c('org::allbinary::game::midlet::LicenseLoadingType').new.jinit_LicenseLoadingType_1('Other/Usually The First Non Demo Level');
        self;
    }

    method jinit_LicenseLoadingTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_LicenseLoadingTypeFactory();
        self;
    }
    method getIntance_0() {
        $jci_LicenseLoadingTypeFactory or org::allbinary::game::midlet::LicenseLoadingTypeFactory.jclinit;
        return $jsf_LicenseLoadingTypeFactory__instance;
    }
}


JR.register('org::allbinary::game::midlet::LicenseLoadingTypeFactory', org::allbinary::game::midlet::LicenseLoadingTypeFactory);

