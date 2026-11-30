# Generated Code Do Not Modify
# package org.allbinary.logic.system
use v6.d;
need JR;
need java::lang::Object;
my $jci_SoftwareInformation;

class org::allbinary::logic::system::SoftwareInformation is java::lang::Object {
    has $.jf_name is rw = Any;
    has $.jf_shortName is rw = Any;
    has $.jf_version is rw = Any;

    submethod TWEAK() { $jci_SoftwareInformation or org::allbinary::logic::system::SoftwareInformation.jclinit; }

    method jclinit() {
        return if $jci_SoftwareInformation;
        $jci_SoftwareInformation = True;
    }

    method initFields_SoftwareInformation() {
        self;
    }
    method jinit_SoftwareInformation_3($name is copy, $version is copy, $shortName is copy) {
        self.jinit_Object_0();
        self.initFields_SoftwareInformation();
        $!jf_name = $name;
        $!jf_version = $version;
        $!jf_shortName = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($shortName).append_1(JR.c('org::allbinary::KotlinUtil').getShortName_0()).toString_0();
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getVersion_0() {
        return $!jf_version;
    }
    method toShortString_0() {
        return $!jf_shortName;
    }
    method toString_0() {
        my $NAME = 'Name: ';
        my $VERSION = 'Version: ';
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($NAME);
        $stringBuffer.append_1(self.getName_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1($VERSION);
        $stringBuffer.append_1(self.getVersion_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::system::SoftwareInformation', org::allbinary::logic::system::SoftwareInformation);

