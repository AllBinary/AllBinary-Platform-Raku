# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_AuthenticationRequestHelperFactory;
my $jsf_AuthenticationRequestHelperFactory__CLASSNAME = 'admin.taghelpers.AuthenticationRequestHelper';
my $jsf_AuthenticationRequestHelperFactory__FACTORYNAME = 'AuthenticationRequestHelperFactory';

class admin::taghelpers::AuthenticationRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_AuthenticationRequestHelperFactory or admin::taghelpers::AuthenticationRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_AuthenticationRequestHelperFactory;
        $jci_AuthenticationRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_AuthenticationRequestHelperFactory or admin::taghelpers::AuthenticationRequestHelperFactory.jclinit; $jsf_AuthenticationRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_AuthenticationRequestHelperFactory or admin::taghelpers::AuthenticationRequestHelperFactory.jclinit; $jsf_AuthenticationRequestHelperFactory__FACTORYNAME }

    method initFields_AuthenticationRequestHelperFactory() {
        self;
    }
    method jinit_AuthenticationRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_AuthenticationRequestHelperFactory();
        self;
    }
    multi method getInstance_2($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $pageContext is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::jsp::PageContext')) }) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_AuthenticationRequestHelperFactory__FACTORYNAME, $jsf_AuthenticationRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
    multi method getInstance_2($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $httpServletRequest is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_AuthenticationRequestHelperFactory__FACTORYNAME, $jsf_AuthenticationRequestHelperFactory__CLASSNAME, $hashMap, $httpServletRequest);
    }
}


JR.register('admin::taghelpers::AuthenticationRequestHelperFactory', admin::taghelpers::AuthenticationRequestHelperFactory);

