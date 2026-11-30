# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
use v6.d;
need JR;
need java::lang::Object;
my $jci_GeologicalResource;

class org::allbinary::game::layer::geological::resources::GeologicalResource is java::lang::Object {
    has $.jf_total is rw = 0;
    has $.jf_initTotal is rw = 0;

    submethod TWEAK() { $jci_GeologicalResource or org::allbinary::game::layer::geological::resources::GeologicalResource.jclinit; }

    method jclinit() {
        return if $jci_GeologicalResource;
        $jci_GeologicalResource = True;
    }

    method initFields_GeologicalResource() {
        self;
    }
    method jinit_GeologicalResource_1($initTotal is copy) {
        self.jinit_Object_0();
        self.initFields_GeologicalResource();
        $!jf_initTotal = $initTotal;
        self.init_0();
        self;
    }
    method init_0() {
        self.setTotal_1($!jf_initTotal);
    }
    method add_1($value is copy) {
        my $max = JR.c('java::lang::Integer').jsget_MAX_VALUE;
        if ((JR.i32(self.getTotal_0() + $value) > $max)) {
            self.setTotal_1($max);
        } else {
            self.setTotal_1(JR.i32(self.getTotal_0() + $value));
        }
    }
    method remove_1($value is copy) {
        if ((JR.i32(self.getTotal_0() - $value) < 0)) {
            self.setTotal_1(0);
        } else {
            self.setTotal_1(JR.i32(self.getTotal_0() - $value));
        }
    }
    method getTotal_0() {
        return $!jf_total;
    }
    method setTotal_1($total is copy) {
        $!jf_total = $total;
    }
}


JR.register('org::allbinary::game::layer::geological::resources::GeologicalResource', org::allbinary::game::layer::geological::resources::GeologicalResource);

