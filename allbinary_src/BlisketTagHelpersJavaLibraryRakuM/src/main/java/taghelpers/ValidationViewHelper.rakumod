# Generated Code Do Not Modify
# package taghelpers
use v6.d;
need JR;
need java::lang::Object;
need taghelpers::ViewHelper;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_ValidationViewHelper;

class taghelpers::ValidationViewHelper is taghelpers::ViewHelper does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_viewInterface is rw = Any;

    submethod TWEAK() { $jci_ValidationViewHelper or taghelpers::ValidationViewHelper.jclinit; }

    method jclinit() {
        return if $jci_ValidationViewHelper;
        $jci_ValidationViewHelper = True;
        taghelpers::ViewHelper.jclinit;
    }

    method initFields_ValidationViewHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ValidationViewHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_ViewHelper_2($hashMap, $pageContext);
        self.initFields_ValidationViewHelper();
        $!jf_viewInterface = self.getViewObject_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method isValid_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                $!jf_logUtil.putF_3('Started', self, self.jf_commonStrings.jf_IS_VALID);
            }
            return $!jf_viewInterface.isValid_0();
            CATCH { default {
                my $jcaughtN69626 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69626, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69626;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN69626);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            return $!jf_viewInterface.validationInfo_0();
            CATCH { default {
                my $jcaughtN69996 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69996, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69996;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'validationInfo()', $e);
            }
            return 'Unknown Validation Error';
                } else {
                    JR.throw($jcaughtN69996);
                }
            } }
        }
    }
    method toValidationInfoDoc_0() {
        {
            return $!jf_viewInterface.toValidationInfoDoc_0();
            CATCH { default {
                my $jcaughtN70225 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70225, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70225;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'toValidationInfoDoc()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70225);
                }
            } }
        }
    }
    method toValidationInfoNode_1($document is copy) {
        {
            return $!jf_viewInterface.toValidationInfoNode_1($document);
            CATCH { default {
                my $jcaughtN70453 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70453, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70453;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'toValidationInfoNode()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70453);
                }
            } }
        }
    }
}


JR.register('taghelpers::ValidationViewHelper', taghelpers::ValidationViewHelper);

