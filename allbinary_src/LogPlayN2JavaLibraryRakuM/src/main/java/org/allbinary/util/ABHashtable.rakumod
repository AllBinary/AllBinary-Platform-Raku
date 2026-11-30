# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
need java::util::Hashtable;
my $jci_ABHashtable;

class org::allbinary::util::ABHashtable is java::util::Hashtable {

    submethod TWEAK() { $jci_ABHashtable or org::allbinary::util::ABHashtable.jclinit; }

    method jclinit() {
        return if $jci_ABHashtable;
        $jci_ABHashtable = True;
        java::util::Hashtable.jclinit;
    }

    method initFields_ABHashtable() {
        self;
    }
    method jinit_ABHashtable_0() {
        self.jinit_Hashtable_0();
        self.initFields_ABHashtable();
        self;
    }
    method size_0() {
        return self.java::util::Hashtable::size_0();
    }
    method isEmpty_0() {
        return self.java::util::Hashtable::isEmpty_0();
    }
    method elements_0() {
        return self.java::util::Hashtable::elements_0();
    }
    method contains_1($value is copy) {
        return self.java::util::Hashtable::contains_1($value);
    }
    method containsValue_1($value is copy) {
        return self.java::util::Hashtable::containsValue_1($value);
    }
    method containsKey_1($key is copy) {
        return self.java::util::Hashtable::containsKey_1($key);
    }
    method get_1($key is copy) {
        return self.java::util::Hashtable::get_1($key);
    }
    method clear_0() {
        self.java::util::Hashtable::clear_0();
    }
    method clone_0() {
        return self.java::util::Hashtable::clone_0();
    }
    method toString_0() {
        return self.java::util::Hashtable::toString_0();
    }
    method equals_1($obj is copy) {
        return self.java::util::Hashtable::equals_1($obj);
    }
    method hashCode_0() {
        return self.java::util::Hashtable::hashCode_0();
    }
}


JR.register('org::allbinary::util::ABHashtable', org::allbinary::util::ABHashtable);

