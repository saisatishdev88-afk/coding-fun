<div class="subpagebg" style="background-image: url('<?= base_url() ?>uploads/<?= $tour_package_view->banner_view_image ?>'); background-size: cover; background-repeat: no-repeat; background-position:center center">
    <div class="cust-container">
        <div class="row">
            <div class="col-md-12">
                <h3><?= $tour_package_view->title ?></h3>
            </div>
        </div>
    </div>
</div>
<div class="breadbg bg-white mb-0">
    <div class="cust-container">
        <div class="row">
            <div class="col-lg-12 col-md-12">
                <nav aria-label="breadcrumb position-relative">
                    <ul class="breadcrumb mb-0">
                        <li class="breadcrumb-item"><a href="#"><?= $type ?></a></li>
                        <li class="breadcrumb-item"><a href="#"><?= $tour_package_view->type ?></a></li>
                        <li class="breadcrumb-item active" aria-current="page"><?= $place ?></li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<div class="bg-grey">
    <div class="cust-container">
        <div class="main--content">
            <div class="row pt-3 pb-5">
                <div class="col-lg-9 pkg-view order-lg-0 order-1">

                    <div class="pkg-widget">
                        <div class="row justify-content-between">
                            <div class="col-lg-4 col-md-5 col-sm-6"><div class="addthis_inline_share_toolbox mb-3 text-start"></div></div>
                            <div class="col-lg-3 col-md-5 col-sm-6 text-lg-end text-md-end text-sm-end text-left mb-2"><a href="<?= base_url() ?>uploads/<?= $tour_package_view->file ?>" download class="btn-get-in-touch" style="top:0"><i class="fal fa-file-pdf"></i> Download PDF</a></div>
                        </div>
                        <!-- Nav tabs -->
                        <ul class="nav nav-tabs" id="myTab" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link active" id="overview-tab" data-bs-toggle="tab" data-bs-target="#overview" type="button" role="tab" aria-controls="overview" aria-selected="true">Overview</button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="highlights-tab" data-bs-toggle="tab" data-bs-target="#highlights" type="button" role="tab" aria-controls="highlights" aria-selected="false">Highlights</button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="inclexcl-tab" data-bs-toggle="tab" data-bs-target="#inclexcl" type="button" role="tab" aria-controls="inclexcl" aria-selected="false">Inclusions / Exclusions</button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="important-tab" data-bs-toggle="tab" data-bs-target="#important" type="button" role="tab" aria-controls="important" aria-selected="false">Important Points</button>
                            </li>
                        </ul>

                        <!-- Tab panes -->
                        <div class="tab-content">
                            <div class="tab-pane active" id="overview" role="tabpanel" aria-labelledby="overview-tab">
                                <h3>Overview</h3>
                                <?= $tour_package_view->overview ?>
                            </div>
                            <div class="tab-pane" id="highlights" role="tabpanel" aria-labelledby="highlights-tab">
                                <h3>Highlights</h3>
                                <?= $tour_package_view->highlights ?>
                            </div>
                            <div class="tab-pane" id="inclexcl" role="tabpanel" aria-labelledby="inclexcl-tab">
                                <h3><i class="fal fa-check-circle text-success"></i> Inclusions</h3>
                                <?= $tour_package_view->inclusions ?>
                                <h3><i class="fal fa-times-circle text-danger"></i> Exclusions</h3>
                                <?= $tour_package_view->exclusions ?>
                            </div>
                            <div class="tab-pane" id="important" role="tabpanel" aria-labelledby="important-tab">
                                <h3>Important Points</h3>
                                <?= $tour_package_view->imp_points ?>
                            </div>
                        </div>

                    </div>
                    <div class="pkg-widget explday">
                        <h4>Tour program</h4>
                        <?php
                        $i = 0;
                        foreach ($tour_programs as $row) {
                            $i++;
                            ?>
                            <div class="day-box">
                                <span>DAY</span>
                                <div class="day"><?= $i ?></div>
                                <h5><?= $row->title ?></h5>
                                <p><?= $row->description ?></p>
                            </div>
                        <?php } ?>

                    </div>
                    <div class="pkg-widget">
                        <div class="tourthmbpkgview">
                            <div class="swiper pkgthSwiper2">
                                <div class="swiper-wrapper">
                                    <?php foreach ($tour_images as $row) { ?>
                                        <div class="swiper-slide">
                                            <img src="<?= base_url() ?>uploads/<?= $row->tour_image ?>" />
                                        </div>
                                    <?php } ?>
                                </div>
                                <div class="swiper-button-next"></div>
                                <div class="swiper-button-prev"></div>
                            </div>
                            <div thumbsSlider="" class="swiper pkgthSwiper">
                                <div class="swiper-wrapper">
                                    <?php foreach ($tour_images as $row) { ?>
                                        <div class="swiper-slide">
                                            <img src="<?= base_url() ?>uploads/<?= $row->tour_image ?>" />
                                        </div>
                                    <?php } ?>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
                <div class="col-lg-3 fixcontent order-lg-1 order-0">
                    <div class="theiaStickySidebar">
                        <div class="pkg-widget sidepkgenquriy text-center">
                            <img src="<?= base_url() ?>assets/images/day-and-night.png" alt="" class="mx-auto d-block" height="100">
                            <h3 class=""><?= $tour_package_view->title ?></h3>
                            <h4><?= $tour_package_view->slot ?></h4>
                            <p class="pb-0 mb-0"><strong>Starting From </strong></p>
                            <h5><i class="fal fa-rupee-sign"></i> <?= $tour_package_view->price ?></h5>
                            <div class="pkg-grey">
                                <h5>Call us on our <br>24/7 support</h5>
                                <h3><?= $site_settings[0]->contact_number ?></h3>
                            </div>
                            <div class="pkg-grey text-center">
                                <i class="fal fa-envelope-open fa-2x"></i>
                                <a href="mailto:<?= $site_settings[0]->contact_email ?>"><?= $site_settings[0]->contact_email ?></a>
                            </div>
                            <p>Our travel adviser will <br>help you plan better</p>
                        </div>
                        <a href="#tourenquiryModal" data-bs-toggle="modal" class="pkg-enquiry-btn">ENQUIRY NOW</a>


                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-lg-12">
                    <div class="pkg-widget"><a href="#"><img src="<?= base_url() ?>assets/images/tourviewadd.jpg" alt="" class="img-fluid"></a></div>
                </div>
            </div>
        </div>

    </div>
