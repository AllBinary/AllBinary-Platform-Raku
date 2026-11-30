# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicTableInterface;

role admin::taghelpers::BasicTableInterface {
}

class admin::taghelpers::BasicTableInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_BasicTableInterface;
        $jci_BasicTableInterface = True;
    }
    
    
    
    
}


JR.register('admin::taghelpers::BasicTableInterface', admin::taghelpers::BasicTableInterface);
JR.register('admin::taghelpers::BasicTableInterface_jstatics', admin::taghelpers::BasicTableInterface_jstatics);
#jdeclare: drop_0 create_0 restore_0 backup_0

