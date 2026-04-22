<style>


    .pagination li a {
        position: relative;
        display: inline-block;
        font-size: 16px;
        height: 50px;
        width: 50px;
        line-height: 50px;
        text-align: center;
        color: #141417;
        z-index: 1;
        border: 1px solid #e5e5e5;
        transition: all 500ms ease;
    }

    .pagination li.active  {
        background: #e25712;
        border-color: #e25712;
    }
    .pagination li.active  {
        color: #fff;
    }

    .pagination li {
        position: relative;
        display: inline-block;
        margin: 0px 3.5px;
        font-size: 16px;
        height: 50px;
        width: 50px;
        line-height: 50px;
        text-align: center;
        color: #141417;
    }

    .pagination {
        position: relative;
        display: block;
        text-align:center;
    }
</style>
<div class="subpagebg" style="background-image: url('<?= base_url() ?>uploads/<?= $header_imgs[0]->gallery_image ?>'); background-size: cover; background-repeat: no-repeat;">
    <div class="cust-container">
        <div class="row">
            <div class="col-md-12">
                <h3>Videos</h3>
            </div>
        </div>
    </div>
</div>
<div class="breadbg">
    <div class="cust-container">
        <div class="row">
            <div class="col-lg-12 col-md-12">
                <nav aria-label="breadcrumb position-relative">
                    <ul class="breadcrumb mb-0">
                        <li class="breadcrumb-item"><a href="#">Gallery</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Videos</li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<div class="cust-container">
    <div class="pt-3 pb-5 cmscontent">
        <div class="row">
            <?php foreach ($videos as $row) { ?>
                <div class="col-lg-4 col-md-4">
                    <a href="#" data-fancybox="video-gallery" data-src="https://www.youtube.com/watch?v=<?= $row->video_id ?>">
                        <div class="box mb-4">
                            <img src="<?= base_url() ?>uploads/<?= $row->image ?>" />
                            <div class="box-content">
                                <ul class="icon">
                                    <li><i class="fa fa-video"></i></li>
                                </ul>
                                <h3 class="title"><i class="fal fa-map-marker-alt"></i> <?= $row->location_title ?></h3>
                                <span class="post"><i class="fal fa-calendar-alt"></i> <?= $row->date ?></span>
                            </div>
                        </div>
                    </a>
                </div>
            <?php } ?>
        </div>
        <div class="row">
            <div class="col-lg-12">
                <nav aria-label="Page navigation example">
                    <ul class="pagination justify-content-center">

                        <?php echo $pagination['pagination'] ?>

                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
