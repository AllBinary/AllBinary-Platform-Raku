# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_TagHelperFactory;

class admin::taghelpers::TagHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_TagHelperFactory or admin::taghelpers::TagHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_TagHelperFactory;
        $jci_TagHelperFactory = True;
    }

    method initFields_TagHelperFactory() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_TagHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_TagHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('admin::taghelpers::TagHelperFactory', admin::taghelpers::TagHelperFactory);

