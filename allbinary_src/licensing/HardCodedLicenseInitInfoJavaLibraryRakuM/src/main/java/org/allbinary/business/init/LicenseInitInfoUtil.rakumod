# Generated Code Do Not Modify
# package org.allbinary.business.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseInitInfoUtil;
my $jsf_LicenseInitInfoUtil__instance = Any;

class org::allbinary::business::init::LicenseInitInfoUtil is java::lang::Object {
    has $.jf_INITFILENAME is rw = Any;
    has $.jf_ABOUT is rw = Any;
    has $.jf_PRIVACY_POLICY is rw = Any;
    has $.jf_OFFICIAL_ALLBINARY_SERVICES_SERVER is rw = Any;

    submethod TWEAK() { $jci_LicenseInitInfoUtil or org::allbinary::business::init::LicenseInitInfoUtil.jclinit; }

    method jclinit() {
        return if $jci_LicenseInitInfoUtil;
        $jci_LicenseInitInfoUtil = True;
        $jsf_LicenseInitInfoUtil__instance = JR.c('org::allbinary::business::init::LicenseInitInfoUtil').new.jinit_LicenseInitInfoUtil_0();
    }
    method jsget_instance() is rw { $jci_LicenseInitInfoUtil or org::allbinary::business::init::LicenseInitInfoUtil.jclinit; $jsf_LicenseInitInfoUtil__instance }

    method initFields_LicenseInitInfoUtil() {
        $!jf_INITFILENAME = 'licenseinitdata.dat';
        $!jf_ABOUT = 'about';
        $!jf_PRIVACY_POLICY = 'privacy_policy';
        $!jf_OFFICIAL_ALLBINARY_SERVICES_SERVER = 'https://services.allbinary.com/LicServ/serverssl.php';
        self;
    }
    method getInstance_0() {
        $jci_LicenseInitInfoUtil or org::allbinary::business::init::LicenseInitInfoUtil.jclinit;
        return $jsf_LicenseInitInfoUtil__instance;
    }
    method setFilePath_1($filePath is copy) {
    }
    method jinit_LicenseInitInfoUtil_0() {
        self.jinit_Object_0();
        self.initFields_LicenseInitInfoUtil();
        self;
    }
    method write_1($initData is copy) {
    }
    method read_0() {
        return self.readAgain_1(0);
    }
    method readAgain_1($initializeCounter is copy) {
        my $licenseInitInfo = JR.c('org::allbinary::business::init::LicenseInitInfo').new.jinit_LicenseInitInfo_0();
        $licenseInitInfo.clearServers_0();
        $licenseInitInfo.addServer_1($!jf_OFFICIAL_ALLBINARY_SERVICES_SERVER);
        return $licenseInitInfo;
    }
}


JR.register('org::allbinary::business::init::LicenseInitInfoUtil', org::allbinary::business::init::LicenseInitInfoUtil);

