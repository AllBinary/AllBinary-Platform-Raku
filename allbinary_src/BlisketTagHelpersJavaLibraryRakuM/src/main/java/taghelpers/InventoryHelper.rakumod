# Generated Code Do Not Modify
# package taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelper;
my $jci_InventoryHelper;

class taghelpers::InventoryHelper is admin::taghelpers::TagHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_response is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_streetAddress is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_searchRequest is rw = Any;

    submethod TWEAK() { $jci_InventoryHelper or taghelpers::InventoryHelper.jclinit; }

    method jclinit() {
        return if $jci_InventoryHelper;
        $jci_InventoryHelper = True;
        admin::taghelpers::TagHelper.jclinit;
    }

    method initFields_InventoryHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        self;
    }
    method jinit_InventoryHelper_2($propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_TagHelper_0();
        self.initFields_InventoryHelper();
        $!jf_response = $pageContext.getResponse_0();
        $!jf_request = $pageContext.getRequest_0();
        my $storeName = $propertiesHashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        my $xslFile = $propertiesHashMap.get_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_TEMPLATEFILENAME);
        if ((($storeName).defined)) {
            my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($storeName);
            my $contentType = JR.c('org::allbinary::logic::communication::http::AcceptableResponseGenerator').getInstance_0().get_1($!jf_request);
            my $searchParams = JR.c('org::allbinary::logic::control::search::SearchParams').new.jinit_SearchParams_1($!jf_request);
            $!jf_searchRequest = JR.c('org::allbinary::logic::control::search::SearchRequest').new.jinit_SearchRequest_6($storeFrontInterface, $searchParams, $xslFile, $contentType, $propertiesHashMap, $pageContext);
        }
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        $!jf_id = $!jf_request.getParameter_1($!jf_basicItemData.jf_ID);
    }
    method viewSummary_0() {
        {
            my $inventoryViewSearchInterface = JR.c('views::admin::inventory::listings::InventoryViewFactory').getInstance_1($!jf_searchRequest);
            my $result = $inventoryViewSearchInterface.getProduct_1($!jf_id);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3('Successfull Inventory View Summary', self, 'viewSummary()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN73063 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73063, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73063;
            my $error = 'Failed to View Summary';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'viewSummary()', $e);
            }
            return (JR.s((JR.s((JR.s((JR.s($error) ~ JR.s('<br>'))) ~ JR.s('Exception: '))) ~ JR.str($e))) ~ JR.s('<br>'));
                } else {
                    JR.throw($jcaughtN73063);
                }
            } }
        }
    }
    method search_0() {
        {
            my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
            my $keywords = $!jf_searchRequest.getParams_0().get_0().get_1($!jf_basicItemData.jf_KEYWORDS);
            if (((!($keywords).defined) || ($keywords.compareTo_1($stringUtil.jf_EMPTY_STRING) == 0))) {
                return 'Please enter a keyword in the search field above the Search button.';
            }
            my $inventoryViewSearchInterface = JR.c('views::admin::inventory::listings::InventoryViewFactory').getInstance_1($!jf_searchRequest);
            my $result = $inventoryViewSearchInterface.searchSingleDynamicPage_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3('Successful Inventory Dynamic Search', self, 'searchSingleDynamicPage()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN73565 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73565, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73565;
            my $error = 'Failed to search Inventory by keyword';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'searchSingleDynamicPage()', $e);
            }
            return (JR.s((JR.s((JR.s((JR.s($error) ~ JR.s('<br>'))) ~ JR.s('Exception: '))) ~ JR.str($e))) ~ JR.s('<br>'));
                } else {
                    JR.throw($jcaughtN73565);
                }
            } }
        }
    }
}


JR.register('taghelpers::InventoryHelper', taghelpers::InventoryHelper);

