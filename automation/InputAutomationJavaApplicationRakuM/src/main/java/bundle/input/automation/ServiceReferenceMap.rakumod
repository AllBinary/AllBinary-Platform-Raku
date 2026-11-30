# Generated Code Do Not Modify
# package bundle.input.automation
use v6.d;
need JR;
need java::lang::Object;
need java::util::Map;
my $jci_ServiceReferenceMap;

class bundle::input::automation::ServiceReferenceMap is java::lang::Object does java::util::Map {
    has $.jf_serviceReference is rw = Any;

    submethod TWEAK() { $jci_ServiceReferenceMap or bundle::input::automation::ServiceReferenceMap.jclinit; }

    method jclinit() {
        return if $jci_ServiceReferenceMap;
        $jci_ServiceReferenceMap = True;
    }

    method initFields_ServiceReferenceMap() {
        self;
    }
    method jinit_ServiceReferenceMap_1($serviceReference is copy) {
        self.jinit_Object_0();
        self.initFields_ServiceReferenceMap();
        $!jf_serviceReference = $serviceReference;
        self;
    }
    method size_0() {
        return JR.i32(-1);
    }
    method isEmpty_0() {
        return False;
    }
    method containsKey_1($key is copy) {
        return False;
    }
    method containsValue_1($value is copy) {
        return False;
    }
    method get_1($key is copy) {
        return $!jf_serviceReference.getProperty_1($key);
    }
    method put_2($key is copy, $value is copy) {
        return Any;
    }
    method remove_1($key is copy) {
        return Any;
    }
    method putAll_1($m is copy) {
    }
    method clear_0() {
    }
    method keySet_0() {
        my $keyStringArray = $!jf_serviceReference.getPropertyKeys_0();
        return Any;
    }
    method values_0() {
        return Any;
    }
    method entrySet_0() {
        return Any;
    }
    method toString_1($map is copy) {
        $jci_ServiceReferenceMap or bundle::input::automation::ServiceReferenceMap.jclinit;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        return $stringBuffer.toString_0();
    }
}


JR.register('bundle::input::automation::ServiceReferenceMap', bundle::input::automation::ServiceReferenceMap);

