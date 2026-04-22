<div>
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
</div>

<div class="subpagebg" style="background-image: url('<?= base_url() ?>uploads/<?= $header_imgs[0]->flights_image ?>'); background-size: cover; background-repeat: no-repeat;">
    <div class="cust-container">
        <div class="row">
            <div class="col-md-12">
                <h3>Flights</h3>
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
                        <li class="breadcrumb-item active" aria-current="page">Flights</li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<div class="cust-container">
    <div class="pt-3 pb-5 cmscontent">
        <div class="row justify-content-around bookflight">
            <div class="col-lg-5 col-md-12 align-self-center">
                <img src="<?= base_url() ?>uploads/<?= $form_images[0]->flights_image ?>" alt="" class="img-fluid">
            </div>

            <div class="col-lg-7 col-md-12 align-self-center">

                <form action="<?= base_url() ?>flights/flights_form" method="post" id="flights-form">
                    <div class="row">

                        <div class="col-lg-12 col-md-12">

                            <h3 class="mb-3">Fare Enquiry Form</h3>
                        </div>

                        <div class="col-lg-12 col-md-12">
                            <div class="input-group mb-3">
                                <div class="input-group-text"><i class="fal fa-user"></i></div>
                                <input type="text" name="name" class="form-control" placeholder="Name" required>
                            </div>
                        </div>
                        <div class="col-lg-6 col-md-6">
                            <div class="input-group mb-3">
                                <div class="input-group-text"><i class="fal fa-plane-departure"></i></div>
                                <input type="text" name="from" class="form-control" placeholder="From" required>
                            </div>
                        </div>
                        <div class="col-lg-6 col-md-6">
                            <div class="input-group mb-3">
                                <div class="input-group-text"><i class="fal fa-plane-arrival"></i></div>
                                <input type="text" name="to" class="form-control" placeholder="To">
                            </div>
                        </div>
                        <div class="col-lg-12 col-md-12">
                            <div class="form-group mb-3">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" id="chk-No" name="show-div" value="oneway">
                                    <label class="form-check-label" for="inlineRadio1">One way </label>
                                </div>
                                <div class="form-check form-check-inline roundtrip">
                                    <input class="form-check-input" type="radio" id="chk-Yes" name="show-div" value="roundtrip">
                                    <label class="form-check-label" for="inlineRadio2">Round Trip</label>
                                </div>
                            </div>
                        </div>

                        <div class="col-lg-6 col-md-6">
                            <div class="input-group mb-3">
                                <div class="input-group-text"><i class="fal fa-calendar-alt"></i></div>
                                <input type="text" name="onward_date" class="form-control datetimepicker" placeholder="Onward Date" autocomplete="off" required>
                            </div>
                        </div>
                        <div class="col-lg-6 col-md-6" id="showDiv" style="display: none">
                            <div class="input-group mb-3">
                                <div class="input-group-text"><i class="fal fa-calendar-alt"></i></div>
                                <input type="text" name="return_date" class="form-control datetimepicker" placeholder="Return Date" autocomplete="off">
                            </div>
                        </div>
                        <div class="col-g-12 col-md-12"></div>
                        <div class="col-lg-4 col-md-4">
                            <div class="form-group mb-3">
                                <label for="">No of Travellers / Pax </label>
                                <input type="number" name="no_of_travellers" class="form-control">
                            </div>
                        </div>
                        <div class="col-lg-4 col-md-4">
                            <div class="form-group mb-3">
                                <label for="">Adult</label>
                                <input type="number" name="adults" class="form-control">
                            </div>
                        </div>
                        <div class="col-lg-4 col-md-4">
                            <div class="form-group mb-3">
                                <label for="">Child</label>
                                <input type="number" name="child" class="form-control">
                            </div>
                        </div>
                        <div class="col-lg-6 col-md-6">
                            <div class="input-group mb-3">
                                <div class="input-group-text"><i class="fal fa-phone"></i></div>
                                <input type="text" name="contact_number" class="form-control" placeholder="Contact Number">
                            </div>
                        </div>
                        <div class="col-lg-6 col-md-6">
                            <div class="input-group mb-3">
                                <div class="input-group-text"><i class="fal fa-envelope"></i></div>
                                <input type="text" name="email" class="form-control" placeholder="Email Address">
                            </div>
                        </div>
                        <div class="col-lg-12 col-md-12">
                            <div class="input-group mb-3">
                                <div class="input-group-text"><i class="fal fa-comment"></i></div>
                                <textarea name="message" class="form-control" rows="5" placeholder="Message"></textarea>
                            </div>
                        </div>
                        <div class="row ml-2 mb-4">
                            <div class="col-lg-3 col-md-3">
                                <div style="width: 150px; height: 40px;" id="image_captcha">
                                    <img src="<?= base_url() . 'flights/captcha_get' ?>" id="get_captcha">
                                </div>
                            </div>


                            <!--                            <div class="col-md-1">
                                                            <a class="reload-captcha"><img style="background:#000000;" src="<?= base_url() ?>assets/images/refresh.png" width="25" height="25" /></a>
                                                        </div>-->
                        </div>
                        <div class="col-md-12 mb-4">

                            <span class="text-input"><input type="text" oninput="this.value = this.value.replace(/[^0-9.]/g, '').replace(/(\..*?)\..*/g, '$1');" id="captcha" name="captcha" class="form-control required" placeholder="Enter CAPTCHA" value=""  minlength="5", maxlength="5"></span>

                        </div>
                        <div class="form-group mb-3">
                            <button type="submit" class="btn-get-in-touch">GET FARE</button>
                        </div>

                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
<div class="modal fade" id="getfareModal" tabindex="-1" role="dialog">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-body">
                <div class="d-block text-end"><button type="button" class="btn-close float-right" data-bs-dismiss="modal" aria-label="Close"></button></div>
                <div class="text-center">
                    <h4><?= $form_images[0]->flights_popup_heading1 ?></h4>
                    <h2><?= $form_images[0]->flights_popup_heading2 ?></h2>
                </div>
                <img src="<?= base_url() ?>uploads/<?= $form_images[0]->flights_popup_img ?>" alt="" class="img-fluid">
            </div>
        </div>
    </div>
</div>
