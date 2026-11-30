# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_AuthenticationHelperFactory;
my $jsf_AuthenticationHelperFactory__CLASSNAME = 'admin.taghelpers.AuthenticationHelper';
my $jsf_AuthenticationHelperFactory__FACTORYNAME = 'AuthenticationHelperFactory';

class admin::taghelpers::AuthenticationHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_AuthenticationHelperFactory or admin::taghelpers::AuthenticationHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_AuthenticationHelperFactory;
        $jci_AuthenticationHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_AuthenticationHelperFactory or admin::taghelpers::AuthenticationHelperFactory.jclinit; $jsf_AuthenticationHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_AuthenticationHelperFactory or admin::taghelpers::AuthenticationHelperFactory.jclinit; $jsf_AuthenticationHelperFactory__FACTORYNAME }

    method initFields_AuthenticationHelperFactory() {
        self;
    }
    method jinit_AuthenticationHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_AuthenticationHelperFactory();
        self;
    }
    multi method getInstance_2($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $pageContext is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::jsp::PageContext')) }) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_AuthenticationHelperFactory__FACTORYNAME, $jsf_AuthenticationHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
    multi method getInstance_2($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $httpServletRequest is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_AuthenticationHelperFactory__FACTORYNAME, $jsf_AuthenticationHelperFactory__CLASSNAME, $hashMap, $httpServletRequest);
    }
}


JR.register('admin::taghelpers::AuthenticationHelperFactory', admin::taghelpers::AuthenticationHelperFactory);

