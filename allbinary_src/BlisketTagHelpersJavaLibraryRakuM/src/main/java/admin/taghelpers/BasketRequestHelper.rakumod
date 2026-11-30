# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelper;
my $jci_BasketRequestHelper;

class admin::taghelpers::BasketRequestHelper is admin::taghelpers::TagHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_storeFrontInterface is rw = Any;
    has $.jf_propertiesHashMap is rw = Any;
    has $.jf_pageContext is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_num is rw = Any;
    has $.jf_MAX is rw = 0;

    submethod TWEAK() { $jci_BasketRequestHelper or admin::taghelpers::BasketRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_BasketRequestHelper;
        $jci_BasketRequestHelper = True;
        admin::taghelpers::TagHelper.jclinit;
    }

    method initFields_BasketRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        $!jf_MAX = 200;
        self;
    }
    method jinit_BasketRequestHelper_2($propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_TagHelper_0();
        self.initFields_BasketRequestHelper();
        $!jf_propertiesHashMap = $propertiesHashMap;
        $!jf_pageContext = $pageContext;
        $!jf_request = $pageContext.getRequest_0();
        my $storeName = $propertiesHashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        if ((($storeName).defined)) {
            $!jf_storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($storeName);
        } else {
            $!jf_storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFront').new.jinit_StoreFront_0();
        }
        $!jf_weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($propertiesHashMap, $pageContext);
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        $!jf_id = $!jf_request.getParameter_1($!jf_basicItemData.jf_ID);
        $!jf_num = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketData').jsget_ITEMTOTALINBASKET);
    }
    method addItemToBasket_0() {
        {
            if (((($!jf_id).defined) && (($!jf_num).defined))) {
                my $basket = $!jf_weblisketSession.getOrder_0().getBasket_0();
                if ((!(JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0().getItem_1($!jf_id)).defined)) {
                    return False;
                }
                $basket.addItem_2($!jf_id, $!jf_num);
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3('Successfully added item to Basket', self, 'addItemToBasket()');
            }
            return True;
            CATCH { default {
                my $jcaughtN73008 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73008, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73008;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'addItemToBasket()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN73008);
                }
            } }
        }
    }
    method removeItemFromBasket_0() {
        {
            if ((($!jf_id).defined)) {
                my $basket = $!jf_weblisketSession.getOrder_0().getBasket_0();
                $basket.removeItem_1($!jf_id);
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3('Successfully removed item from Basket', self, 'removeItemFromBasket()');
            }
            return True;
            CATCH { default {
                my $jcaughtN73576 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73576, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73576;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'removeItemFromBasket()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN73576);
                }
            } }
        }
    }
    method adjustBasket_0() {
        {
            my $basket = $!jf_weblisketSession.getOrder_0().getBasket_0();
            if (((($!jf_id).defined) && (($!jf_num).defined))) {
                $basket.adjustItem_2($!jf_id, $!jf_num);
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3('Successfull Adjusted Basket', self, 'adjustBasket()');
            }
            return True;
            CATCH { default {
                my $jcaughtN74027 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74027, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74027;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'adjustBasket()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN74027);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::BasketRequestHelper', admin::taghelpers::BasketRequestHelper);

