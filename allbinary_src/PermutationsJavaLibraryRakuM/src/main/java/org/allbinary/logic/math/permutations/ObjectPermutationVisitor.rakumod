# Generated Code Do Not Modify
# package org.allbinary.logic.math.permutations
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::Visitor;
my $jci_ObjectPermutationVisitor;

class org::allbinary::logic::math::permutations::ObjectPermutationVisitor is org::allbinary::logic::util::visitor::Visitor {
    has $.jf_data is rw = Any;
    has $.jf_stringBuilder is rw = Any;

    submethod TWEAK() { $jci_ObjectPermutationVisitor or org::allbinary::logic::math::permutations::ObjectPermutationVisitor.jclinit; }

    method jclinit() {
        return if $jci_ObjectPermutationVisitor;
        $jci_ObjectPermutationVisitor = True;
        org::allbinary::logic::util::visitor::Visitor.jclinit;
    }

    method initFields_ObjectPermutationVisitor() {
        $!jf_stringBuilder = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        self;
    }
    method jinit_ObjectPermutationVisitor_1($data is copy) {
        self.jinit_Visitor_0();
        self.initFields_ObjectPermutationVisitor();
        $!jf_data = $data;
        self;
    }
    method visit_1($anyType is copy) {
        $!jf_stringBuilder.delete_2(0, $!jf_stringBuilder.length_0());
        self.print_2($!jf_data, $!jf_stringBuilder);
        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method print_1($data is copy) {
        my $stringBuilder = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        self.print_2($data, $stringBuilder);
    }
    method print_2($data is copy, $stringBuilder is copy) {
        my $tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        my $size = $data.elems;
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            $stringBuilder.appendint_1($tsUtil.hashCode_1($data[$i]));
            $stringBuilder.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        }
        }
        JR.c('java::lang::System').jsget_out.println_1($stringBuilder.toString_0());
    }
}


JR.register('org::allbinary::logic::math::permutations::ObjectPermutationVisitor', org::allbinary::logic::math::permutations::ObjectPermutationVisitor);

