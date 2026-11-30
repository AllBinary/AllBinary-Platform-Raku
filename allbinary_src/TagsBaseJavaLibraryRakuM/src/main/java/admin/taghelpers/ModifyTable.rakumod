# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::ModifyTableInterface;
my $jci_ModifyTable;

class admin::taghelpers::ModifyTable is java::lang::Object does admin::taghelpers::ModifyTableInterface {
    has $.jf_commonStrings is rw = Any;
    has $.jf_tagStrings is rw = Any;

    submethod TWEAK() { $jci_ModifyTable or admin::taghelpers::ModifyTable.jclinit; }

    method jclinit() {
        return if $jci_ModifyTable;
        $jci_ModifyTable = True;
    }

    method initFields_ModifyTable() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_tagStrings = JR.c('tags::TagStrings').getInstance_0();
        self;
    }

    method jinit_ModifyTable_0() {
        self.jinit_Object_0();
        self.initFields_ModifyTable();
        self;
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


JR.register('admin::taghelpers::ModifyTable', admin::taghelpers::ModifyTable);

