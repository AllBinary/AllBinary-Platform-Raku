# Generated Code Do Not Modify
# package org.allbinary.business.advertisement
use v6.d;
need JR;
need java::lang::Object;
my $jci_AdConfiguration;

class org::allbinary::business::advertisement::AdConfiguration is java::lang::Object {
    has $.jf_INNERACTIVE is rw = Any;
    has $.jf_LEADBOLT is rw = Any;
    has $.jf_ADMOB is rw = Any;

    submethod TWEAK() { $jci_AdConfiguration or org::allbinary::business::advertisement::AdConfiguration.jclinit; }

    method jclinit() {
        return if $jci_AdConfiguration;
        $jci_AdConfiguration = True;
    }

    method initFields_AdConfiguration() {
        self;
    }
    method jinit_AdConfiguration_1($advertIdArray is copy) {
        self.jinit_Object_0();
        self.initFields_AdConfiguration();
        $!jf_INNERACTIVE = $advertIdArray[0];
        $!jf_ADMOB = $advertIdArray[1];
        $!jf_LEADBOLT = $advertIdArray[2];
        self;
    }
    method getValidAdSpots_0() {
        return JR.newArray(0, Any);
    }
    method process_1($gameState is copy) {
    }
    method processDemo_1($state is copy) {
    }
    method setShowAds_0() {
    }
    method setToggleAds_1($showAds is copy) {
    }
    method isShowAds_0() {
        return True;
    }
}


JR.register('org::allbinary::business::advertisement::AdConfiguration', org::allbinary::business::advertisement::AdConfiguration);

