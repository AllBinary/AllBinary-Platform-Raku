# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentFactory;

class org::allbinary::business::user::commerce::money::payment::PaymentFactory is java::lang::Object {

    submethod TWEAK() { $jci_PaymentFactory or org::allbinary::business::user::commerce::money::payment::PaymentFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentFactory;
        $jci_PaymentFactory = True;
    }

    method initFields_PaymentFactory() {
        self;
    }
    method jinit_PaymentFactory_0() {
        self.jinit_Object_0();
        self.initFields_PaymentFactory();
        self;
    }
    method getInstance_1($request is copy) {
        $jci_PaymentFactory or org::allbinary::business::user::commerce::money::payment::PaymentFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            return JR.c('org::allbinary::business::user::commerce::money::payment::Payment').new.jinit_Payment_1($request);
            CATCH { default {
                my $jcaughtN68876 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68876, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68876;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_FACTORYERROR)) {
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'PaymentFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68876);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::PaymentFactory', org::allbinary::business::user::commerce::money::payment::PaymentFactory);

