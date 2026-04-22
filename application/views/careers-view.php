<div class="subpagebg" style="background-image: url('<?= base_url() ?>uploads/<?= $header_imgs[0]->careers_image ?>'); background-size: cover; background-repeat: no-repeat;">
    <div class="cust-container">
        <div class="row">
            <div class="col-md-12">
                <h3>Apply Job</h3>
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
                        <li class="breadcrumb-item active" aria-current="page">Careers</li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<div class="cust-container">
    <div class="pt-3 pb-3 cmscontent contactbox">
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
        <form action="<?= base_url() ?>contact/careers_form" method="post" id="careers-form" enctype= multipart/form-data>
            <div class="row justify-content-around bookflight">
                <div class="col-lg-7 col-md-6">
                    <img src="<?= base_url() ?>uploads/<?= $form_images[0]->careers_image ?>" alt="" class="img-fluid">
                </div>
                <div class="col-lg-5 col-md-6 align-self-center">
                    <div class="card p-3">

                        <div class="input-group mb-2">
                            <div class="input-group-text"><i class="fal fa-chair-office"></i></div>
                            <input type="text" class="form-control" value="<?= $job ?>" name="applied_for" placeholder="Applied post for" required>
                        </div>
                        <div class="input-group mb-2">
                            <div class="input-group-text"><i class="fal fa-user"></i></div>
                            <input type="text" class="form-control" name="name" placeholder="Name" required>
                        </div>
                        <div class="input-group mb-2">
                            <div class="input-group-text"><i class="fal fa-envelope"></i></div>
                            <input type="email" class="form-control" name="email" placeholder="Email" required>
                        </div>
                        <div class="input-group mb-2">
                            <div class="input-group-text"><i class="fal fa-mobile"></i></div>
                            <input type="text" class="form-control" name="phone" placeholder="Mobile">
                        </div>
                        <div class="input-group mb-2">
                            <div class="input-group-text"><i class="fal fa-sort-numeric-up-alt"></i></div>
                            <input type="number" class="form-control" name="experience" placeholder="Expereince">
                        </div>
                        <label for="">Upload Resume</label>
                        <div class="input-group mb-2">
                            <input type="file" class="form-control" name="file" placeholder="">
                        </div>
                        <div class="input-group mb-2">
                            <div class="input-group-text"><i class="fal fa-comment"></i></div>
                            <textarea rows="5" class="form-control" name="message" placeholder="Messsage"></textarea>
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
                        <div class="form-group mb-2">
                            <button type="submit" class="btn-get-in-touch w-100">SUBMIT</button>
                        </div>

                    </div>
                </div>

            </div>
        </form>
    </div>
</div>


