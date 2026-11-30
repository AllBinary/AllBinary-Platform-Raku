# Generated Code Do Not Modify
# package views.admin.user
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::HttpContextView;
my $jci_UserView;

class views::admin::user::UserView is views::business::context::HttpContextView {
    has $.jf_logUtil is rw = Any;
    has $.jf_user is rw = Any;

    submethod TWEAK() { $jci_UserView or views::admin::user::UserView.jclinit; }

    method jclinit() {
        return if $jci_UserView;
        $jci_UserView = True;
        views::business::context::HttpContextView.jclinit;
    }

    method initFields_UserView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_UserView_1($transformInfoInterface is copy) {
        self.jinit_HttpContextView_1($transformInfoInterface);
        self.initFields_UserView();
        self;
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1(JR.c('org::allbinary::business::user::UserDomNode').new.jinit_UserDomNode_1($!jf_user));
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::HttpContextView::view_0();
            CATCH { default {
                my $jcaughtN70224 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70224, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70224;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70224);
                }
            } }
        }
    }
}


JR.register('views::admin::user::UserView', views::admin::user::UserView);

