# Generated Code Do Not Modify
# package org.allbinary.logic.system.os
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::os::OperatingSystemInterface;
my $jci_GenericOperatingSystem;

class org::allbinary::logic::system::os::GenericOperatingSystem is java::lang::Object does org::allbinary::logic::system::os::OperatingSystemInterface {
    has $.jf_osName is rw = Any;
    has $.jf_osArch is rw = Any;
    has $.jf_osVersion is rw = Any;
    has $.jf_characterSet is rw = Any;
    has $.jf_scalable is rw = False;

    submethod TWEAK() { $jci_GenericOperatingSystem or org::allbinary::logic::system::os::GenericOperatingSystem.jclinit; }

    method jclinit() {
        return if $jci_GenericOperatingSystem;
        $jci_GenericOperatingSystem = True;
    }

    method initFields_GenericOperatingSystem() {
        $!jf_characterSet = JR.c('org::allbinary::logic::java::character::CharacterSet').new.jinit_CharacterSet_0();
        $!jf_scalable = False;
        self;
    }
    method jinit_GenericOperatingSystem_0() {
        self.jinit_Object_0();
        self.initFields_GenericOperatingSystem();
        my $systemProperties = JR.c('org::allbinary::logic::system::os::SystemProperties').getInstance_0();
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        my $EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        if ($stringValidationUtil.isEmpty_1($systemProperties.getName_0())) {
            $!jf_osName = $EMPTY_STRING;
        } else {
            $!jf_osName = $systemProperties.getName_0();
        }
        if ($stringValidationUtil.isEmpty_1($systemProperties.getArch_0())) {
            $!jf_osArch = $EMPTY_STRING;
        } else {
            $!jf_osArch = $systemProperties.getArch_0();
        }
        if ($stringValidationUtil.isEmpty_1($systemProperties.getVersion_0())) {
            $!jf_osVersion = $EMPTY_STRING;
        } else {
            $!jf_osVersion = $systemProperties.getVersion_0();
        }
        self;
    }
    method getName_0() {
        return $!jf_osName;
    }
    method getVersion_0() {
        return $!jf_osVersion;
    }
    method getArch_0() {
        return $!jf_osArch;
    }
    method getCharacterSet_0() {
        return $!jf_characterSet;
    }
    method isOverScan_0() {
        return False;
    }
    method getOverScanXPercent_0() {
        return 100;
    }
    method getOverScanYPercent_0() {
        return 100;
    }
    method isScalable_0() {
        return $!jf_scalable;
    }
    method isAutoHide_0() {
        return False;
    }
    method toString_0() {
        my $NEW_LINE = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE;
        my $osBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $osBuffer.append_1("Operating System Info: \n");
        $osBuffer.append_1(self.getName_0());
        $osBuffer.append_1($NEW_LINE);
        $osBuffer.append_1(self.getArch_0());
        $osBuffer.append_1($NEW_LINE);
        $osBuffer.append_1(self.getVersion_0());
        $osBuffer.append_1($NEW_LINE);
        $osBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1(self.getCharacterSet_0()));
        $osBuffer.append_1($NEW_LINE);
        return $osBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::system::os::GenericOperatingSystem', org::allbinary::logic::system::os::GenericOperatingSystem);

