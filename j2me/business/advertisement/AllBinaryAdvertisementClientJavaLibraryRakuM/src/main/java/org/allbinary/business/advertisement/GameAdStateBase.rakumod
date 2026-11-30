# Generated Code Do Not Modify
# package org.allbinary.business.advertisement
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameAdStateBase;

class org::allbinary::business::advertisement::GameAdStateBase is java::lang::Object {
    has $.jf_adConfigurationP is rw = Any;
    has $.jf_advertisementsP is rw = Any;
    has $.jf_okayToShowAdsP is rw = False;

    submethod TWEAK() { $jci_GameAdStateBase or org::allbinary::business::advertisement::GameAdStateBase.jclinit; }

    method jclinit() {
        return if $jci_GameAdStateBase;
        $jci_GameAdStateBase = True;
    }

    method initFields_GameAdStateBase() {
        $!jf_advertisementsP = JR.c('org::allbinary::business::advertisement::Advertisements').new.jinit_Advertisements_0();
        self;
    }
    method jinit_GameAdStateBase_1($adConfiguration is copy) {
        self.jinit_Object_0();
        self.initFields_GameAdStateBase();
        $!jf_adConfigurationP = $adConfiguration;
        self;
    }
    method initViewArray_1($viewArray is copy) {
    }
    method onStart_1($anyType is copy) {
        self.init_0();
    }
    method init_0() {
    }
    method isShowingAtLocation_1($location is copy) {
        return False;
    }
    method isShowingAt_0() {
        return False;
    }
    method show_0() {
    }
    method hide_0() {
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method processAdState_2($gameState is copy, $gameType is copy) {
    }
    method processPageAdState_0() {
    }
    method playingAdState_0() {
    }
    method playingAdStateWH_2($width is copy, $height is copy) {
    }
    method notPlayingAdState_0() {
    }
    method setGameIsReady_1($gameIsReady is copy) {
    }
    method isGameIsReady_0() {
        return False;
    }
    method getAdvertisements_0() {
        return $!jf_advertisementsP;
    }
    method getAdConfiguration_0() {
        return $!jf_adConfigurationP;
    }
    method isOkayToShowPageAd_0() {
        return False;
    }
    method setOkayToShowAds_1($okayToShowAds is copy) {
        $!jf_okayToShowAdsP = $okayToShowAds;
    }
    method isOkayToShowAds_0() {
        return $!jf_okayToShowAdsP;
    }
    method isEnabled_0() {
        return False;
    }
}


JR.register('org::allbinary::business::advertisement::GameAdStateBase', org::allbinary::business::advertisement::GameAdStateBase);

