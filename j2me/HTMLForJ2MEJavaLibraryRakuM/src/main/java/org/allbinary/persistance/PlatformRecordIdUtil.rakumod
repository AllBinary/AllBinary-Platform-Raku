# Generated Code Do Not Modify
# package org.allbinary.persistance
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlatformRecordIdUtil;
my $jsf_PlatformRecordIdUtil__instance = Any;

class org::allbinary::persistance::PlatformRecordIdUtil is java::lang::Object {
    has $.jf_PLATFORM_SHORT_NAME is rw = Any;

    submethod TWEAK() { $jci_PlatformRecordIdUtil or org::allbinary::persistance::PlatformRecordIdUtil.jclinit; }

    method jclinit() {
        return if $jci_PlatformRecordIdUtil;
        $jci_PlatformRecordIdUtil = True;
        $jsf_PlatformRecordIdUtil__instance = JR.c('org::allbinary::persistance::PlatformRecordIdUtil').new.jinit_PlatformRecordIdUtil_0();
    }
    method jsget_instance() is rw { $jci_PlatformRecordIdUtil or org::allbinary::persistance::PlatformRecordIdUtil.jclinit; $jsf_PlatformRecordIdUtil__instance }

    method initFields_PlatformRecordIdUtil() {
        $!jf_PLATFORM_SHORT_NAME = 'HTML';
        self;
    }

    method jinit_PlatformRecordIdUtil_0() {
        self.jinit_Object_0();
        self.initFields_PlatformRecordIdUtil();
        self;
    }
    method getInstance_0() {
        $jci_PlatformRecordIdUtil or org::allbinary::persistance::PlatformRecordIdUtil.jclinit;
        return $jsf_PlatformRecordIdUtil__instance;
    }
    method getRecordId_2($abeClientInformation is copy, $baseRecordId is copy) {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($abeClientInformation.toShortString_0()).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_UNDERSCORE).append_1($!jf_PLATFORM_SHORT_NAME).append_1($baseRecordId).toString_0();
    }
}


JR.register('org::allbinary::persistance::PlatformRecordIdUtil', org::allbinary::persistance::PlatformRecordIdUtil);

