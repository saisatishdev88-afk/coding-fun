<?php
// $ip = $this->input->ip_address();
// $this->db->where('ip_address', $ip);
// $existed = $this->db->get('check_ip')->row()->ip_address;
//$date1 = date('d-m-Y:H:m:s', $this->db->get('check_ip')->row()->date);
//$date2 = date("d-m-Y:H:m:s");

/*if ($existed == $ip) {

} else {
    include 'includes/preloader.php';
    $data = array();
    $data['ip_address'] = $this->input->ip_address();
    $data['date'] = time();
    $ip = $this->input->ip_address();
    $this->db->where('ip_address', $ip);
    $existed = $this->db->get('check_ip')->row()->ip_address;
    if (!$existed) {

        $this->db->set($data);
        $this->db->insert('check_ip');
    }
    ?>
    <?php
} */
?>
<div class="swiper mainSlider">
    <div class="swiper-wrapper">
        <?php
        $i = 0;
        foreach ($sliders as $row) {
            $i++;
            ?>
            <div class="swiper-slide">
                <div class="image-slide-1">
                    <?php if (!empty($row->image2)) { ?>
                        <img src="<?= base_url() ?>uploads/<?= $row->image2 ?>" class="img-fluid">
                        <?php
                    }
                    if (!empty($row->heading)) {
                        ?>
                        <div class="image-text-slide-1">
                            <div class="slide-text-cap">"<?= $row->heading ?><span><?= $row->sub_heading ?>"</span></div>
                        </div>
                    <?php } ?>
                </div>
                <img src="<?= base_url() ?>uploads/<?= $row->image1 ?>" alt="">
            </div>
        <?php }
        ?>

    </div>
    <div class="swiper-pagination"></div>
</div>
<section class="upcoming-box">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-12">
                <div class="mstcontent padd-bottom" style="z-index: 99999;">
                    <p><?= $headings[0]->upcoming_trips_heading1 ?></p>
                    <h4><?= $headings[0]->upcoming_trips_heading2 ?></h4>
                </div>
                <div class="upcomming-card-slider upcomming-card-slider-3 tp-common-slider-style tps-arrow-left-right">
                    <?php foreach ($upcoming_trips as $row) { ?>
                        <div class="single-upconing-card">
                            <div class="shadow"
                                style="background-image: url(<?= base_url() ?>uploads/<?= $row->upcoming_tour_image ?>); background-position:center center">
                                <img style="width:100%;height:400px;object-fit: contain;"
                                    src="<?= base_url() ?>uploads/<?= $row->upcoming_tour_image ?>" alt="img">
                            </div>
                            <div class="content text-center">
                                <h3 class="title"><a
                                        href="<?= base_url() ?>tour_package_view/<?= $row->slug ?>"><?= $row->title ?></a>
                                </h3>
                                <p><?= $row->slot ?></p>
                                <a class="btn btn-violate"
                                    href="<?= base_url() ?>tour_package_view/<?= $row->slug ?>">Explore</a>
                            </div>
                            <div class="details text-center">
                                <h3 class="title"><a
                                        href="<?= base_url() ?>tour_package_view/<?= $row->slug ?>"><?= $row->title ?></a>
                                </h3>
                            </div>
                        </div>
                    <?php } ?>
                    <!--                    <div class="single-upconing-card">
                                            <div class="shadow" style="background-image: url(images/tour-2.jpg);">
                                                <img src="images/tour-2.jpg" alt="img">
                                            </div>
                                            <div class="content text-center">
                                                <h3 class="title"><a href="tour-package-view.php">Russia</a></h3>
                                                <p>3 Days / 4 Nights</p>
                                                <a class="btn btn-violate" href="tour-package-view.php">Explore</a>
                                            </div>
                                            <div class="details text-center">
                                                <h3 class="title"><a href="tour-package-view.php">Russia </a></h3>
                                            </div>
                                        </div>-->
                    <!--                    <div class="single-upconing-card">
                                            <div class="shadow" style="background-image: url(images/tour-3.jpg);">
                                                <img src="images/tour-3.jpg" alt="img">
                                            </div>
                                            <div class="content text-center">
                                                <h3 class="title"><a href="tour-package-view.php">Turkey</a></h3>
                                                <p>3 Days / 4 Nights</p>
                                                <a class="btn btn-violate" href="tour-package-view.php">Explore</a>
                                            </div>
                                            <div class="details text-center">
                                                <h3 class="title"><a href="tour-package-view.php">Turkey </a></h3>
                                            </div>
                                        </div>
                                        <div class="single-upconing-card">
                                            <div class="shadow" style="background-image: url(images/tour-4.jpg);">
                                                <img src="images/tour-4.jpg" alt="img">
                                            </div>
                                            <div class="content text-center">
                                                <h3 class="title"><a href="tour-package-view.php">Maldives</a></h3>
                                                <p>3 Days / 4 Nights</p>
                                                <a class="btn btn-violate" href="tour-package-view.php">Explore</a>
                                            </div>
                                            <div class="details text-center">
                                                <h3 class="title"><a href="tour-package-view.php">Maldives </a></h3>
                                            </div>
                                        </div>-->
                    <!--                    <div class="single-upconing-card">
                                            <div class="shadow" style="background-image: url(images/tour-5.jpg);">
                                                <img src="images/tour-5.jpg" alt="img">
                                            </div>
                                            <div class="content text-center">
                                                <h3 class="title"><a href="tour-package-view.php">Egypt</a></h3>
                                                <p>3 Days / 4 Nights</p>
                                                <a class="btn btn-violate" href="tour-package-view.php">Explore</a>
                                            </div>
                                            <div class="details text-center">
                                                <h3 class="title"><a href="tour-package-view.php">Egypt </a></h3>
                                            </div>
                                        </div>-->
                    <!--                    <div class="single-upconing-card">
                                            <div class="shadow" style="background-image: url(images/tour-6.jpg);">
                                                <img src="images/tour-6.jpg" alt="img">
                                            </div>
                                            <div class="content text-center">
                                                <h3 class="title"><a href="tour-package-view.php">Love at Island </a></h3>
                                                <p>3 Days / 4 Nights</p>
                                                <a class="btn btn-violate" href="tour-package-view.php">Explore</a>
                                            </div>
                                            <div class="details text-center">
                                                <h3 class="title"><a href="tour-package-view.php">Love at Island </a></h3>
                                            </div>
                                        </div>-->
                </div>
            </div>
        </div>
    </div>
