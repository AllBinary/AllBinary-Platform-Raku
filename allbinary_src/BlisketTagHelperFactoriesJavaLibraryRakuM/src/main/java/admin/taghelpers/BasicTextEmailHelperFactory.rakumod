# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_BasicTextEmailHelperFactory;

class admin::taghelpers::BasicTextEmailHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasicTextEmailHelperFactory or admin::taghelpers::BasicTextEmailHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicTextEmailHelperFactory;
        $jci_BasicTextEmailHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_BasicTextEmailHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasicTextEmailHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_BasicTextEmailHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::BasicTextEmailHelper').new.jinit_BasicTextEmailHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68453 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68453, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68453;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68453);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::BasicTextEmailHelperFactory', admin::taghelpers::BasicTextEmailHelperFactory);

