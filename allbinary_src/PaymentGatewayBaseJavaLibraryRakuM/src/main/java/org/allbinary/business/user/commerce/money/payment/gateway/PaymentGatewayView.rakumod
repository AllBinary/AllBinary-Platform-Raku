# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_PaymentGatewayView;

class org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_paymentGatewayInterface is rw = Any;

    submethod TWEAK() { $jci_PaymentGatewayView or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayView.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewayView;
        $jci_PaymentGatewayView = True;
    }

    method initFields_PaymentGatewayView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_PaymentGatewayView_1($paymentGatewayInterface is copy) {
        self.jinit_Object_0();
        self.initFields_PaymentGatewayView();
        $!jf_paymentGatewayInterface = $paymentGatewayInterface;
        self;
    }
    method getPaymentGatewayInterface_0() {
        return $!jf_paymentGatewayInterface;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'toXmlNode');
            }
            my $hashMap = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayMapping').new.jinit_PaymentGatewayMapping_1($!jf_paymentGatewayInterface).toHashMap_0();
            $hashMap.putAll_1(self.toHashMap_0());
            my $paymentGatewayNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNodeWithValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0(), $hashMap);
            return $paymentGatewayNode;
            CATCH { default {
                my $jcaughtN70864 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70864, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70864;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'toXmlNode', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70864);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayView', org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayView);