</section>
<section class="whyusblock">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-11">
                <div class="row">
                    <div class="col-lg-3 align-self-center">
                        <h3>Why Us?</h3>
                    </div>
                    <div class="col-lg-9 align-self-center">
                        <div class="row">
                            <?php foreach ($why_us as $row) { ?>
                                <div class="col-lg-3 col-md-6 col-sm-6 col-6 text-center">
                                    <img src="<?= base_url() ?>uploads/<?= $row->image ?>" alt="">
                                    <h4><?= $row->title ?></h4>
                                </div>
                            <?php } ?>

                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<section class="pickyourtrail height-auto pick-trail-new">
    <div class="container">
        <div class="row">
            <div class="col-lg-12">
                <div class="mstcontent">
                    <p><?= $headings[0]->pick_your_trial_heading1 ?></p>
                    <h4><?= $headings[0]->pick_your_trial_heading2 ?></h4>
                </div>
            </div>
        </div>
        <div class="row justify-content-center">
            <div class="col-lg-12">
                <div class="swiper mySwiper">
                    <div class="swiper-wrapper">

                        <?php
                        foreach ($package_categories as $row) {
                            ?>

                            <div class="swiper-slide">
                                <div class="single-upconing-card">
                                    <div class="shadow"
                                        style="background-image: url(<?= base_url() ?>uploads/<?= $row->package_image ?>); background-position:center center">
                                        <img style="width:100%;height:330px;object-fit: contain;"
                                            src="<?= base_url() ?>uploads/<?= $row->package_image ?>" alt="img">
                                    </div>
                                    <h2><?= $row->package_name ?></h2>
                                    <div class="content text-center">
                                        <h3 class="title"><a
                                                href="<?= base_url() ?>pick_your_trial/<?= $row->slug ?>"><?= $row->package_name ?></a>
                                        </h3>
                                        <a class="btn btn-violate"
                                            href="<?= base_url() ?>pick_your_trial/<?= $row->slug ?>">Explore</a>
                                    </div>
                                </div>
                            </div>
                        <?php } ?>


                    </div>
                    <div class="swiper-button-next"></div>
                    <div class="swiper-button-prev"></div>
                </div>
            </div>
        </div>
    </div>

</section>
<section class="mb-4">
    <div class="row">
        <div class="col-lg-8 col-md-8 col-sm-8 thybg">
            <img src="<?= base_url() ?>uploads/<?= $most_popular[0]->image ?>" alt="" class="img-fluid">
        </div>
        <div class="col-lg-3 col-md-4 col-sm-4 align-self-center">
            <div class="thicontent lft-180">
                <img src="<?= base_url() ?>assets/images/sticky-logo.svg" alt="" width="120">
                <div class="org-thibox">
                    <p><?= $most_popular[0]->heading ?></p>
                    <h3><?= $most_popular[0]->title ?></h3>
                </div>
                <a href="<?= base_url() ?>tour_packages/<?= $most_popular[0]->slug ?>" class="explink">EXPLORE</a>
            </div>
        </div>
    </div>
