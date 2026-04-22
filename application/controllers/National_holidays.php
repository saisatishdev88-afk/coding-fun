<?php

class National_holidays extends CI_Controller {

    function __construct() {
        parent::__construct();
        $this->load->model('home_model');
    }

    function index($slug) {
        //$this->load->view('index');
        //$input = $this->input->get_post('add');
        $this->data['back_packs'] = $this->home_model->get_backpacking();
        $this->data['national'] = $this->home_model->get_national();
        $this->data['international'] = $this->home_model->get_international();
        $this->data['site_settings'] = $this->home_model->get_data('site_settings');
        $this->data['form_images'] = $this->home_model->get_data('form_images');
        $this->data['social'] = $this->home_model->get_data('social_media');
        $this->data['branches'] = $this->home_model->get_data('branches');
        $this->data['holidays'] = $this->home_model->get_national_holidays('national_holidays', 'tour_packages', ['slug' => $slug], 'Yes');
        $this->data['national_holiday_name'] = ucwords(str_replace('-', ' ', $slug));
        $this->data['national_img'] = $this->home_model->get_data_row('national_holidays', ['slug' => $slug]);

        $this->data['holiday_name'] = ucfirst($slug);
        $this->load->view('includes/header', $this->data);
        $this->load->view('national-holidays', $this->data);
        $this->load->view('includes/footer', $this->data);
    }

}
