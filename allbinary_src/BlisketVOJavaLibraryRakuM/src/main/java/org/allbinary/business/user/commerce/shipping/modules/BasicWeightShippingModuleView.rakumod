# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::shipping::modules::BasicWeightShippingModule;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_BasicWeightShippingModuleView;

class org::allbinary::business::user::commerce::shipping::modules::BasicWeightShippingModuleView is org::allbinary::business::user::commerce::shipping::modules::BasicWeightShippingModule does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasicWeightShippingModuleView or org::allbinary::business::user::commerce::shipping::modules::BasicWeightShippingModuleView.jclinit; }

    method jclinit() {
        return if $jci_BasicWeightShippingModuleView;
        $jci_BasicWeightShippingModuleView = True;
        org::allbinary::business::user::commerce::shipping::modules::BasicWeightShippingModule.jclinit;
    }

    method initFields_BasicWeightShippingModuleView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasicWeightShippingModuleView_0() {
        self.jinit_BasicWeightShippingModule_0();
        self.initFields_BasicWeightShippingModuleView();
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
    method validationInfo_0() {
        return Any;
    }
    method toXmlNode_1($document is copy) {
        {
            my $shippingMethodNode = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_NAME);
            $shippingMethodNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_NAME, self.getName_0()));
            $shippingMethodNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_DESCRIPTION, self.getDescription_0()));
            return $shippingMethodNode;
            CATCH { default {
                my $jcaughtN69593 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69593, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69593;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'toXmlNode', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69593);
                }
            } }
        }
    }
    method toXmlDoc_0() {
        {
            my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
            return $document;
            CATCH { default {
                my $jcaughtN70046 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70046, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70046;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'toXmlDoc', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70046);
                }
            } }
        }
    }
    method view_0() {
        {
            return self.jf_commonStrings.jf_NOT_IMPLEMENTED;
            CATCH { default {
                my $jcaughtN70310 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70310, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70310;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70310);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::user::commerce::shipping::modules::BasicWeightShippingModuleView', org::allbinary::business::user::commerce::shipping::modules::BasicWeightShippingModuleView);

