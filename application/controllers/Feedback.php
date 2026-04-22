<?php

class Feedback extends CI_Controller {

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
        $this->data['site_settings'] = $this->home_model->get_data('site_settings');
        $this->data['branches'] = $this->home_model->get_data('branches');
        $this->data['header_imgs'] = $this->home_model->get_data('header_backgrounds');

        $this->data['form_images'] = $this->home_model->get_data('form_images');
        $this->data['social'] = $this->home_model->get_data('social_media');
        $this->load->view('includes/header', $this->data);
        $this->load->view('feedback', $this->data);
        $this->load->view('includes/footer', $this->data);
    }

    function feedback_form() {


        if (!empty($_POST)) {
            $data = array();
            $data['name'] = $this->input->get_post('name');
            $data['destination'] = $this->input->get_post('destination');
            $data['travel_date'] = $this->input->get_post('travel_date');
            $data['review'] = $this->input->get_post('review');
            $data['created_at'] = time();



            $this->load->model('contact_form_model');
            $result = $this->contact_form_model->add($data, 'feedback_form');
            if ($result) {
                return redirect($this->agent->referrer() . "?msg=feedback");
            }
        } else {
//              echo '<script>alert("Invalid captcha")</script>';
            $this->session->set_flashdata('error', 'Please enter valid details');
            return redirect($this->agent->referrer());
        }
    }

}
