# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
my $jci_DefaultListModelHelper;

class org::allbinary::input::automation::module::DefaultListModelHelper is java::lang::Object {
    has $.jf_defaultListModel is rw = Any;
    has $.jf_vector is rw = Any;

    submethod TWEAK() { $jci_DefaultListModelHelper or org::allbinary::input::automation::module::DefaultListModelHelper.jclinit; }

    method jclinit() {
        return if $jci_DefaultListModelHelper;
        $jci_DefaultListModelHelper = True;
    }

    method initFields_DefaultListModelHelper() {
        self;
    }
    method jinit_DefaultListModelHelper_0() {
        self.jinit_Object_0();
        self.initFields_DefaultListModelHelper();
        $!jf_vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_defaultListModel = JR.c('org::allbinary::input::automation::module::DefaultListModel').new.jinit_DefaultListModel_0();
        self;
    }
    method initDefaultModelList_0() {
        $!jf_defaultListModel = JR.c('org::allbinary::input::automation::module::DefaultListModel').new.jinit_DefaultListModel_0();
        my $size = $!jf_vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $moduleName = $!jf_vector.get_1($index);
            $!jf_defaultListModel.addElement_1($moduleName);
        }
        }
    }
    method getListModel_0() {
        return $!jf_defaultListModel;
    }
    method add_1($string is copy) {
        $!jf_vector.add_1($string);
    }
    method remove_1($string is copy) {
        $!jf_vector.remove_1($string);
    }
}


JR.register('org::allbinary::input::automation::module::DefaultListModelHelper', org::allbinary::input::automation::module::DefaultListModelHelper);

