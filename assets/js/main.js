;
(function ($) {
    "use strict";
    $(document).ready(function () {
        $(window).on('load', function () {
            setTimeout(function () {
                /*--------------------------------
                 preloader
                 ---------------------------------*/

                var preLoder = $("#preloader");
                preLoder.fadeOut(1000);
                /*--------------------------------
                 Cancel Preloader
                 ---------------------------------*/
                $(document).on('click', '.cancel-preloader a', function (e) {
                    e.preventDefault();
                    $("#preloader").fadeOut(1000);
                });
            }, 1000);
        });

        var $upcomming_card_slider_3 = $('.upcomming-card-slider-3');
        $upcomming_card_slider_3.slick({
            slidesToShow: 4,
            dots: false,
            autoplay: true,
            autoplaySpeed: 3000,
            loop: true,
            centerMode: true,
            centerPadding: '8px',
            prevArrow: '<span class="slick-prev"><i class="la la-angle-left"></i></span>',
            nextArrow: '<span class="slick-next"><i class="la la-angle-right"></i></span>',
            responsive: [
                {
                    breakpoint: 1199,
                    settings: {
                        slidesToShow: 3,
                        slidesToScroll: 1
                    }
                },
                {
                    breakpoint: 992,
                    settings: {
                        slidesToShow: 2,
                        slidesToScroll: 1,
                    }
                },
                {
                    breakpoint: 768,
                    settings: {
                        slidesToShow: 2,
                        slidesToScroll: 1,
                    }
                },
                {
                    breakpoint: 576,
                    settings: {
                        slidesToShow: 1,
                        slidesToScroll: 1,
                    }
                }
            ]
        });
        var swiper = new Swiper(".mySwiper", {
            slidesPerView: 4,
            autoplay: true,
            autoplaySpeed: 3000,
            centeredSlides: false,
            spaceBetween: 5,
            grabCursor: true,
            navigation: {
                nextEl: ".swiper-button-next",
                prevEl: ".swiper-button-prev",
            },
            breakpoints: {
                320: {
                    slidesPerView: 1,
                    spaceBetween: 20,
                },
                480: {
                    slidesPerView: 1,
                    spaceBetween: 20,
                },
                768: {
                    slidesPerView: 2,
                    spaceBetween: 40,
                },
                992: {
                    slidesPerView: 3,
                    spaceBetween: 40,
                },
                1199: {
                    slidesPerView: 4,
                    spaceBetween: 50,
                },
            },
        });
        var swiper = new Swiper(".bestSwiper", {
            slidesPerView: 3,
            autoplay: true,
            autoplaySpeed: 3000,
            spaceBetween: 5,
            centeredSlides: false,
            navigation: {
                nextEl: ".swiper-button-next",
                prevEl: ".swiper-button-prev",
            },
            breakpoints: {
                320: {
                    slidesPerView: 1,
                    spaceBetween: 20,
                },
                480: {
                    slidesPerView: 1,
                    spaceBetween: 20,
                },
                768: {
                    slidesPerView: 2,
                    spaceBetween: 40,
                },
                992: {
                    slidesPerView: 3,
                    spaceBetween: 40,
                },
                1199: {
                    slidesPerView: 3,
                    spaceBetween: 50,
                },
            },
        });
        var swiper = new Swiper(".clienttesti", {
            slidesPerView: 2,
            autoplay: true,
            autoplaySpeed: 3000,
            spaceBetween: 30,
            centeredSlides: false,
            navigation: {
                nextEl: ".swiper-button-next",
                prevEl: ".swiper-button-prev",
            },
            breakpoints: {
                320: {
                    slidesPerView: 1,
                    spaceBetween: 40,
                },
                992: {
                    slidesPerView: 2,
                    spaceBetween: 50,
                },
                1199: {
                    slidesPerView: 2,
                    spaceBetween: 50,
                },
            },
        });
        var swiper = new Swiper(".mainSlider", {
            slidesPerView: 1,
//direction: "vertical",
            autoplay: {
                delay: 3500,
                disableOnInteraction: false,
            },
            pagination: {
                el: ".swiper-pagination",
                clickable: true,
            },
        });





        var swiper = new Swiper(".pkgthSwiper", {
            loop: true,
            spaceBetween: 10,
            slidesPerView: 5,
            freeMode: true,
            watchSlidesProgress: true,
            breakpoints: {
                320: {
                    slidesPerView: 3
                },
                992: {
                    slidesPerView: 3
                },
                1199: {
                    slidesPerView: 5
                },
            },
        });
        var swiper2 = new Swiper(".pkgthSwiper2", {
            loop: false,
            spaceBetween: 10,
            navigation: {
                nextEl: ".swiper-button-next",
                prevEl: ".swiper-button-prev",
            },
            thumbs: {
                loop: false,
                swiper: swiper,
            },
        });
    });


    $('input[type="date"]').each(function () {
        var el = this, type = $(el).attr('type');
        if ($(el).val() == '')
            $(el).attr('type', 'text');
        $(el).focus(function () {
            $(el).attr('type', type);
            el.click();
        });
        $(el).blur(function () {
            if ($(el).val() == '')
                $(el).attr('type', 'text');
        });
    });


    if ($('.datetimepicker').length > 0) {
        $('.datetimepicker').datetimepicker({
            format: 'd-m-Y',
            timepicker: false,
            scrollInput: false
        });
    }
})(jQuery);