# Generated Code Do Not Modify
# package org.allbinary.globals
use v6.d;
need JR;
need java::lang::Object;
my $jci_UrlGlobalsViewFactory;

class org::allbinary::globals::UrlGlobalsViewFactory is java::lang::Object {

    submethod TWEAK() { $jci_UrlGlobalsViewFactory or org::allbinary::globals::UrlGlobalsViewFactory.jclinit; }

    method jclinit() {
        return if $jci_UrlGlobalsViewFactory;
        $jci_UrlGlobalsViewFactory = True;
    }

    method initFields_UrlGlobalsViewFactory() {
        self;
    }
    method jinit_UrlGlobalsViewFactory_0() {
        self.jinit_Object_0();
        self.initFields_UrlGlobalsViewFactory();
        self;
    }
    method getInstance_0() {
        $jci_UrlGlobalsViewFactory or org::allbinary::globals::UrlGlobalsViewFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            return JR.c('org::allbinary::globals::UrlGlobalsView').new.jinit_UrlGlobalsView_0();
            CATCH { default {
                my $jcaughtN68380 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68380, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68380;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_FACTORYERROR)) {
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'GlobalsViewFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68380);
                }
            } }
        }
    }
}


JR.register('org::allbinary::globals::UrlGlobalsViewFactory', org::allbinary::globals::UrlGlobalsViewFactory);

