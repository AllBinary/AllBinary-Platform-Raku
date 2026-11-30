# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::shipping::ShippingMethodsInterface;
my $jci_ShippingMethods;

class org::allbinary::business::user::commerce::shipping::ShippingMethods is java::lang::Object does org::allbinary::business::user::commerce::shipping::ShippingMethodsInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_shippingVector is rw = Any;
    has $.jf_defaultShippingMethodInterface is rw = Any;

    submethod TWEAK() { $jci_ShippingMethods or org::allbinary::business::user::commerce::shipping::ShippingMethods.jclinit; }

    method jclinit() {
        return if $jci_ShippingMethods;
        $jci_ShippingMethods = True;
    }

    method initFields_ShippingMethods() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_ShippingMethods_2($abeClientInformation is copy, $storeFrontInterface is copy) {
        self.jinit_Object_0();
        self.initFields_ShippingMethods();
        $!jf_defaultShippingMethodInterface = JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory').new.jinit_ShippingMethodsFactory_2($abeClientInformation, $storeFrontInterface).getDefaultInstance_0();
        $!jf_shippingVector = JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory').new.jinit_ShippingMethodsFactory_2($abeClientInformation, $storeFrontInterface).getInstance_0();
        self;
    }
    method get_0() {
        return $!jf_shippingVector;
    }
    method getShippingInterface_1($name is copy) {
        my $shipping = Any;
        my $size = $!jf_shippingVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $shipping = $!jf_shippingVector.get_1($index);
            if (($name.compareTo_1($shipping.getName_0()) == 0)) {
                return $shipping;
            }
        }
        }
        my $error = (JR.s('Error Finding Shipping: ') ~ JR.s($name));
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SHIPPINGERROR)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_EXCEPTION, self, 'getShippingInterface(String name)');
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($error));
    }
    method getDefault_0() {
        return $!jf_defaultShippingMethodInterface;
    }
}


JR.register('org::allbinary::business::user::commerce::shipping::ShippingMethods', org::allbinary::business::user::commerce::shipping::ShippingMethods);

