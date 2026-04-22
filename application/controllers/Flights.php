<?php

class Flights extends CI_Controller {

    function __construct() {
        parent::__construct();
        $this->load->model('home_model');
        $this->load->library('simple_captcha');
    }

    function index() {
        //$this->load->view('index');
        //$input = $this->input->get_post('add');
        $this->data['site_settings'] = $this->home_model->get_data('site_settings');
        $this->data['social'] = $this->home_model->get_data('social_media');
        $this->data['branches'] = $this->home_model->get_data('branches');
        $this->data['form_images'] = $this->home_model->get_data('form_images');
        $this->data['header_imgs'] = $this->home_model->get_data('header_backgrounds');

        $this->data['seo'] = $this->home_model->get_seo('flights');
        if ($this->data['seo']->id != '') {
            $this->data['seo_title'] = $this->data['seo']->seo_title;
            $this->data['seo_meta_keywords'] = $this->data['seo']->seo_meta_keywords;

            $this->data['seo_meta_description'] = $this->data['seo']->seo_meta_description;
        }
        $this->data['back_packs'] = $this->home_model->get_backpacking();
        $this->data['national'] = $this->home_model->get_national();
        $this->data['international'] = $this->home_model->get_international();
        $this->load->view('includes/header', $this->data);
        $this->load->view('flights', $this->data);
        $this->load->view('includes/footer', $this->data);
    }

    function captcha_get() {
        $this->simple_captcha->draw_captcha('contact_us');
        die;
    }

    function flights_form() {

        if (!empty($_POST)) {

            $data = array();
            $data['name'] = $this->input->get_post('name');
            $data['from'] = $this->input->get_post('from');
            $data['to'] = $this->input->get_post('to');
            $data['onward_date'] = $this->input->get_post('onward_date');
            $data['return_date'] = $this->input->get_post('return_date');
            $data['no_of_travellers'] = $this->input->get_post('no_of_travellers');
            $data['adults'] = $this->input->get_post('adults');
            $data['child'] = $this->input->get_post('child');
            $data['contact_number'] = $this->input->get_post('contact_number');
            $data['email'] = $this->input->get_post('email');
            $data['message'] = $this->input->get_post('message');
            $data['created_at'] = time();

            $captcha_input = $this->input->post('captcha');
            $captcha_text = $this->simple_captcha->get_captcha_text('contact_us');
            if ($captcha_input !== $captcha_text) {
                $this->session->set_flashdata('captcha_err', 'Invalid captcha');
                return redirect($this->agent->referrer());
            } else {
                $this->load->model('contact_form_model');
                $result = $this->contact_form_model->add($data, 'flights_form');
                return redirect($this->agent->referrer() . "?msg=flights");
            }
        } else {
//              echo '<script>alert("Invalid captcha")</script>';
            $this->session->set_flashdata('error', 'Please enter valid details');
            return redirect($this->agent->referrer());
        }
    }

}
