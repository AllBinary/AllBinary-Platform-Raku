# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
need java::util::Vector;
my $jci_ABVector;

class org::allbinary::util::ABVector is java::util::Vector {

    submethod TWEAK() { $jci_ABVector or org::allbinary::util::ABVector.jclinit; }

    method jclinit() {
        return if $jci_ABVector;
        $jci_ABVector = True;
        java::util::Vector.jclinit;
    }

    method initFields_ABVector() {
        self;
    }

    method jinit_ABVector_0() {
        self.jinit_Vector_0();
        self.initFields_ABVector();
        self;
    }
    method ensureCapacity_1($minCapacity is copy) {
        self.java::util::Vector::ensureCapacity_1($minCapacity);
    }
    method capacity_0() {
        return self.java::util::Vector::capacity_0();
    }
    method size_0() {
        return self.java::util::Vector::size_0();
    }
    method isEmpty_0() {
        return self.java::util::Vector::isEmpty_0();
    }
    method contains_1($obj is copy) {
        return self.java::util::Vector::contains_1($obj);
    }
    method indexOf_1($obj is copy) {
        return self.java::util::Vector::indexOf_1($obj);
    }
    method lastIndexOf_1($obj is copy) {
        return self.java::util::Vector::lastIndexOf_1($obj);
    }
    method elementAt_1($index is copy) {
        return self.java::util::Vector::elementAt_1($index);
    }
    method firstElement_0() {
        return self.java::util::Vector::firstElement_0();
    }
    method lastElement_0() {
        return self.java::util::Vector::lastElement_0();
    }
    method setElementAt_2($obj is copy, $index is copy) {
        self.java::util::Vector::setElementAt_2($obj, $index);
    }
    method removeElementAt_1($index is copy) {
        self.java::util::Vector::removeElementAt_1($index);
    }
    method addElement_1($obj is copy) {
        self.java::util::Vector::addElement_1($obj);
    }
    method insertElementAt_2($obj is copy, $index is copy) {
        self.java::util::Vector::insertElementAt_2($obj, $index);
    }
    method removeElement_1($obj is copy) {
        return self.java::util::Vector::removeElement_1($obj);
    }
    method removeAllElements_0() {
        self.java::util::Vector::removeAllElements_0();
    }
    method clone_0() {
        return self.java::util::Vector::clone_0();
    }
    method toArray_0() {
        return self.java::util::Vector::toArray_0();
    }
    method set_2($index is copy, $element is copy) {
        return self.java::util::Vector::set_2($index, $element);
    }
    method add_1($element is copy) {
        return self.java::util::Vector::add_1($element);
    }
    multi method remove_1($obj is copy) {
        return self.java::util::Vector::remove_1($obj);
    }
    method add_2($index is copy, $element is copy) {
        self.java::util::Vector::add_2($index, $element);
    }
    multi method remove_1(Int $index is copy) {
        return self.java::util::Vector::remove_1($index);
    }
    method clear_0() {
        self.java::util::Vector::clear_0();
    }
    method equals_1($obj is copy) {
        return self.java::util::Vector::equals_1($obj);
    }
    method hashCode_0() {
        return self.java::util::Vector::hashCode_0();
    }
    method toString_0() {
        return self.java::util::Vector::toString_0();
    }
    method removeRange_2($fromIndex is copy, $toIndex is copy) {
        self.java::util::Vector::removeRange_2($fromIndex, $toIndex);
    }
}


JR.register('org::allbinary::util::ABVector', org::allbinary::util::ABVector);

