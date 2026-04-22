<?php

class Tour_package_view extends CI_Controller {

    function __construct() {
        parent::__construct();
        $this->load->model('home_model');
    }

    function index($seo_name) {
        //$this->load->view('index');
        //$input = $this->input->get_post('add');
        $this->data['tour_package_view'] = $this->home_model->get_data_row('tour_packages', ['slug' => $seo_name]);
        $this->data['place'] = ucwords(str_replace('-', ' ', $seo_name));
        $this->data['tour_programs'] = $this->home_model->get_data_row('tour_programs', ['slug' => $seo_name], 'result');
        $this->data['back_packs'] = $this->home_model->get_backpacking();
        $this->data['national'] = $this->home_model->get_national();
        $this->data['international'] = $this->home_model->get_international();
        $loc_id = $this->db->where('slug', $seo_name)->get('tour_packages')->row()->location_id;
        $this->db->where('id', $loc_id);
        $city_id = $this->db->get('manage_cities')->row()->zone_id;
        $this->db->where('id', $city_id);
        $this->data['type'] = $this->db->get('destinations')->row()->type;
        $this->data['branches'] = $this->home_model->get_data('branches');

        $this->data['tour_images'] = $this->home_model->get_tour_images('tour_packages', 'tourpackage_images', ['slug' => $seo_name]);
        $this->data['site_settings'] = $this->home_model->get_data('site_settings');
        $this->data['social'] = $this->home_model->get_data('social_media');

        if ($this->data['tour_package_view']->id != '') {
            $this->data['seo_title'] = $this->data['tour_package_view']->seo_title;
            $this->data['seo_meta_keywords'] = $this->data['tour_package_view']->seo_meta_keywords;
            $this->data['seo_meta_description'] = $this->data['tour_package_view']->seo_meta_description;
        }
        $this->load->view('includes/header', $this->data);
        $this->load->view('tour-package-view', $this->data);
        $this->load->view('includes/footer', $this->data);
    }

}
