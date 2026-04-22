<?php

class Terms_conditions extends CI_Controller {

    function __construct() {
        parent::__construct();
        $this->load->model('home_model');
    }

    function index() {
        //$this->load->view('index');
        //$input = $this->input->get_post('add');
        $this->data['back_packs'] = $this->home_model->get_backpacking();
        $this->data['national'] = $this->home_model->get_national();
        $this->data['international'] = $this->home_model->get_international();
        $this->data['terms_conditions'] = $this->home_model->get_data('terms_conditions');
        $this->data['header_imgs'] = $this->home_model->get_data('header_backgrounds');

        $this->data['branches'] = $this->home_model->get_data('branches');
        $this->data['seo'] = $this->home_model->get_seo('terms_conditions');
        if ($this->data['seo']->id != '') {
            $this->data['seo_title'] = $this->data['seo']->seo_title;
            $this->data['seo_meta_keywords'] = $this->data['seo']->seo_meta_keywords;

            $this->data['seo_meta_description'] = $this->data['seo']->seo_meta_description;
        }
        $this->data['site_settings'] = $this->home_model->get_data('site_settings');
        $this->data['header_imgs'] = $this->home_model->get_data('header_backgrounds');

        $this->data['social'] = $this->home_model->get_data('social_media');
        $this->load->view('includes/header', $this->data);
        $this->load->view('terms-and-conditons', $this->data);
        $this->load->view('includes/footer', $this->data);
    }

}
