# Generated Code Do Not Modify
# package tags.generic.order.history
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_OrderHistoryTag;

class tags::generic::order::history::OrderHistoryTag is tags::StoreValidationTransformTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_status is rw = Any;

    submethod TWEAK() { $jci_OrderHistoryTag or tags::generic::order::history::OrderHistoryTag.jclinit; }

    method jclinit() {
        return if $jci_OrderHistoryTag;
        $jci_OrderHistoryTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_OrderHistoryTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OrderHistoryTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_OrderHistoryTag();
        self;
    }
    method setStatus_1($value is copy) {
        $!jf_status = $value;
    }
    method setOrderStatus_0() {
        {
            my $anyType = JR.c('taghelpers::OrderHistoryHelperFactory').new.jinit_OrderHistoryHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $helperClass = JR.getClass($anyType);
            my $method = $helperClass.getMethod_2('setOrderStatus', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70844 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70844, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70844;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70844, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70844;
            my $error = 'Failed to view order table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setOrderStatus()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70844);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            self.setName_1('Basic Order History View');
            self.setObjectFile_1('views.generic.order.history.ValidationView');
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SETSTATUS) == 0)) {
                    self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS, $!jf_status);
                    self.jf_pageContext.getOut_0().print_1(self.setOrderStatus_0());
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN71382 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71382, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71382;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN71382, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71382;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN71382);
                }
            } }
        }
    }
}


JR.register('tags::generic::order::history::OrderHistoryTag', tags::generic::order::history::OrderHistoryTag);

