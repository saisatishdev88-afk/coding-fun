<style>

    .shop_image{

        width: 100px;

        height: 100px;

        object-fit: scale-down;

        margin-right:5px;

        border-radius: 10px;

        border: 1px solid #efeded;

    }

    .shop_title{

        font-size:17px !important;

        color: #f39c5a;

    }

</style>
<?php include_once('crud_alerts.php') ?>

<div class="wrapper wrapper-content animated fadeInRight">

    <div class="row">



        <div class="col-lg-12">

            <div class="ibox float-e-margins">



                <div class="ibox-title">

                    <h5 class="shop_title">Sliders </h5>

                    <div class="ibox-tools">
                        <a href="<?= base_url() ?>admin/banners">
                            <button class="btn btn-primary">BACK</button>
                        </a>

                        <a href="<?= base_url() ?>admin/banners/add">

                            <button class="btn btn-primary">+ Add Image</button>

                        </a>

                    </div>

                </div>

                <?php if (!empty($this->session->flashdata('success_message'))) { ?>

                    <div class="alert alert-success fade in alert-dismissable"><a href="#" class="close" data-dismiss="alert" aria-label="close">×</a>

                        <strong> Success!</strong> <?= $this->session->flashdata('success_message') ?>

                    </div>

                <?php } ?>

                <?php if (!empty($this->session->flashdata('error_message'))) { ?>

                    <div class="alert alert-danger fade in alert-dismissable"><a href="#" class="close" data-dismiss="alert" aria-label="close">×</a>

                        <strong>Failed!</strong> <?= $this->session->flashdata('error_message') ?>

                    </div>

                <?php }
                ?>

                <div class="ibox-content">


                    <table class="table table-striped table-bordered table-hover dataTables-example">
                        <thead>
                            <tr>
                                <th>S.No</th>
                                <th>Heading</th>
                                <th>Sub heading</th>
                                <th>Image1</th>
                                <th>Image2</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php
                            $ks = 1;

                            //echo "<pre>"; print_r($active_vendors); die;
                            foreach ($images as $item) {
//                                $city_state = $this->db->get_where('cities_master', ['id' => $shop->city_id])->row();
//                                $city = $city_state->city;
//                                $state = $city_state->state;
//                                $country = $this->db->get_where('countries', ['id' => $shop->country_id])->row()->name;
                                ?>
                                <tr class="gradeX">
                                    <td>#<?= $ks; ?></td>
                                    <td><?= $item->heading ?></td>
                                    <td><?= $item->sub_heading ?></td>
                                    <td><a target="_blank" href="<?= base_url() ?>uploads/<?= $item->image1 ?>"><img style="width:40px;height: 40px;" src="<?= base_url() ?>uploads/<?= $item->image1 ?>"></a></td>
                                    <td><a target="_blank" href="<?= base_url() ?>uploads/<?= $item->image2 ?>"><img style="width:40px;height: 40px;" src="<?= base_url() ?>uploads/<?= $item->image2 ?>"></a></td>


                                    <td class="center">


                                        <a href="<?= base_url() ?>admin/banners/edit/<?= $item->id ?>">
                                            <button title="Edit vendor details" class="btn btn-xs btn-primary">
                                                Edit
                                            </button>
                                        </a>


                                        <a href="<?= base_url() ?>/admin/banners/delete_image/<?php echo $item->id; ?>"  onclick="if (!confirm('Are you sure you want to delete this Image?'))
                                                    return false;" >
                                            <button title="Delete Shop" class="btn btn-xs btn-danger">
                                                Delete
                                            </button>
                                        </a>

                                    </td>

                                </tr>

                                <?php
                                $ks++;
                            }
                            ?>

                        </tbody>

                    </table>

                </div>

            </div>

        </div>

    </div>





</div>



