# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_AdminConfigurationRequestHelperFactory;

class admin::taghelpers::AdminConfigurationRequestHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_AdminConfigurationRequestHelperFactory or admin::taghelpers::AdminConfigurationRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_AdminConfigurationRequestHelperFactory;
        $jci_AdminConfigurationRequestHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_AdminConfigurationRequestHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AdminConfigurationRequestHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_AdminConfigurationRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::AdminConfigurationRequestHelper').new.jinit_AdminConfigurationRequestHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68525 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68525, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68525;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68525);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::AdminConfigurationRequestHelperFactory', admin::taghelpers::AdminConfigurationRequestHelperFactory);

