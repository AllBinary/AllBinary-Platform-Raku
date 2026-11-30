# Generated Code Do Not Modify
# package org.allbinary
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllBinaryAndroidGameInitializationUtil;

class org::allbinary::AllBinaryAndroidGameInitializationUtil is java::lang::Object {

    submethod TWEAK() { $jci_AllBinaryAndroidGameInitializationUtil or org::allbinary::AllBinaryAndroidGameInitializationUtil.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryAndroidGameInitializationUtil;
        $jci_AllBinaryAndroidGameInitializationUtil = True;
    }

    method initFields_AllBinaryAndroidGameInitializationUtil() {
        self;
    }

    method jinit_AllBinaryAndroidGameInitializationUtil_0() {
        self.jinit_Object_0();
        self.initFields_AllBinaryAndroidGameInitializationUtil();
        self;
    }
    method init_0() {
        $jci_AllBinaryAndroidGameInitializationUtil or org::allbinary::AllBinaryAndroidGameInitializationUtil.jclinit;
        my $resourceUtil = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0();
        my $androidResources = JR.c('org::allbinary::AndroidResources').getInstance_0();
        my $licenseInitInfoUtil = JR.c('org::allbinary::business::init::LicenseInitInfoUtil').getInstance_0();
        $resourceUtil.addResource_2($licenseInitInfoUtil.jf_INITFILENAME, JR.c('java::lang::Integer').valueOf_1($androidResources.jf_raw.jf_licenseinitdata));
        $resourceUtil.addResource_2(JR.c('org::allbinary::logic::system::security::licensing::PartnerIdentifierFileUtil').getInstance_0().jf_FILE_NAME, JR.c('java::lang::Integer').valueOf_1($androidResources.jf_raw.jf_partner));
        $resourceUtil.addResource_2($licenseInitInfoUtil.jf_ABOUT, JR.c('java::lang::Integer').valueOf_1($androidResources.jf_raw.jf_about));
    }
}


JR.register('org::allbinary::AllBinaryAndroidGameInitializationUtil', org::allbinary::AllBinaryAndroidGameInitializationUtil);

