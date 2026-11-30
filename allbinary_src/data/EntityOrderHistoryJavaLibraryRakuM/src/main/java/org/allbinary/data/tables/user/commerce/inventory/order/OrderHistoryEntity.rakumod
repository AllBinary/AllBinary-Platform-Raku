# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.order
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityInterface;
my $jci_OrderHistoryEntity;

class org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_OrderHistoryEntity or org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity.jclinit; }

    method jclinit() {
        return if $jci_OrderHistoryEntity;
        $jci_OrderHistoryEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_OrderHistoryEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tableName = 'orderhistory';
        self;
    }
    method jinit_OrderHistoryEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::HistoryDbInitInfo').new.jinit_HistoryDbInitInfo_0());
        self.initFields_OrderHistoryEntity();
        self.setTableName_1($!jf_tableName);
        self;
    }
    method insert_2($userName is copy, $order is copy) {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        {
            my $paymentInterface = JR.c('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntity').new.jinit_PaymentEntity_0().getDefault_1($userName);
            my $billingAddress = JR.c('org::allbinary::data::tables::user::address::billing::BillingAddressesEntity').new.jinit_BillingAddressesEntity_1($userName).getDefault_0();
            my $shippingAddress = JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity').new.jinit_ShippingAddressesEntity_1($userName).getDefault_0();
            my $abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
            my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($order.getStoreName_0());
            my $shippingInterface = JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethods').new.jinit_ShippingMethods_2($abeClientInformation, $storeFrontInterface).getShippingInterface_1($order.getShippingMethod_0());
            my $shippingCost = $shippingInterface.getCost_1($order);
            my $basketInterface = $order.getBasket_0();
            my $subTotal = $basketInterface.getSubTotal_0();
            my $taxRate = JR.c('org::allbinary::business::user::commerce::money::tax::TaxFactory').getInstance_0().getInstance_2($abeClientInformation, $storeFrontInterface).getTaxRate_2($shippingAddress, $storeFrontInterface);
            my $tax = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_0();
            my $total = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_0();
            $total.add_1($shippingCost.toString_0());
            $total.add_1($subTotal.toString_0());
            $tax.add_1($total.toString_0());
            $tax.multiply_1($taxRate);
            $total.add_1($tax.toString_0());
            my $empty = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            $vector.add_1(JR.c('org::allbinary::data::generator::OrderHistoryIdGenerator').new.jinit_OrderHistoryIdGenerator_0().getNext_0());
            my $ZERO = JR.c('org::allbinary::data::tables::TableDataFactory').getInstance_0().jf_ZERO_STRING;
            $vector.add_1($order.getId_0());
            $vector.add_1($userName);
            $vector.add_1($order.getStoreName_0());
            my $calendar = JR.c('java::util::Calendar').getInstance_0();
            my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
            $vector.add_1($ZERO);
            $vector.add_1($time);
            $vector.add_1($ZERO);
            $vector.add_1($ZERO);
            $vector.add_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PREPROCESSING);
            $vector.add_1($order.getPaymentMethod_0());
            if ((($paymentInterface).defined)) {
                $vector.add_1($paymentInterface.getName_0());
                $vector.add_1($paymentInterface.getType_0());
                $vector.add_1($paymentInterface.getExpiration_0());
                my $random = JR.c('java::util::Random').new.jinit_Random_0().nextInt_1(JR.c('org::allbinary::logic::control::crypt::SuperCrypt').jsget_KEYMAX);
                $vector.add_1(JR.c('org::allbinary::logic::control::crypt::SuperCrypt').new.jinit_SuperCrypt_1($random).encrypt_1($paymentInterface.getNumber_0()));
                $vector.add_1($random.toString_0());
            } else {
                $vector.add_1($empty);
                $vector.add_1($empty);
                $vector.add_1($empty);
                $vector.add_1($empty);
                $vector.add_1($ZERO);
            }
            if ((($billingAddress).defined)) {
                $vector.add_1($billingAddress.getName_0());
                $vector.add_1($billingAddress.getStreet_0());
                $vector.add_1($billingAddress.getCity_0());
                $vector.add_1($billingAddress.getState_0());
                $vector.add_1($billingAddress.getCode_0());
                $vector.add_1($billingAddress.getCountry_0());
            } else {
                $vector.add_1($empty);
                $vector.add_1($empty);
                $vector.add_1($empty);
                $vector.add_1($empty);
                $vector.add_1($empty);
                $vector.add_1($empty);
            }
            if ((($shippingAddress).defined)) {
                $vector.add_1($shippingAddress.getName_0());
                $vector.add_1($shippingAddress.getStreet_0());
                $vector.add_1($shippingAddress.getCity_0());
                $vector.add_1($shippingAddress.getState_0());
                $vector.add_1($shippingAddress.getCode_0());
                $vector.add_1($shippingAddress.getCountry_0());
            } else {
                $vector.add_1($empty);
                $vector.add_1($empty);
                $vector.add_1($empty);
                $vector.add_1($empty);
                $vector.add_1($empty);
                $vector.add_1($empty);
            }
            $vector.add_1($order.getShippingMethod_0());
            $vector.add_1($subTotal.toString_0());
            $vector.add_1($shippingCost.toString_0());
            $vector.add_1($tax.toString_0());
            $vector.add_1($total.toString_0());
            $vector.add_1($order.getSpecial_0());
            $vector.add_1($order.getUserComments_0());
            $vector.add_1($order.getUserCancelComments_0());
            $vector.add_1($order.getStoreComments_0());
            $vector.add_1($order.getStoreCancelComments_0());
            self.insert_1($vector);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_INSERT);
            }
            CATCH { default {
                my $jcaughtN80714 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80714, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80714;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4((JR.s('Command Failed: ') ~ JR.str($vector)), self, self.jf_INSERT, $e);
            }
                } else {
                    JR.throw($jcaughtN80714);
                }
            } }
        }
    }
    method insert_1($values is copy) {
        {
            self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_INSERT);
            }
            CATCH { default {
                my $jcaughtN84427 = JR.caught($_);
                if (JR.instanceOf($jcaughtN84427, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN84427;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_INSERT, $e);
            }
                } else {
                    JR.throw($jcaughtN84427);
                }
            } }
        }
    }
    method setStatus_2($orderId is copy, $status is copy) {
        {
            my $calendar = JR.c('java::util::Calendar').getInstance_0();
            my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
            my $updateHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $updateHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS, $status);
            if (($status.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELLED) == 0)) {
                $updateHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELDATE, $time);
            } elsif (($status.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPED) == 0)) {
                $updateHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPEDDATE, $time);
            }
            self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_3(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID, $orderId, $updateHashMap);
            CATCH { default {
                my $jcaughtN84784 = JR.caught($_);
                if (JR.instanceOf($jcaughtN84784, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN84784;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'setStatus', $e);
            }
                } else {
                    JR.throw($jcaughtN84784);
                }
            } }
        }
    }
    method setPaymentMethod_2($orderId is copy, $paymentMethod is copy) {
        {
            my $calendar = JR.c('java::util::Calendar').getInstance_0();
            my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
            my $updateHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $updateHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_METHOD, $paymentMethod);
            $updateHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TRANSDATE, $time);
            self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_3(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID, $orderId, $updateHashMap);
            CATCH { default {
                my $jcaughtN85486 = JR.caught($_);
                if (JR.instanceOf($jcaughtN85486, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN85486;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'setPaymentMethod', $e);
            }
                } else {
                    JR.throw($jcaughtN85486);
                }
            } }
        }
    }
    method getStoreOrders_1($storeFrontInterface is copy) {
        my $orderReviewVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $whereHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $whereHashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $storeFrontInterface.getName_0());
        my $orderHashMapVector = self.org::allbinary::logic::communication::sql::AbSqlBean::getRows_1($whereHashMap);
        my $size = $orderHashMapVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $orderReviewHashMap = $orderHashMapVector.get_1($i);
            my $orderReview = JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistory').new.jinit_OrderHistory_2(JR.c('org::allbinary::business::user::commerce::inventory::basket::Basket').new.jinit_Basket_0(), $orderReviewHashMap);
            $orderReviewVector.add_1($orderReview);
        }
        }
        return $orderReviewVector;
    }
    method getOrders_1($userName is copy) {
        my $orderReviewVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $whereHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $whereHashMap.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName);
        my $orderHashMapVector = self.org::allbinary::logic::communication::sql::AbSqlBean::getRows_1($whereHashMap);
        my $size = $orderHashMapVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $orderReviewHashMap = $orderHashMapVector.get_1($index);
            my $orderReview = JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistory').new.jinit_OrderHistory_2(JR.c('org::allbinary::business::user::commerce::inventory::basket::Basket').new.jinit_Basket_0(), $orderReviewHashMap);
            $orderReviewVector.add_1($orderReview);
        }
        }
        return $orderReviewVector;
    }
    method getOrders_3($status is copy, $fromDate is copy, $toDate is copy) {
        my $orderReviewVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $whereHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $whereHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS, $status);
        my $orderHashMapVector = self.org::allbinary::logic::communication::sql::AbSqlBean::getRowsWhereBetween_4($whereHashMap, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_ORDERDATE, $fromDate, $toDate);
        my $size = $orderHashMapVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $orderReviewHashMap = $orderHashMapVector.get_1($index);
            my $orderReview = JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistory').new.jinit_OrderHistory_2(JR.c('org::allbinary::business::user::commerce::inventory::basket::Basket').new.jinit_Basket_0(), $orderReviewHashMap);
            $orderReviewVector.add_1($orderReview);
        }
        }
        return $orderReviewVector;
    }
    method getOrders_2($fromDate is copy, $toDate is copy) {
        my $orderReviewVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $orderHashMapVector = self.org::allbinary::logic::communication::sql::AbSqlBean::getRowsWhereBetween_3(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_ORDERDATE, $fromDate, $toDate);
        my $size = $orderHashMapVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $orderReviewHashMap = $orderHashMapVector.get_1($index);
            my $orderReview = JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistory').new.jinit_OrderHistory_2(JR.c('org::allbinary::business::user::commerce::inventory::basket::Basket').new.jinit_Basket_0(), $orderReviewHashMap);
            $orderReviewVector.add_1($orderReview);
        }
        }
        return $orderReviewVector;
    }
    method getOrder_1($id is copy) {
        my $whereHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $whereHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID, $id);
        my $orderReviewHashMap = self.org::allbinary::logic::communication::sql::AbSqlBean::getRow_1($whereHashMap);
        if ((($orderReviewHashMap).defined)) {
            my $orderHistory = JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistory').new.jinit_OrderHistory_2(JR.c('org::allbinary::business::user::commerce::inventory::basket::Basket').new.jinit_Basket_0(), $orderReviewHashMap);
            return $orderHistory;
        } else {
            return Any;
        }
    }
    method createTableStatement_0() {
        my $entryData = JR.c('org::allbinary::business::entry::EntryData').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('CREATE TABLE ');
        $stringBuffer.append_1($!jf_tableName);
        $stringBuffer.append_1(' (');
        $stringBuffer.append_1($entryData.jf_ID);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPEDDATE);
        $stringBuffer.append_1(' BIGINT(19) UNSIGNED ,');
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_ORDERDATE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TRANSDATE);
        $stringBuffer.append_1(' BIGINT(19) UNSIGNED ,');
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELDATE);
        $stringBuffer.append_1(' BIGINT(19) UNSIGNED ,');
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_METHOD);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_NAME);
        $stringBuffer.append_1(' VARCHAR(255) ,');
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_TYPE);
        $stringBuffer.append_1(' VARCHAR(255) ,');
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_EXPIRATION);
        $stringBuffer.append_1(' VARCHAR(255) ,');
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_NUMBER);
        $stringBuffer.append_1(' VARCHAR(255) ,');
        $stringBuffer.append_1($entryData.jf_ENCRYPTION);
        $stringBuffer.append_1(' BIGINT(19) UNSIGNED ,');
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_NAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_STREET);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_CITY);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_STATE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_CODE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_COUNTRY);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_NAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_STREET);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_CITY);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_STATE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_CODE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_COUNTRY);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_NAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SUBTOTAL);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPINGCOST);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TAX);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TOTAL);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($entryData.jf_SPECIAL);
        $stringBuffer.append_1(' VARCHAR(255) ,');
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_CUSTOMERCOMMENT);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_CUSTOMERCANCELCOMMENT);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_STORECOMMENT);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_STORECANCELCOMMENT);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1('PRIMARY KEY(');
        $stringBuffer.append_1($entryData.jf_ID);
        $stringBuffer.append_1(') )');
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
    method update_2($whereHashMap is copy, $orderHashMap is copy) {
        {
            self.updateWhere_2($whereHashMap, $orderHashMap);
            CATCH { default {
                my $jcaughtN91819 = JR.caught($_);
                if (JR.instanceOf($jcaughtN91819, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN91819;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN91819);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity', org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity);

