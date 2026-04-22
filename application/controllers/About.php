<?php

class About extends CI_Controller {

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
        $this->data['about'] = $this->home_model->get_data('about');
        $this->data['our_services'] = $this->home_model->get_data('our_services');
        $this->data['branches'] = $this->home_model->get_data('branches');
        $this->data['site_settings'] = $this->home_model->get_data('site_settings');
        $this->data['social'] = $this->home_model->get_data('social_media');
        $this->data['form_images'] = $this->home_model->get_data('form_images');
        $this->data['header_imgs'] = $this->home_model->get_data('header_backgrounds');

        $this->data['seo'] = $this->home_model->get_seo('about');
        if ($this->data['seo']->id != '') {
            $this->data['seo_title'] = $this->data['seo']->seo_title;
            $this->data['seo_meta_keywords'] = $this->data['seo']->seo_meta_keywords;

            $this->data['seo_meta_description'] = $this->data['seo']->seo_meta_description;
        }
        $this->load->view('includes/header', $this->data);
        $this->load->view('about-us', $this->data);
        $this->load->view('includes/footer', $this->data);
    }

}
