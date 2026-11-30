# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
my $jci_TagHelperInterface;

role admin::taghelpers::TagHelperInterface {
}

class admin::taghelpers::TagHelperInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TagHelperInterface;
        $jci_TagHelperInterface = True;
    }
}


JR.register('admin::taghelpers::TagHelperInterface', admin::taghelpers::TagHelperInterface);
JR.register('admin::taghelpers::TagHelperInterface_jstatics', admin::taghelpers::TagHelperInterface_jstatics);

