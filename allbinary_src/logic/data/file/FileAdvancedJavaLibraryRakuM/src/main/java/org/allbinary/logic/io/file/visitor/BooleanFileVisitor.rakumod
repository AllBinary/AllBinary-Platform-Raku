# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.visitor
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::VisitorInterface;
my $jci_BooleanFileVisitor;

class org::allbinary::logic::io::file::visitor::BooleanFileVisitor is java::lang::Object does org::allbinary::logic::util::visitor::VisitorInterface {
    has $.jf_commonStrings is rw = Any;
    has $.jf_filterStringBasicArrayList is rw = Any;

    submethod TWEAK() { $jci_BooleanFileVisitor or org::allbinary::logic::io::file::visitor::BooleanFileVisitor.jclinit; }

    method jclinit() {
        return if $jci_BooleanFileVisitor;
        $jci_BooleanFileVisitor = True;
    }

    method initFields_BooleanFileVisitor() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_BooleanFileVisitor_1($filterStringBasicArrayList is copy) {
        self.jinit_Object_0();
        self.initFields_BooleanFileVisitor();
        self.setFilterStringBasicArrayList_1($filterStringBasicArrayList);
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Filter BasicArrayList: ') ~ JR.s(self.getFilterStringBasicArrayList_0().toString_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self;
    }
    multi method visit_1($anyType is copy) {
        return self.visit_1($anyType);
    }
    multi method visit_1($file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        my $list = self.getFilterStringBasicArrayList_0();
        my $size = $list.size_0();
        my $nextFileFilterString = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $nextFileFilterString = $list.get_1($index);
            if (self.visit_2($file, $nextFileFilterString).booleanValue_0()) {
                return True;
            }
        }
        }
        return False;
    }
    method getFilterStringBasicArrayList_0() {
        return $!jf_filterStringBasicArrayList;
    }
    method setFilterStringBasicArrayList_1($filterStringBasicArrayList is copy) {
        $!jf_filterStringBasicArrayList = $filterStringBasicArrayList;
    }
    method visit_2($file is copy, $fileNameString is copy) {
        return False;
    }
}


JR.register('org::allbinary::logic::io::file::visitor::BooleanFileVisitor', org::allbinary::logic::io::file::visitor::BooleanFileVisitor);

