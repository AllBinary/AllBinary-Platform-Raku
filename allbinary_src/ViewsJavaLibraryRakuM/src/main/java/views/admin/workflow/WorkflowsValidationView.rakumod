# Generated Code Do Not Modify
# package views.admin.workflow
use v6.d;
need JR;
need java::lang::Object;
need views::admin::workflow::WorkFlowsView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_WorkflowsValidationView;

class views::admin::workflow::WorkflowsValidationView is views::admin::workflow::WorkFlowsView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_WorkflowsValidationView or views::admin::workflow::WorkflowsValidationView.jclinit; }

    method jclinit() {
        return if $jci_WorkflowsValidationView;
        $jci_WorkflowsValidationView = True;
        views::admin::workflow::WorkFlowsView.jclinit;
    }

    method initFields_WorkflowsValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_WorkflowsValidationView_1($transformInfoInterface is copy) {
        self.jinit_WorkFlowsView_1($transformInfoInterface);
        self.initFields_WorkflowsValidationView();
        self;
    }
    method isValid_0() {
        {
            return True;
            CATCH { default {
                my $jcaughtN70137 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70137, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70137;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70137);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Please Contact Administrator');
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN70371 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70371, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70371;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN70371);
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
        return self.views::admin::workflow::WorkFlowsView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::workflow::WorkflowsValidationView', views::admin::workflow::WorkflowsValidationView);