</div>

<!-- Modal -->
<div class="modal fade" id="tourenquiryModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="exampleModalLabel">Enquiry</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <?php
            if (!empty($this->session->flashdata('success'))) {
//                        echo "<div class='alert alert-success alert-dismissible'><a href='#' class='close' data-dismiss='alert' aria-label='close'>&times;</a>" . $this->session->flashdata('success') . "</div>";
                echo "<script>"
                . "swal({"
                . "title:'" . $this->session->flashdata('success') . "',"
                . "icon:'success'"
                . "});"
                . "</script>";
            }
            ?>
            <?php
            if (!empty($this->session->flashdata('captcha_err'))) {
//                        echo "<div class='alert alert-danger alert-dismissible'><a href='#' class='close' data-dismiss='alert' aria-label='close'>&times;</a>" . $this->session->flashdata('captcha_err') . "</div>";
                echo "<script>"
                . "swal({"
                . "title:'" . $this->session->flashdata('captcha_err') . "',"
                . "icon:'info'"
                . "});"
                . "</script>";
            }
            ?>
            <?php
            if (!empty($this->session->flashdata('error'))) {
//                        echo "<div class='alert alert-danger alert-dismissible'><a href='#' class='close' data-dismiss='alert' aria-label='close'>&times;</a>" . $this->session->flashdata('error') . "</div>";
                echo "<script>"
                . "swal({"
                . "title:'" . $this->session->flashdata('error') . "',"
                . "icon:'info'"
                . "});"
                . "</script>";
            }
            ?>
            <form action="<?= base_url() ?>contact/tour_packages_enquiry" method="post" id="tours-form">
                <div class="modal-body">
                    <div class="input-group mb-2">
                        <span class="input-group-text"><i class="fal fa-user"></i></span>
                        <input type="text" class="form-control" name="fullname" placeholder="Full Name" aria-label="fullname" aria-describedby="basic-addon1">
                    </div>
                    <div class="input-group mb-2">
                        <span class="input-group-text"><i class="fal fa-map-marker-alt"></i></span>
                        <input type="text" class="form-control" name="current_city" placeholder="Current City" aria-label="city" aria-describedby="basic-addon1">
                    </div>
                    <div class="input-group mb-2">
                        <span class="input-group-text"><i class="fal fa-users"></i></span>
                        <input type="number" class="form-control" name="no_of_adults" placeholder="No of Adults" aria-label="adults" aria-describedby="basic-addon1" min="1" max="3">
                    </div>
                    <div class="input-group mb-2">
                        <span class="input-group-text"><i class="fal fa-envelope"></i></span>
                        <input type="email" class="form-control" name="email" placeholder="Email ID" aria-label="emailid" aria-describedby="basic-addon1">
                    </div>
                    <div class="input-group mb-2">
                        <span class="input-group-text"><i class="fal fa-mobile"></i></span>
                        <input type="tel" class="form-control" name="phone" placeholder="(+91) Mobile No." aria-label="mobile" aria-describedby="basic-addon1">
                    </div>
                    <div class="input-group mb-2">
                        <span class="input-group-text"><i class="fal fa-calendar-alt"></i></span>
                        <input type="text" class="form-control datetimepicker" name="date_of_travel" placeholder="Date of Travel" aria-label="dateoftravel" aria-describedby="basic-addon1" autocomplete="off">
                    </div>
                    <div class="input-group mb-2">
                        <span class="input-group-text"><i class="fal fa-comment"></i></span>
                        <textarea rows="5" class="form-control" name="message" placeholder="Give us More details to Assist your better"></textarea>
                    </div>
                    <div class="input-group mb-2">
                        <button class="btn btn-success btn-block w-100" type="submit">GET QUOTE NOW</button>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>
