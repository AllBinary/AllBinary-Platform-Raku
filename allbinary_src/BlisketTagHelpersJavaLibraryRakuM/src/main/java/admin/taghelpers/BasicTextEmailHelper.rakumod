# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelper;
my $jci_BasicTextEmailHelper;

class admin::taghelpers::BasicTextEmailHelper is admin::taghelpers::TagHelper {
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_hashMap is rw = Any;
    has $.jf_pageContext is rw = Any;

    submethod TWEAK() { $jci_BasicTextEmailHelper or admin::taghelpers::BasicTextEmailHelper.jclinit; }

    method jclinit() {
        return if $jci_BasicTextEmailHelper;
        $jci_BasicTextEmailHelper = True;
        admin::taghelpers::TagHelper.jclinit;
    }

    method initFields_BasicTextEmailHelper() {
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        self;
    }
    method jinit_BasicTextEmailHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_TagHelper_0();
        self.initFields_BasicTextEmailHelper();
        $!jf_pageContext = $pageContext;
        $!jf_hashMap = $hashMap;
        self;
    }
    method send_0() {
        my $adminEmailSubject = $!jf_hashMap.get_1('Subject');
        my $adminEmailTextBody = $!jf_hashMap.get_1('Body');
        my $adminBasicEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::AdminEmailInfo').new.jinit_AdminEmailInfo_2($adminEmailSubject, $adminEmailTextBody);
        my $adminEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::EmailInfo').new.jinit_EmailInfo_1($adminBasicEmailInfo);
        my $adminUserEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons').getInstance_0().getInstance_2($!jf_abeClientInformation, JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_INSTALLER);
        $adminUserEmailEventHandler.receiveEmailInfo_2(JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_INSTALLER, $adminEmailInfo);
    }
}


JR.register('admin::taghelpers::BasicTextEmailHelper', admin::taghelpers::BasicTextEmailHelper);

