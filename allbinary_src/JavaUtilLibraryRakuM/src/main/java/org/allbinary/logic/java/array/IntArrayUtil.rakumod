# Generated Code Do Not Modify
# package org.allbinary.logic.java.array
use v6.d;
need JR;
need java::lang::Object;
my $jci_IntArrayUtil;

class org::allbinary::logic::java::array::IntArrayUtil is java::lang::Object {

    submethod TWEAK() { $jci_IntArrayUtil or org::allbinary::logic::java::array::IntArrayUtil.jclinit; }

    method jclinit() {
        return if $jci_IntArrayUtil;
        $jci_IntArrayUtil = True;
    }

    method initFields_IntArrayUtil() {
        self;
    }
    method jinit_IntArrayUtil_0() {
        self.jinit_Object_0();
        self.initFields_IntArrayUtil();
        self;
    }
    multi method toString_1($array is copy where { !.defined || $_ ~~ Positional }) {
        $jci_IntArrayUtil or org::allbinary::logic::java::array::IntArrayUtil.jclinit;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        {
            my $index = 0;
            loop (; ($index < $array.elems); JR.inc('INT', $index, 1)) {
            $stringBuffer.appendint_1($array[$index]);
            if (($index < $array.elems)) {
                $stringBuffer.append_1(', ');
            }
        }
        }
        return $stringBuffer.toString_0();
    }
    multi method toString_1($array is copy where { !.defined || $_ ~~ Positional }) {
        $jci_IntArrayUtil or org::allbinary::logic::java::array::IntArrayUtil.jclinit;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        {
            my $index = 0;
            loop (; ($index < $array.elems); JR.inc('INT', $index, 1)) {
            $stringBuffer.append_1('{');
            {
                my $index2 = 0;
                loop (; ($index2 < $array[$index].elems); JR.inc('INT', $index2, 1)) {
                $stringBuffer.appendint_1(JR.d2i($array[$index][$index2]));
                if (($index2 < JR.i32($array[$index].elems - 1))) {
                    $stringBuffer.append_1(', ');
                }
            }
            }
            $stringBuffer.append_1('}');
            if (($index < JR.i32($array.elems - 1))) {
                $stringBuffer.append_1(", \n");
            }
        }
        }
        return $stringBuffer.toString_0();
    }
    multi method toString_1($array is copy where { !.defined || $_ ~~ Positional }) {
        $jci_IntArrayUtil or org::allbinary::logic::java::array::IntArrayUtil.jclinit;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        {
            my $index = 0;
            loop (; ($index < $array.elems); JR.inc('INT', $index, 1)) {
            $stringBuffer.append_1('{');
            {
                my $index2 = 0;
                loop (; ($index2 < $array[$index].elems); JR.inc('INT', $index2, 1)) {
                $stringBuffer.append_1('{');
                {
                    my $index3 = 0;
                    loop (; ($index3 < $array[$index][$index2].elems); JR.inc('INT', $index3, 1)) {
                    $stringBuffer.appendint_1(JR.d2i($array[$index][$index2][$index3]));
                    if (($index3 < JR.i32($array[$index][$index2].elems - 1))) {
                        $stringBuffer.append_1(', ');
                    }
                }
                }
                $stringBuffer.append_1('}');
                if (($index2 < JR.i32($array[$index].elems - 1))) {
                    $stringBuffer.append_1(', ');
                }
            }
            }
            $stringBuffer.append_1('}');
            if (($index < JR.i32($array.elems - 1))) {
                $stringBuffer.append_1(", \n");
            }
        }
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::java::array::IntArrayUtil', org::allbinary::logic::java::array::IntArrayUtil);

