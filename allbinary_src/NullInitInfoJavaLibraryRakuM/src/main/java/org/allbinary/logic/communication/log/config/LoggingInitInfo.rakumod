# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config
use v6.d;
need JR;
need java::lang::Object;
my $jci_LoggingInitInfo;
my $jsf_LoggingInitInfo__logConfigInfoList = Any;
my $jsf_LoggingInitInfo__hasRead = False;

class org::allbinary::logic::communication::log::config::LoggingInitInfo is java::lang::Object {

    submethod TWEAK() { $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit; }

    method jclinit() {
        return if $jci_LoggingInitInfo;
        $jci_LoggingInitInfo = True;
    }
    method jsget_logConfigInfoList() is rw { $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit; $jsf_LoggingInitInfo__logConfigInfoList }
    method jsget_hasRead() is rw { $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit; $jsf_LoggingInitInfo__hasRead }

    method initFields_LoggingInitInfo() {
        self;
    }
    method jinit_LoggingInitInfo_0() {
        self.jinit_Object_0();
        self.initFields_LoggingInitInfo();
        self;
    }
    method write_0() {
        $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit;
        {
            $jsf_LoggingInitInfo__hasRead = False;
            CATCH { default {
                my $jcaughtN66832 = JR.caught($_);
                if (JR.instanceOf($jcaughtN66832, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN66832;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN66832);
                }
            } }
        }
    }
    method read_0() {
        $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit;
        {
            CATCH { default {
                my $jcaughtN66967 = JR.caught($_);
                if (JR.instanceOf($jcaughtN66967, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN66967;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN66967);
                }
            } }
        }
    }
    method setHasRead_1($value is copy) {
        $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit;
        $jsf_LoggingInitInfo__hasRead = $value;
    }
    method updateIfNeeded_0() {
        $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit;
        if ((!$jsf_LoggingInitInfo__hasRead)) {
            JR.c('org::allbinary::logic::communication::log::config::LoggingInitInfo').read_0();
            $jsf_LoggingInitInfo__hasRead = True;
            if ((!($jsf_LoggingInitInfo__logConfigInfoList).defined)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Read Failed'));
            }
        }
    }
    method isValid_0() {
        {
            return True;
            CATCH { default {
                my $jcaughtN67326 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67326, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67326;
            return False;
                } else {
                    JR.throw($jcaughtN67326);
                }
            } }
        }
    }
    method set_1($logConfigInfoList is copy) {
        $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit;
        $jsf_LoggingInitInfo__logConfigInfoList = $logConfigInfoList;
    }
    method get_0() {
        $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit;
        JR.c('org::allbinary::logic::communication::log::config::LoggingInitInfo').updateIfNeeded_0();
        return $jsf_LoggingInitInfo__logConfigInfoList;
    }
    method getTypeList_0() {
        $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit;
        JR.c('org::allbinary::logic::communication::log::config::LoggingInitInfo').updateIfNeeded_0();
        my $allLogTypeVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $size = $jsf_LoggingInitInfo__logConfigInfoList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $logConfigInfo = $jsf_LoggingInitInfo__logConfigInfoList.jf_objectArray[$index];
            my $logTypeVector = $logConfigInfo.getTypeVector_0();
            if ($logConfigInfo.isEnabled_0()) {
                $allLogTypeVector.addAllList_1($logTypeVector);
            }
        }
        }
        return $allLogTypeVector;
    }
    method getNumberOfLogConfigs_0() {
        return $jsf_LoggingInitInfo__logConfigInfoList.size_0();
    }
    method toString_0() {
        {
            return Any;
            CATCH { default {
                my $jcaughtN68091 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68091, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68091;
            return 'Error';
                } else {
                    JR.throw($jcaughtN68091);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::log::config::LoggingInitInfo', org::allbinary::logic::communication::log::config::LoggingInitInfo);

