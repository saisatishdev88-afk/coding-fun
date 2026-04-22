<?php

class Home_model extends CI_model {

    function get_data($table, $limit = false) {
        if ($limit == '') {
            $data = $this->db->get($table)->result();
            return $data;
        } else {
            $this->db->limit($limit);
            $data = $this->db->get($table)->result();
            return $data;
        }
    }

    function get_data_row($table, $condition = false, $type = false) {
        if (!empty($condition)) {
            $this->db->where($condition);
            $data = $this->db->get($table)->row();
            if ($type) {
                $this->db->where($condition);
                $data = $this->db->get($table)->result();
            }
            return $data;
        }
    }

    function get_category_images($table1, $table2, $condition = false, $column_name = false, $order_by = false, $limit = false, $start = false) {
        if (!empty($condition)) {
            $id = $this->db->get_where($table1, $condition)->row()->id;

            // $id = 1
            $this->db->limit($limit, $start);
            $this->db->where("(FIND_IN_SET($id, category_id))");
            $this->db->order_by($column_name, $order_by);
            $data = $this->db->get($table2)->result();

            return $data;
        }
    }

    function get_data_pagination($table, $column_name = false, $order_by = false, $limit = false, $start = false) {
        if (!empty($table)) {
            $this->db->limit($limit, $start);
            $this->db->order_by($column_name, $order_by);
            $data = $this->db->get($table)->result();
            return $data;
        }
    }

    function get_seo($page) {
        $data = $this->db->get_where("meta_content", ['page' => $page]);
        if ($data->num_rows() == 0) {
            return false;
        }
        return $data = $data->row();
    }

    function get_tour_packages($table, $condition = false) {
        if (!empty($condition)) {
            $this->db->where($condition);
            $data = $this->db->get($table)->result();
            return $data;
        }
    }

    function get_blog_seo($table, $condition = false) {
        if (!empty($condition)) {
            $this->db->where($condition);
            $data = $this->db->get($table)->row();
            return $data;
        }
    }

    function get_backpack($table, $condition = false) {
        if (!empty($condition)) {
            $this->db->where($condition);
            $data = $this->db->get($table)->result();
            return $data;
        }
    }

    function get_backpacking() {

        $result = $this->db->get('backpack_zones')->result();

        if (count($result) > 0) {

            foreach ($result as $item) {

                $this->db->where('backpackzone_id', $item->id);
                $distributors = $this->db->get('backpack_countries')->result();
                $item->countries_count = count($distributors);
                $item->backpack_countries = $distributors;
            };

            return $result;
        } else {
            return 0;
        }
    }

    function get_national() {
        $this->db->where('type', 'National');
        $result = $this->db->get('destinations')->result();

        if (count($result) > 0) {

            foreach ($result as $item) {

                $this->db->where('zone_id', $item->id);
                $distributors = $this->db->get('manage_cities')->result();
                $item->cities_count = count($distributors);
                $item->manage_cities = $distributors;
            };

            return $result;
        } else {
            return 0;
        }
    }

    function get_international() {
        $this->db->where('type', 'International');
        $result = $this->db->get('destinations')->result();

        if (count($result) > 0) {

            foreach ($result as $item) {

                $this->db->where('zone_id', $item->id);
                $distributors = $this->db->get('manage_cities')->result();
                $item->cities_count = count($distributors);
                $item->manage_cities = $distributors;
            };

            return $result;
        } else {
            return 0;
        }
    }

    function get_piligrims($table1, $table2, $condition = false, $type = false) {
        if (!empty($condition)) {
            $id = $this->db->get_where($table1, $condition)->row()->id;

            // $id = 1
            $this->db->where('is_package_suggestable', $type);
            $this->db->where('package_category', $id);
            $data = $this->db->get($table2)->result();

            return $data;
        }
    }

    function get_national_holidays($table1, $table2, $condition = false, $type = false) {
        if (!empty($condition)) {

            $id = $this->db->get_where($table1, $condition)->row()->id;

            // $id = 1
            $this->db->where('is_national_suggestable', $type);
            $this->db->where('national_holiday', $id);
            $data = $this->db->get($table2)->result();

            return $data;
        }
    }

    function get_tour_images($table1, $table2, $condition = false) {
        if (!empty($condition)) {
            $id = $this->db->get_where($table1, $condition)->row()->id;

            // $id = 1
            $this->db->order_by('display_order');
            $this->db->where('tour_id', $id);
            $data = $this->db->get($table2)->result();

            return $data;
        }
    }

    function get_tour_row($id) {
        $this->db->where('tour_id', $id);
        $data = $this->db->get('tour_programs')->result();
        return $data;
    }

    function get_backpack_row($id) {
        $this->db->where('country_id', $id);
        $data = $this->db->get('backpack_view')->result();
        return $data;
    }

    function get_tour_image_row($id) {
        $this->db->where('tour_id', $id);
        $data = $this->db->get('tourpackage_images')->result();
        return $data;
    }

    function get_tour_data_row($id) {
        $this->db->where('id', $id);
        $data = $this->db->get('tour_programs')->row();
        return $data;
    }

    function get_tour_data_row2($id) {
        $this->db->where('id', $id);
        $data = $this->db->get('tourpackage_images')->row();
        return $data;
    }

    function get_tour_data_row3($id) {
        $this->db->where('id', $id);
        $data = $this->db->get('backpack_view')->row();
        return $data;
    }

    function get_tour_data_row4($id) {
        $this->db->where('id', $id);
        $data = $this->db->get('banners')->row();
        return $data;
    }

    function get_upcoming_trips($table, $condition = false) {
        if (!empty($condition)) {
            $this->db->where($condition);
            $data = $this->db->get($table)->result();

            return $data;
        }
    }

}
