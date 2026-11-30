# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_PaymentHelperFactory;

class admin::taghelpers::PaymentHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PaymentHelperFactory or admin::taghelpers::PaymentHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentHelperFactory;
        $jci_PaymentHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_PaymentHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PaymentHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_PaymentHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::PaymentHelper').new.jinit_PaymentHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN85539 = JR.caught($_);
                if (JR.instanceOf($jcaughtN85539, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN85539;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN85539);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::PaymentHelperFactory', admin::taghelpers::PaymentHelperFactory);

