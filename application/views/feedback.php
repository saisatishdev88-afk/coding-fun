<div class="subpagebg" style="background-image: url('<?= base_url() ?>uploads/<?= $header_imgs[0]->feedback_image ?>'); background-size: cover; background-repeat: no-repeat;">
    <div class="cust-container">
        <div class="row">
            <div class="col-md-12">
                <h3>Feedback</h3>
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
                        <li class="breadcrumb-item active" aria-current="page">Feedback</li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<div class="cust-container">
    <div class="pt-3 pb-3 cmscontent contactbox">
        <div class="row">
            <div class="col-lg-12">
                <h3 class="mb-4 text-center">Share Your Valuable Thoughts/ <br> Memories With Us</h3>
            </div>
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
        <form action="<?= base_url() ?>feedback/feedback_form" method="post" id="feedback-form">
            <div class="row justify-content-around bookflight">
                <div class="col-lg-7 col-md-6">
                    <img src="<?= base_url() ?>uploads/<?= $form_images[0]->feedback_image ?>" alt="" class="img-fluid">
                </div>

                <div class="col-lg-5 col-md-6 align-self-center">

                    <div class="card p-3">

                        <div class="input-group mb-2">
                            <div class="input-group-text"><i class="fal fa-user"></i></div>
                            <input type="text" class="form-control" name="name" placeholder="Name" required>
                        </div>
                        <div class="input-group mb-2">
                            <div class="input-group-text"><i class="fal fa-map-marker-alt"></i></div>
                            <input type="text" class="form-control" name="destination" placeholder="Travelled Destination" required>
                        </div>
                        <div class="input-group mb-2">
                            <div class="input-group-text"><i class="fal fa-calendar-alt"></i></div>
                            <input type="date" class="form-control" name="travel_date" placeholder="Date of Travel">
                        </div>
                        <div class="input-group mb-2">
                            <div class="input-group-text"><i class="fal fa-comment"></i></div>
                            <textarea rows="5" class="form-control" name="review" placeholder="Feedback/ Reviews"></textarea>
                        </div>
                        <div class="form-group mb-2">
                            <button type="submit" class="btn-get-in-touch w-100" >SUBMIT</button>
                        </div>

                    </div>
                </div>

            </div>
        </form>
    </div>
</div>

<div class="modal fade" id="feedbackModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-body">
                <div class="d-block text-end"><button type="button" class="btn-close float-right" data-bs-dismiss="modal" aria-label="Close"></button></div>
                <div class="text-center d-block"> <img src="<?= base_url() ?>uploads/<?= $form_images[0]->feedback_popup_img ?>" alt="" class="img-fluid"></div>
                <div class="text-center">
                    <h2><?= $form_images[0]->feedback_heading1 ?></h2>
                    <h4><?= $form_images[0]->feedback_heading2 ?></h4>
                </div>
            </div>
        </div>
    </div>
</div>
