# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config
use v6.d;
need JR;
need java::lang::Object;
my $jci_LoggingInitInfo;
my $jsf_LoggingInitInfo__INITFILENAME = 'logConfig.xml';
my $jsf_LoggingInitInfo__PACKAGE = Any;
my $jsf_LoggingInitInfo__logConfigInfoList = Any;
my $jsf_LoggingInitInfo__hasRead = False;

class org::allbinary::logic::communication::log::config::LoggingInitInfo is java::lang::Object {

    submethod TWEAK() { $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit; }

    method jclinit() {
        return if $jci_LoggingInitInfo;
        $jci_LoggingInitInfo = True;
        $jsf_LoggingInitInfo__PACKAGE = JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_INIT_PATH;
    }
    method jsget_INITFILENAME() is rw { $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit; $jsf_LoggingInitInfo__INITFILENAME }
    method jsget_PACKAGE() is rw { $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit; $jsf_LoggingInitInfo__PACKAGE }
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
    method getDoc_0() {
        $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit;
        my $path = (JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()) ~ JR.s($jsf_LoggingInitInfo__PACKAGE));
        my $FILEABPATH = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($path, $jsf_LoggingInitInfo__INITFILENAME);
        my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($FILEABPATH);
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1(JR.c('org::allbinary::logic::io::AbFileLocalInputStream').new.jinit_AbFileLocalInputStream_1($file));
        return $document;
    }
    method write_0() {
        $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit;
        {
            $jsf_LoggingInitInfo__hasRead = False;
            CATCH { default {
                my $jcaughtN71319 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71319, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71319;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71319);
                }
            } }
        }
    }
    method read_0() {
        $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit;
        {
            my $document = JR.c('org::allbinary::logic::communication::log::config::LoggingInitInfo').getDoc_0();
            my $logConfigsNodeList = $document.getElementsByTagName_1(JR.c('org::allbinary::logic::communication::log::config::LogConfigsData').getInstance_0().jf_NAME);
            my $logConfigsNode = $logConfigsNodeList.item_1(0);
            my $logConfigNodeVector = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getAllNodes_2(JR.c('org::allbinary::logic::communication::log::config::LogConfigData').getInstance_0().jf_NAME, $logConfigsNode.getChildNodes_0());
            $jsf_LoggingInitInfo__logConfigInfoList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $size = $logConfigNodeVector.size_0();
            {
                my $i = 0;
                loop (; ($i < $size); JR.inc('INT', $i, 1)) {
                my $node = $logConfigNodeVector.get_1($i);
                my $logConfigInfo = JR.c('org::allbinary::logic::communication::log::config::LogConfig').new.jinit_LogConfig_1($node);
                $jsf_LoggingInitInfo__logConfigInfoList.add_1($logConfigInfo);
            }
            }
            CATCH { default {
                my $jcaughtN71450 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71450, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71450;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71450);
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
                my $jcaughtN72409 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72409, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72409;
            return False;
                } else {
                    JR.throw($jcaughtN72409);
                }
            } }
        }
    }
    method set_1($logConfigInfoVector is copy) {
        $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit;
        $jsf_LoggingInitInfo__logConfigInfoList = $logConfigInfoVector;
    }
    method get_0() {
        $jci_LoggingInitInfo or org::allbinary::logic::communication::log::config::LoggingInitInfo.jclinit;
        JR.c('org::allbinary::logic::communication::log::config::LoggingInitInfo').updateIfNeeded_0();
        return $jsf_LoggingInitInfo__logConfigInfoList;
    }
    method getTypeNameList_0() {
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
            my $document = JR.c('org::allbinary::logic::communication::log::config::LoggingInitInfo').getDoc_0();
            return JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($document);
            CATCH { default {
                my $jcaughtN73597 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73597, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73597;
            return 'Error';
                } else {
                    JR.throw($jcaughtN73597);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::log::config::LoggingInitInfo', org::allbinary::logic::communication::log::config::LoggingInitInfo);

