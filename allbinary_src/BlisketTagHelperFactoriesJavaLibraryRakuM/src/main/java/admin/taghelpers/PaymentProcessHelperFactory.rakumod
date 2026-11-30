# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_PaymentProcessHelperFactory;

class admin::taghelpers::PaymentProcessHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PaymentProcessHelperFactory or admin::taghelpers::PaymentProcessHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentProcessHelperFactory;
        $jci_PaymentProcessHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_PaymentProcessHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PaymentProcessHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_PaymentProcessHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::PaymentProcessHelper').new.jinit_PaymentProcessHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68692 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68692, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68692;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68692);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::PaymentProcessHelperFactory', admin::taghelpers::PaymentProcessHelperFactory);

