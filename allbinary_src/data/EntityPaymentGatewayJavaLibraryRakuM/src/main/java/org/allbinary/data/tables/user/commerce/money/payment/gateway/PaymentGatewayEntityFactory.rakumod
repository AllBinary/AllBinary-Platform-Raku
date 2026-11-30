# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentGatewayEntityFactory;

class org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory is java::lang::Object {

    submethod TWEAK() { $jci_PaymentGatewayEntityFactory or org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewayEntityFactory;
        $jci_PaymentGatewayEntityFactory = True;
    }

    method initFields_PaymentGatewayEntityFactory() {
        self;
    }
    method jinit_PaymentGatewayEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_PaymentGatewayEntityFactory();
        self;
    }
    method getInstance_0() {
        $jci_PaymentGatewayEntityFactory or org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            return JR.c('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntity').new.jinit_PaymentGatewayEntity_0();
            CATCH { default {
                my $jcaughtN71487 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71487, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71487;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'PaymentGatewayEntityFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71487);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory', org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory);

