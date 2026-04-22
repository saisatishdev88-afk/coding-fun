<?php

defined('BASEPATH') OR exit('No direct script access allowed');

class Banners extends CI_Controller {

    function __construct() {
        parent::__construct();
        if ($this->site_model->check_for_user_logged() == false) {
            redirect("admin/login");
        }
        $this->load->model('home_model');
        $this->load->model('contact_form_model');
    }

    function index() {
        $this->data['images'] = $this->curd_model->get_all_data_from_table('banners');
        $this->admin_view('sliders_view', $this->data);
    }

    function admin_view($design = null) {
        $this->load->view("admin/includes/header", $this->data);
        $this->load->view("admin/curd_files/" . $design);
        $this->load->view("admin/includes/footer", $this->data);
    }

    function add() {

        if (!empty($_POST)) {
            if ($_FILES['image1']['name'] != '') {
                $file1 = $this->file_upload('image1');
            }

            if (!empty($_POST)) {
                $data = array();
                $data['image1'] = $file1;
                $data['image2'] = $file2;
                $data['heading'] = $this->input->get_post('heading');
                $data['sub_heading'] = $this->input->get_post('sub_heading');

                $result = $this->contact_form_model->add($data, 'banners');

                if ($result) {
                    redirect('admin/banners/' . "?msg=add");
                }
            }
        }

        $this->admin_view('add_slider');
    }

    function add_image() {

        if (!empty($_POST)) {
            if ($_FILES['image1']['name'] != '') {
                $file1 = $this->file_upload('image1');
            }
            if ($_FILES['image2']['name'] != '') {
                $file2 = $this->file_upload('image2');
            }
            if (!empty($_POST)) {
                $data = array();
                $data['image1'] = $file1;
                $data['image2'] = $file2;
                $data['heading'] = $this->input->get_post('heading');
                $data['sub_heading'] = $this->input->get_post('sub_heading');



                $result = $this->contact_form_model->add($data, 'banners');

                if ($result) {
                    redirect('admin/banners/' . "?msg=add");
                }
            }
        }
    }

    function edit($id) {
        $this->data['id'] = $id;
        if ((isset($id)) && ($id != '')) {
            $this->data['tours'] = $this->home_model->get_tour_data_row4($id);



            if (!empty($_POST)) {

                $data = array();
                $data['heading'] = $this->input->get_post('heading');
                if ($_FILES['image1']['name'] != '') {


                    if ($this->file_upload('image1')) {
                        $upload_data = $this->upload->data(); //Returns array of containing all of the data related to the file you uploaded.
                        $file_name = $upload_data['file_name'];
                    } else {
                        if ($this->input->post('previous_image')) {
                            $file_name = $this->input->post('previous_image');
                        }
                    }
                    if (isset($file_name)) {
                        $data['image1'] = $file_name;
                    }
                }

                if ($_FILES['image2']['name'] != '') {


                    if ($this->file_upload('image2')) {
                        $upload_data = $this->upload->data(); //Returns array of containing all of the data related to the file you uploaded.
                        $file_name = $upload_data['file_name'];
                    } else {
                        if ($this->input->post('previous_image')) {
                            $file_name = $this->input->post('previous_image');
                        }
                    }
                    if (isset($file_name)) {
                        $data['image2'] = $file_name;
                    }
                }



                if ($this->contact_form_model->update($data, $id, 'banners')) {

                    $this->session->set_flashdata('success_message', 'Updated Successfully!');
                    redirect('admin/banners');
                } else {
                    $this->session->set_flashdata('error_message', '"Error Occured!","Please try again later."');
                    redirect('admin/banners/edit/' . $id);
                }
            }
            $this->data['page_title'] = 'Update Tour program';
            $this->admin_view('edit_slider', $this->data);
        }
    }

    function delete_image($id) {
        $this->db->where("id", $id);
        $data = $this->db->delete('banners');
        if ($data) {
            redirect('admin/banners' . "?msg=delete");
        }
    }

    function file_upload($file) {
        $config['upload_path'] = 'uploads/';
        $config['allowed_types'] = 'png|jpg|jpeg';
        $config['max_size'] = 5096;
        $config['max_width'] = 0;
        $config['max_height'] = 0;
        $config['remove_spaces'] = true;
        $config['encrypt_name'] = TRUE;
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

    function remove() {
        $id = $this->input->get_post('id');
        $data = array('image2' => '');

        $this->db->where('id', $id);
        $this->db->update('banners', $data);

//        print_r($this->data['output']);
//        die;
    }

}
