<?php error_reporting(E_ALL) ?>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title><?= $seo_title ?></title>
        <!-- SOCIAL MEDIA META -->
        <meta name="keywords" content="<?= $seo_meta_keywords ?>">
        <meta name="description" content="<?= $seo_meta_description ?>">
        <meta property="og:description" content="">
        <meta property="og:image" content="">
        <meta property="og:site_name" content="dottholidays">
        <meta property="og:title" content="dottholidays">
        <meta property="og:type" content="website">
        <meta property="og:url" content="">
        <!-- TWITTER META -->
        <meta name="twitter:card" content="summary">
        <meta name="twitter:site" content="@dottholidays">
        <meta name="twitter:creator" content="@dottholidays">
        <meta name="twitter:title" content="dottholidays">
        <meta name="twitter:description" content="dottholidays">
        <meta name="twitter:image" content="">
        <link rel=icon href="<?= base_url() ?>uploads/<?= $site_settings[0]->favicon ?>" type="image/png">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="<?= base_url() ?>assets/css/font-awesome.min.css">
        <link rel="stylesheet" href="<?= base_url() ?>assets/css/styles.css">
        <link rel="stylesheet" href="<?= base_url() ?>assets/css/responsive.css">
        <link rel="stylesheet" href="<?= base_url() ?>assets/css/plugins.css">
        <link rel="stylesheet" href="<?= base_url() ?>assets/css/line-awesome.min.css">
        <link rel="stylesheet" href="<?= base_url() ?>assets/css/slick.css">
        <link rel="stylesheet" href="<?= base_url() ?>assets/css/globe.css">
        <link rel="stylesheet" href="<?= base_url() ?>assets/css/jquery-accordion-menu.css">
        <link rel="stylesheet" href="https://unpkg.com/swiper/swiper-bundle.min.css"/>
        <link rel="stylesheet" href="<?= base_url() ?>assets/css/jquery.datetimepicker.css">
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <!-- Go to www.addthis.com/dashboard to customize your tools --> <script type="text/javascript" src="//s7.addthis.com/js/300/addthis_widget.js#pubid=ra-61cf03df043e869f"></script>
        <link
            rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fancyapps/ui@4.0/dist/fancybox.css"/>
        <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
        <?php if (isset($_GET['msg']) && $_GET['msg'] == 'flights') { ?>
            <script>
                $(document).ready(function () {
                    $("#getfareModal").modal('show');
                });
            </script>
        <?php } ?>
        <?php if (isset($_GET['msg']) && $_GET['msg'] == 'feedback') { ?>
            <script>
                $(document).ready(function () {
                    $("#feedbackModal").modal('show');
                });
            </script>
        <?php } ?>
        <?php if (isset($_GET['msg']) && $_GET['msg'] == 'visa') { ?>
            <script>
                $(document).ready(function () {
                    $("#visaenqkModal").modal('show');
                });
            </script>
        <?php } ?>
    </head>
    <body>
        <?php
        $url = $this->uri->segment(1);
        $tour_type = $this->uri->segment(2);
        $loc_id = $this->db->where('slug', $tour_type)->get('manage_cities')->row()->city_name;
