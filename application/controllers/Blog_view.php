<?php

class Blog_view extends CI_Controller {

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
        $this->data['header_imgs'] = $this->home_model->get_data('header_backgrounds');

        $this->data['blog'] = $slug;
        $this->data['blog_view'] = $this->home_model->get_data_row('blog', ['slug' => $slug]);
        $this->data['site_settings'] = $this->home_model->get_data('site_settings');
        $this->data['recent_blogs'] = $this->home_model->get_data('blog');
        $this->data['form_images'] = $this->home_model->get_data('form_images');
        $this->data['branches'] = $this->home_model->get_data('branches');

        $this->data['social'] = $this->home_model->get_data('social_media');

        if ($this->data['blog_view']->id != '') {
            $this->data['seo_title'] = $this->data['blog_view']->seo_title;
            $this->data['seo_meta_keywords'] = $this->data['blog_view']->seo_meta_keywords;
            $this->data['seo_meta_description'] = $this->data['blog_view']->seo_meta_description;
        }
        $this->load->view('includes/header', $this->data);
        $this->load->view('blog-view', $this->data);
        $this->load->view('includes/footer', $this->data);
    }

}
