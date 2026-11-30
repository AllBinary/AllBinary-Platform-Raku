# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Exception;
my $jci_GraphicsException;

class org::allbinary::graphics::j2me::GraphicsException is java::lang::Exception {
    has $.jf_logUtil is rw = Any;
    has $.jf_guiLog is rw = Any;

    submethod TWEAK() { $jci_GraphicsException or org::allbinary::graphics::j2me::GraphicsException.jclinit; }

    method jclinit() {
        return if $jci_GraphicsException;
        $jci_GraphicsException = True;
        java::lang::Exception.jclinit;
    }

    method initFields_GraphicsException() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_guiLog = JR.c('org::allbinary::logic::communication::log::GuiLog').getInstance_0();
        self;
    }
    multi method jinit_GraphicsException_3($msg is copy where { !.defined || $_ ~~ Str }, $obj is copy, $method is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Exception_1($msg);
        self.initFields_GraphicsException();
        {
            $!jf_guiLog.showDialog_1($msg);
            $!jf_logUtil.put_4($msg, $obj, $method, self);
            CATCH { default {
                my $jcaughtN67549 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67549, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67549;
                } else {
                    JR.throw($jcaughtN67549);
                }
            } }
        }
        self;
    }
    multi method jinit_GraphicsException_3($msg is copy where { !.defined || $_ ~~ Str }, $className is copy where { !.defined || $_ ~~ Str }, $method is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Exception_1($msg);
        self.initFields_GraphicsException();
        {
            $!jf_guiLog.showDialog_1($msg);
            $!jf_logUtil.put_4($msg, $className, $method, self);
            CATCH { default {
                my $jcaughtN67766 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67766, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67766;
                } else {
                    JR.throw($jcaughtN67766);
                }
            } }
        }
        self;
    }
}


JR.register('org::allbinary::graphics::j2me::GraphicsException', org::allbinary::graphics::j2me::GraphicsException);

