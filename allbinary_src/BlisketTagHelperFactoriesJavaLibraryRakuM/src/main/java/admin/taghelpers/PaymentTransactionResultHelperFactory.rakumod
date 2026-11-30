# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_PaymentTransactionResultHelperFactory;

class admin::taghelpers::PaymentTransactionResultHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PaymentTransactionResultHelperFactory or admin::taghelpers::PaymentTransactionResultHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentTransactionResultHelperFactory;
        $jci_PaymentTransactionResultHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_PaymentTransactionResultHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PaymentTransactionResultHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_PaymentTransactionResultHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::PaymentTransactionResultHelper').new.jinit_PaymentTransactionResultHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68547 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68547, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68547;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68547);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::PaymentTransactionResultHelperFactory', admin::taghelpers::PaymentTransactionResultHelperFactory);

