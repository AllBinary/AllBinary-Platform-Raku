# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperInterface;
my $jci_TagHelper;

class admin::taghelpers::TagHelper is java::lang::Object does admin::taghelpers::TagHelperInterface {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_TagHelper or admin::taghelpers::TagHelper.jclinit; }

    method jclinit() {
        return if $jci_TagHelper;
        $jci_TagHelper = True;
    }

    method initFields_TagHelper() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_TagHelper_0() {
        self.jinit_Object_0();
        self.initFields_TagHelper();
        self;
    }
}


JR.register('admin::taghelpers::TagHelper', admin::taghelpers::TagHelper);

