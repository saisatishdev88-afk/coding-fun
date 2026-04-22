<div class="subpagebg" style="background-image: url('<?= base_url() ?>uploads/<?= $visa_view->background_img ?>'); background-size: cover; background-repeat: no-repeat;">
    <div class="cust-container">
        <div class="row">
            <div class="col-md-12">
                <h3>Visa-<?= ucwords($country) ?></h3>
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
                        <li class="breadcrumb-item"><a href="#">Visa</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Visa</li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<div class="cust-container">
    <div class="pt-3 pb-5 cmscontent">
        <div class="main--content">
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
            <form action="<?= base_url() ?>contact/visa_form" method="post" id="visa-enquiry">
                <div class="row pb-5">
                    <div class="col-lg-8 order-lg-0 order-1">
                        <div class="d-flex">
                            <img src="<?= base_url() ?>uploads/<?= $visa_view->country_flag ?>" alt="" class="visa-flag img-thumbnail">
                            <h4 class="ms-2 align-self-center"><?= $visa_view->country_name ?></h4>
                        </div>
                        <hr>
                        <h6>Type of Visa</h6>
                        <?php if (!empty($visa_view->tourist_visa_requirements)) { ?>
                            <h3>Tourist Visa</h3>
                            <p><strong>Visa Requirements:</strong></p>
                            <?= $visa_view->tourist_visa_requirements ?>
                        <?php } ?>
                        <?php if (!empty($visa_view->tourist_visa_fee)) { ?>

                            <p><strong>Visa Fee:</strong></p>
                            <p><i class="fal fa-rupee-sign"></i> <?= $visa_view->tourist_visa_fee ?> (Subject to change based on embassy)</p>
                        <?php } ?>
                        <?php if (!empty($visa_view->business_visa_requirements)) { ?>

                            <h3>Business Visa</h3>
                            <p><strong>Visa Requirements:</strong></p>
                            <?= $visa_view->business_visa_requirements ?>

                        <?php } ?>
                        <?php if (!empty($visa_view->business_visa_fee)) { ?>

                            <p><strong>Visa Fee:</strong></p>
                            <p><i class="fal fa-rupee-sign"></i> <?= $visa_view->business_visa_fee ?> (Subject to change based on embassy)</p>
                        <?php } ?>
                    </div>
                    <div class="col-lg-4 fixcontent order-lg-1 order-0">
                        <div class="theiaStickySidebar">
                            <div class="card">
                                <div class="card-header"><h4>Visa Enquiry</h4></div>
                                <div class="card-body visa-form">
                                    <div class="form-group mb-2">
                                        <input type="text" class="form-control" name="name" placeholder="Name">
                                    </div>
                                    <div class="form-group mb-2">
                                        <input type="text" name="travel_date" class="form-control datetimepicker" autocomplete="off" placeholder="Travel Date">
                                    </div>
                                    <div class="form-group mb-2">
                                        <input type="text" name="country" class="form-control" placeholder="Country Travelling To">
                                    </div>
                                    <div class="form-group mb-2">
                                        <select   class="form-select" name="visa_type">
                                            <option value="">Type Of Visa</option>
                                            <option value="Tourist">Tourist</option>
                                            <option value="Business">Business</option>
                                        </select>
                                    </div>
                                    <div class="form-group mb-2">
                                        <label for="">No of Pax-</label>
                                        <input type="number" class="form-control" name="no_of_adults" placeholder="No of adults">
                                    </div>
                                    <div class="form-group mb-2">
                                        <input type="number" class="form-control" name="no_of_children" placeholder="No of Children">
                                    </div>
                                    <div class="form-group mb-2">
                                        <input type="number" class="form-control" name="no_of_infants" placeholder="No of Infants(0 – 2 Years)">
                                    </div>
                                    <div class="form-group mb-2">
                                        <input type="text" class="form-control" name="residence" placeholder="Residence Location">
                                    </div>
                                    <div class="form-group mb-2">
                                        <input type="text" class="form-control" name="phone" placeholder="Contact Number">
                                    </div>
                                    <div class="form-group mb-2">
                                        <input type="email" class="form-control" name="email" placeholder="Email Id">
                                    </div>
                                    <div class="row ml-2 mb-4">
                                        <div class="col-md-4">
                                            <div style="width: 150px; height: 40px;" id="image_captcha">
                                                <img src="<?= base_url() . 'contact/captcha_get' ?>" id="get_captcha">
                                            </div>
                                        </div>
                                        <!--                                        <div class="col-md-2 mt-2">
                                                                                    <a class="reload-captcha"><img style="background:#000000;" src="<?= base_url() ?>assets/images/refresh.png" width="25" height="25" /></a>
                                                                                </div>-->
                                    </div>

                                    <div class="col-md-12 mb-4">

                                        <span class="text-input"><input type="text" oninput="this.value = this.value.replace(/[^0-9.]/g, '').replace(/(\..*?)\..*/g, '$1');" id="captcha" name="captcha" class="form-control required" placeholder="Enter CAPTCHA" value=""  minlength="5", maxlength="5"></span>

                                    </div>
                                    <div class="form-group mb-2">
                                        <button type="submit" class="btn-get-in-touch">SUBMIT</button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="visaenqkModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-body">
                <div class="d-block text-end"><button type="button" class="btn-close float-right" data-bs-dismiss="modal" aria-label="Close"></button></div>
                <div class="text-center d-block"> <img src="<?= base_url() ?>uploads/<?= $form_images[0]->visa_popup_img ?>" alt="" class="img-fluid"></div>
                <div class="text-center">
                    <h3><?= $form_images[0]->visa_popup_heading1 ?></h3>
                </div>
            </div>
        </div>
    </div>
</div>
