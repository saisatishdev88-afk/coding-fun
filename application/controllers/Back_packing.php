<?php

class Back_packing extends CI_Controller {

    function __construct() {
        parent::__construct();
        $this->load->model('home_model');
    }

    function index($country) {
        //$this->load->view('index');
        //$input = $this->input->get_post('add');
        $this->data['branches'] = $this->home_model->get_data('branches');
        $this->data['back_pack'] = $this->home_model->get_backpack('backpack_view', ['slug' => $country]);
        $this->data['back_packs'] = $this->home_model->get_backpacking();
        $this->data['national'] = $this->home_model->get_national();
        $this->data['international'] = $this->home_model->get_international();
        $this->data['form_images'] = $this->home_model->get_data('form_images');
        $this->data['background_img'] = $this->db->where('slug', $country)->get('backpack_countries')->row()->background_img;
        $zone = $this->db->where('slug', $country)->get('backpack_view')->row()->country_id;
        $this->db->where('id', $zone);
        $this->data['continent'] = $this->db->get('backpack_zones')->row()->zone_name;
        $this->data['country'] = ucwords($country);
        $this->data['site_settings'] = $this->home_model->get_data('site_settings');
        $this->data['social'] = $this->home_model->get_data('social_media');

        if ($this->data['back_pack']->id != '') {
            $this->data['seo_title'] = $this->data['back_pack']->seo_title;
            $this->data['seo_meta_keywords'] = $this->data['back_pack']->seo_meta_keywords;
            $this->data['seo_meta_description'] = $this->data['back_pack']->seo_meta_description;
        }
        $this->load->view('includes/header', $this->data);
        $this->load->view('back-packing', $this->data);
        $this->load->view('includes/footer', $this->data);
    }

}
