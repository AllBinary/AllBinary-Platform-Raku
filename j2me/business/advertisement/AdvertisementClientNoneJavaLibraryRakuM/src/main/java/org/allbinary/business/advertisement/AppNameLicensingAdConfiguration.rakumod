# Generated Code Do Not Modify
# package org.allbinary.business.advertisement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::advertisement::AdConfiguration;
my $jci_AppNameLicensingAdConfiguration;

class org::allbinary::business::advertisement::AppNameLicensingAdConfiguration is org::allbinary::business::advertisement::AdConfiguration {

    submethod TWEAK() { $jci_AppNameLicensingAdConfiguration or org::allbinary::business::advertisement::AppNameLicensingAdConfiguration.jclinit; }

    method jclinit() {
        return if $jci_AppNameLicensingAdConfiguration;
        $jci_AppNameLicensingAdConfiguration = True;
        org::allbinary::business::advertisement::AdConfiguration.jclinit;
    }

    method initFields_AppNameLicensingAdConfiguration() {
        self;
    }
    method jinit_AppNameLicensingAdConfiguration_0() {
        self.jinit_AdConfiguration_1([JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING,]);
        self.initFields_AppNameLicensingAdConfiguration();
        self;
    }
}


JR.register('org::allbinary::business::advertisement::AppNameLicensingAdConfiguration', org::allbinary::business::advertisement::AppNameLicensingAdConfiguration);

