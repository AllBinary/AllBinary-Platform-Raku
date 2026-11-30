# Generated Code Do Not Modify
# package org.allbinary
use v6.d;
need JR;
need java::lang::Object;
my $jci_DisposalUtil;
my $jsf_DisposalUtil__instance = Any;

class org::allbinary::DisposalUtil is java::lang::Object {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_DisposalUtil or org::allbinary::DisposalUtil.jclinit; }

    method jclinit() {
        return if $jci_DisposalUtil;
        $jci_DisposalUtil = True;
        $jsf_DisposalUtil__instance = JR.c('org::allbinary::DisposalUtil').new.jinit_DisposalUtil_0();
    }
    method jsget_instance() is rw { $jci_DisposalUtil or org::allbinary::DisposalUtil.jclinit; $jsf_DisposalUtil__instance }

    method initFields_DisposalUtil() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_DisposalUtil_0() {
        self.jinit_Object_0();
        self.initFields_DisposalUtil();
        self;
    }
    method getInstance_0() {
        $jci_DisposalUtil or org::allbinary::DisposalUtil.jclinit;
        return $jsf_DisposalUtil__instance;
    }
    method disposeImage_1($image is copy) {
        if ((!($image).defined)) {
            return;
        }
        if ($image.isMutable_0()) {
            my $mutableImage = $image;
            self.disposeResource_1($mutableImage.getImage_0());
        } else {
        }
    }
    method disposeResource_1($resource is copy) {
        if ((!$resource.isDisposed_0())) {
            JR.c('java::lang::System').jsget_out.println_1($!jf_commonStrings.jf_CLOSE);
            $resource.dispose_0();
        }
    }
}


JR.register('org::allbinary::DisposalUtil', org::allbinary::DisposalUtil);

