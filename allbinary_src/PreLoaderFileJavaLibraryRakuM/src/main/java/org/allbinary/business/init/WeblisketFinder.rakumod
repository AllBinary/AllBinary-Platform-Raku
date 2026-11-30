# Generated Code Do Not Modify
# package org.allbinary.business.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_WeblisketFinder;
my $jsf_WeblisketFinder__instance = Any;
my $jsf_WeblisketFinder__KEY = 'installerdata.dat';

class org::allbinary::business::init::WeblisketFinder is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_subDirectory is rw = Any;

    submethod TWEAK() { $jci_WeblisketFinder or org::allbinary::business::init::WeblisketFinder.jclinit; }

    method jclinit() {
        return if $jci_WeblisketFinder;
        $jci_WeblisketFinder = True;
        $jsf_WeblisketFinder__instance = JR.c('org::allbinary::business::init::WeblisketFinder').new.jinit_WeblisketFinder_0();
    }
    method jsget_instance() is rw { $jci_WeblisketFinder or org::allbinary::business::init::WeblisketFinder.jclinit; $jsf_WeblisketFinder__instance }
    method jsget_KEY() is rw { $jci_WeblisketFinder or org::allbinary::business::init::WeblisketFinder.jclinit; $jsf_WeblisketFinder__KEY }

    method initFields_WeblisketFinder() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_subDirectory = JR.c('org::allbinary::logic::io::file::directory::SubDirectory').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_WeblisketFinder or org::allbinary::business::init::WeblisketFinder.jclinit;
        return $jsf_WeblisketFinder__instance;
    }
    method jinit_WeblisketFinder_0() {
        self.jinit_Object_0();
        self.initFields_WeblisketFinder();
        self;
    }
    method findAll_1($path is copy) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'findAll');
            return $!jf_subDirectory.search_2($jsf_WeblisketFinder__KEY, JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($path));
            CATCH { default {
                my $jcaughtN70419 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70419, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70419;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'findAll', $e);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'findAll', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70419);
                }
            } }
        }
    }
    method getInstallationPath_1($file is copy) {
        {
            my $filePath = $file.getPath_0();
            my $end = $filePath.indexOf_1($jsf_WeblisketFinder__KEY);
            if (($end < 0)) {
                return Any;
            }
            return $filePath.substring_2(0, $end);
            CATCH { default {
                my $jcaughtN70829 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70829, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70829;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRELOADERERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getInstallationPath', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70829);
                }
            } }
        }
    }
    method main_1($args is copy) {
        $jci_WeblisketFinder or org::allbinary::business::init::WeblisketFinder.jclinit;
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $vector = JR.c('org::allbinary::business::init::WeblisketFinder').getInstance_0().findAll_1($stringUtil.jf_EMPTY_STRING);
        JR.c('java::lang::System').jsget_out.println_1($vector.size_0());
    }
}


JR.register('org::allbinary::business::init::WeblisketFinder', org::allbinary::business::init::WeblisketFinder);

