# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.android
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::os::GenericOperatingSystem;
my $jci_AndroidOS;

class org::allbinary::logic::system::os::android::AndroidOS is org::allbinary::logic::system::os::GenericOperatingSystem {
    has $.jf_stringBuffer is rw = Any;
    has $.jf_DEVICE_ID is rw = Any;
    has $.jf_DEVICE_SOFTWARE_VERSION is rw = Any;
    has $.jf_LINE_1_NUMBER is rw = Any;
    has $.jf_OUYA is rw = Any;

    submethod TWEAK() { $jci_AndroidOS or org::allbinary::logic::system::os::android::AndroidOS.jclinit; }

    method jclinit() {
        return if $jci_AndroidOS;
        $jci_AndroidOS = True;
        org::allbinary::logic::system::os::GenericOperatingSystem.jclinit;
    }

    method initFields_AndroidOS() {
        $!jf_stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $!jf_DEVICE_ID = 'DeviceId';
        $!jf_DEVICE_SOFTWARE_VERSION = 'DeviceSoftwareVersion';
        $!jf_LINE_1_NUMBER = 'Line1Number';
        $!jf_OUYA = 'ouya';
        self;
    }
    method jinit_AndroidOS_0() {
        self.jinit_GenericOperatingSystem_0();
        self.initFields_AndroidOS();
        my $SDK_VERSION = JR.c('org::allbinary::android::AndroidInfoFactory').getInstance_0().getVersion_0();
        if (($SDK_VERSION > 10)) {
            self.jf_scalable = True;
        }
        my $properties = JR.c('org::allbinary::logic::system::os::android::AndroidSystemProperties').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_stringBuffer.append_1($!jf_DEVICE_ID);
        $!jf_stringBuffer.append_1($commonStrings.jf_EQUALS);
        $!jf_stringBuffer.append_1($properties.getDeviceId_0());
        $!jf_stringBuffer.append_1($commonStrings.jf_SPACE);
        $!jf_stringBuffer.append_1($!jf_DEVICE_SOFTWARE_VERSION);
        $!jf_stringBuffer.append_1($commonStrings.jf_EQUALS);
        $!jf_stringBuffer.append_1($properties.getDeviceSoftwareVersion_0());
        $!jf_stringBuffer.append_1($commonStrings.jf_SPACE);
        $!jf_stringBuffer.append_1($!jf_LINE_1_NUMBER);
        $!jf_stringBuffer.append_1($commonStrings.jf_EQUALS);
        $!jf_stringBuffer.append_1($properties.getLine1Number_0());
        $!jf_stringBuffer.append_1($commonStrings.jf_SPACE);
        $!jf_stringBuffer.append_1('NetworkCountryIso');
        $!jf_stringBuffer.append_1($commonStrings.jf_EQUALS);
        $!jf_stringBuffer.append_1($properties.getNetworkCountryIso_0());
        $!jf_stringBuffer.append_1($commonStrings.jf_SPACE);
        $!jf_stringBuffer.append_1('NetworkOperator');
        $!jf_stringBuffer.append_1($commonStrings.jf_EQUALS);
        $!jf_stringBuffer.append_1($properties.getNetworkOperator_0());
        $!jf_stringBuffer.append_1($commonStrings.jf_SPACE);
        $!jf_stringBuffer.append_1('NetworkOperatorName');
        $!jf_stringBuffer.append_1($commonStrings.jf_EQUALS);
        $!jf_stringBuffer.append_1($properties.getNetworkOperatorName_0());
        $!jf_stringBuffer.append_1($commonStrings.jf_SPACE);
        $!jf_stringBuffer.append_1('NetworkType');
        $!jf_stringBuffer.append_1($commonStrings.jf_EQUALS);
        $!jf_stringBuffer.appendint_1($properties.getNetworkType_0());
        $!jf_stringBuffer.append_1($commonStrings.jf_SPACE);
        $!jf_stringBuffer.append_1('PhoneType');
        $!jf_stringBuffer.append_1($commonStrings.jf_EQUALS);
        $!jf_stringBuffer.appendint_1($properties.getPhoneType_0());
        $!jf_stringBuffer.append_1($commonStrings.jf_SPACE);
        $!jf_stringBuffer.append_1('SimCountryIso');
        $!jf_stringBuffer.append_1($commonStrings.jf_EQUALS);
        $!jf_stringBuffer.append_1($properties.getSimCountryIso_0());
        $!jf_stringBuffer.append_1($commonStrings.jf_SPACE);
        $!jf_stringBuffer.append_1('SimOperator');
        $!jf_stringBuffer.append_1($commonStrings.jf_EQUALS);
        $!jf_stringBuffer.append_1($properties.getSimOperator_0());
        $!jf_stringBuffer.append_1($commonStrings.jf_SPACE);
        $!jf_stringBuffer.append_1('SimOperatorName');
        $!jf_stringBuffer.append_1($commonStrings.jf_EQUALS);
        $!jf_stringBuffer.append_1($properties.getSimOperatorName_0());
        $!jf_stringBuffer.append_1($commonStrings.jf_SPACE);
        $!jf_stringBuffer.append_1('SimSerialNumber');
        $!jf_stringBuffer.append_1($commonStrings.jf_EQUALS);
        $!jf_stringBuffer.append_1($properties.getSimSerialNumber_0());
        $!jf_stringBuffer.append_1($commonStrings.jf_SPACE);
        $!jf_stringBuffer.append_1('SubscriberId');
        $!jf_stringBuffer.append_1($commonStrings.jf_EQUALS);
        $!jf_stringBuffer.append_1($properties.getSubscriberId_0());
        $!jf_stringBuffer.append_1($commonStrings.jf_SPACE);
        $!jf_stringBuffer.append_1('VoiceMailAlphaTag');
        $!jf_stringBuffer.append_1($commonStrings.jf_EQUALS);
        $!jf_stringBuffer.append_1($properties.getVoiceMailAlphaTag_0());
        $!jf_stringBuffer.append_1($commonStrings.jf_SPACE);
        $!jf_stringBuffer.append_1('VoiceMailNumber');
        $!jf_stringBuffer.append_1($commonStrings.jf_EQUALS);
        $!jf_stringBuffer.append_1($properties.getVoiceMailNumber_0());
        $!jf_stringBuffer.append_1($commonStrings.jf_SPACE);
        self;
    }
    method isOverScan_0() {
        my $properties = JR.c('org::allbinary::logic::system::os::android::AndroidSystemProperties').getInstance_0();
        if (($properties.getDevice_0().toLowerCase_0().indexOf_1($!jf_OUYA) >= 0)) {
            return True;
        }
        return False;
    }
    method getOverScanXPercent_0() {
        return 90;
    }
    method getOverScanYPercent_0() {
        return 90;
    }
    method toString_0() {
        my $osBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $osBuffer.append_1(self.org::allbinary::logic::system::os::GenericOperatingSystem::toString_0());
        $osBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $osBuffer.append_1("Other System Info: \n");
        $osBuffer.append_1($!jf_stringBuffer.toString_0());
        return $osBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::system::os::android::AndroidOS', org::allbinary::logic::system::os::android::AndroidOS);

