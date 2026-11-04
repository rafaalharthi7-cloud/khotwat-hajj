<?php
require_once 'config.php';
api_revoke_token(api_bearer());
api_out(true, 'تم تسجيل الخروج.');
