# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_CloudStreamUtil;
my $jsf_CloudStreamUtil__instance = Any;

class org::allbinary::logic::io::CloudStreamUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_CloudStreamUtil or org::allbinary::logic::io::CloudStreamUtil.jclinit; }

    method jclinit() {
        return if $jci_CloudStreamUtil;
        $jci_CloudStreamUtil = True;
        $jsf_CloudStreamUtil__instance = JR.c('org::allbinary::logic::io::CloudStreamUtil').new.jinit_CloudStreamUtil_0();
    }
    method jsget_instance() is rw { $jci_CloudStreamUtil or org::allbinary::logic::io::CloudStreamUtil.jclinit; $jsf_CloudStreamUtil__instance }

    method initFields_CloudStreamUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_CloudStreamUtil_0() {
        self.jinit_Object_0();
        self.initFields_CloudStreamUtil();
        self;
    }
    method getInstance_0() {
        $jci_CloudStreamUtil or org::allbinary::logic::io::CloudStreamUtil.jclinit;
        return $jsf_CloudStreamUtil__instance;
    }
    method getFile_1($file is copy) {
        my $inputStream = JR.c('org::allbinary::logic::io::AbFileInputStream').createFromAbFile_1($file);
        my $available = $inputStream.available_0();
        if (($available > 0)) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Cloud File Bytes: ') ~ JR.str($available)), self, 'processRequest()');
            }
        }
        return $inputStream;
    }
    method getFileAnyWhere_1($file is copy) {
        my $inputStream = JR.c('org::allbinary::logic::io::AbFileLocalInputStream').new.jinit_AbFileLocalInputStream_1($file);
        my $available = $inputStream.available_0();
        if (($available > 0)) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Local File Bytes: ') ~ JR.str($available)), self, 'processRequest()');
            }
        } else {
            $inputStream = JR.c('org::allbinary::logic::io::AbFileInputStream').createFromAbFile_1($file);
            $available = $inputStream.available_0();
            if (($available > 0)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                    $!jf_logUtil.putF_3((JR.s('Cloud File Bytes: ') ~ JR.str($available)), self, 'processRequest()');
                }
            }
        }
        return $inputStream;
    }
    method getFileLocal_1($file is copy) {
        my $inputStream = JR.c('org::allbinary::logic::io::AbFileLocalInputStream').new.jinit_AbFileLocalInputStream_1($file);
        my $available = $inputStream.available_0();
        if (($available > 0)) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Local File Bytes: ') ~ JR.str($available)), self, 'processRequest()');
            }
        }
        return $inputStream;
    }
}


JR.register('org::allbinary::logic::io::CloudStreamUtil', org::allbinary::logic::io::CloudStreamUtil);

