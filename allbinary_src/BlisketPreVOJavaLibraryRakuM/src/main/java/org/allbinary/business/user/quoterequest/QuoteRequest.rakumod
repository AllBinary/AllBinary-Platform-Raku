# Generated Code Do Not Modify
# package org.allbinary.business.user.quoterequest
use v6.d;
need JR;
need java::lang::Object;
my $jci_QuoteRequest;

class org::allbinary::business::user::quoterequest::QuoteRequest is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_userName is rw = Any;
    has $.jf_projectInfo is rw = Any;
    has $.jf_userComments is rw = Any;
    has $.jf_budget is rw = Any;
    has $.jf_timeFrame is rw = Any;
    has $.jf_comments is rw = Any;

    submethod TWEAK() { $jci_QuoteRequest or org::allbinary::business::user::quoterequest::QuoteRequest.jclinit; }

    method jclinit() {
        return if $jci_QuoteRequest;
        $jci_QuoteRequest = True;
    }

    method initFields_QuoteRequest() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_QuoteRequest_2($userName is copy, $request is copy) {
        self.jinit_Object_0();
        self.initFields_QuoteRequest();
        my $quoteRequestData = JR.c('org::allbinary::business::quoterequest::QuoteRequestData').getInstance_0();
        $!jf_id = JR.c('org::allbinary::data::generator::QuoteRequestIdGenerator').new.jinit_QuoteRequestIdGenerator_0().getNext_0();
        self.setUserName_1($userName);
        self.setProjectInfo_1($request.getParameter_1($quoteRequestData.jf_PROJECT_INFO));
        self.setUserComments_1($request.getParameter_1($quoteRequestData.jf_CUSTOMER_COMMENTS));
        self.setBudget_1($request.getParameter_1($quoteRequestData.jf_BUDGET));
        self.setTimeFrame_1($request.getParameter_1($quoteRequestData.jf_TIMEFRAME));
        self.setComments_1($request.getParameter_1($quoteRequestData.jf_COMMENTS));
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
            $!jf_logUtil.putF_3((JR.s('Created with: ') ~ JR.str(self.toHashMap_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method jinit_QuoteRequest_1($hashMap is copy) {
        self.jinit_Object_0();
        self.initFields_QuoteRequest();
        my $quoteRequestData = JR.c('org::allbinary::business::quoterequest::QuoteRequestData').getInstance_0();
        $!jf_id = $hashMap.get_1($quoteRequestData.jf_ID);
        self.setUserName_1($hashMap.get_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME));
        self.setProjectInfo_1($hashMap.get_1($quoteRequestData.jf_PROJECT_INFO));
        self.setUserComments_1($hashMap.get_1($quoteRequestData.jf_CUSTOMER_COMMENTS));
        self.setBudget_1($hashMap.get_1($quoteRequestData.jf_BUDGET));
        self.setTimeFrame_1($hashMap.get_1($quoteRequestData.jf_TIMEFRAME));
        self.setComments_1($hashMap.get_1($quoteRequestData.jf_COMMENTS));
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
            $!jf_logUtil.putF_3((JR.s('Created with: ') ~ JR.str(self.toHashMap_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method isValid_0() {
        {
            my $valid = True;
            if ((((!($!jf_userName).defined) || ($!jf_userName.length_0() < 4)) || ($!jf_userName.length_0() > 250))) {
                $valid = False;
            }
            if ((((!($!jf_projectInfo).defined) || ($!jf_projectInfo.length_0() < 0)) || ($!jf_projectInfo.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                $valid = False;
            }
            if ((((!($!jf_userComments).defined) || ($!jf_userComments.length_0() < 0)) || ($!jf_userComments.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                $valid = False;
            }
            if ((((!($!jf_budget).defined) || ($!jf_budget.length_0() < 0)) || ($!jf_budget.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                $valid = False;
            }
            if ((((!($!jf_timeFrame).defined) || ($!jf_timeFrame.length_0() < 0)) || ($!jf_timeFrame.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                $valid = False;
            }
            if ((((!($!jf_comments).defined) || ($!jf_comments.length_0() < 0)) || ($!jf_comments.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                $valid = False;
            }
            return $valid;
            CATCH { default {
                my $jcaughtN73665 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73665, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73665;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, $!jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN73665);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((((!($!jf_userName).defined) || ($!jf_userName.length_0() < 4)) || ($!jf_userName.length_0() > 250))) {
                $stringBuffer.append_1('Please enter a User Name with more than 4 characters.<br>');
            }
            if ((((!($!jf_projectInfo).defined) || ($!jf_projectInfo.length_0() < 0)) || ($!jf_projectInfo.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                $stringBuffer.append_1((JR.s((JR.s('Please enter Project Info with less than ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) ~ JR.s(' characters.<br>')));
            }
            if ((((!($!jf_userComments).defined) || ($!jf_userComments.length_0() < 0)) || ($!jf_userComments.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                $stringBuffer.append_1((JR.s((JR.s('Please enter User Comments with less than ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) ~ JR.s(' characters.<br>')));
            }
            if ((((!($!jf_budget).defined) || ($!jf_budget.length_0() < 0)) || ($!jf_budget.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                $stringBuffer.append_1((JR.s((JR.s('Please enter Budget with less than ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) ~ JR.s(' characters.<br>')));
            }
            if ((((!($!jf_timeFrame).defined) || ($!jf_timeFrame.length_0() < 0)) || ($!jf_timeFrame.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                $stringBuffer.append_1((JR.s((JR.s('Please enter time frame with less than ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) ~ JR.s(' characters.<br>')));
            }
            if ((((!($!jf_comments).defined) || ($!jf_comments.length_0() < 0)) || ($!jf_comments.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                $stringBuffer.append_1((JR.s((JR.s('Please enter comments with less than ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) ~ JR.s(' characters.<br>')));
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN74768 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74768, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74768;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN74768);
                }
            } }
        }
    }
    method toVector_0() {
        my $values = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $values.add_1($!jf_id);
        $values.add_1($!jf_userName);
        $values.add_1($!jf_projectInfo);
        $values.add_1($!jf_userComments);
        $values.add_1($!jf_budget);
        $values.add_1($!jf_timeFrame);
        $values.add_1($!jf_comments);
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
        $values.add_1($time);
        $values.add_1($time);
        return $values;
    }
    method toHashMap_0() {
        my $quoteRequestData = JR.c('org::allbinary::business::quoterequest::QuoteRequestData').getInstance_0();
        my $values = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $!jf_userName);
        $values.put_2($quoteRequestData.jf_PROJECT_INFO, $!jf_projectInfo);
        $values.put_2($quoteRequestData.jf_CUSTOMER_COMMENTS, $!jf_userComments);
        $values.put_2($quoteRequestData.jf_BUDGET, $!jf_budget);
        $values.put_2($quoteRequestData.jf_TIMEFRAME, $!jf_timeFrame);
        $values.put_2($quoteRequestData.jf_COMMENTS, $!jf_comments);
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
        $values.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED, $time);
        return $values;
    }
    method setUserName_1($value is copy) {
        $!jf_userName = $value;
    }
    method setProjectInfo_1($value is copy) {
        $!jf_projectInfo = $value;
    }
    method setUserComments_1($value is copy) {
        $!jf_userComments = $value;
    }
    method setBudget_1($value is copy) {
        $!jf_budget = $value;
    }
    method setTimeFrame_1($value is copy) {
        $!jf_timeFrame = $value;
    }
    method setComments_1($value is copy) {
        $!jf_comments = $value;
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        if ((!($!jf_comments).defined)) {
            $!jf_comments = $stringUtil.jf_EMPTY_STRING;
        }
    }
    method getUserName_0() {
        return $!jf_userName;
    }
    method getProjectInfo_0() {
        return $!jf_projectInfo;
    }
    method getUserComments_0() {
        return $!jf_userComments;
    }
    method getBudget_0() {
        return $!jf_budget;
    }
    method getTimeFrame_0() {
        return $!jf_timeFrame;
    }
    method getComments_0() {
        return $!jf_comments;
    }
}


JR.register('org::allbinary::business::user::quoterequest::QuoteRequest', org::allbinary::business::user::quoterequest::QuoteRequest);

