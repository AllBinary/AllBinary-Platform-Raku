# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_AuthenticationHelperFactory;

class admin::taghelpers::AuthenticationHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_AuthenticationHelperFactory or admin::taghelpers::AuthenticationHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_AuthenticationHelperFactory;
        $jci_AuthenticationHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_AuthenticationHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AuthenticationHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_AuthenticationHelperFactory();
        self;
    }
    multi method getInstance_2($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $pageContext is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::jsp::PageContext')) }) {
        {
            return JR.c('admin::taghelpers::AuthenticationHelper').new.jinit_AuthenticationHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN69127 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69127, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69127;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69127);
                }
            } }
        }
    }
    multi method getInstance_2($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $httpServletRequest is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        {
            return JR.c('admin::taghelpers::AuthenticationHelper').new.jinit_AuthenticationHelper_2($hashMap, $httpServletRequest);
            CATCH { default {
                my $jcaughtN69426 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69426, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69426;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69426);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::AuthenticationHelperFactory', admin::taghelpers::AuthenticationHelperFactory);

