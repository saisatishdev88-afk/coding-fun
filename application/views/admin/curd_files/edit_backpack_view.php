
<style>
    .form-content{
        margin-top: 20px;
    }
</style>
<div class="wrapper wrapper-content animated fadeInRight">
    <div class="row">
        <div class="col-lg-12">
            <div class="ibox float-e-margins">
                <div class="ibox-title">
                    <h5>Edit Backpack image </h5>
                    <!--                    <div class="ibox-tools">

                                            <a href="<?= base_url() ?>admin/tour_program/images_view?id=<?= $tour_id ?>">
                                                <button class="btn btn-primary btn-xs">
                                                    <i class="fa fa-chevron-left" aria-hidden="true"></i> Back
                                                </button>
                                            </a>
                                        </div>-->
                </div>
                <div class="ibox-content">
                    <form action="<?= base_url() ?>admin/backpack_view/edit/<?= $id ?>" method="post" id="form" class="form-horizontal" enctype= multipart/form-data>
                        <!-- my code -->
                        <input type="hidden" class="form-control" value="<?= $id ?>" name="tour_id">

                        <div class="form-content col-md-8 mt-2">
                            <label class="bold">Title</label>
                            <input type="text" class="form-control" name="title" value="<?php echo $countries->title ?>" required>

                        </div>
                        <div class="form-content col-md-8 mt-2">
                            <label class="bold">Description</label>
                            <input type="text" class="form-control" name="description" value="<?php echo $countries->description ?>" required>

                        </div>
                        <div class="form-content col-md-8 mt-2">
                            <label class="bold">Image</label>
                            <input type="file" class="form-control" <?= (isset($countries->id)) ? '' : 'required' ?> name="image">

                        </div>
                        <?php
                        if (isset($countries->image) && $countries->image != '') {
                            ?>
                            <div class="form-group">
                                <div class="col-sm-offset-3 col-sm-9">
                                    <input type="hidden" name="previous_image" value="<?= $result->tour_image ?>"/>
                                    <img width="120px" height="120px" src="<?= base_url() ?>uploads/<?= $countries->image ?>" class="img-responsive" />
                                </div>
                            </div>
                            <?php
                        }
                        ?>

                        <div class="form-group mb-2">
                            <div class="col-sm-4 col-sm-offset-2">
                                <!--<button class="btn btn-white" type="submit">Cancel</button>-->
                                <input type="submit" class="btn btn-primary mt-4" value="Save">
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>


<script type="text/javascript">
    $(function(){
    $.validator.setDefaults({ ignore: ":hidden:not(.chosen-select)" }) //for all select having class .chosen-select
            $('.show_selected_image_preview').on('change', function() {
    myfile = $(this).val();
    var ext = myfile.split('.').pop(); ext = ext.toLowerCase();
    if (ext == "pdf" || ext == "docx" || ext == "doc" || ext == "jpeg" || ext == "jpg" || ext == "png"){
    //file allowed
    } else{
    //alert(ext);
    $(this).val("");
    //alert("File Not Allowed", "This file type does not allowed to upload", "error")
    alert("File Not Allowed, This file type does not allowed to upload")
            return false;
    }
    var max_file_upload_size = 1000000; //1mb
    if (max_file_upload_size < this.files[0].size){
    alert("Allowed file size exceeded. (Max. 1 MB)")
            $(this).val("");
    return false;
    }
    });
    $("#form").validate({
<?php
if ($unique_fileds) {
    $unique_fileds = array_unique($unique_fileds)
    ?>
        rules: {
    <?php
    foreach ($unique_fileds as $item) {
        if (!in_array($item, $hide_columns_in_add_view)) {
            ?>
            <?= $item ?>: {
                required: true,
                        remote: {
                        url: "<?= $current_page_link ?><?php if (isset($_GET['id'])) { ?>?existed_value=" + $('#<?= $item ?>').val()<?php } else { ?>"<?php } ?>,
                                type: "post",
                                data: {
            <?= $item ?>: function() {
                                return $("#<?= $item ?>").val();
                                }
                                }
                        },
            <?php
            if (isset($extra_jquery_validation)) {
                if (sizeof($extra_jquery_validation) > 2) {
                    ?>
                        },
                    <?php
                }
            }
            ?>

            <?php
            if (isset($extra_jquery_validation)) {
                foreach ($extra_jquery_validation as $key => $item_rule) {
                    if (in_array($key, $unique_fileds) && $item == $key) {
                        foreach ($item_rule as $item_rule) {
                            ?>
                            <?= $item_rule['rule'] ?> : <?= $item_rule['rule_value'] ?>,
                        <?php } ?>

                        <?php
                        if (isset($extra_jquery_validation)) {
                            if (sizeof($extra_jquery_validation) == 2) {
                                ?>
                                    },
                                <?php
                            }
                        }
                        ?>

                    <?php } ?>

                    <?php
                }
            } else {
                ?>
                    },
            <?php } ?>
            <?php
        }
    }
    ?>
    <?php
    if (isset($extra_jquery_validation)) {
        foreach ($extra_jquery_validation as $key => $item) {
            if (!in_array($key, $unique_fileds)) {

                if (!in_array($key, $hide_columns_in_add_view)) {
                    ?>
                    <?= $key ?> : {
                    <?php foreach ($item as $item_rule) { ?>
                        <?= $item_rule['rule'] ?> : <?= $item_rule['rule_value'] ?>,
                    <?php } ?>
                        },
                    <?php
                }
            }
        }
    }
    ?>
    <?php if (isset($extra_jquery_validation)) if (sizeof($extra_jquery_validation) == 1) { ?>},<?php } ?>

        image :{
        required : true,
                accept: "png,jpg,jpeg,gif"
        }
        }, messages:{
    <?php
    foreach ($unique_fileds as $item) {
        if (!in_array($item, $hide_columns_in_add_view)) {
            ?>
            <?= $item ?>:{
                remote : jQuery.validator.format("The entered value is already existed.")
                },
            <?php
        }
    }
    ?>
        image:{
        accept : 'Please upload PNG, JPG, or GIF only'
        }
        }

<?php } ?>
    });
    });
</script>