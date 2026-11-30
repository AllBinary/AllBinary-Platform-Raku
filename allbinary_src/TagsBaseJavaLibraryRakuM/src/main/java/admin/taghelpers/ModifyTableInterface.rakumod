# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
my $jci_ModifyTableInterface;

role admin::taghelpers::ModifyTableInterface {
}

class admin::taghelpers::ModifyTableInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ModifyTableInterface;
        $jci_ModifyTableInterface = True;
    }
    
    
    
}


JR.register('admin::taghelpers::ModifyTableInterface', admin::taghelpers::ModifyTableInterface);
JR.register('admin::taghelpers::ModifyTableInterface_jstatics', admin::taghelpers::ModifyTableInterface_jstatics);
#jdeclare: insert_0 delete_0 update_0

