# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
need java::util::HashMap;
my $jci_ABHashMap;

class org::allbinary::util::ABHashMap is java::util::HashMap {

    submethod TWEAK() { $jci_ABHashMap or org::allbinary::util::ABHashMap.jclinit; }

    method jclinit() {
        return if $jci_ABHashMap;
        $jci_ABHashMap = True;
        java::util::HashMap.jclinit;
    }

    method initFields_ABHashMap() {
        self;
    }

    method jinit_ABHashMap_0() {
        self.jinit_HashMap_0();
        self.initFields_ABHashMap();
        self;
    }
    method size_0() {
        return self.java::util::HashMap::size_0();
    }
    method isEmpty_0() {
        return self.java::util::HashMap::isEmpty_0();
    }
    method get_1($key is copy) {
        return self.java::util::HashMap::get_1($key);
    }
    method containsKey_1($key is copy) {
        return self.java::util::HashMap::containsKey_1($key);
    }
    method put_2($key is copy, $value is copy) {
        return self.java::util::HashMap::put_2($key, $value);
    }
    method putAll_1($map is copy) {
        self.java::util::HashMap::putAll_1($map);
    }
    method remove_1($key is copy) {
        return self.java::util::HashMap::remove_1($key);
    }
    method clear_0() {
        self.java::util::HashMap::clear_0();
    }
    method containsValue_1($value is copy) {
        return self.java::util::HashMap::containsValue_1($value);
    }
    method keySet_0() {
        return self.java::util::HashMap::keySet_0();
    }
    method entrySet_0() {
        return self.java::util::HashMap::entrySet_0();
    }
    method getOrDefault_2($key is copy, $defaultValue is copy) {
        return self.java::util::HashMap::getOrDefault_2($key, $defaultValue);
    }
    method putIfAbsent_2($key is copy, $value is copy) {
        return self.java::util::HashMap::putIfAbsent_2($key, $value);
    }
    method clone_0() {
        return self.java::util::HashMap::clone_0();
    }
}


JR.register('org::allbinary::util::ABHashMap', org::allbinary::util::ABHashMap);

