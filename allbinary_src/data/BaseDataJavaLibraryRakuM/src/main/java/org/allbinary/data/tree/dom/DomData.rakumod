# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
my $jci_DomData;
my $jsf_DomData__ID = 'id';
my $jsf_DomData__CHILD = 'child';
my $jsf_DomData__NAME = 'name';
my $jsf_DomData__VALUE = 'value';
my $jsf_DomData__INDEX = 'index';

class org::allbinary::data::tree::dom::DomData is java::lang::Object {

    submethod TWEAK() { $jci_DomData or org::allbinary::data::tree::dom::DomData.jclinit; }

    method jclinit() {
        return if $jci_DomData;
        $jci_DomData = True;
    }
    method jsget_ID() is rw { $jci_DomData or org::allbinary::data::tree::dom::DomData.jclinit; $jsf_DomData__ID }
    method jsget_CHILD() is rw { $jci_DomData or org::allbinary::data::tree::dom::DomData.jclinit; $jsf_DomData__CHILD }
    method jsget_NAME() is rw { $jci_DomData or org::allbinary::data::tree::dom::DomData.jclinit; $jsf_DomData__NAME }
    method jsget_VALUE() is rw { $jci_DomData or org::allbinary::data::tree::dom::DomData.jclinit; $jsf_DomData__VALUE }
    method jsget_INDEX() is rw { $jci_DomData or org::allbinary::data::tree::dom::DomData.jclinit; $jsf_DomData__INDEX }

    method initFields_DomData() {
        self;
    }
    method jinit_DomData_0() {
        self.jinit_Object_0();
        self.initFields_DomData();
        self;
    }
}


JR.register('org::allbinary::data::tree::dom::DomData', org::allbinary::data::tree::dom::DomData);

