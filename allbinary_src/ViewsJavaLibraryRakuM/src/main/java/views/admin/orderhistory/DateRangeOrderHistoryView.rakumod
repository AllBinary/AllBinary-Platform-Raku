# Generated Code Do Not Modify
# package views.admin.orderhistory
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_DateRangeOrderHistoryView;

class views::admin::orderhistory::DateRangeOrderHistoryView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::logic::control::validate::ValidationComponentInterface does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_VIEWALLORDERS is rw = Any;
    has $.jf_VIEWORDERSINLASTHOUR is rw = Any;
    has $.jf_VIEWORDERSINLASTDAY is rw = Any;
    has $.jf_VIEWORDERSINLASTWEEK is rw = Any;
    has $.jf_VIEWORDERSINLAST30DAYS is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_shipped is rw = Any;
    has $.jf_partiallyShipped is rw = Any;
    has $.jf_processing is rw = Any;
    has $.jf_preprocessing is rw = Any;
    has $.jf_cancelled is rw = Any;
    has $.jf_dateType is rw = Any;
    has $.jf_toDate is rw = Any;
    has $.jf_fromDate is rw = Any;
    has $.jf_fromYear is rw = Any;
    has $.jf_fromMonth is rw = Any;
    has $.jf_fromDay is rw = Any;
    has $.jf_fromHour is rw = Any;
    has $.jf_toYear is rw = Any;
    has $.jf_toMonth is rw = Any;
    has $.jf_toDay is rw = Any;
    has $.jf_toHour is rw = Any;
    has $.jf_command is rw = Any;
    has $.jf_ON is rw = Any;
    has $.jf_MAXLEN is rw = 0;

    submethod TWEAK() { $jci_DateRangeOrderHistoryView or views::admin::orderhistory::DateRangeOrderHistoryView.jclinit; }

    method jclinit() {
        return if $jci_DateRangeOrderHistoryView;
        $jci_DateRangeOrderHistoryView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_DateRangeOrderHistoryView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_VIEWALLORDERS = 'View All';
        $!jf_VIEWORDERSINLASTHOUR = 'Last Hour';
        $!jf_VIEWORDERSINLASTDAY = 'Last Day';
        $!jf_VIEWORDERSINLASTWEEK = 'Last Week';
        $!jf_VIEWORDERSINLAST30DAYS = '30 Days';
        $!jf_ON = 'on';
        $!jf_MAXLEN = 15;
        self;
    }
    method jinit_DateRangeOrderHistoryView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_DateRangeOrderHistoryView();
        $!jf_request = self.getPageContext_0().getRequest_0();
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        $!jf_dateType = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_DATETYPE);
        $!jf_preprocessing = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PREPROCESSINGNAME);
        $!jf_shipped = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPEDNAME);
        $!jf_partiallyShipped = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PARTIALLYSHIPPEDNAME);
        $!jf_processing = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PROCESSINGNAME);
        $!jf_cancelled = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELLEDNAME);
        $!jf_fromYear = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_FROMYEAR);
        $!jf_fromMonth = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_FROMMONTH);
        $!jf_fromDay = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_FROMDAY);
        $!jf_fromHour = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_FROMHOUR);
        $!jf_toYear = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TOYEAR);
        $!jf_toMonth = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TOMONTH);
        $!jf_toDay = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TODAY);
        $!jf_toHour = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TOHOUR);
        $!jf_command = $!jf_request.getParameter_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_ADMINCOMMAND);
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1(self);
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN76478 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76478, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76478;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN76478);
                }
            } }
        }
    }
    method toXmlNode_1($document is copy) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Attempt to View orders in (fromDate=');
                $stringBuffer.append_1($!jf_fromDate);
                $stringBuffer.append_1(',toDate=');
                $stringBuffer.append_1($!jf_toDate);
                $stringBuffer.append_1(') and status');
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'view');
            }
            my $node = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ORDERS);
            if (((($!jf_preprocessing).defined) && ($!jf_preprocessing.compareTo_1($!jf_ON) == 0))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('Adding Preprocessing Orders', self, 'toXmlNode');
                }
                my $orderHistoryVector = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory').getInstance_0().getOrders_3(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PREPROCESSING, $!jf_fromDate, $!jf_toDate);
                my $size = $orderHistoryVector.size_0();
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    my $orderHistory = $orderHistoryVector.get_1($index);
                    $node.appendChild_1($orderHistory.toXmlNode_1($document));
                }
                }
            }
            if (((($!jf_shipped).defined) && ($!jf_shipped.compareTo_1($!jf_ON) == 0))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('Adding Shipped Orders', self, 'toXmlNode');
                }
                my $orderHistoryVector = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory').getInstance_0().getOrders_3(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPED, $!jf_fromDate, $!jf_toDate);
                my $size = $orderHistoryVector.size_0();
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    my $orderHistory = $orderHistoryVector.get_1($index);
                    $node.appendChild_1($orderHistory.toXmlNode_1($document));
                }
                }
            }
            if (((($!jf_partiallyShipped).defined) && ($!jf_partiallyShipped.compareTo_1($!jf_ON) == 0))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('Adding Partially Shipped Orders', self, 'toDomNode');
                }
                my $orderHistoryVector = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory').getInstance_0().getOrders_3(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PARTIALLYSHIPPED, $!jf_fromDate, $!jf_toDate);
                my $size = $orderHistoryVector.size_0();
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    my $orderHistory = $orderHistoryVector.get_1($index);
                    $node.appendChild_1($orderHistory.toXmlNode_1($document));
                }
                }
            }
            if (((($!jf_processing).defined) && ($!jf_processing.compareTo_1($!jf_ON) == 0))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('Adding Processing Orders', self, 'toXmlNode');
                }
                my $orderHistoryVector = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory').getInstance_0().getOrders_3(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PROCESSING, $!jf_fromDate, $!jf_toDate);
                my $size = $orderHistoryVector.size_0();
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    my $orderHistory = $orderHistoryVector.get_1($index);
                    $node.appendChild_1($orderHistory.toXmlNode_1($document));
                }
                }
            }
            if (((($!jf_cancelled).defined) && ($!jf_cancelled.compareTo_1($!jf_ON) == 0))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('Adding Cancelled Orders', self, 'view');
                }
                my $orderHistoryVector = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory').getInstance_0().getOrders_3(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELLED, $!jf_fromDate, $!jf_toDate);
                my $size = $orderHistoryVector.size_0();
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    my $orderHistory = $orderHistoryVector.get_1($index);
                    $node.appendChild_1($orderHistory.toXmlNode_1($document));
                }
                }
            }
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PREPROCESSINGNAME, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PREPROCESSING));
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PROCESSINGNAME, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PROCESSING));
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELLEDNAME, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELLED));
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PARTIALLYSHIPPEDNAME, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PARTIALLYSHIPPED));
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPEDNAME, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPED));
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEWNAME, JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW));
            return $node;
            CATCH { default {
                my $jcaughtN76725 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76725, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76725;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN76725);
                }
            } }
        }
    }
    method isValid_0() {
        {
            my $isValid = True;
            if (((!($!jf_dateType).defined) || ((($!jf_dateType.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TYPELONG) != 0) && ($!jf_dateType.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TYPECAESAR) != 0))))) {
                $isValid = False;
            }
            if ((($!jf_dateType).defined)) {
                if (($!jf_dateType.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TYPELONG) == 0)) {
                    my $calendar = JR.c('java::util::Calendar').getInstance_0();
                    my $currentTime = $calendar.getTimeInMillis_0();
                    my $rangeDate = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
                    if (($!jf_command.compareTo_1($!jf_VIEWORDERSINLASTHOUR) == 0)) {
                        my $oneHour = JR.i64(JR.i64(60 * 60) * 1000);
                        $rangeDate = $oneHour.toString_0();
                    } elsif (($!jf_command.compareTo_1($!jf_VIEWORDERSINLASTDAY) == 0)) {
                        my $oneDay = JR.i64(JR.i64(JR.i64(24 * 60) * 60) * 1000);
                        $rangeDate = $oneDay.toString_0();
                    } elsif (($!jf_command.compareTo_1($!jf_VIEWORDERSINLASTWEEK) == 0)) {
                        my $oneWeek = JR.i64(JR.i64(JR.i64(JR.i64(7 * 24) * 60) * 60) * 1000);
                        $rangeDate = $oneWeek.toString_0();
                    } elsif (($!jf_command.compareTo_1($!jf_VIEWORDERSINLAST30DAYS) == 0)) {
                        my $thirtyDays = JR.i64(JR.i64(JR.i64(JR.i64(30 * 24) * 60) * 60) * 1000);
                        $rangeDate = $thirtyDays.toString_0();
                    } elsif (($!jf_command.compareTo_1($!jf_VIEWALLORDERS) == 0)) {
                        $rangeDate = $currentTime.toString_0();
                    }
                    my $rangeDateLong = $rangeDate.longValue_0();
                    $!jf_fromDate = JR.i64($currentTime - $rangeDateLong).toString_0();
                    my $time = JR.newString($currentTime.toString_0());
                    $!jf_toDate = $time;
                } elsif (($!jf_dateType.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TYPECAESAR) == 0)) {
                    my $calendar = JR.c('java::util::Calendar').getInstance_0();
                    JR.c('org::allbinary::time::TimeUtil').getInstance_0().setCalendar_5($calendar, $!jf_fromYear, $!jf_fromMonth, $!jf_fromDay, $!jf_fromHour);
                    $!jf_fromDate = $calendar.getTimeInMillis_0().toString_0();
                    JR.c('org::allbinary::time::TimeUtil').getInstance_0().setCalendar_5($calendar, $!jf_toYear, $!jf_toMonth, $!jf_toDay, $!jf_toHour);
                    $!jf_toDate = $calendar.getTimeInMillis_0().toString_0();
                }
                if ((JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_toDate) || ($!jf_toDate.length_0() > $!jf_MAXLEN))) {
                    $isValid = False;
                }
                if ((JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_fromDate) || ($!jf_fromDate.length_0() > $!jf_MAXLEN))) {
                    $isValid = False;
                }
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Attempt to View orders in (fromDate=');
                $stringBuffer.append_1($!jf_fromDate);
                $stringBuffer.append_1(',toDate=');
                $stringBuffer.append_1($!jf_toDate);
                $stringBuffer.append_1(')');
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_commonStrings.jf_IS_VALID);
            }
            return $isValid;
            CATCH { default {
                my $jcaughtN80305 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80305, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80305;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.put_4('Exception in validation', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN80305);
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
    method validationInfo_0() {
        {
            my $result = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if (((!($!jf_dateType).defined) || ((($!jf_dateType.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TYPELONG) != 0) && ($!jf_dateType.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TYPECAESAR) != 0))))) {
                $result.append_1('DATETYPE not recognized');
            }
            if ((JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_toDate) || ($!jf_toDate.length_0() > $!jf_MAXLEN))) {
                $result.append_1('Invalid To Date');
            }
            if ((JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_fromDate) || ($!jf_fromDate.length_0() > $!jf_MAXLEN))) {
                $result.append_1('Invalid From Date');
            }
            return $result.toString_0();
            CATCH { default {
                my $jcaughtN82988 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82988, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82988;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN82988);
                }
            } }
        }
    }
    method getTransformInfoInterface_0() {
        return self.views::business::context::modules::storefront::HttpStoreComponentView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::orderhistory::DateRangeOrderHistoryView', views::admin::orderhistory::DateRangeOrderHistoryView);

