# Generated Code Do Not Modify
# package views.generic.order
use v6.d;
need JR;
need java::lang::Object;
need views::generic::order::OrderView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_ValidationView;

class views::generic::order::ValidationView is views::generic::order::OrderView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ValidationView or views::generic::order::ValidationView.jclinit; }

    method jclinit() {
        return if $jci_ValidationView;
        $jci_ValidationView = True;
        views::generic::order::OrderView.jclinit;
    }

    method initFields_ValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ValidationView_1($transformInfoInterface is copy) {
        self.jinit_OrderView_1($transformInfoInterface);
        self.initFields_ValidationView();
        self;
    }
    method isValid_0() {
        {
            my $valid = True;
            if ((JR.same(self.jf_order.isIdValid_0(), False))) {
                return False;
            } else {
                self.jf_orderHistory = JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryFactory').getInstance_1(self.jf_order.getId_0());
                if (((!(self.jf_orderHistory).defined) || (JR.same(self.jf_orderHistory.isValid_0(), False)))) {
                    return False;
                }
                my $orderItems = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity').new.jinit_OrderItemsEntity_0();
                self.jf_basketReview = $orderItems.getBasketReview_1(self.jf_order.getId_0());
                if (((!(self.jf_basketReview).defined) || (JR.same(self.jf_basketReview.isValid_0(), False)))) {
                    return False;
                }
            }
            return $valid;
            CATCH { default {
                my $jcaughtN74193 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74193, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74193;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN74193);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((JR.same(self.jf_order.isIdValid_0(), False))) {
                $stringBuffer.append_1(self.jf_order.getIdValidationInfo_0());
            } else {
                self.jf_orderHistory = JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryFactory').getInstance_1(self.jf_order.getId_0());
                if (((!(self.jf_orderHistory).defined) || (JR.same(self.jf_orderHistory.isValid_0(), False)))) {
                    $stringBuffer.append_1('Order History data error for: ');
                    $stringBuffer.append_1(self.jf_order.getId_0());
                    $stringBuffer.append_1('<br />');
                }
                my $orderItems = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity').new.jinit_OrderItemsEntity_0();
                self.jf_basketReview = $orderItems.getBasketReview_1(self.jf_order.getId_0());
                if ((!(self.jf_basketReview).defined)) {
                    $stringBuffer.append_1('Order Items data error - does not exist for: ');
                    $stringBuffer.append_1(self.jf_order.getId_0());
                    $stringBuffer.append_1('<br />');
                } elsif ((JR.same(self.jf_basketReview.isValid_0(), False))) {
                    $stringBuffer.append_1('Order Items data error - not valid for: ');
                    $stringBuffer.append_1(self.jf_order.getId_0());
                    $stringBuffer.append_1('<br />');
                }
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN74885 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74885, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74885;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN74885);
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
        return self.views::generic::order::OrderView::getTransformInfoInterface_0();
    }
}


JR.register('views::generic::order::ValidationView', views::generic::order::ValidationView);

