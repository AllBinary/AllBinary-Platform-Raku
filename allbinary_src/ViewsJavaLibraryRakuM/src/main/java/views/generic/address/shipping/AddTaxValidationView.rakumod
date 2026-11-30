# Generated Code Do Not Modify
# package views.generic.address.shipping
use v6.d;
need JR;
need java::lang::Object;
need views::generic::address::shipping::ShippingAddressView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_AddTaxValidationView;

class views::generic::address::shipping::AddTaxValidationView is views::generic::address::shipping::ShippingAddressView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_AddTaxValidationView or views::generic::address::shipping::AddTaxValidationView.jclinit; }

    method jclinit() {
        return if $jci_AddTaxValidationView;
        $jci_AddTaxValidationView = True;
        views::generic::address::shipping::ShippingAddressView.jclinit;
    }

    method initFields_AddTaxValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AddTaxValidationView_1($transformInfoInterface is copy) {
        self.jinit_ShippingAddressView_1($transformInfoInterface);
        self.initFields_AddTaxValidationView();
        self;
    }
    method isValid_0() {
        {
            self.jf_streetAddress = JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_1(self.getRequest_0());
            my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.getTransformInfoInterface_0().getStoreName_0());
            my $taxInterface = JR.c('org::allbinary::business::user::commerce::money::tax::TaxFactory').getInstance_0().getInstance_2(self.jf_abeClientInformation, $storeFrontInterface);
            if ((!($taxInterface).defined)) {
                return False;
            }
            if ((JR.same($taxInterface.isValid_2(self.jf_streetAddress, $storeFrontInterface), False))) {
                return False;
            }
            my $billingAddressesEntity = JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity').new.jinit_ShippingAddressesEntity_1(self.getWeblisketSession_0().getUserName_0());
            my $streetAddressList = $billingAddressesEntity.get_0();
            if ((!($streetAddressList).defined)) {
                return False;
            }
            my $size = $streetAddressList.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $aStreetAddress = $streetAddressList.get_1($index);
                if (($aStreetAddress.getName_0().compareTo_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_TAX) == 0)) {
                    return False;
                }
            }
            }
            return True;
            CATCH { default {
                my $jcaughtN75151 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75151, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75151;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN75151);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.getTransformInfoInterface_0().getStoreName_0());
            my $taxInterface = JR.c('org::allbinary::business::user::commerce::money::tax::TaxFactory').getInstance_0().getInstance_2(self.jf_abeClientInformation, $storeFrontInterface);
            if ((!($taxInterface).defined)) {
                $stringBuffer.append_1('Unable to Load Tax Component<br/>');
            } else {
                if ((JR.same($taxInterface.isValid_2(self.jf_streetAddress, $storeFrontInterface), False))) {
                    $stringBuffer.append_1('Unable to validate address with Tax Component<br/>');
                }
            }
            my $billingAddressesEntity = JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity').new.jinit_ShippingAddressesEntity_1(self.getWeblisketSession_0().getUserName_0());
            my $streetAddressList = $billingAddressesEntity.get_0();
            my $size = $streetAddressList.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $aStreetAddress = $streetAddressList.get_1($index);
                if (($aStreetAddress.getName_0().compareTo_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_TAX) == 0)) {
                    $stringBuffer.append_1('Not a valid tax location<br/>');
                }
            }
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN76141 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76141, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76141;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to create validateInfo', self, 'validationInfo()', $e);
            }
            return 'Error Creating ValidationInfo';
                } else {
                    JR.throw($jcaughtN76141);
                }
            } }
        }
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method getTransformInfoInterface_0() {
        return self.views::generic::address::shipping::ShippingAddressView::getTransformInfoInterface_0();
    }
}


JR.register('views::generic::address::shipping::AddTaxValidationView', views::generic::address::shipping::AddTaxValidationView);

