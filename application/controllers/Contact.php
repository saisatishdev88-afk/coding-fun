<?php

class Contact extends CI_Controller {

    function __construct() {
        parent::__construct();
        $this->load->model('home_model');
        $this->load->library('simple_captcha');
    }

    function index() {
        //$this->load->view('index');
        //$input = $this->input->get_post('add');
        $this->data['headings'] = $this->home_model->get_data('home_page_headings');
        $this->data['site_settings'] = $this->home_model->get_data('site_settings');
        $this->data['social'] = $this->home_model->get_data('social_media');
        $this->data['form_images'] = $this->home_model->get_data('form_images');
        $this->data['branches'] = $this->home_model->get_data('branches');
        $this->data['back_packs'] = $this->home_model->get_backpacking();
        $this->data['header_imgs'] = $this->home_model->get_data('header_backgrounds');
        $this->data['national'] = $this->home_model->get_national();
        $this->data['international'] = $this->home_model->get_international();
        $this->data['seo'] = $this->home_model->get_seo('contact');
        if ($this->data['seo']->id != '') {
            $this->data['seo_title'] = $this->data['seo']->seo_title;
            $this->data['seo_meta_keywords'] = $this->data['seo']->seo_meta_keywords;

            $this->data['seo_meta_description'] = $this->data['seo']->seo_meta_description;
        }
        $this->load->view('includes/header', $this->data);
        $this->load->view('contact-us', $this->data);
        $this->load->view('includes/footer', $this->data);
    }

    function captcha_get() {
        $this->simple_captcha->draw_captcha('contact_us');
        die;
    }

    function contact_form() {


        if (!empty($_POST)) {
            $data = array();
            $data['name'] = $this->input->get_post('name');
            $data['email'] = $this->input->get_post('email');
            $data['phone'] = $this->input->get_post('phone');
            $data['message'] = $this->input->get_post('message');
            $data['created_at'] = time();

            $captcha_input = $this->input->post('captcha');
            $captcha_text = $this->simple_captcha->get_captcha_text('contact_us');
            if ($captcha_input !== $captcha_text) {
                $this->session->set_flashdata('captcha_err', 'Invalid captcha');
                return redirect($this->agent->referrer());
            } else {
                $this->load->model('contact_form_model');
                $result = $this->contact_form_model->add($data, 'enquiries');
                $this->session->set_flashdata('success', 'Thank you for contacting us.Our team will get back to you shortly');
                return redirect($this->agent->referrer());
            }
        } else {
//              echo '<script>alert("Invalid captcha")</script>';
            $this->session->set_flashdata('error', 'Please enter valid details');
            return redirect($this->agent->referrer());
        }
    }

    function backpack_form() {


        if (!empty($_POST)) {
            $data = array();
            $data['name'] = $this->input->get_post('name');
            $data['email'] = $this->input->get_post('email');
            $data['phone'] = $this->input->get_post('phone');
            $data['message'] = $this->input->get_post('message');
            $data['created_at'] = time();

            $captcha_input = $this->input->post('captcha');
            $captcha_text = $this->simple_captcha->get_captcha_text('contact_us');
            if ($captcha_input !== $captcha_text) {
                $this->session->set_flashdata('captcha_err', 'Invalid captcha');
                return redirect($this->agent->referrer());
            } else {
                $this->load->model('contact_form_model');
                $result = $this->contact_form_model->add($data, 'backpack_enquiries');
                $this->session->set_flashdata('success', 'Thank you for contacting us.Our team will get back to you shortly');
                return redirect($this->agent->referrer());
            }
        } else {
//              echo '<script>alert("Invalid captcha")</script>';
            $this->session->set_flashdata('error', 'Please enter valid details');
            return redirect($this->agent->referrer());
        }
    }

    function get_in_touch() {
        if (!empty($_POST)) {
            $data = array();
            $data['fullname'] = $this->input->get_post('fullname');
            $data['email'] = $this->input->get_post('email');
            $data['phone'] = $this->input->get_post('phone');
            $data['message'] = $this->input->get_post('message');
            $data['created_at'] = time();

            if ($data == '') {
                echo 1;
            } else {
                $this->load->model('contact_form_model');
                $result = $this->contact_form_model->add($data, 'getin_touch');
                echo 2;
//              echo '<script>alert("Invalid captcha")</script>';
            }
        }
    }

