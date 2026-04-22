<style>
    .alert-message {
        background: red;
        color: white;
    }

    .success-message {
        background: green;
        color:white;
    }
</style>
<footer>
    <div class="container pt-1">
        <div class="row justify-content-center">
            <div class="col-lg-11">
                <div class="row">
                    <div class="col-lg-2">
                        <img src="<?= base_url() ?>assets/images/logo.svg" alt="" width="120">
                    </div>
                    <div class="col-lg-10 continfo">
                        <div class="row">
                            <div class="col-lg-4 col-md-4">
                                <h4>Head Office</h4>
                                <?= $site_settings[0]->head_office ?>
                            </div>
                            <div class="col-lg-4 col-md-4">
                                <h4>Corporate Office</h4>
                                <?= $site_settings[0]->corporate_office ?>
                            </div>

                            <div class="col-lg-4 col-md-4 align-self-center">
                                <div class="text-end">
                                    <a href="tel:<?= $site_settings[0]->contact_number ?>"><i class="fal fa-phone"></i> <?= $site_settings[0]->contact_number ?></a><br>
                                    <a href="mailto:<?= $site_settings[0]->contact_email ?>"><i class="fal fa-envelope"></i> <?= $site_settings[0]->contact_email ?></a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row justify-content-center">
                <div class="col-lg-11">
                    <ul class="bracnches">
                        <li><strong>Our Branches : </strong></li>
                        <?php foreach ($branches as $row) { ?>
                            <li><a href="<?= base_url() ?>about#branches"><?= $row->branch_name ?></a></li>
                        <?php } ?>
                    </ul>
                </div>
            </div>
        </div>
        <div class="row justify-content-center mb-3">
            <div class="col-lg-11">
                <ul>
                    <li><a href="<?= base_url() ?>privacy_policy">Privacy Policy</a></li>
                    <li><a href="<?= base_url() ?>terms_conditions">Terms and Conditions</a></li>
                    <li><a href="<?= base_url() ?>careers">Careers</a></li>
                    <li><a href="<?= base_url() ?>feedback">Feedback</a></li>
                    <li><a href="<?= base_url() ?>blog">Blog</a></li>
                    <li><a href="<?= base_url() ?>contact">Contact Us</a></li>
                </ul>
            </div>
        </div>
    </div>
    <div class="copyright">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-11">
                    <div class="row justify-content-between">
                        <div class="col-lg-4 col-md-6">
                            <p>Copyrights © <a href="#">Dott Holidays</a>. All Rights Reserved.</p>
                        </div>
                        <div class="col-lg-4 col-md-6">
                            <p class="text-end">Designed & Developed by <a href="https://thecolourmoon.com/" target="_blank">Colourmoon</a></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</footer>

<div class="modal fade" id="getinModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="exampleModalLabel">Get In Touch</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" style="color: #fff;"></button>
            </div>
            <div class="modal-body">
                <form>
                    <div class="row">
                        <div class="col-lg-6">
                            <img src="<?= base_url() ?>assets/images/getinpop.jpg" alt="" class="img-fluid rounded-circle">
                        </div>

                        <div class="col-lg-6">
                            <span id="error" style="font-size:18px;color:green"></span>
                            <span id="success" style="font-size:18px;color:green"></span>
                            <div class="input-group mb-2">
                                <span class="input-group-text"><i class="fal fa-user"></i></span>
                                <input type="text" class="form-control" name="fullname" id="fullname" placeholder="Full Name" aria-label="fullname" aria-describedby="basic-addon1">
                            </div>

                            <div class="input-group mb-2">
                                <span class="input-group-text"><i class="fal fa-mobile"></i></span>
                                <input type="tel" class="form-control" name="phone" id="phone" placeholder="Mobile No." aria-label="mobile" aria-describedby="basic-addon1">
                            </div>
                            <div class="input-group mb-2">
                                <span class="input-group-text"><i class="fal fa-envelope"></i></span>
                                <input type="email" class="form-control" name="email" id="email" placeholder="Email ID" aria-label="emailid" aria-describedby="basic-addon1">
                            </div>
                            <div class="input-group mb-2">
                                <span class="input-group-text"><i class="fal fa-comment"></i></span>
                                <textarea rows="5" class="form-control" name="message" id="message" placeholder="Message"></textarea>
                            </div>
                            <div class="input-group mb-2">
                                <button class="btn btn-secondary btn-block w-100" onclick="ajaxcontact()" type="button" >SUBMIT</button>
                            </div>

                        </div>

                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="<?= base_url() ?>assets/js/slick.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/swiper/swiper-bundle.min.js"></script>
