# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::BasicTableInterface;
my $jci_BasicTable;

class admin::taghelpers::BasicTable is java::lang::Object does admin::taghelpers::BasicTableInterface {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_BasicTable or admin::taghelpers::BasicTable.jclinit; }

    method jclinit() {
        return if $jci_BasicTable;
        $jci_BasicTable = True;
    }

    method initFields_BasicTable() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_BasicTable_0() {
        self.jinit_Object_0();
        self.initFields_BasicTable();
        self;
    }
    method drop_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method create_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method restore_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method backup_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('admin::taghelpers::BasicTable', admin::taghelpers::BasicTable);