//        $national_loc = make_seo_name($loc_id);
        $international_loc = base_url() . 'tour_packages/' . make_seo_name($loc_id);
        $url1 = "http" . (($_SERVER['SERVER_PORT'] == 443) ? "s" : "") . "://" . $_SERVER['HTTP_HOST'] . $_SERVER['REQUEST_URI'];
        $national_loc = base_url() . 'tour_packages/' . make_seo_name($loc_id);
        ?>





        <div style="position: absolute;top:0px; width:100%;">
            <div <?php if ($page == 'home') { ?>class="main-bg"<?php } else { ?> class="submain-bg" <?php } ?> >
                <div class="cust-container">
                    <div class="row justify-content-between toprow align-items-center">
                        <div class="col-lg-5 col-md-7 col-sm-8 d-none d-lg-block d-md-block d-sm-block">
                            <a href="tel:<?= $site_settings[0]->contact_number ?>"><i class="fas fa-phone-alt"></i> <?= $site_settings[0]->contact_number ?></a>
                            <a href="mailto:<?= $site_settings[0]->contact_email ?>"><i class="fas fa-envelope"></i> <?= $site_settings[0]->contact_email ?></a>
                        </div>
                        <div class="col-lg-3 col-md-3 col-sm-4 text-right d-none d-lg-block d-md-block d-sm-block">
                            <ul class="top-social-icons">
                                <li><a href="<?= $social[0]->facebook ?>" target="_blank"><i class="fab fa-facebook-f"></i></a></li>
                                <li><a href="<?= $social[0]->twitter ?>" target="_blank"><i class="fab fa-twitter"></i></a></li>
                                <li><a href="<?= $social[0]->instagram ?>" target="_blank"><i class="fab fa-instagram"></i></a></li>
                            </ul>
                        </div>
                    </div>
                    <div class="row top-header">
                        <div class="col-lg-2 col-md-3 col-sm-4 col-6">
                            <div class="mobmenu"><a href="#" data-bs-toggle="offcanvas" data-bs-target="#mobileMenu" aria-controls="mobileMenu"><i class="fal fa-bars fa-2x"></i></a></div>
                            <a href="<?= base_url() ?>"><img src="<?= base_url() ?>uploads/<?= $site_settings[0]->logo ?>" alt="" class="logo"></a>
                        </div>
                        <div class="col-lg-10 col-md-9 col-sm-8 col-6">
                            <nav class="navbar navbar-expand-lg mt-3 menu-hide">
                                <div>
                                    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                                        <span class="navbar-toggler-icon"></span>
                                    </button>
                                    <div class="collapse navbar-collapse" id="navbarSupportedContent">
                                        <ul class="navbar-nav me-auto mb-2 align-items-center">
                                            <li class="nav-item dropdown <?= (isset($_GET['msg']) && $_GET['msg'] == 'national') ? 'active' : '' ?>">
                                                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                                    <img src="<?= base_url() ?>assets/images/menu-icon.svg" alt="" width="18" class="national-icon"> National <i class="fal fa-angle-down"></i>
                                                </a>
                                                <ul class="dropdown-menu" aria-labelledby="navbarDropdown" >
                                                    <?php
                                                    $count = 1;
                                                    foreach ($national as $row) {
                                                        $cities = $row->manage_cities;
                                                        ?>
                                                        <li><a class="dropdown-item" href="#"><?= $row->zone_name ?><i class="fal fa-angle-right"></i></a>
                                                            <ul class="submenu dropdown-menu">
                                                                <?php foreach ($cities as $row) { ?>
                                                                    <li><a href="<?= base_url() ?>tour_packages/<?= $row->slug . "?msg=national" ?>"><?= $row->city_name ?></a></li>
                                                                <?php } ?>
                                                            </ul>
                                                        </li>

                                                    <?php } ?>


                                                </ul>
                                            </li>
                                            <span>
                                                <li class="nav-item dropdown <?= $url1 == $international_loc || $url == 'tour_package_view' ? 'active' : '' ?>">
                                                    <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                                        <img src="<?= base_url() ?>assets/images/menu-icon.svg" alt="" width="17" class="international-icon"> International <i class="fal fa-angle-down"></i>
                                                    </a>
                                                    <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                                                        <?php
                                                        $count = 1;
                                                        foreach ($international as $row) {
                                                            $cities = $row->manage_cities;
                                                            ?>
                                                            <li><a class="dropdown-item" href="#"><?= $row->zone_name ?> <i class="fal fa-angle-right"></i></a>
                                                                <ul class="submenu dropdown-menu">
                                                                    <?php
                                                                    foreach ($cities as $row) {
                                                                        ?>

                                                                        <li><a href="<?= base_url() ?>tour_packages/<?= $row->slug ?>"><?= $row->city_name ?></a></li>
                                                                    <?php } ?>

                                                                </ul>

                                                            </li>
                                                        <?php } ?>
