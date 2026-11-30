# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_BasketRequestHelperFactory;

class admin::taghelpers::BasketRequestHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasketRequestHelperFactory or admin::taghelpers::BasketRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_BasketRequestHelperFactory;
        $jci_BasketRequestHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_BasketRequestHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasketRequestHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_BasketRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::BasketRequestHelper').new.jinit_BasketRequestHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN69442 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69442, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69442;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69442);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::BasketRequestHelperFactory', admin::taghelpers::BasketRequestHelperFactory);

