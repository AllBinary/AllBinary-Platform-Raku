# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbTagData;
my $jsf_AbTagData__PARENT = 'TAG_PARENT';

class admin::tags::AbTagData is java::lang::Object {

    submethod TWEAK() { $jci_AbTagData or admin::tags::AbTagData.jclinit; }

    method jclinit() {
        return if $jci_AbTagData;
        $jci_AbTagData = True;
    }
    method jsget_PARENT() is rw { $jci_AbTagData or admin::tags::AbTagData.jclinit; $jsf_AbTagData__PARENT }

    method initFields_AbTagData() {
        self;
    }
    method jinit_AbTagData_0() {
        self.jinit_Object_0();
        self.initFields_AbTagData();
        self;
    }
}


JR.register('admin::tags::AbTagData', admin::tags::AbTagData);