<!--                                                    <li><a class="dropdown-item" href="#">Americas <i class="fal fa-angle-right"></i></a>
<ul class="submenu dropdown-menu">
<li><a href="tour-packages.php">Alaska</a></li>
<li><a href="tour-packages.php">Canada</a></li>
<li><a href="tour-packages.php">Central America</a></li>
<li><a href="tour-packages.php">Mexico</a></li>
<li><a href="tour-packages.php">South America</a></li>
<li><a href="tour-packages.php">Usa</a></li>
</ul>
</li>-->
<!--                                                    <li><a class="dropdown-item" href="#">Asia <i class="fal fa-angle-right"></i></a>
<ul class="submenu dropdown-menu">
<li><a href="tour-packages.php">Cambodia</a></li>
<li><a href="tour-packages.php">China</a></li>
<li><a href="tour-packages.php">Hong Kong</a></li>
<li><a href="tour-packages.php">Indonesia</a></li>
<li><a href="tour-packages.php">Japan</a></li>
<li><a href="tour-packages.php">Korea</a></li>
<li><a href="tour-packages.php">Laos</a></li>
<li><a href="tour-packages.php">Malaysia</a></li>
<li><a href="tour-packages.php">Myanmar</a></li>
<li><a href="tour-packages.php">Philippines</a></li>
<li><a href="tour-packages.php">Singapore</a></li>
<li><a href="tour-packages.php">Taiwan</a></li>
<li><a href="tour-packages.php">Thailand</a></li>
<li><a href="tour-packages.php">Vietnam</a></li>
</ul>
</li>-->
<!--                                                    <li><a class="dropdown-item" href="#">Europe <i class="fal fa-angle-right"></i></a>
<ul class="submenu dropdown-menu">
<li><a href="tour-packages.php">Albania</a></li>
<li><a href="tour-packages.php">Armenia</a></li>
<li><a href="tour-packages.php">Austria</a></li>
<li><a href="tour-packages.php">Azerbaijan</a></li>
<li><a href="tour-packages.php">Belgium</a></li>
<li><a href="tour-packages.php">Bosnia & Herzegovina</a></li>
<li><a href="tour-packages.php">Bulgaria</a></li>
<li><a href="tour-packages.php">Croatia</a></li>
<li><a href="tour-packages.php">Czech Republic</a></li>
<li><a href="tour-packages.php">Denmark</a></li>
<li><a href="tour-packages.php">Estonia</a></li>
<li><a href="tour-packages.php">Finland</a></li>
<li><a href="tour-packages.php">France</a></li>
<li><a href="tour-packages.php">Georgia</a></li>
<li><a href="tour-packages.php">Germany</a></li>
<li><a href="tour-packages.php">Greece</a></li>
<li><a href="tour-packages.php">Greenland</a></li>
<li><a href="tour-packages.php">Hungary</a></li>
<li><a href="tour-packages.php">Iceland</a></li>
<li><a href="tour-packages.php">Ireland</a></li>
<li><a href="tour-packages.php">Italy</a></li>
<li><a href="tour-packages.php">Latvia</a></li>
<li><a href="tour-packages.php">Lithuania</a></li>
<li><a href="tour-packages.php">Macedonia</a></li>
<li><a href="tour-packages.php">Montenegro</a></li>
<li><a href="tour-packages.php">Netherland</a></li>
<li><a href="tour-packages.php">Norway</a></li>
<li><a href="tour-packages.php">Poland</a></li>
<li><a href="tour-packages.php">Portugal</a></li>
<li><a href="tour-packages.php">Romania</a></li>
<li><a href="tour-packages.php">Russia</a></li>
<li><a href="tour-packages.php">Serbia</a></li>
<li><a href="tour-packages.php">Slovakia</a></li>
<li><a href="tour-packages.php">Slovenia</a></li>
<li><a href="tour-packages.php">Spain</a></li>
<li><a href="tour-packages.php">Sweden</a></li>
<li><a href="tour-packages.php">Switzerland</a></li>
<li><a href="tour-packages.php">Turkey</a></li>
<li><a href="tour-packages.php">United Kingdom</a></li>
</ul>
</li>-->
<!--                                                    <li><a class="dropdown-item" href="#">Middle East<i class="fal fa-angle-right"></i></a>
<ul class="submenu dropdown-menu">
<li><a href="tour-packages.php">Egypt</a></li>
<li><a href="tour-packages.php">Israel</a></li>
<li><a href="tour-packages.php">Jordan</a></li>
<li><a href="tour-packages.php">Oman</a></li>
<li><a href="tour-packages.php">Qatar</a></li>
<li><a href="tour-packages.php">Uae</a></li>
</ul>
</li>
<li><a class="dropdown-item" href="#">Pacific <i class="fal fa-angle-right"></i></a>
<ul class="submenu dropdown-menu" style="height: 115px; overflow:hidden;">
<li><a href="tour-packages.php">Australia</a></li>
<li><a href="tour-packages.php">Fiji</a></li>
<li><a href="tour-packages.php">French Polynesia</a></li>
<li><a href="tour-packages.php">New Zealand</a></li>
</ul>
</li>
<li><a class="dropdown-item" href="tour-packages.php">Islands <i class="fal fa-angle-right"></i></a>
<ul class="submenu dropdown-menu">
<li><a href="tour-packages.php">Madagascar</a></li>
<li><a href="tour-packages.php">Maldives</a></li>
<li><a href="tour-packages.php">Mauritius</a></li>
<li><a href="tour-packages.php">Reunion</a></li>
<li><a href="tour-packages.php">Seychelles</a></li>
<li><a href="tour-packages.php">Srilanka</a></li>
</ul>
</li>-->
                                                    </ul>
                                                </li>
                                            </span>
                                            <li class="nav-item dropdown <?= $url == 'back_packing' ? 'active' : '' ?>">
                                                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                                    <img src="<?= base_url() ?>assets/images/menu-icon.svg" alt="" width="18" class="backpack-icon"> Back Packing <i class="fal fa-angle-down"></i>
                                                </a>
                                                <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                                                    <?php
                                                    $count = 1;
                                                    foreach ($back_packs as $row) {
                                                        $countries = $row->backpack_countries;
                                                        ?>
                                                        <li><a class="dropdown-item" href="#"><?= $row->zone_name ?><i class="fal fa-angle-right"></i></a>
                                                            <ul class="submenu dropdown-menu">
                                                                <?php
                                                                foreach ($countries as $item) {
                                                                    ?>
                                                                    <li><a href="<?= base_url() ?>back_packing/<?= $item->slug ?>"><?= $item->country_name ?></a></li>

                                                                <?php } ?>
                                                            </ul>
                                                        </li>

                                                        <?php
                                                    }
                                                    ?>
                                                </ul>
                                            </li>
                                            <li class="nav-item dropdown <?= $url == 'visa' || $url == 'others' ? 'active' : '' ?>">
                                                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                                    <img src="<?= base_url() ?>assets/images/menu-icon.svg" alt="" width="18" class="visa-others-icon"> Visa <i class="fal fa-angle-down"></i>
                                                </a>
                                                <ul class="dropdown-menu" aria-labelledby="navbarDropdow">
                                                    <li><a class="dropdown-item" href="<?= base_url() ?>visa">Visa</a></li>
                                                    <li><a class="dropdown-item" href="<?= base_url() ?>others">Other</a></li>
                                                </ul>
                                            </li>
                                            <li class="nav-item <?= $url == 'flights' ? 'active' : '' ?>"><a class="nav-link" href="<?= base_url() ?>flights"><img src="<?= base_url() ?>assets/images/menu-icon.svg" alt="" width="26" class="flight-icon"> Flights</a></li>
                                            <li class="nav-item dropdown <?= $url == 'photos' || $url == 'videos' ? 'active' : '' ?>">
                                                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                                    <img src="<?= base_url() ?>assets/images/menu-icon.svg" alt="" width="18" class="gallery-icon"> Gallery <i class="fal fa-angle-down"></i>
                                                </a>
                                                <ul class="dropdown-menu" aria-labelledby="navbarDropdow">
                                                    <li><a class="dropdown-item" href="<?= base_url() ?>photos">Photos</a></li>
                                                    <li><a class="dropdown-item" href="<?= base_url() ?>videos">Videos</a></li>
                                                </ul>
                                            </li>
                                            <li class="nav-item <?= $url == 'about' ? 'active' : '' ?>"><a class="nav-link" href="<?= base_url() ?>about">About Us</a></li>
                                            <li><a href="#getinModal" data-bs-toggle="modal" class="btn-getintouch"><i class="fas fa-handshake"></i> Get In Touch</a></li>
                                        </ul>
                                    </div>
                                </div>
                            </nav>
                            <span class="mobget"><a href="#getinModal" data-bs-toggle="modal" class="btn-getintouch"><i class="fas fa-paper-plane"></i> Get In Touch</a></span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="offcanvas offcanvas-end newmobilemenu" tabindex="-1" id="mobileMenu" aria-labelledby="offcanvasRightLabel">
            <div class="offcanvas-header">
                <h5 id="offcanvasRightLabel">Menu</h5>
                <button type="button" class="btn-close text-reset" data-bs-dismiss="offcanvas" aria-label="Close"></button>
            </div>
            <div class="offcanvas-body pt-0">
                <div id="jquery-accordion-menu" class="jquery-accordion-menu">
                    <ul>
                        <li><a href="">National</a>
                            <ul class="submenu" aria-labelledby="navbarDropdown">
                                <?php
                                $count = 1;
                                foreach ($national as $row) {
                                    $cities = $row->manage_cities;
                                    ?>
                                    <li><a href="#"><?= $row->zone_name ?></a>
                                        <ul class="submenu">
                                            <?php
                                            foreach ($cities as $item) {
                                                ?>

                                                <li><a href="tour-packages.php"><?= $item->city_name ?></a></li>
                                            <?php } ?>
                                        </ul>
                                    </li>
                                <?php } ?>

                            </ul>
                        </li>
                        <li><a href="#">International</a>
                            <ul class="submenu">
                                <?php
                                $count = 1;
                                foreach ($international as $row) {
                                    $cities = $row->manage_cities;
                                    ?>
                                    <li><a href="#"><?= $row->zone_name ?> </a>
                                        <ul class="submenu">
                                            <?php
                                            foreach ($cities as $item) {
                                                ?>

                                                <li><a href="tour-packages.php"><?= $item->city_name ?></a></li>
                                            <?php } ?>
                                        </ul>
                                    </li>
                                <?php } ?>

                            </ul>
                        </li>
                        <li>
                            <a href="#">Back Packing</a>
                            <ul class="submenu">
                                <?php
                                $count = 1;
                                foreach ($back_packs as $row) {
                                    $countries = $row->backpack_countries;
                                    ?>
                                    <li><a href="#"><?= $row->zone_name ?></a>
                                        <ul class="submenu">
                                            <?php
                                            foreach ($countries as $item) {
                                                ?>

                                                <li><a href="<?= base_url() ?>back_packing/<?= $item->slug ?>"><?= $item->country_name ?></a></li>
                                            <?php } ?>
                                        </ul>
                                    </li>
                                <?php } ?>



                            </ul>

                        </li>
                        <li><a href="<?= base_url() ?>visa">Visa & Others</a></li>
                        <li><a href="<?= base_url() ?>flights">Flights</a></li>
                        <li><a href="#">Gallery </a>
                            <ul class="submenu">
                                <li><a href="<?= base_url() ?>photos">Photos</a></li>
                                <li><a href="<?= base_url() ?>videos">Videos</a></li>
                            </ul>
                        </li>
                        <li><a href="<?= base_url() ?>about">About Us</a></li>
                    </ul>
                </div>
            </div>
        </div>



