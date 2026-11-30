# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::shipping::modules::PickUpShippingModule;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_PickUpShippingModuleView;

class org::allbinary::business::user::commerce::shipping::modules::PickUpShippingModuleView is org::allbinary::business::user::commerce::shipping::modules::PickUpShippingModule does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PickUpShippingModuleView or org::allbinary::business::user::commerce::shipping::modules::PickUpShippingModuleView.jclinit; }

    method jclinit() {
        return if $jci_PickUpShippingModuleView;
        $jci_PickUpShippingModuleView = True;
        org::allbinary::business::user::commerce::shipping::modules::PickUpShippingModule.jclinit;
    }

    method initFields_PickUpShippingModuleView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PickUpShippingModuleView_0() {
        self.jinit_PickUpShippingModule_0();
        self.initFields_PickUpShippingModuleView();
        self;
    }
    method isValid_0() {
        return Any;
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method toXmlDoc_0() {
        return Any;
    }
    method toXmlNode_1($document is copy) {
        {
            my $shippingMethodNode = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_NAME);
            $shippingMethodNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_NAME, self.getName_0()));
            $shippingMethodNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_DESCRIPTION, self.getDescription_0()));
            return $shippingMethodNode;
            CATCH { default {
                my $jcaughtN69518 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69518, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69518;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'toXmlNode', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69518);
                }
            } }
        }
    }
    method validationInfo_0() {
        return Any;
    }
    method view_0() {
        return Any;
    }
}


JR.register('org::allbinary::business::user::commerce::shipping::modules::PickUpShippingModuleView', org::allbinary::business::user::commerce::shipping::modules::PickUpShippingModuleView);

