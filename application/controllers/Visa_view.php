<?php

class Visa_view extends CI_Controller {

    function __construct() {
        parent::__construct();
        $this->load->model('home_model');
    }

    function index($slug) {
        //$this->load->view('index');
        //$input = $this->input->get_post('add');
        $this->data['site_settings'] = $this->home_model->get_data('site_settings');
        $this->data['social'] = $this->home_model->get_data('social_media');
        $this->data['back_packs'] = $this->home_model->get_backpacking();
        $this->data['form_images'] = $this->home_model->get_data('form_images');

        $this->data['national'] = $this->home_model->get_national();
        $this->data['international'] = $this->home_model->get_international();
        $this->data['form_images'] = $this->home_model->get_data('form_images');
        $this->data['country'] = $slug;
        $this->data['visa_view'] = $this->home_model->get_data_row('visa', ['slug' => $slug]);
        $this->data['branches'] = $this->home_model->get_data('branches');

        $this->load->view('includes/header', $this->data);
        $this->load->view('visa-view', $this->data);
        $this->load->view('includes/footer', $this->data);
    }

}
