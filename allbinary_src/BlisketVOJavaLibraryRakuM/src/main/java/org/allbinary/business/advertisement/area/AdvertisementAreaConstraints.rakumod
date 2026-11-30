# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.area
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::advertisement::area::AdvertisementAreaConstraintsInterface;
my $jci_AdvertisementAreaConstraints;

class org::allbinary::business::advertisement::area::AdvertisementAreaConstraints is java::lang::Object does org::allbinary::business::advertisement::area::AdvertisementAreaConstraintsInterface {
    has $.jf_displayInBrowserContraintsInterface is rw = Any;
    has $.jf_twoDimensionConstraintsInterface is rw = Any;

    submethod TWEAK() { $jci_AdvertisementAreaConstraints or org::allbinary::business::advertisement::area::AdvertisementAreaConstraints.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementAreaConstraints;
        $jci_AdvertisementAreaConstraints = True;
    }

    method initFields_AdvertisementAreaConstraints() {
        self;
    }
    method jinit_AdvertisementAreaConstraints_1($document is copy) {
        self.jinit_Object_0();
        self.initFields_AdvertisementAreaConstraints();
        my $node = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::advertisement::area::AdvertisementAreaData').getInstance_0().jf_NAME, $document.getChildNodes_0());
        $!jf_displayInBrowserContraintsInterface = JR.c('org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraints').new.jinit_DisplayInBrowserContraints_1($node);
        $!jf_twoDimensionConstraintsInterface = JR.c('org::allbinary::logic::control::contraints::size::TwoDimensionalConstraint').new.jinit_TwoDimensionalConstraint_1($node);
        self;
    }
    method setDisplayInBrowserContraints_1($displayInBrowserContraintsInterface is copy) {
        $!jf_displayInBrowserContraintsInterface = $displayInBrowserContraintsInterface;
    }
    method getTwoDimensionContraints_1($twoDimensionConstraintsInterface is copy) {
        $!jf_twoDimensionConstraintsInterface = $twoDimensionConstraintsInterface;
    }
    method getDisplayInBrowserContraints_0() {
        return $!jf_displayInBrowserContraintsInterface;
    }
    method getTwoDimensionContraints_0() {
        return $!jf_twoDimensionConstraintsInterface;
    }
}


JR.register('org::allbinary::business::advertisement::area::AdvertisementAreaConstraints', org::allbinary::business::advertisement::area::AdvertisementAreaConstraints);

