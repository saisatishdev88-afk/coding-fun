<?php



class Home extends CI_Controller
{

    function __construct()
    {
        parent::__construct();
        $this->load->model('home_model');
    }

    function index()
    {



        //$this->load->view('index');
        //$input = $this->input->get_post('add');

        $this->data['back_packs'] = $this->home_model->get_backpacking();
        $this->data['national'] = $this->home_model->get_national();
        $this->data['international'] = $this->home_model->get_international();
        $this->data['sliders'] = $this->home_model->get_data('banners');
        $this->data['headings'] = $this->home_model->get_data('home_page_headings');
        $this->data['testimonials'] = $this->home_model->get_data('testimonials');
        $this->data['why_us'] = $this->home_model->get_data('why_us');
        $this->data['blog'] = $this->home_model->get_data('blog', '2');
        $this->data['flights_content'] = $this->home_model->get_data('flights_content');
        $this->data['most_popular'] = $this->home_model->get_data('most_popular');
        $this->data['upcoming_trips'] = $this->home_model->get_upcoming_trips('tour_packages', ['is_upcoming_tour' => 'Yes']);
        $this->data['package_categories'] = $this->home_model->get_data('piligrime_packages');
        $this->data['national_holidays'] = $this->home_model->get_data('national_holidays');
        $this->data['branches'] = $this->home_model->get_data('branches');
        $this->data['site_settings'] = $this->home_model->get_data('site_settings');
        $this->data['form_images'] = $this->home_model->get_data('form_images');

        $this->data['social'] = $this->home_model->get_data('social_media');
        $this->data['seo'] = $this->home_model->get_seo('home');

        if ($this->data['seo']->id != '') {
            $this->data['seo_title'] = $this->data['seo']->seo_title;
            $this->data['seo_meta_keywords'] = $this->data['seo']->seo_meta_keywords;

            $this->data['seo_meta_description'] = $this->data['seo']->seo_meta_description;
        }

        $this->load->view('includes/header', $this->data);
        $this->load->view('index', $this->data);
        $this->load->view('includes/footer', $this->data);
    }

}
