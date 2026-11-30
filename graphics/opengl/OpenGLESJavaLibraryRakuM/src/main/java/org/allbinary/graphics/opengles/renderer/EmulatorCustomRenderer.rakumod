# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.renderer
use v6.d;
need JR;
need java::lang::Object;
my $jci_EmulatorCustomRenderer;

class org::allbinary::graphics::opengles::renderer::EmulatorCustomRenderer is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_renderStrings is rw = Any;

    submethod TWEAK() { $jci_EmulatorCustomRenderer or org::allbinary::graphics::opengles::renderer::EmulatorCustomRenderer.jclinit; }

    method jclinit() {
        return if $jci_EmulatorCustomRenderer;
        $jci_EmulatorCustomRenderer = True;
    }

    method initFields_EmulatorCustomRenderer() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_renderStrings = JR.c('org::allbinary::graphics::opengles::renderer::RendererStrings').getInstance_0();
        self;
    }

    method jinit_EmulatorCustomRenderer_0() {
        self.jinit_Object_0();
        self.initFields_EmulatorCustomRenderer();
        self;
    }
    method onSurfaceCreated_2($gl is copy, $eglConfig is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_renderStrings.jf_ON_SURFACE_CREATED);
        my $initEmulatorFactory = JR.c('org::allbinary::emulator::InitEmulatorFactory').getInstance_0();
        if ((!$initEmulatorFactory.isInitEmulator_0())) {
            {
                my $WAIT_FOR_EMULATOR = 'Waiting on Emulator Initialization';
                while ((!$initEmulatorFactory.isInitEmulator_0())) {
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($WAIT_FOR_EMULATOR, self, $!jf_renderStrings.jf_ON_SURFACE_CREATED);
                    JR.c('java::lang::Thread').sleep_1(180);
                }
                CATCH { default {
                    my $jcaughtN71318 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN71318, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN71318;
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_renderStrings.jf_ON_SURFACE_CREATED, $e);
                    } else {
                        JR.throw($jcaughtN71318);
                    }
                } }
            }
        }
    }
}


JR.register('org::allbinary::graphics::opengles::renderer::EmulatorCustomRenderer', org::allbinary::graphics::opengles::renderer::EmulatorCustomRenderer);

