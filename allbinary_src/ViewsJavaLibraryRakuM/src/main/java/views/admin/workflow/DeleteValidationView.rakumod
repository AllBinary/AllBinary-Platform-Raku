# Generated Code Do Not Modify
# package views.admin.workflow
use v6.d;
need JR;
need java::lang::Object;
need views::admin::workflow::WorkFlowView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_DeleteValidationView;

class views::admin::workflow::DeleteValidationView is views::admin::workflow::WorkFlowView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_workFlowName is rw = Any;

    submethod TWEAK() { $jci_DeleteValidationView or views::admin::workflow::DeleteValidationView.jclinit; }

    method jclinit() {
        return if $jci_DeleteValidationView;
        $jci_DeleteValidationView = True;
        views::admin::workflow::WorkFlowView.jclinit;
    }

    method initFields_DeleteValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_DeleteValidationView_1($transformInfoInterface is copy) {
        self.jinit_WorkFlowView_1($transformInfoInterface);
        self.initFields_DeleteValidationView();
        $!jf_workFlowName = self.getPageContext_0().getRequest_0().getParameter_1(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_NAME);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Name: ') ~ JR.s($!jf_workFlowName)), self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method isValid_0() {
        {
            if ((!($!jf_workFlowName).defined)) {
                return False;
            }
            if ((!(JR.c('org::allbinary::data::tables::workflow::WorkFlowEntityFactory').getInstance_0().create2_0().get_2($!jf_workFlowName, self.getWeblisketSession_0().getStoreName_0())).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('WorkFlow does not exist.', self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            return True;
            CATCH { default {
                my $jcaughtN71181 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71181, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71181;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71181);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((!($!jf_workFlowName).defined)) {
                $stringBuffer.append_1('WorkFlow name is invalid<br />');
            }
            if ((!(JR.c('org::allbinary::data::tables::workflow::WorkFlowEntityFactory').getInstance_0().create2_0().get_2($!jf_workFlowName, self.getWeblisketSession_0().getStoreName_0())).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('WorkFlow does not exist.', self, 'validationInfo()');
                }
                $stringBuffer.append_1('WorkFlow does not exist<br />');
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN71683 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71683, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71683;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN71683);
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
        return self.views::admin::workflow::WorkFlowView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::workflow::DeleteValidationView', views::admin::workflow::DeleteValidationView);

