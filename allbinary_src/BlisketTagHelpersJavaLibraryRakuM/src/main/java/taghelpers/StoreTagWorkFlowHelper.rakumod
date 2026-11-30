# Generated Code Do Not Modify
# package taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelper;
my $jci_StoreTagWorkFlowHelper;

class taghelpers::StoreTagWorkFlowHelper is admin::taghelpers::TagHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_storeWorkFlowInterface is rw = Any;

    submethod TWEAK() { $jci_StoreTagWorkFlowHelper or taghelpers::StoreTagWorkFlowHelper.jclinit; }

    method jclinit() {
        return if $jci_StoreTagWorkFlowHelper;
        $jci_StoreTagWorkFlowHelper = True;
        admin::taghelpers::TagHelper.jclinit;
    }

    method initFields_StoreTagWorkFlowHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        self;
    }
    method jinit_StoreTagWorkFlowHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_TagHelper_0();
        self.initFields_StoreTagWorkFlowHelper();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
            $!jf_logUtil.putF_3((JR.s('Properties: ') ~ JR.s($hashMap.toString_0())), self, 'StoreTagWorkFlowHelper()');
        }
        $!jf_storeWorkFlowInterface = JR.c('org::allbinary::logic::control::workflow::StoreTagWorkFlowFactory').getInstance_0().getInstance_3($!jf_abeClientInformation, $hashMap, $pageContext);
        self;
    }
    method process_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                $!jf_logUtil.putF_3('Process', self, self.jf_commonStrings.jf_PROCESS);
            }
            return $!jf_storeWorkFlowInterface.process_0();
            CATCH { default {
                my $jcaughtN69619 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69619, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69619;
            my $error = 'Failed to process workflow: ';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69619);
                }
            } }
        }
    }
}


JR.register('taghelpers::StoreTagWorkFlowHelper', taghelpers::StoreTagWorkFlowHelper);

