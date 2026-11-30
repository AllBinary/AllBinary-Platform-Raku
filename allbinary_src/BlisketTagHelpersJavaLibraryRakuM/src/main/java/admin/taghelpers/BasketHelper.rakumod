# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelper;
my $jci_BasketHelper;

class admin::taghelpers::BasketHelper is admin::taghelpers::TagHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_storeFrontInterface is rw = Any;
    has $.jf_propertiesHashMap is rw = Any;
    has $.jf_pageContext is rw = Any;
    has $.jf_MAX is rw = 0;

    submethod TWEAK() { $jci_BasketHelper or admin::taghelpers::BasketHelper.jclinit; }

    method jclinit() {
        return if $jci_BasketHelper;
        $jci_BasketHelper = True;
        admin::taghelpers::TagHelper.jclinit;
    }

    method initFields_BasketHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_MAX = 200;
        self;
    }
    method jinit_BasketHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_TagHelper_0();
        self.initFields_BasketHelper();
        $!jf_propertiesHashMap = $hashMap;
        $!jf_pageContext = $pageContext;
        my $storeName = $!jf_propertiesHashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        if ((($storeName).defined)) {
            $!jf_storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($storeName);
        }
        $!jf_weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($hashMap, $pageContext);
        self;
    }
    method isBasketEmpty_0() {
        {
            my $basket = $!jf_weblisketSession.getOrder_0().getBasket_0();
            if (($basket.getNumberOfItems_0().intValue_0() <= 0)) {
                return True;
            } else {
                return False;
            }
            CATCH { default {
                my $jcaughtN71090 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71090, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71090;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'isBasketEmpty()', $e);
            }
            return True;
                } else {
                    JR.throw($jcaughtN71090);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::BasketHelper', admin::taghelpers::BasketHelper);

