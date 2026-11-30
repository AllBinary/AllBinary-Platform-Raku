# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::LayerManagerLoggingBase;
my $jci_LayerManagerLogging;
my $jsf_LayerManagerLogging__instance = Any;
my $jsf_LayerManagerLogging__removeFailed = False;

class org::allbinary::layer::LayerManagerLogging is org::allbinary::layer::LayerManagerLoggingBase {
    has $.jf_logUtil is rw = Any;
    has $.jf_stringBuilder is rw = Any;
    has $.jf_APPEND is rw = Any;
    has $.jf_APPEND_ is rw = Any;
    has $.jf__AT_ is rw = Any;
    has $.jf_ATTEMPT_REMOVE_ is rw = Any;
    has $.jf_REMOVE_ is rw = Any;
    has $.jf_REMOVE is rw = Any;
    has $.jf_DID_NOT_REMOVE is rw = Any;
    has $.jf_CLEAR is rw = Any;

    submethod TWEAK() { $jci_LayerManagerLogging or org::allbinary::layer::LayerManagerLogging.jclinit; }

    method jclinit() {
        return if $jci_LayerManagerLogging;
        $jci_LayerManagerLogging = True;
        org::allbinary::layer::LayerManagerLoggingBase.jclinit;
        $jsf_LayerManagerLogging__instance = JR.c('org::allbinary::layer::LayerManagerLogging').new.jinit_LayerManagerLogging_0();
    }
    method jsget_instance() is rw { $jci_LayerManagerLogging or org::allbinary::layer::LayerManagerLogging.jclinit; $jsf_LayerManagerLogging__instance }
    method jsget_removeFailed() is rw { $jci_LayerManagerLogging or org::allbinary::layer::LayerManagerLogging.jclinit; $jsf_LayerManagerLogging__removeFailed }

    method initFields_LayerManagerLogging() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_stringBuilder = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $!jf_APPEND = 'append';
        $!jf_APPEND_ = ' append: ';
        $!jf__AT_ = ' at: ';
        $!jf_ATTEMPT_REMOVE_ = ' Remove Attempt: ';
        $!jf_REMOVE_ = ' Remove: ';
        $!jf_REMOVE = 'remove';
        $!jf_DID_NOT_REMOVE = ' Did not remove: ';
        $!jf_CLEAR = ' Clear List';
        self;
    }

    method jinit_LayerManagerLogging_0() {
        self.jinit_LayerManagerLoggingBase_0();
        self.initFields_LayerManagerLogging();
        self;
    }
    method getInstance_0() {
        $jci_LayerManagerLogging or org::allbinary::layer::LayerManagerLogging.jclinit;
        return $jsf_LayerManagerLogging__instance;
    }
    method append_1($layerInterface is copy) {
        $!jf_stringBuilder.delete_2(0, $!jf_stringBuilder.length_0());
        $!jf_logUtil.putF_3($!jf_stringBuilder.appendint_1(JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1(self)).append_1($!jf_APPEND_).append_1($layerInterface.getName_0()).toString_0(), self, $!jf_APPEND);
    }
    method appendAt_2($layerInterface is copy, $index is copy) {
        $!jf_stringBuilder.delete_2(0, $!jf_stringBuilder.length_0());
        $!jf_logUtil.putF_3($!jf_stringBuilder.appendint_1(JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1(self)).append_1($!jf_APPEND_).append_1($layerInterface.getName_0()).append_1($!jf__AT_).appendint_1($index).toString_0(), self, $!jf_APPEND);
    }
    method remove_1($layerInterface is copy) {
        if ((!($layerInterface).defined)) {
            $!jf_stringBuilder.delete_2(0, $!jf_stringBuilder.length_0());
            $!jf_logUtil.putF_3($!jf_stringBuilder.appendint_1(JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1(self)).append_1($!jf_ATTEMPT_REMOVE_).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($layerInterface)).toString_0(), self, $!jf_REMOVE);
        } else {
            $!jf_stringBuilder.delete_2(0, $!jf_stringBuilder.length_0());
            $!jf_logUtil.putF_3($!jf_stringBuilder.appendint_1(JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1(self)).append_1($!jf_ATTEMPT_REMOVE_).append_1($layerInterface.getName_0()).toString_0(), self, $!jf_REMOVE);
        }
    }
    method removeResult_3($layerManager is copy, $layerInterface is copy, $result is copy) {
        if ((!($layerInterface).defined)) {
            $!jf_stringBuilder.delete_2(0, $!jf_stringBuilder.length_0());
            $!jf_logUtil.putF_3($!jf_stringBuilder.appendint_1(JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1(self)).append_1($!jf_REMOVE_).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($layerInterface)).toString_0(), self, $!jf_REMOVE);
        } elsif ($result) {
            if ($jsf_LayerManagerLogging__removeFailed) {
                $!jf_stringBuilder.delete_2(0, $!jf_stringBuilder.length_0());
                $!jf_logUtil.putF_3($!jf_stringBuilder.appendint_1(JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1(self)).append_1($!jf_REMOVE_).append_1($layerInterface.getName_0()).toString_0(), self, $!jf_REMOVE);
            }
        } else {
            $!jf_stringBuilder.delete_2(0, $!jf_stringBuilder.length_0());
            $!jf_logUtil.putF_3($!jf_stringBuilder.appendint_1(JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1(self)).append_1($!jf_DID_NOT_REMOVE).append_1($layerInterface.getName_0()).toString_0(), self, $!jf_REMOVE);
            $jsf_LayerManagerLogging__removeFailed = True;
        }
    }
    method log_1($layerManager is copy) {
        $!jf_stringBuilder.delete_2(0, $!jf_stringBuilder.length_0());
        my $size = $layerManager.getSize_0();
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_stringBuilder.append_1(JR.c('java::lang::Integer').toHexString_1(JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1($layerManager))).append_1($commonSeps.jf_COLON_SEP);
        $!jf_stringBuilder.appendint_1($size).append_1($commonSeps.jf_COLON_SEP);
        my $allBinaryLayer = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $allBinaryLayer = ($layerManager.getLayerAt_1($index));
            $!jf_stringBuilder.append_1($allBinaryLayer.getName_0()).append_1($commonSeps.jf_COMMA);
        }
        }
        $!jf_logUtil.putF_3($!jf_stringBuilder.toString_0(), self, $!jf_REMOVE);
    }
    method clear_0() {
        $!jf_stringBuilder.delete_2(0, $!jf_stringBuilder.length_0());
        $!jf_logUtil.putF_3($!jf_stringBuilder.appendint_1(JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1(self)).append_1($!jf_CLEAR).toString_0(), self, $!jf_CLEAR);
    }
}


JR.register('org::allbinary::layer::LayerManagerLogging', org::allbinary::layer::LayerManagerLogging);

