# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need tags::CustomTagSupport;
my $jci_MultipartRequestParamForwardTag;

class admin::tags::MultipartRequestParamForwardTag is tags::CustomTagSupport {
    has $.jf_page is rw = Any;
    has $.jf_command is rw = Any;
    has $.jf_paramVector is rw = Any;

    submethod TWEAK() { $jci_MultipartRequestParamForwardTag or admin::tags::MultipartRequestParamForwardTag.jclinit; }

    method jclinit() {
        return if $jci_MultipartRequestParamForwardTag;
        $jci_MultipartRequestParamForwardTag = True;
        tags::CustomTagSupport.jclinit;
    }

    method initFields_MultipartRequestParamForwardTag() {
        self;
    }

    method jinit_MultipartRequestParamForwardTag_0() {
        self.jinit_CustomTagSupport_0();
        self.initFields_MultipartRequestParamForwardTag();
        self;
    }
    method setPage_1($page is copy) {
        $!jf_page = $page;
    }
    method setCommand_1($command is copy) {
        $!jf_command = $command;
    }
    method setParamVector_1($paramVector is copy) {
        $!jf_paramVector = $paramVector;
    }
    method doStartTag_0() {
        {
            my $parentTag = self.getParent_0();
            JR.c('admin::tags::ParentInventoryTagHelper').getInstance_0().isValid_2(self, $parentTag);
            my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $hashMap.put_2(JR.c('admin::tags::AbTagData').jsget_PARENT, $parentTag);
            my $multipartRequestParamForwardHelper = JR.c('admin::taghelpers::MultipartRequestParamForwardHelper').new.jinit_MultipartRequestParamForwardHelper_5($parentTag, $!jf_page, $!jf_command, $!jf_paramVector, self.jf_pageContext);
            $multipartRequestParamForwardHelper.forward_0();
            return JR.c('javax::servlet::jsp::tagext::Tag').jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN69209 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69209, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN69209;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return JR.c('javax::servlet::jsp::tagext::Tag').jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN69209, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69209;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return JR.c('javax::servlet::jsp::tagext::Tag').jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN69209);
                }
            } }
        }
    }
}


JR.register('admin::tags::MultipartRequestParamForwardTag', admin::tags::MultipartRequestParamForwardTag);

