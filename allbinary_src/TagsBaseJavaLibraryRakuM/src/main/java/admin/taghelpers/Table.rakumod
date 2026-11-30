# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TableInterface;
my $jci_Table;

class admin::taghelpers::Table is java::lang::Object does admin::taghelpers::TableInterface {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_Table or admin::taghelpers::Table.jclinit; }

    method jclinit() {
        return if $jci_Table;
        $jci_Table = True;
    }

    method initFields_Table() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_Table_0() {
        self.jinit_Object_0();
        self.initFields_Table();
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
    method insert_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method delete_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method update_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('admin::taghelpers::Table', admin::taghelpers::Table);

