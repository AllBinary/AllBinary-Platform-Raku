# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.android
use v6.d;
need JR;
need java::lang::Object;
my $jci_AndroidSystemProperties;
my $jsf_AndroidSystemProperties__SINGLETON = Any;

class org::allbinary::logic::system::os::android::AndroidSystemProperties is java::lang::Object {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_AndroidSystemProperties or org::allbinary::logic::system::os::android::AndroidSystemProperties.jclinit; }

    method jclinit() {
        return if $jci_AndroidSystemProperties;
        $jci_AndroidSystemProperties = True;
        $jsf_AndroidSystemProperties__SINGLETON = JR.c('org::allbinary::logic::system::os::android::AndroidSystemProperties').new.jinit_AndroidSystemProperties_1(JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getContext_0());
    }
    method jsget_SINGLETON() is rw { $jci_AndroidSystemProperties or org::allbinary::logic::system::os::android::AndroidSystemProperties.jclinit; $jsf_AndroidSystemProperties__SINGLETON }

    method initFields_AndroidSystemProperties() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_AndroidSystemProperties or org::allbinary::logic::system::os::android::AndroidSystemProperties.jclinit;
        return $jsf_AndroidSystemProperties__SINGLETON;
    }
    method jinit_AndroidSystemProperties_1($context is copy) {
        self.jinit_Object_0();
        self.initFields_AndroidSystemProperties();
        self;
    }
    method getDeviceId_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method getDeviceSoftwareVersion_0() {
        return $!jf_commonStrings.jf_DISABLE;
    }
    method getLine1Number_0() {
        return $!jf_commonStrings.jf_DISABLE;
    }
    method getNetworkCountryIso_0() {
        return $!jf_commonStrings.jf_DISABLE;
    }
    method getNetworkOperator_0() {
        return $!jf_commonStrings.jf_DISABLE;
    }
    method getNetworkOperatorName_0() {
        return $!jf_commonStrings.jf_DISABLE;
    }
    method getSimCountryIso_0() {
        return $!jf_commonStrings.jf_DISABLE;
    }
    method getSimOperator_0() {
        return $!jf_commonStrings.jf_DISABLE;
    }
    method getSimOperatorName_0() {
        return $!jf_commonStrings.jf_DISABLE;
    }
    method getSimSerialNumber_0() {
        return $!jf_commonStrings.jf_DISABLE;
    }
    method getSubscriberId_0() {
        return $!jf_commonStrings.jf_DISABLE;
    }
    method getVoiceMailAlphaTag_0() {
        return $!jf_commonStrings.jf_DISABLE;
    }
    method getVoiceMailNumber_0() {
        return $!jf_commonStrings.jf_DISABLE;
    }
    method getNetworkType_0() {
        return JR.i32(-1);
    }
    method getPhoneType_0() {
        return JR.i32(-1);
    }
    method getBoard_0() {
        return JR.c('android::os::Build').jsget_BOARD;
    }
    method getBrand_0() {
        return JR.c('android::os::Build').jsget_BRAND;
    }
    method getDevice_0() {
        return JR.c('android::os::Build').jsget_DEVICE;
    }
    method getFingerprint_0() {
        return JR.c('android::os::Build').jsget_FINGERPRINT;
    }
    method getHost_0() {
        return JR.c('android::os::Build').jsget_HOST;
    }
    method getId_0() {
        return JR.c('android::os::Build').jsget_ID;
    }
    method getModel_0() {
        return JR.c('android::os::Build').jsget_MODEL;
    }
    method getProduct_0() {
        return JR.c('android::os::Build').jsget_PRODUCT;
    }
    method getTags_0() {
        return JR.c('android::os::Build').jsget_TAGS;
    }
    method getTime_0() {
        return JR.c('android::os::Build').jsget_TIME;
    }
    method getType_0() {
        return JR.c('android::os::Build').jsget_TYPE;
    }
    method getUser_0() {
        return JR.c('android::os::Build').jsget_USER;
    }
}


JR.register('org::allbinary::logic::system::os::android::AndroidSystemProperties', org::allbinary::logic::system::os::android::AndroidSystemProperties);

