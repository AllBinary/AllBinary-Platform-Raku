# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
my $jci_HashtableUtil;
my $jsf_HashtableUtil__instance = Any;

class org::allbinary::util::HashtableUtil is java::lang::Object {
    has $.jf_enumerationUtil is rw = Any;

    submethod TWEAK() { $jci_HashtableUtil or org::allbinary::util::HashtableUtil.jclinit; }

    method jclinit() {
        return if $jci_HashtableUtil;
        $jci_HashtableUtil = True;
        $jsf_HashtableUtil__instance = JR.c('org::allbinary::util::HashtableUtil').new.jinit_HashtableUtil_0();
    }
    method jsget_instance() is rw { $jci_HashtableUtil or org::allbinary::util::HashtableUtil.jclinit; $jsf_HashtableUtil__instance }

    method initFields_HashtableUtil() {
        $!jf_enumerationUtil = JR.c('org::allbinary::util::EnumerationUtil').getInstance_0();
        self;
    }

    method jinit_HashtableUtil_0() {
        self.jinit_Object_0();
        self.initFields_HashtableUtil();
        self;
    }
    method getInstance_0() {
        $jci_HashtableUtil or org::allbinary::util::HashtableUtil.jclinit;
        return $jsf_HashtableUtil__instance;
    }
    method putAll_2($fromHashtable is copy, $hashtable is copy) {
        my $enumeration = $fromHashtable.keys_0();
        my $keyCanBeNull = Any;
        my $valueCanBeNull = Any;
        while ($!jf_enumerationUtil.hasMoreElements_1($enumeration)) {
            $keyCanBeNull = $!jf_enumerationUtil.nextElement_1($enumeration);
            $valueCanBeNull = $hashtable.get_1($keyCanBeNull);
            if ((!($valueCanBeNull).defined)) {
            } else {
                $hashtable.put_2($keyCanBeNull, $valueCanBeNull);
            }
        }
    }
    method getKeysAsArray_1($hashtable is copy) {
        my $objectArray = JR.newArray($hashtable.size_0(), Any);
        my $index = 0;
        my $enumeration = $hashtable.keys_0();
        while ($!jf_enumerationUtil.hasMoreElements_1($enumeration)) {
            $objectArray[JR.postInc('INT', $index, 1)] = $!jf_enumerationUtil.nextElement_1($enumeration);
        }
        return $objectArray;
    }
    method getKeysAsList_1($hashtable is copy) {
        my $list = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1($hashtable.size_0());
        my $enumeration = $hashtable.keys_0();
        while ($!jf_enumerationUtil.hasMoreElements_1($enumeration)) {
            $list.add_1($!jf_enumerationUtil.nextElement_1($enumeration));
        }
        return $list;
    }
}


JR.register('org::allbinary::util::HashtableUtil', org::allbinary::util::HashtableUtil);

