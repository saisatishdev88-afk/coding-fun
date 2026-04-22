<?php

class Careers_view extends CI_Controller {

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
        $this->data['job'] = ucwords(str_replace('-', ' ', $slug));
        $this->data['header_imgs'] = $this->home_model->get_data('header_backgrounds');

        $this->data['site_settings'] = $this->home_model->get_data('site_settings');
        $this->data['social'] = $this->home_model->get_data('social_media');
        $this->data['form_images'] = $this->home_model->get_data('form_images');
        $this->data['branches'] = $this->home_model->get_data('branches');
        $this->load->view('includes/header', $this->data);
        $this->load->view('careers-view', $this->data);
        $this->load->view('includes/footer', $this->data);
    }

}