<script src="<?= base_url() ?>assets/js/jquery-accordion-menu.js"></script>
<script src="<?= base_url() ?>assets/js/theia-sticky-sidebar.min.js"></script>
<script src="<?= base_url() ?>assets/js/jquery.datetimepicker.full.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@fancyapps/ui@4.0/dist/fancybox.umd.js"></script>
<script src="<?= base_url() ?>assets/js/main.js"></script>
<script src="<?= base_url() ?>/assets/js/jquery.validate.min.js"></script>

<script>
                                    $(document).ready(function () {
                                        $("#jquery-accordion-menu").jqueryAccordionMenu();
                                    });
                                    $(document).ready(function () {
                                        $(".filter-button").click(function () {
                                            var value = $(this).attr('data-filter');
                                            if (value == "all")
                                            {
                                                ;
                                                $('.filter').show('1000');
                                            } else
                                            {
                                                $(".filter").not('.' + value).hide('3000');
                                                $('.filter').filter('.' + value).show('3000');
                                            }
                                        });
                                        if ($(".filter-button").removeClass("active")) {
                                            $(this).removeClass("active");
                                        }
                                        $(this).addClass("active");
                                    });
                                    $(document).ready(function () {
                                        $('.main--content .fixcontent').theiaStickySidebar({
                                            additionalMarginTop: 150
                                        });
                                    });
                                    $(function () {
                                        $("input[name='show-div']").click(function () {
                                            if ($("#chk-Yes").is(":checked")) {
                                                $("#showDiv").show();
                                            } else {
                                                $("#showDiv").hide();
                                            }
                                        });
                                    });</script>

<script>

    function ajaxcontact() {
        var email = $("#email").val();
        var fullname = $("#fullname").val();
        var message = $("#message").val();
        var phone = $("#phone").val();
        if (email != "" && fullname != "" && message != "" && phone != "") {
            $.ajax({
                url: "<?= base_url() ?>contact/get_in_touch",
                type: "post",
                data: {email: email, fullname: fullname, message: message, phone: phone},
                success: function (data) {
                    console.log(data);
                    if (data == 2) {
                        $success = $('<p>Thank you for contacting us we will get back to you soon.</p>');
                        $success.appendTo('#success');
                        $success.addClass('success-message');
                    } else if (data == 1) {
                        $error = $('<p>Please enter valid details</p>');
                        $error.appendTo('#error');
                        $error.addClass('alert-message');
                    }

                },
                error: function (data) {
                    alert(data);
                    console.log(data);
                }
            });
        }
    }

</script>


