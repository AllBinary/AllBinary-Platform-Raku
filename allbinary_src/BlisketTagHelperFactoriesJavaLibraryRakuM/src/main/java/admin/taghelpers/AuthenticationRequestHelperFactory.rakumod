# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_AuthenticationRequestHelperFactory;

class admin::taghelpers::AuthenticationRequestHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_AuthenticationRequestHelperFactory or admin::taghelpers::AuthenticationRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_AuthenticationRequestHelperFactory;
        $jci_AuthenticationRequestHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_AuthenticationRequestHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AuthenticationRequestHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_AuthenticationRequestHelperFactory();
        self;
    }
    multi method getInstance_2($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $pageContext is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::jsp::PageContext')) }) {
        {
            return JR.c('admin::taghelpers::AuthenticationRequestHelper').new.jinit_AuthenticationRequestHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68870 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68870, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68870;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68870);
                }
            } }
        }
    }
    multi method getInstance_2($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $httpServletRequest is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        {
            return JR.c('admin::taghelpers::AuthenticationRequestHelper').new.jinit_AuthenticationRequestHelper_2($hashMap, $httpServletRequest);
            CATCH { default {
                my $jcaughtN69169 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69169, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69169;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69169);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::AuthenticationRequestHelperFactory', admin::taghelpers::AuthenticationRequestHelperFactory);

