# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::BasicTableInterface;
need admin::taghelpers::ModifyTableInterface;
my $jci_TableInterface;

role admin::taghelpers::TableInterface does admin::taghelpers::BasicTableInterface does admin::taghelpers::ModifyTableInterface {
}

class admin::taghelpers::TableInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TableInterface;
        $jci_TableInterface = True;
    }
}


JR.register('admin::taghelpers::TableInterface', admin::taghelpers::TableInterface);
JR.register('admin::taghelpers::TableInterface_jstatics', admin::taghelpers::TableInterface_jstatics);

