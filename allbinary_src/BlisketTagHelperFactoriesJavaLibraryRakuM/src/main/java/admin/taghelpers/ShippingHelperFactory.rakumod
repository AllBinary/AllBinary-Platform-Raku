# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_ShippingHelperFactory;

class admin::taghelpers::ShippingHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ShippingHelperFactory or admin::taghelpers::ShippingHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_ShippingHelperFactory;
        $jci_ShippingHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_ShippingHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ShippingHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_ShippingHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::ShippingHelper').new.jinit_ShippingHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN69206 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69206, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69206;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69206);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::ShippingHelperFactory', admin::taghelpers::ShippingHelperFactory);

