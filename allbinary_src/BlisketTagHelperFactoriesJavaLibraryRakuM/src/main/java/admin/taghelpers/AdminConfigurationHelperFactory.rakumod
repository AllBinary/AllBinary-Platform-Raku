# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_AdminConfigurationHelperFactory;

class admin::taghelpers::AdminConfigurationHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_AdminConfigurationHelperFactory or admin::taghelpers::AdminConfigurationHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_AdminConfigurationHelperFactory;
        $jci_AdminConfigurationHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_AdminConfigurationHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AdminConfigurationHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_AdminConfigurationHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::AdminConfigurationHelper').new.jinit_AdminConfigurationHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68509 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68509, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68509;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68509);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::AdminConfigurationHelperFactory', admin::taghelpers::AdminConfigurationHelperFactory);

