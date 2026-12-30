# Siswan Dhala (XAMPP, PHP 7.4+)
1. Copy `siswan-dhala` into `htdocs`. Create database `phatak2`, import `schema.sql`.
2. In `config.php` set the database login and a long `setup_key`. PHP needs `openssl` and `allow_url_fopen` on.
3. Open `/siswan-dhala/public/admin.html`, choose a username and password, enter the setup key.
4. Get a key from railradar.in, save it, press "Fetch trains now", then check each train's direction.
5. User app: `/siswan-dhala/public/`

Free plan is 500 requests a month: set "Fetch every" to 120 while testing. Every 5 minutes is at most about 8,900 a month.
On a live server use HTTPS and block web access to config.php.