    function careers_form() {

        if (!empty($_POST)) {
            if ($_FILES['file']['name'] != '') {
                $file = $this->file_upload('file');
            }

            if (!empty($_POST)) {

                $data = array();
                $data['applied_for'] = $this->input->get_post('applied_for');
                $data['email'] = $this->input->get_post('email');
                $data['phone'] = $this->input->get_post('phone');
                $data['message'] = $this->input->get_post('message');
                $data['name'] = $this->input->get_post('name');
                $data['experience'] = $this->input->get_post('experience');
                $data['file'] = $file;

                $data['created_at'] = time();


                $captcha_input = $this->input->post('captcha');
                $captcha_text = $this->simple_captcha->get_captcha_text('contact_us');
                if ($captcha_input !== $captcha_text) {
                    $this->session->set_flashdata('captcha_err', 'Invalid captcha');
                    return redirect($this->agent->referrer());
                } else {
                    $this->load->model('contact_form_model');
                    $result = $this->contact_form_model->add($data, 'careers_form');
                    $this->session->set_flashdata('success', 'Thank you for contacting us.Our team will get back to you shortly');
                    return redirect($this->agent->referrer());
                }
            } else {
//              echo '<script>alert("Invalid captcha")</script>';
                $this->session->set_flashdata('error', 'Please enter valid details');
                return redirect($this->agent->referrer());
            }
        }
    }

    function visa_form() {


        if (!empty($_POST)) {
            $data = array();
            $data['name'] = $this->input->get_post('name');
            $data['travel_date'] = $this->input->get_post('travel_date');
            $data['country'] = $this->input->get_post('country');
            $data['visa_type'] = $this->input->get_post('visa_type');
            $data['no_of_adults'] = $this->input->get_post('no_of_adults');
            $data['no_of_children'] = $this->input->get_post('no_of_children');
            $data['no_of_infants'] = $this->input->get_post('no_of_infants');
            $data['residence'] = $this->input->get_post('residence');
            $data['email'] = $this->input->get_post('email');
            $data['phone'] = $this->input->get_post('phone');
            $data['created_at'] = time();

            $captcha_input = $this->input->post('captcha');
            $captcha_text = $this->simple_captcha->get_captcha_text('contact_us');
            if ($captcha_input !== $captcha_text) {
                $this->session->set_flashdata('captcha_err', 'Invalid captcha');
                return redirect($this->agent->referrer());
            } else {
                $this->load->model('contact_form_model');
                $result = $this->contact_form_model->add($data, 'visa_enquiry');
                return redirect($this->agent->referrer() . "?msg=visa");
            }
        } else {
//              echo '<script>alert("Invalid captcha")</script>';
            $this->session->set_flashdata('error', 'Please enter valid details');
            return redirect($this->agent->referrer());
        }
    }

    function tour_packages_enquiry() {


        if (!empty($_POST)) {
            $data = array();
            $data['fullname'] = $this->input->get_post('fullname');
            $data['current_city'] = $this->input->get_post('current_city');
            $data['no_of_adults'] = $this->input->get_post('no_of_adults');
            $data['email'] = $this->input->get_post('email');
            $data['phone'] = $this->input->get_post('phone');
            $data['date_of_travel'] = $this->input->get_post('date_of_travel');
            $data['message'] = $this->input->get_post('message');
            $data['created_at'] = time();

            $this->load->model('contact_form_model');
            $result = $this->contact_form_model->add($data, 'tour_packages_enquiry');
            if ($result) {
                $this->session->set_flashdata('success', 'Thank you for contacting us.Our team will get back to you shortly');
                return redirect($this->agent->referrer());
            }
        } else {
//              echo '<script>alert("Invalid captcha")</script>';
            $this->session->set_flashdata('error', 'Please enter valid details');
            return redirect($this->agent->referrer());
        }
    }

    function file_upload($file) {
        $config['upload_path'] = 'uploads/';
        $config['allowed_types'] = 'pdf|doc|docx';
        $config['max_size'] = 5096;
        $config['max_width'] = 0;
        $config['max_height'] = 0;
        $config['remove_spaces'] = true;
        $this->load->library('upload', $config);

        if (!$this->upload->do_upload($file)) {
            $err = $this->upload->display_errors();
            $this->session->set_flashdata('error_message', '"' . $err . '","Failed!"');
            echo '<script>window.history.go(-1)</script>';
            die;
        } else {
            return $this->upload->data('file_name');
        }
    }

}
