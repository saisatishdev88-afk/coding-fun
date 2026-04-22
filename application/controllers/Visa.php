<?php

class Visa extends CI_Controller {

    function __construct() {
        parent::__construct();
        $this->load->model('home_model');
    }

    function index() {
        $total_results = $this->get_count('visa');


        $limit = $this->input->get_post("limit") ? $this->input->get_post("limit") : 10;

        $_GET['page'] = $this->input->get_post("page");

        $start = $this->input->get_post("page") > 1 ? ($this->input->get_post("page") - 1) * $limit : 0;

//        $this->data['profiles'] = $this->home_model->getRows($id = '', $limit, $start);


        $pagination = my_pagination("visa", $limit, $total_results, true);

        $pagination['pagination'] = str_replace("&amp;", "&", $pagination['pagination']);
        $cur_page = ($pagination['pagination_helper']->cur_page != 0) ? ($pagination['pagination_helper']->cur_page - 1) : $pagination['pagination_helper']->cur_page;
        $pagination['initial_id'] = (($cur_page) * $pagination['pagination_helper']->per_page) + 1;

        $this->data["pagination"] = $pagination;



        if (!empty($_GET)) {
            $title = urldecode($this->input->get_post('country_name'));
//            $this->db->where("title LIKE '%" . $title . "%'");
//            $this->db->where("business_activity LIKE '%" . $business . "%'");
            $this->db->where("(country_name LIKE '%" . $title . "%')");
        }
        $this->data['visa'] = $this->home_model->get_data_pagination('visa', 'id', 'DESC', $limit, $start);
        $this->data['site_settings'] = $this->home_model->get_data('site_settings');
        $this->data['social'] = $this->home_model->get_data('social_media');
        $this->data['back_packs'] = $this->home_model->get_backpacking();
        $this->data['national'] = $this->home_model->get_national();
        $this->data['international'] = $this->home_model->get_international();
        $this->data['why_choose'] = $this->home_model->get_data('visa_why_choose');
        $this->data['branches'] = $this->home_model->get_data('branches');
        $this->data['header_imgs'] = $this->home_model->get_data('header_backgrounds');

        $this->data['seo'] = $this->home_model->get_seo('visa');
        if ($this->data['seo']->id != '') {
            $this->data['seo_title'] = $this->data['seo']->seo_title;
            $this->data['seo_meta_keywords'] = $this->data['seo']->seo_meta_keywords;

            $this->data['seo_meta_description'] = $this->data['seo']->seo_meta_description;
        }
        $this->load->view('includes/header', $this->data);
        $this->load->view('visa', $this->data);
        $this->load->view('includes/footer', $this->data);
    }

    function get_count($table) {
        if (!empty($table)) {

            $data = $this->db->get($table);
            if ($data->num_rows() > 0) {
                $result = $data->num_rows();
                return $result;
            }
        }
    }

}
