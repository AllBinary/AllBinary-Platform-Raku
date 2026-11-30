# Generated Code Do Not Modify
# package org.allbinary.business.advertisement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::advertisement::GameAdStateFactoryInterface;
my $jci_GameAdStateFactory;
my $jsf_GameAdStateFactory__instance = Any;

class org::allbinary::business::advertisement::GameAdStateFactory is java::lang::Object does org::allbinary::business::advertisement::GameAdStateFactoryInterface {
    has $.jf_gameAdStateArray is rw = Any;
    has $.jf_gameAdState is rw = Any;

    submethod TWEAK() { $jci_GameAdStateFactory or org::allbinary::business::advertisement::GameAdStateFactory.jclinit; }

    method jclinit() {
        return if $jci_GameAdStateFactory;
        $jci_GameAdStateFactory = True;
        $jsf_GameAdStateFactory__instance = JR.c('org::allbinary::business::advertisement::GameAdStateFactory').new.jinit_GameAdStateFactory_0();
    }
    method jsget_instance() is rw { $jci_GameAdStateFactory or org::allbinary::business::advertisement::GameAdStateFactory.jclinit; $jsf_GameAdStateFactory__instance }

    method initFields_GameAdStateFactory() {
        $!jf_gameAdStateArray = [JR.c('org::allbinary::game::GameAdState').new.jinit_GameAdState_1(JR.c('org::allbinary::business::advertisement::AppNameLicensingAdConfiguration').new.jinit_AppNameLicensingAdConfiguration_0()),];
        $!jf_gameAdState = $!jf_gameAdStateArray[0];
        self;
    }

    method jinit_GameAdStateFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameAdStateFactory();
        self;
    }
    method getInstance_0() {
        $jci_GameAdStateFactory or org::allbinary::business::advertisement::GameAdStateFactory.jclinit;
        return $jsf_GameAdStateFactory__instance;
    }
    method getCurrentInstance_0() {
        return $!jf_gameAdState;
    }
    method getInstanceForApp_1($softwareInformation is copy) {
        $!jf_gameAdState = $!jf_gameAdStateArray[0];
        return $!jf_gameAdStateArray[0];
    }
    method isEnabled_0() {
        return False;
    }
}


JR.register('org::allbinary::business::advertisement::GameAdStateFactory', org::allbinary::business::advertisement::GameAdStateFactory);

