# Generated Code Do Not Modify
# package views.admin.workflow
use v6.d;
need JR;
need java::lang::Object;
need views::admin::workflow::WorkFlowView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_EditValidationView;

class views::admin::workflow::EditValidationView is views::admin::workflow::WorkFlowView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_workFlowName is rw = Any;

    submethod TWEAK() { $jci_EditValidationView or views::admin::workflow::EditValidationView.jclinit; }

    method jclinit() {
        return if $jci_EditValidationView;
        $jci_EditValidationView = True;
        views::admin::workflow::WorkFlowView.jclinit;
    }

    method initFields_EditValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_EditValidationView_1($transformInfoInterface is copy) {
        self.jinit_WorkFlowView_1($transformInfoInterface);
        self.initFields_EditValidationView();
        my $httpTransformInfoInterface = self.getTransformInfoInterface_0();
        $!jf_workFlowName = $httpTransformInfoInterface.getPageContext_0().getRequest_0().getParameter_1(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_NAME);
        self;
    }
    method isValid_0() {
        {
            if ((!($!jf_workFlowName).defined)) {
                return False;
            }
            if ((!(JR.c('org::allbinary::data::tables::workflow::WorkFlowEntityFactory').getInstance_0().create2_0().get_2($!jf_workFlowName, self.getTransformInfoInterface_0().getStoreName_0())).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('WorkFlow does not exist.', self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            return True;
            CATCH { default {
                my $jcaughtN71957 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71957, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71957;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71957);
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
            if ((!(JR.c('org::allbinary::data::tables::workflow::WorkFlowEntityFactory').getInstance_0().create2_0().get_2($!jf_workFlowName, self.getTransformInfoInterface_0().getStoreName_0())).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('WorkFlow does not exist.', self, 'validationInfo()');
                }
                $stringBuffer.append_1('WorkFlow does not exist<br />');
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN72459 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72459, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72459;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN72459);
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


JR.register('views::admin::workflow::EditValidationView', views::admin::workflow::EditValidationView);