</section>
<section class="pickyourtrail height-auto">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-11">
                <div class="row">
                    <div class="col-lg-6">
                        <div class="mstcontent" style="z-index: 999;">
                            <p><?= $headings[0]->national_holiday_heading1 ?></p>
                            <h4><?= $headings[0]->national_holiday_heading2 ?></h4>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="row justify-content-center">
            <div class="col-lg-11 bestindia">
                <div class="row">

                    <div class="swiper bestSwiper national-holiday-hght">
                        <div class="swiper-wrapper">
                            <?php foreach ($national_holidays as $row) { ?>
                                <div class="swiper-slide">
                                    <div class="flip-card">
                                        <div class="flip-card-inner">
                                            <div class="flip-card-front">
                                                <img src="<?= base_url() ?>uploads/<?= $row->image ?>" alt="Avatar"
                                                    style="width:100%;object-fit: contain;">
                                            </div>
                                            <div class="flip-card-back">
                                                <div class="flip-card-back-inner">
                                                    <h3 class="title"><a
                                                            href="<?= base_url() ?>national_holidays/<?= $row->slug ?>"><?= $row->title ?></a>
                                                    </h3>
                                                    <?= $row->description ?>
                                                    <a class="explore-btn-new"
                                                        href="<?= base_url() ?>national_holidays/<?= $row->slug ?>">Explore</a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            <?php } ?>


                        </div>
                        <div class="swiper-button-next"></div>
                        <div class="swiper-button-prev"></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<section class="mb-1">
    <div class="row justify-content-end">
        <div class="col-lg-3 col-md-3 col-sm-3 align-self-center order-lg-0 order-md-0 order-sm-0 order-1">
            <div class="thicontent rght-180">
                <img src="<?= base_url() ?>assets/images/sticky-logo.svg" alt="" width="120">
                <div class="org-thibox">
                    <h4><?= $flights_content[0]->heading ?></h4>
                </div>
                <a href="<?= base_url() ?>flights" class="explink">CLICK HERE</a>
            </div>
        </div>
        <div class="col-lg-8 col-md-8 col-sm-8 flighthbg order-lg-1 order-md-1 order-sm-1 order-0">
            <img src="<?= base_url() ?>uploads/<?= $flights_content[0]->image ?>" alt="" class="img-fluid">
        </div>
    </div>
</section>
<section class="mt-5 clienttestimonial">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-11">
                <div class="row">
                    <div class="col-lg-8">
                        <div class="mstcontent">
                            <p><?= $headings[0]->clients_heading1 ?></p>
                            <h4><?= $headings[0]->clients_heading2 ?></h4>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="row justify-content-center">
            <div class="col-lg-11">
                <div class="swiper clienttesti">
                    <div class="swiper-wrapper">
                        <?php foreach ($testimonials as $row) { ?>
                            <div class="swiper-slide">
                                <div class="client-block">
                                    <?= $row->description ?>
                                </div>
                                <div class="client-data">
                                    <img src="<?= base_url() ?>uploads/<?= $row->image ?>" alt="">
                                    <h6><?= $row->name ?></h6>
                                    <small><?= date('M', $row->created_at) ?>     <?= date('d', $row->created_at) ?>,
                                        <?= date('Y', $row->created_at) ?></small>
                                </div>
                            </div>

                        <?php } ?>
                    </div>
                    <div class="swiper-button-next"></div>
                    <div class="swiper-button-prev"></div>
                </div>
            </div>
        </div>
    </div>
</section>
<section class="blog">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-11">
                <p><?= $headings[0]->travels_heading1 ?></p>
                <h4><?= $headings[0]->travels_heading2 ?></h4>
            </div>
        </div>
        <div class="row justify-content-center">
            <div class="col-lg-11 blog-articles">
                <div class="row">
                    <?php foreach ($blog as $row) { ?>
                        <div class="col-lg-6 col-md-6">
                            <a href="<?= base_url() ?>blog_view/<?= $row->slug ?>"><img
                                    src="<?= base_url() ?>uploads/<?= $row->blog_image ?>" alt="" class="img-fluid"></a>
                            <h4><a href="<?= base_url() ?>blog_view/<?= $row->slug ?>"><?= $row->blog_title ?></a></h4>
                            <p><?= $row->posted_date ?></p>
                        </div>
                    <?php } ?>
                </div>
                <div class="row justify-content-center">
                    <div class="col-lg-3 text-center">
                        <a href="<?= base_url() ?>blog" class="btn-viewarticles">View all Articles</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>