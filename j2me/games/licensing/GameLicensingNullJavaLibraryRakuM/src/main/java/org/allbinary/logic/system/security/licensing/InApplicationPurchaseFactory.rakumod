# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_InApplicationPurchaseFactory;
my $jsf_InApplicationPurchaseFactory__instance = Any;

class org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory is java::lang::Object {

    submethod TWEAK() { $jci_InApplicationPurchaseFactory or org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory.jclinit; }

    method jclinit() {
        return if $jci_InApplicationPurchaseFactory;
        $jci_InApplicationPurchaseFactory = True;
        $jsf_InApplicationPurchaseFactory__instance = JR.c('org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory').new.jinit_InApplicationPurchaseFactory_0();
    }
    method jsget_instance() is rw { $jci_InApplicationPurchaseFactory or org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory.jclinit; $jsf_InApplicationPurchaseFactory__instance }

    method initFields_InApplicationPurchaseFactory() {
        self;
    }
    method getInstance_0() {
        $jci_InApplicationPurchaseFactory or org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory.jclinit;
        return $jsf_InApplicationPurchaseFactory__instance;
    }
    method jinit_InApplicationPurchaseFactory_0() {
        self.jinit_Object_0();
        self.initFields_InApplicationPurchaseFactory();
        self;
    }
    method init_2($anyType is copy, $stateObject is copy) {
    }
    method onCreate_2($anyType is copy, $stateObject is copy) {
    }
    method onStart_0() {
    }
    method onResult_3($requestCode is copy, $resultCode is copy, $data is copy) {
    }
    method onSaveState_1($anyType is copy) {
    }
    method onStop_0() {
    }
    method onDestroy_0() {
    }
    method purchase_1($lockableFeature is copy) {
    }
    method isPurchased_1($lockableFeature is copy) {
        return False;
    }
    method add_1($lockableFeature is copy) {
    }
    method getUserName_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method isEnabled_0() {
        return False;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory', org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory);

