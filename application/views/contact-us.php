<div class="subpagebg" style="background-image: url('<?= base_url() ?>uploads/<?= $header_imgs[0]->contact_image ?>'); background-size: cover; background-repeat: no-repeat;">
    <div class="cust-container">
        <div class="row">
            <div class="col-md-12">
                <h3>Contact Us</h3>
            </div>
        </div>
    </div>
</div>
<div class="breadbg">
    <div class="cust-container">
        <div class="row">
            <div class="col-lg-12 col-md-12">
                <nav aria-label="breadcrumb position-relative">
                    <ul class="breadcrumb mb-0">
                        <li class="breadcrumb-item"><a href="#">Home</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Contact Us</li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<div class="cust-container">
    <div class="pt-3 pb-3 cmscontent">
        <div class="row">
            <div class="col-lg-12">
                <h3 class="text-center"><?= $headings[0]->contactpage_heading ?></h3>
            </div>
        </div>
        <div class="row contactbox text-center py-5">
            <div class="col-lg-5 col-md-6">
                <div class="icon shadow-sm"><i class="fal fa-map-marker-alt fa-2x"></i></div>
                <h3>Write to Us</h3>

                <?= $site_settings[0]->contact_page_address ?>
            </div>
            <div class="col-lg-3 col-md-6">
                <div class="icon shadow-sm"><i class="fal fa-phone fa-2x"></i></div>
                <h3>Call Us</h3>
                <h4>  <?= $site_settings[0]->contact_number ?></h4>
            </div>
            <div class="col-lg-4 col-md-6">
                <div class="icon shadow-sm"><i class="fal fa-envelope-open fa-2x"></i></div>
                <h3>Send an email</h3>
                <h4><a href="mailto: <?= $site_settings[0]->contact_email ?>">  <?= $site_settings[0]->contact_email ?></a></h4>
            </div>
        </div>
        <div class="row contactbox justify-content-center">
            <div class="col-lg-6 col-md-12 align-self-center">
                <img src="<?= base_url() ?>uploads/<?= $form_images[0]->contact_image ?>" alt="" class="img-fluid">
            </div>
            <div class="col-lg-6 col-md-6 align-self-center">
                <div class="row justify-content-center mb-5">
                    <div class="col-lg-12">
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
                        <div class="org-bg p-5">
                            <form action="<?= base_url() ?>contact/contact_form" method="post" id="contact-form">
                                <div class="row page-contact">
                                    <div class="col-lg-12">
                                        <h3 class="text-white m-0 pb-3">Enquiry</h3>
                                    </div>
                                    <div class="col-lg-12 col-md-12">
                                        <div class="input-group mb-3">
                                            <div class="input-group-text"><i class="fal fa-user"></i></div>
                                            <input type="text" class="form-control" name="name" placeholder="Name" required>
                                        </div>
                                    </div>
                                    <div class="col-lg-12 col-md-12">
                                        <div class="input-group mb-3">
                                            <div class="input-group-text"><i class="fal fa-mobile"></i></div>
                                            <input type="text" class="form-control" name="phone" placeholder="Mobile">
                                        </div>
                                    </div>
                                    <div class="col-lg-12 col-md-12">
                                        <div class="input-group mb-3">
                                            <div class="input-group-text"><i class="fal fa-envelope"></i></div>
                                            <input type="email" class="form-control" name="email" placeholder="Email">
                                        </div>
                                    </div>
                                    <div class="col-lg-12 col-md-12">
                                        <div class="input-group mb-3">
                                            <div class="input-group-text"><i class="fal fa-comment"></i></div>
                                            <textarea rows="5" class="form-control" name="message" placeholder="Message"></textarea>
                                        </div>
                                    </div>
                                    <div class="row ml-2 mb-4">
                                        <div class="col-lg-4">
                                            <div style="width: 150px; height: 40px;" id="image_captcha">
                                                <img src="<?= base_url() . 'contact/captcha_get' ?>" id="get_captcha">
                                            </div>
                                        </div>
                                        <div class="col-lg-2 mt-2">
                                            <a class="reload-captcha"><img style="background:#000000;" src="<?= base_url() ?>assets/images/refresh.png" width="25" height="25" /></a>
                                        </div>
                                    </div>

                                    <div class="col-md-12 mb-4">

                                        <span class="text-input"><input type="text" oninput="this.value = this.value.replace(/[^0-9.]/g, '').replace(/(\..*?)\..*/g, '$1');" id="captcha" name="captcha" class="form-control required" placeholder="Enter CAPTCHA" value=""  minlength="5", maxlength="5"></span>

                                    </div>
                                    <div class="input-group mb-3">
                                        <button type="submit" class="btn-get-in-touch">SUBMIT</button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="col-lg-12">
                <div class="mb-2 mt-2 text-center">
                    <div class="d-flex justify-content-center">
                        <h3 class="pt-1">Follow Us On</h3>
                        <div class="consocialicons">
                            <a href="<?= $social[0]->facebook ?>" target="_blank"><i class="fab fa-facebook-f fa-2x"></i></a>
                            <a href="<?= $social[0]->twitter ?>" target="_blank"><i class="fab fa-twitter fa-2x"></i></a>
                            <a href="<?= $social[0]->instagram ?>" target="_blank"><i class="fab fa-instagram fa-2x"></i></a>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>
</div>