<script>
    $(function ()
    {
        $("#contact-form").validate(
                {

                    // Rules for form validation

                    rules:
                            {

                                name:
                                        {

                                            required: true,
                                        },
                                email:
                                        {

                                            required: true

                                        },
                                phone:
                                        {

                                            required: true

                                        },
                                file:
                                        {

                                            required: true

                                        },
                                message:
                                        {

                                            required: true

                                        },
                                authorization:
                                        {

                                            required: true

                                        },
                                captcha:
                                        {

                                            required: true

                                        },
                            },
                    // Messages for form validation

                    messages:
                            {
                                name:
                                        {

                                            required: '*Please enter name'

                                        },
                                email:
                                        {

                                            required: '*Please enter email'

                                        },
                                phone:
                                        {

                                            required: '*Please enter mobile no'

                                        },
                                message:
                                        {

                                            required: '*Please write message'

                                        },
                                authorization:
                                        {
                                            required: '*Make Sure you granted sufficent authorization to info@nbits.tech'
                                        },
                                file:
                                        {

                                            required: '*Please select file'

                                        },
                                captcha:
                                        {

                                            required: '*Please enter captcha'

                                        }

                            },
                    // Do not change code below

                    errorPlacement: function (error, element) {
                        error.css('color', '#ffeaca');
                        error.insertAfter(element.closest('div'));
                    }

                });
        $("#flights-form").validate(
                {

                    // Rules for form validation

                    rules:
                            {

                                name:
                                        {

                                            required: true,
                                        },
                                from:
                                        {

                                            required: true

                                        },
                                to:
                                        {

                                            required: true

                                        },
                                onward_date:
                                        {

                                            required: true

                                        },
                                return_date:
                                        {

                                            required: true

                                        },
                                no_of_travellers:
                                        {

                                            required: true

                                        },
                                adults:
                                        {

                                            required: true

                                        },
                                child:
                                        {

                                            required: true

                                        },
                                contact_number:
                                        {

                                            required: true

                                        },
                                email:
                                        {

                                            required: true

                                        },
                                message:
                                        {

                                            required: true

                                        },
                            },
                    // Messages for form validation

                    messages:
                            {
                                name:
                                        {

                                            required: '*Please enter name'

                                        },
                                from:
                                        {

                                            required: '*This filed is required'

                                        },
                                to:
                                        {

                                            required: '*This filed is required'

                                        },
                                onward_date:
                                        {

                                            required: '*This filed is required'

                                        },
                                return_date:
                                        {

                                            required: '*This filed is required'

                                        },
                                no_of_travellers:
                                        {

                                            required: '*This filed is required'

                                        },
                                adults:
                                        {

                                            required: '*This filed is required'

                                        },
                                child:
                                        {

                                            required: '*This filed is required'

                                        },
                                contact_number:
                                        {

                                            required: '*This filed is required'

                                        },
                                email:
                                        {

                                            required: '*This filed is required'

                                        },
                                message:
                                        {

                                            required: '*This filed is required'

                                        },
                            },
                    // Do not change code below

                    errorPlacement: function (error, element) {
                        error.css('color', 'red');
                        error.insertAfter(element.closest('div'));
                    }

                });
        $("#careers-form").validate(
                {

                    // Rules for form validation

                    rules:
                            {

                                name:
                                        {

                                            required: true,
                                        },
                                applied_for:
                                        {

                                            required: true

                                        },
                                email:
                                        {

                                            required: true

                                        },
                                phone:
                                        {

                                            required: true

                                        },
                                experience:
                                        {

                                            required: true

                                        },
                                file:
                                        {

                                            required: true

                                        },
                                message:
                                        {

                                            required: true

                                        },
                            },
                    // Messages for form validation

                    messages:
                            {
                                name:
                                        {

                                            required: '*Please enter name'

                                        },
                                email:
                                        {

                                            required: '*Please enter email'

                                        },
                                phone:
                                        {

                                            required: '*Please enter mobile no'

                                        },
                                message:
                                        {

                                            required: '*Please write message'

                                        },
                                applied_for:
                                        {

                                            required: '*This field is required'

                                        },
                                experience:
                                        {

                                            required: '*Please write experience'

                                        },
                                file:
                                        {

                                            required: '*Please select file'

                                        },
                                captcha:
                                        {

                                            required: '*Please enter captcha'

                                        }

                            },
                    // Do not change code below

                    errorPlacement: function (error, element) {
                        error.css('color', 'red');
                        error.insertAfter(element.closest('div'));
                    }

                });
        $("#tours-form").validate(
                {

                    // Rules for form validation

                    rules:
                            {

                                fullname:
                                        {

                                            required: true,
                                        },
                                current_city:
                                        {

                                            required: true,
                                        },
                                no_of_adults:
                                        {

                                            required: true,
                                        },
                                email:
                                        {

                                            required: true

                                        },
                                phone:
                                        {

                                            required: true

                                        },
                                message:
                                        {

                                            required: true

                                        },
                                date_of_travel:
                                        {

                                            required: true

                                        },
                                captcha:
                                        {

                                            required: true

                                        },
                            },
                    // Messages for form validation

                    messages:
                            {
                                fullname:
                                        {

                                            required: '*This field is required'

                                        },
                                current_city:
                                        {

                                            required: '*This field is required'

                                        },
                                no_of_adults:
                                        {

                                            required: '*This field is required'

                                        },
                                email:
                                        {

                                            required: '*This field is required'

                                        },
                                phone:
                                        {

                                            required: '*This field is required'

                                        },
                                message:
                                        {

                                            required: '*This field is required'

                                        },
                                file:
                                        {

                                            required: '*Please select file'

                                        },
                                captcha:
                                        {

                                            required: '*Please enter captcha'

                                        }

                            },
                    // Do not change code below

                    errorPlacement: function (error, element) {
                        error.css('color', 'red');
                        error.insertAfter(element.closest('div'));
                    }

                });
        $("#feedback-form").validate(
                {

                    // Rules for form validation

                    rules:
                            {

                                name:
                                        {

                                            required: true,
                                        },
                                destination:
                                        {

                                            required: true

                                        },
                                travel_date:
                                        {

                                            required: true

                                        },
                                review:
                                        {

                                            required: true

                                        },
                            },
                    // Messages for form validation

                    messages:
                            {
                                name:
                                        {

                                            required: '*Please enter name'

                                        },
                                destination:
                                        {

                                            required: '*Please enter destination'

                                        },
                                travel_date:
                                        {

                                            required: '*Please select date of travel'

                                        },
                                review:
                                        {

                                            required: '*Please write message'

                                        },
                            },
                    // Do not change code below

                    errorPlacement: function (error, element) {
                        error.css('color', 'red');
                        error.insertAfter(element.closest('div'));
                    }

                });
        $("#visa-enquiry").validate(
                {

                    // Rules for form validation

                    rules:
                            {

                                name:
                                        {

                                            required: true,
                                        },
                                email:
                                        {

                                            required: true

                                        },
                                phone:
                                        {

                                            required: true

                                        },
                                travel_date:
                                        {

                                            required: true

                                        },
                                message:
                                        {

                                            required: true

                                        },
                                country:
                                        {

                                            required: true

                                        },
                                visa_type:
                                        {

                                            required: true

                                        },
                                no_of_adults:
                                        {

                                            required: true

                                        },
                                no_of_children:
                                        {

                                            required: true

                                        },
                                no_of_infants:
                                        {

                                            required: true

                                        },
                                residence:
                                        {

                                            required: true

                                        },
                                captcha:
                                        {

                                            required: true

                                        },
                            },
                    // Messages for form validation

                    messages:
                            {
                                name:
                                        {

                                            required: '*Please enter name'

                                        },
                                email:
                                        {

                                            required: '*Please enter email'

                                        },
                                phone:
                                        {

                                            required: '*Please enter mobile no'

                                        },
                                visa_type:
                                        {

                                            required: '*This field is required'

                                        },
                                travel_date:
                                        {

                                            required: '*This field is required'

                                        },
                                no_of_adults:
                                        {
                                            required: '*This field is required'
                                        },
                                no_of_children:
                                        {
                                            required: '*This field is required'
                                        },
                                no_of_infants:
                                        {

                                            required: '*Please select file'

                                        },
                                residence:
                                        {

                                            required: '*Please select file'

                                        },
                                captcha:
                                        {

                                            required: '*Please enter captcha'

                                        }

                            },
                    // Do not change code below

                    errorPlacement: function (error, element) {
                        error.css('color', 'red');
                        error.insertAfter(element.closest('div'));
                    }

                });
    });</script>

<script type="text/javascript">
    $(document).ready(function () {
        $(window).load(function () {
            function Preloader() {
//                var preloader = $('.loader');
                preloader.delay(1000).fadeOut(500);
                var preloader = $('#preloader');
                preloader.delay(1500).slideUp(500);
            }
            if (!sessionStorage.getItem('doNotShow')) {
                sessionStorage.setItem('doNotShow', 'true');
                Preloader();
            } else {
                $('#preloader').hide();
            }
        });
    });
</script>


</body>
</html>