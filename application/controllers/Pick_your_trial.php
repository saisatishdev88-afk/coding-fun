<?php

class Pick_your_trial extends CI_Controller {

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
        $this->data['branches'] = $this->home_model->get_data('branches');
        $this->data['social'] = $this->home_model->get_data('social_media');
        $this->data['tours'] = $this->home_model->get_piligrims('piligrime_packages', 'tour_packages', ['slug' => $slug], 'Yes');
        $this->data['pick_trial_img'] = $this->home_model->get_data_row('piligrime_packages', ['slug' => $slug]);
        $this->data['pick_your_category'] = ucfirst($slug);
        $this->load->view('includes/header', $this->data);
        $this->load->view('pick-your-trial', $this->data);
        $this->load->view('includes/footer', $this->data);
    }

}
