# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
my $jci_TagHelperFactoryInterface;

role admin::taghelpers::TagHelperFactoryInterface {
}

class admin::taghelpers::TagHelperFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TagHelperFactoryInterface;
        $jci_TagHelperFactoryInterface = True;
    }
    
}


JR.register('admin::taghelpers::TagHelperFactoryInterface', admin::taghelpers::TagHelperFactoryInterface);
JR.register('admin::taghelpers::TagHelperFactoryInterface_jstatics', admin::taghelpers::TagHelperFactoryInterface_jstatics);
#jdeclare: getInstance_2

