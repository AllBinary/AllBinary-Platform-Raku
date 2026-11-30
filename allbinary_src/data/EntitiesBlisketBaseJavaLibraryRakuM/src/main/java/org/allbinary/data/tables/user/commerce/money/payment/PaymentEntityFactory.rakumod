# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentEntityFactory;
my $jsf_PaymentEntityFactory__instance = Any;

class org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PaymentEntityFactory or org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentEntityFactory;
        $jci_PaymentEntityFactory = True;
        $jsf_PaymentEntityFactory__instance = JR.c('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory').new.jinit_PaymentEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_PaymentEntityFactory or org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory.jclinit; $jsf_PaymentEntityFactory__instance }

    method initFields_PaymentEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_PaymentEntityFactory or org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory.jclinit;
        return $jsf_PaymentEntityFactory__instance;
    }
    method jinit_PaymentEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_PaymentEntityFactory();
        self;
    }
    method getPaymentEntityInstance_0() {
        {
            return JR.c('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntity').new.jinit_PaymentEntity_0();
            CATCH { default {
                my $jcaughtN71262 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71262, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71262;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71262);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory', org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory);

