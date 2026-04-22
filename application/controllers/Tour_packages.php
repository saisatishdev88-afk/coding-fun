<?php

class Tour_packages extends CI_Controller {

    function __construct() {
        parent::__construct();
        $this->load->model('home_model');
    }

    function index($seo_name) {
        //$this->load->view('index');
        //$input = $this->input->get_post('add');
        $this->data['site_settings'] = $this->home_model->get_data('site_settings');
        $this->data['social'] = $this->home_model->get_data('social_media');
        $this->data['tour_packages'] = $this->home_model->get_tour_packages('tour_packages', ['city_name' => $seo_name]);
        $this->data['place'] = ucwords(str_replace('-', ' ', $seo_name));
        $location_id = $this->home_model->get_data_row('manage_cities', ['city_name' => $this->data['place']]);

        $this->db->where('id', $location_id->id);
        $this->data['tour_image'] = $this->db->get('manage_cities')->row()->image;

        $this->data['back_packs'] = $this->home_model->get_backpacking();
        $this->data['national'] = $this->home_model->get_national();
        $this->data['international'] = $this->home_model->get_international();

        $loc_id = $this->db->where('city_name', $seo_name)->get('tour_packages')->row()->location_id;
        $this->db->where('id', $loc_id);
        $city_id = $this->db->get('manage_cities')->row()->zone_id;
        $this->db->where('id', $city_id);
        $this->data['tour_type'] = $this->db->get('destinations')->row()->type;

        $this->data['branches'] = $this->home_model->get_data('branches');

        $this->load->view('includes/header', $this->data);
        $this->load->view('tour-packages', $this->data);
        $this->load->view('includes/footer', $this->data);
    }

}
