<?php

defined('BASEPATH') OR exit('No direct script access allowed');

class Tour_program extends MY_Controller {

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
        $this->data['tour_id'] = $id;

        if (!empty($_POST)) {
            $data = array();
            $data['tour_id'] = $this->input->get_post('tour_id');
            $data['title'] = $this->input->get_post('title');
            $data['description'] = $this->input->get_post('description');


            $this->db->where('id', $data['tour_id']);
            $slug = $this->db->get('tour_packages')->row()->title;
            $data['slug'] = make_seo_name($slug);

            $result = $this->contact_form_model->add($data, 'tour_programs');
            $last_id = $this->db->insert_id();
            $this->db->where('id', $last_id);
            $tour_id = $this->db->get('tour_programs')->row()->tour_id;
            if ($result) {
                redirect('admin/tour_packages/view?id=' . $tour_id . "?msg=add");
            }
        }
        $this->admin_view('add_tour_program');
    }

    function image_add($id = "") {
        $this->data['tour_id'] = $id;
        if (!empty($_POST)) {
            if ($_FILES['tour_image']['name'] != '') {
                $file = $this->file_upload('tour_image');
            }
            if (!empty($_POST)) {
                $data = array();
                $data['tour_id'] = $this->input->get_post('tour_id');
                $data['display_order'] = $this->input->get_post('display_order');
                $data['tour_image'] = $file;

                $this->db->where('id', $data['tour_id']);
                $slug = $this->db->get('tour_packages')->row()->title;
                $data['slug'] = make_seo_name($slug);

                $result = $this->contact_form_model->add($data, 'tourpackage_images');
                $last_id = $this->db->insert_id();
                $this->db->where('id', $last_id);
                $tour_id = $this->db->get('tourpackage_images')->row()->tour_id;
                if ($result) {
                    redirect('admin/tour_packages/images_view?id=' . $tour_id . "?msg=add");
                }
            }
        }
        $this->admin_view('add_tour_image');
    }

    function edit($id) {
        $this->data['id'] = $id;

        $this->data['tours'] = $this->home_model->get_tour_data_row($id);
        $this->data['tour_id'] = $this->data['tours']->tour_id;
        if (!empty($_POST)) {

            $data = array();
            $data['title'] = $this->input->get_post('title');
            $data['description'] = $this->input->get_post('description');
            $this->db->where('id', $this->data['tour_id']);
            $slug = $this->db->get('tour_packages')->row()->title;
            $data['slug'] = make_seo_name($slug);

            if ($this->contact_form_model->update($data, $id, 'tour_programs')) {

                $this->session->set_flashdata('success_message', 'Updated Successfully!');
                redirect('admin/tour_packages/view?id=' . $this->data['tour_id']);
            } else {
                $this->session->set_flashdata('error_message', '"Error Occured!","Please try again later."');
                redirect('admin/tour_program/edit/' . $id);
            }
        }
        $this->data['page_title'] = 'Update Tour program';
        $this->admin_view('edit_tour_program', $this->data);
    }

    function edit_image($id) {
        $this->data['id'] = $id;
        if ((isset($id)) && ($id != '')) {
            $this->data['tours'] = $this->home_model->get_tour_data_row2($id);

            $this->data['tour_id'] = $this->data['tours']->tour_id;


            if (!empty($_POST)) {

                $data = array();
                $data['display_order'] = $this->input->get_post('display_order');
                if ($_FILES['tour_image']['name'] != '') {


                    if ($this->file_upload('tour_image')) {
                        $upload_data = $this->upload->data(); //Returns array of containing all of the data related to the file you uploaded.
                        $file_name = $upload_data['file_name'];
                    } else {
                        if ($this->input->post('previous_image')) {
                            $file_name = $this->input->post('previous_image');
                        }
                    }
                    if (isset($file_name)) {
                        $data['tour_image'] = $file_name;
                    }
                }

                $this->db->where('id', $this->data['tour_id']);
                $slug = $this->db->get('tour_packages')->row()->title;
                $data['slug'] = make_seo_name($slug);

                if ($this->contact_form_model->update($data, $id, 'tourpackage_images')) {

                    $this->session->set_flashdata('success_message', 'Updated Successfully!');
                    redirect('admin/tour_packages/images_view?id=' . $this->data['tour_id']);
                } else {
                    $this->session->set_flashdata('error_message', '"Error Occured!","Please try again later."');
                    redirect('admin/tour_program/edit_image/' . $id);
                }
            }
            $this->data['page_title'] = 'Update Tour program';
            $this->admin_view('edit_tour_image', $this->data);
        }
    }

    function delete($id) {
        $this->db->where("id", $id);
        $tour_id = $this->db->get('tour_programs')->row()->tour_id;
        $this->db->where("id", $id);
        $data = $this->db->delete('tour_programs');
        if ($data) {
            redirect('admin/tour_packages/view?id=' . $tour_id . "?msg=delete");
        }
    }

    function delete_image($id) {
        $this->db->where("id", $id);
        $tour_id = $this->db->get('tourpackage_images')->row()->tour_id;
        $this->db->where("id", $id);
        $data = $this->db->delete('tourpackage_images');
        if ($data) {
            redirect('admin/tour_packages/images_view?id=' . $tour_id . "?msg=delete");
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
