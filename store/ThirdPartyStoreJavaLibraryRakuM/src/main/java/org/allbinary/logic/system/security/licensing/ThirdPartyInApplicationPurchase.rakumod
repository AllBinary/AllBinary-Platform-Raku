# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::security::licensing::ThirdPartyInApplicationPurchaseInterface;
my $jci_ThirdPartyInApplicationPurchase;

class org::allbinary::logic::system::security::licensing::ThirdPartyInApplicationPurchase is java::lang::Object does org::allbinary::logic::system::security::licensing::ThirdPartyInApplicationPurchaseInterface {

    submethod TWEAK() { $jci_ThirdPartyInApplicationPurchase or org::allbinary::logic::system::security::licensing::ThirdPartyInApplicationPurchase.jclinit; }

    method jclinit() {
        return if $jci_ThirdPartyInApplicationPurchase;
        $jci_ThirdPartyInApplicationPurchase = True;
    }

    method initFields_ThirdPartyInApplicationPurchase() {
        self;
    }

    method jinit_ThirdPartyInApplicationPurchase_0() {
        self.jinit_Object_0();
        self.initFields_ThirdPartyInApplicationPurchase();
        self;
    }
    method isPurchased_1($lockableFeature is copy) {
        return False;
    }
    method onCreate_2($anyType is copy, $stateObject is copy) {
    }
    method onDestroy_0() {
    }
    method onStart_0() {
    }
    method onActivityResult_3($requestCode is copy, $resultCode is copy, $dataObject is copy) {
    }
    method onSaveInstanceState_1($anyType is copy) {
    }
    method onStop_0() {
    }
    method requestPurchase_1($lockableFeature is copy) {
    }
    method requestReceipts_0() {
    }
    method add_1($lockableFeature is copy) {
    }
    method getUserName_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method isEnabled_0() {
        return False;
    }
    method requestProducts_0() {
    }
}


JR.register('org::allbinary::logic::system::security::licensing::ThirdPartyInApplicationPurchase', org::allbinary::logic::system::security::licensing::ThirdPartyInApplicationPurchase);

