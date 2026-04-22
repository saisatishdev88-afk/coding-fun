<?php

defined('BASEPATH') OR exit('No direct script access allowed');

class Backpack_view extends MY_Controller {

    function __construct() {
        parent::__construct();
        if ($this->site_model->check_for_user_logged() == false) {
            redirect("admin/login");
        }
        $this->load->model('home_model');
        $this->load->model('contact_form_model');
    }

    function index() {

        $this->admin_view('tour_view');
    }

    function admin_view($design = null) {
        $this->load->view("admin/includes/header", $this->data);
        $this->load->view("admin/curd_files/" . $design);
        $this->load->view("admin/includes/footer", $this->data);
    }

    function add($id = "") {
        $this->data['country_id'] = $id;
        if (!empty($_POST)) {
            if ($_FILES['image']['name'] != '') {
                $file = $this->file_upload('image');
            }
            if (!empty($_POST)) {
                $data = array();
                $data['country_id'] = $this->input->get_post('country_id');
                $data['title'] = $this->input->get_post('title');
                $data['description'] = $this->input->get_post('description');
                $data['image'] = $file;


                $this->db->where('id', $data['country_id']);
                $slug = $this->db->get('backpack_countries')->row()->country_name;
                $data['slug'] = make_seo_name($slug);

                $result = $this->contact_form_model->add($data, 'backpack_view');
                $last_id = $this->db->insert_id();
                $this->db->where('id', $last_id);
                $backpack_id = $this->db->get('backpack_view')->row()->country_id;
                if ($result) {
                    redirect('admin/backpack_countries/view?id=' . $backpack_id . "?msg=add");
                }
            }
        }
        $this->admin_view('add_backpack_view');
    }

    function edit($id) {
        $this->data['id'] = $id;
        if ((isset($id)) && ($id != '')) {
            $this->data['countries'] = $this->home_model->get_tour_data_row3($id);

            $this->data['country_id'] = $this->data['countries']->country_id;


            if (!empty($_POST)) {

                $data = array();
                $data['title'] = $this->input->get_post('title');
                $data['description'] = $this->input->get_post('description');

                if ($_FILES['image']['name'] != '') {


                    if ($this->file_upload('image')) {
                        $upload_data = $this->upload->data(); //Returns array of containing all of the data related to the file you uploaded.
                        $file_name = $upload_data['file_name'];
                    } else {
                        if ($this->input->post('previous_image')) {
                            $file_name = $this->input->post('previous_image');
                        }
                    }
                    if (isset($file_name)) {
                        $data['image'] = $file_name;
                    }
                }

                $this->db->where('id', $this->data['country_id']);
                $slug = $this->db->get('backpack_countries')->row()->country_name;
                $data['slug'] = make_seo_name($slug);

                if ($this->contact_form_model->update($data, $id, 'backpack_view')) {

                    $this->session->set_flashdata('success_message', 'Updated Successfully!');
                    redirect('admin/backpack_countries/view?id=' . $this->data['country_id']);
                } else {
                    $this->session->set_flashdata('error_message', '"Error Occured!","Please try again later."');
                    redirect('admin/backpack_view/edit/' . $id);
                }
            }
            $this->data['page_title'] = 'Update Tour program';
            $this->admin_view('edit_backpack_view', $this->data);
        }
    }

    function delete($id) {
        $this->db->where("id", $id);
        $country_id = $this->db->get('backpack_view')->row()->country_id;
        $this->db->where("id", $id);
        $data = $this->db->delete('backpack_view');
        if ($data) {
            redirect('admin/backpack_countries/view?id=' . $country_id . "?msg=delete");
        }
    }

    function file_upload($file) {
        $config['upload_path'] = 'uploads/';
        $config['allowed_types'] = 'png|jpg|jpeg';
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
