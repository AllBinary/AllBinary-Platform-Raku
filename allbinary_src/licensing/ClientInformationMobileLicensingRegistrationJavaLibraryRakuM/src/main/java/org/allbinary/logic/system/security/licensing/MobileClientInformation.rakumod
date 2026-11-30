# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::security::licensing::AbeClientInformation;
my $jci_MobileClientInformation;
my $jsf_MobileClientInformation__DESC = 'Mobile';
my $jsf_MobileClientInformation__ANDROID_DESC = Any;

class org::allbinary::logic::system::security::licensing::MobileClientInformation is org::allbinary::logic::system::security::licensing::AbeClientInformation {

    submethod TWEAK() { $jci_MobileClientInformation or org::allbinary::logic::system::security::licensing::MobileClientInformation.jclinit; }

    method jclinit() {
        return if $jci_MobileClientInformation;
        $jci_MobileClientInformation = True;
        org::allbinary::logic::system::security::licensing::AbeClientInformation.jclinit;
        $jsf_MobileClientInformation__ANDROID_DESC = (JR.s('Android') ~ JR.s($jsf_MobileClientInformation__DESC));
    }
    method jsget_DESC() is rw { $jci_MobileClientInformation or org::allbinary::logic::system::security::licensing::MobileClientInformation.jclinit; $jsf_MobileClientInformation__DESC }
    method jsget_ANDROID_DESC() is rw { $jci_MobileClientInformation or org::allbinary::logic::system::security::licensing::MobileClientInformation.jclinit; $jsf_MobileClientInformation__ANDROID_DESC }

    method initFields_MobileClientInformation() {
        self;
    }
    method jinit_MobileClientInformation_4($name is copy, $version is copy, $specialName is copy, $shortName is copy) {
        self.jinit_AbeClientInformation_4($name, $version, JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($specialName).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1(JR.c('org::allbinary::logic::system::security::licensing::PartnerIdentifierFileUtil').getInstance_0().get_0()).toString_0(), $shortName);
        self.initFields_MobileClientInformation();
        my $string = self.getSpecialName_0();
        my $number = $string.substring_1(JR.i32($string.length_0() - 1));
        if ((!(JR.c('java::lang::Integer').getInteger_1($number)).defined)) {
            self.setHardSale_1(False);
        }
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        if (self.isHardSale_0()) {
            self.jf_logUtil.putF_3('Use Hard Coded Selling', self, $commonStrings.jf_CONSTRUCTOR);
        } else {
            self.jf_logUtil.putF_3('Don\'t Use Hard Coded Selling', self, $commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method toHashtable_0() {
        my $hashtable = self.org::allbinary::logic::system::security::licensing::AbeClientInformation::toHashtable_0();
        my $registrationConfiguration = JR.c('org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration').getInstance_0();
        $hashtable.put_2($registrationConfiguration.jf_NAME, $registrationConfiguration.getRegistrationCode_0());
        return $hashtable;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::MobileClientInformation', org::allbinary::logic::system::security::licensing::MobileClientInformation);

