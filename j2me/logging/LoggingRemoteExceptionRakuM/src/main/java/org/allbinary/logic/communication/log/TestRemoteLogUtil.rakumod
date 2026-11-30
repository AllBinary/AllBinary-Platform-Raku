# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_TestRemoteLogUtil;
my $jsf_TestRemoteLogUtil__PATH = "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\";

class org::allbinary::logic::communication::log::TestRemoteLogUtil is java::lang::Object {

    submethod TWEAK() { $jci_TestRemoteLogUtil or org::allbinary::logic::communication::log::TestRemoteLogUtil.jclinit; }

    method jclinit() {
        return if $jci_TestRemoteLogUtil;
        $jci_TestRemoteLogUtil = True;
    }
    method jsget_PATH() is rw { $jci_TestRemoteLogUtil or org::allbinary::logic::communication::log::TestRemoteLogUtil.jclinit; $jsf_TestRemoteLogUtil__PATH }

    method initFields_TestRemoteLogUtil() {
        self;
    }
    method jinit_TestRemoteLogUtil_0() {
        self.jinit_Object_0();
        self.initFields_TestRemoteLogUtil();
        JR.c('org::allbinary::globals::Globals').getInstance_0().init_2(JR.getClass(self).getClassLoader_0(), $jsf_TestRemoteLogUtil__PATH);
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $logUtil.put_4($commonStrings.jf_EXCEPTION, 'Test', 'TestClass', JR.c('java::lang::Exception').new.jinit_Exception_1('Pretend Exception'));
        self;
    }
    method main_1($args is copy) {
        $jci_TestRemoteLogUtil or org::allbinary::logic::communication::log::TestRemoteLogUtil.jclinit;
        JR.c('org::allbinary::logic::communication::log::TestRemoteLogUtil').new.jinit_TestRemoteLogUtil_0();
    }
}


JR.register('org::allbinary::logic::communication::log::TestRemoteLogUtil', org::allbinary::logic::communication::log::TestRemoteLogUtil);

