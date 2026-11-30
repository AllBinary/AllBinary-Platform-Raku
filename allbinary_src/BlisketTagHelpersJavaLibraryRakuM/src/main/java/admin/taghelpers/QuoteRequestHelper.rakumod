# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::ModifyTable;
my $jci_QuoteRequestHelper;

class admin::taghelpers::QuoteRequestHelper is admin::taghelpers::ModifyTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_storeFrontInterface is rw = Any;
    has $.jf_quoteRequest is rw = Any;

    submethod TWEAK() { $jci_QuoteRequestHelper or admin::taghelpers::QuoteRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_QuoteRequestHelper;
        $jci_QuoteRequestHelper = True;
        admin::taghelpers::ModifyTable.jclinit;
    }

    method initFields_QuoteRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_QuoteRequestHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_ModifyTable_0();
        self.initFields_QuoteRequestHelper();
        my $request = $pageContext.getRequest_0();
        $!jf_weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($hashMap, $pageContext);
        $!jf_quoteRequest = JR.c('org::allbinary::business::user::quoterequest::QuoteRequest').new.jinit_QuoteRequest_2($!jf_weblisketSession.getUserName_0(), $request);
        my $storeName = $hashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        if ((($storeName).defined)) {
            $!jf_storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($storeName);
        }
        self;
    }
    method isValid_0() {
        return $!jf_quoteRequest.isValid_0();
    }
    method validationInfo_0() {
        return $!jf_quoteRequest.validationInfo_0();
    }
    method insert_0() {
        {
            my $values = $!jf_quoteRequest.toVector_0();
            JR.c('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory').getInstance_0().getQuoteRequestEntityInstance_0().insert_1($values);
            my $success = 'New QuoteRequest Successfully added to the QuoteRequest Table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'add()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN72184 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72184, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72184;
            my $error = 'Failed to add QuoteRequest';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'add()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72184);
                }
            } }
        }
    }
    method update_0() {
        {
            my $values = $!jf_quoteRequest.toHashMap_0();
            JR.c('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory').getInstance_0().getQuoteRequestEntityInstance_0().update_2($!jf_quoteRequest.getUserName_0(), $values);
            my $success = 'New QuoteRequest Successfully updated';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN72660 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72660, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72660;
            my $error = 'Failed to update QuoteRequest';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72660);
                }
            } }
        }
    }
    method delete_0() {
        return self.jf_commonStrings.jf_NOT_IMPLEMENTED;
    }
}


JR.register('admin::taghelpers::QuoteRequestHelper', admin::taghelpers::QuoteRequestHelper);

