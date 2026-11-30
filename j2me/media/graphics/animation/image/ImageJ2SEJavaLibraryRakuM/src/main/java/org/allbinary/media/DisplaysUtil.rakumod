# Generated Code Do Not Modify
# package org.allbinary.media
use v6.d;
need JR;
need java::lang::Object;
my $jci_DisplaysUtil;
my $jsf_DisplaysUtil__instance = Any;

class org::allbinary::media::DisplaysUtil is java::lang::Object {

    submethod TWEAK() { $jci_DisplaysUtil or org::allbinary::media::DisplaysUtil.jclinit; }

    method jclinit() {
        return if $jci_DisplaysUtil;
        $jci_DisplaysUtil = True;
        $jsf_DisplaysUtil__instance = JR.c('org::allbinary::media::DisplaysUtil').new.jinit_DisplaysUtil_0();
    }
    method jsget_instance() is rw { $jci_DisplaysUtil or org::allbinary::media::DisplaysUtil.jclinit; $jsf_DisplaysUtil__instance }

    method initFields_DisplaysUtil() {
        self;
    }

    method jinit_DisplaysUtil_0() {
        self.jinit_Object_0();
        self.initFields_DisplaysUtil();
        self;
    }
    method getInstance_0() {
        $jci_DisplaysUtil or org::allbinary::media::DisplaysUtil.jclinit;
        return $jsf_DisplaysUtil__instance;
    }
    method getPrimaryScreenSize_0() {
        my $dimension = JR.c('java::awt::Toolkit').getDefaultToolkit_0().getScreenSize_0();
        return JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO, $dimension.jf_width, $dimension.jf_height);
    }
    method getScreenSizesAsRectangleArray_0() {
        my $graphicsEnvironment = JR.c('java::awt::GraphicsEnvironment').getLocalGraphicsEnvironment_0();
        my $graphicsDeviceArray = $graphicsEnvironment.getScreenDevices_0();
        my $graphicsDevice = Any;
        my $displayMode = Any;
        my $rectangle = Any;
        my $size = $graphicsDeviceArray.elems;
        my $rectangleArray = JR.newArray($size, Any);
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $graphicsDevice = $graphicsDeviceArray[$index];
            $displayMode = $graphicsDevice.getDisplayMode_0();
            $rectangle = JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO, $displayMode.getWidth_0(), $displayMode.getHeight_0());
            $rectangleArray[$index] = $rectangle;
        }
        }
        return $rectangleArray;
    }
}


JR.register('org::allbinary::media::DisplaysUtil', org::allbinary::media::DisplaysUtil);

